// Korpa: čuva se u localStorage kupca i osvežava cene/stanje iz baze.
import {
  createContext,
  useCallback,
  useContext,
  useEffect,
  useMemo,
  useRef,
  useState,
  type ReactNode,
} from "react";
import { MAX_QTY, MIN_ORDER_TOTAL } from "@/config/shop";
import { trackCommerce } from "@/lib/analytics";
import {
  categoryImage,
  effectivePrice,
  fetchPlantsByIds,
  isPurchasable,
  type Plant,
} from "@/lib/catalog";

export interface CartItem {
  /** id sadnice u bazi */
  id: string;
  slug: string;
  categorySlug: string;
  name: string;
  price: number;
  image_url: string | null;
  qty: number;
  /** false ako sadnica više nije u ponudi, nema je na stanju ili je cena na upit */
  available: boolean;
}

interface Ctx {
  items: CartItem[];
  /** true kad je korpa učitana iz localStorage (posle prvog rendera u browseru) */
  loaded: boolean;
  count: number;
  subtotal: number;
  total: number;
  canCheckout: boolean;
  open: boolean;
  setOpen: (open: boolean) => void;
  add: (plant: Plant, qty?: number) => void;
  setQty: (id: string, qty: number) => void;
  remove: (id: string) => void;
  clear: () => void;
  refresh: () => Promise<void>;
}

const KEY = "nakic-korpa-v1";
const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const CartContext = createContext<Ctx | null>(null);

const clampQty = (n: number) => Math.min(MAX_QTY, Math.max(1, Math.floor(n) || 1));

/** Stavka korpe za merenje (GA4/Meta): id sadnice iz baze, isti kao u /meta-feed.xml. */
export const cartItemForTracking = (i: CartItem) => ({
  id: i.id,
  name: i.name,
  price: i.price,
  qty: i.qty,
});

const fromPlant = (p: Plant): Omit<CartItem, "qty"> => ({
  id: p.id,
  slug: p.slug,
  categorySlug: p.category.slug,
  name: p.name,
  price: effectivePrice(p) ?? 0,
  image_url: p.image_url,
  available: isPurchasable(p),
});

function parseStored(raw: string | null): CartItem[] {
  if (!raw) return [];
  const data: unknown = JSON.parse(raw);
  if (!Array.isArray(data)) return [];
  return data
    .filter((x): x is CartItem => {
      const i = x as Partial<CartItem> | null;
      return (
        !!i &&
        typeof i.id === "string" &&
        UUID.test(i.id) &&
        typeof i.slug === "string" &&
        typeof i.categorySlug === "string" &&
        typeof i.name === "string" &&
        typeof i.price === "number" &&
        typeof i.qty === "number"
      );
    })
    .map((i) => ({
      id: i.id,
      slug: i.slug,
      categorySlug: i.categorySlug,
      name: i.name,
      price: i.price,
      image_url: typeof i.image_url === "string" ? i.image_url : null,
      qty: clampQty(i.qty),
      available: i.available !== false,
    }));
}

export function CartProvider({ children }: { children: ReactNode }) {
  const [items, setItems] = useState<CartItem[]>([]);
  const [loaded, setLoaded] = useState(false);
  const [open, setOpen] = useState(false);
  const itemsRef = useRef<CartItem[]>([]);

  useEffect(() => {
    itemsRef.current = items;
  }, [items]);

  // Cene i stanje se uvek uzimaju iz baze — ono što je u localStorage je samo poslednji poznat prikaz.
  const refresh = useCallback(async () => {
    const ids = itemsRef.current.map((i) => i.id);
    if (!ids.length) return;
    try {
      const plants = await fetchPlantsByIds(ids);
      const byId = new Map(plants.map((p) => [p.id, p]));
      setItems((prev) =>
        prev.map((i) => {
          const p = byId.get(i.id);
          return p ? { ...fromPlant(p), qty: i.qty } : { ...i, available: false };
        }),
      );
    } catch {
      /* baza nije dostupna — ostaje poslednji poznat prikaz */
    }
  }, []);

  useEffect(() => {
    try {
      const stored = parseStored(window.localStorage.getItem(KEY));
      itemsRef.current = stored;
      setItems(stored);
    } catch {
      /* neispravan zapis — krećemo od prazne korpe */
    }
    setLoaded(true);
    void refresh();
  }, [refresh]);

  useEffect(() => {
    if (!loaded) return;
    try {
      window.localStorage.setItem(KEY, JSON.stringify(items));
    } catch {
      /* ignore */
    }
  }, [items, loaded]);

  useEffect(() => {
    if (open) void refresh();
  }, [open, refresh]);

  // Merenje: otvaranje korpe (bočni panel) = view_cart.
  useEffect(() => {
    if (!open) return;
    const list = itemsRef.current.filter((i) => i.available);
    if (list.length) trackCommerce("view_cart", list.map(cartItemForTracking));
  }, [open]);

  const add = useCallback((plant: Plant, qty = 1) => {
    if (!isPurchasable(plant)) return;
    setItems((prev) => {
      const found = prev.find((i) => i.id === plant.id);
      if (found)
        return prev.map((i) =>
          i.id === plant.id ? { ...fromPlant(plant), qty: clampQty(i.qty + qty) } : i,
        );
      return [...prev, { ...fromPlant(plant), qty: clampQty(qty) }];
    });
    // Korpa se NE otvara sama — samo se menja broj na ikonici; otvara se klikom na korpu.
    trackCommerce("add_to_cart", [
      {
        id: plant.id,
        name: plant.name,
        category: plant.category.name,
        price: effectivePrice(plant),
        qty: clampQty(qty),
      },
    ]);
  }, []);

  const setQty = useCallback((id: string, qty: number) => {
    const before = itemsRef.current.find((i) => i.id === id);
    const next = clampQty(qty);
    if (before && next !== before.qty)
      trackCommerce(next > before.qty ? "add_to_cart" : "remove_from_cart", [
        { ...cartItemForTracking(before), qty: Math.abs(next - before.qty) },
      ]);
    setItems((prev) => prev.map((i) => (i.id === id ? { ...i, qty: next } : i)));
  }, []);

  const remove = useCallback((id: string) => {
    const before = itemsRef.current.find((i) => i.id === id);
    if (before) trackCommerce("remove_from_cart", [cartItemForTracking(before)]);
    setItems((p) => p.filter((i) => i.id !== id));
  }, []);
  const clear = useCallback(() => setItems([]), []);

  const value = useMemo<Ctx>(() => {
    const available = items.filter((i) => i.available);
    const subtotal = available.reduce((s, i) => s + i.price * i.qty, 0);
    return {
      items,
      loaded,
      count: items.reduce((s, i) => s + i.qty, 0),
      subtotal,
      total: subtotal,
      canCheckout: available.length > 0 && subtotal >= MIN_ORDER_TOTAL,
      open,
      setOpen,
      add,
      setQty,
      remove,
      clear,
      refresh,
    };
  }, [items, loaded, open, add, setQty, remove, clear, refresh]);

  return <CartContext.Provider value={value}>{children}</CartContext.Provider>;
}

export function useCart() {
  const c = useContext(CartContext);
  if (!c) throw new Error("useCart outside provider");
  return c;
}

export const cartImage = (i: Pick<CartItem, "image_url" | "categorySlug">) =>
  i.image_url || categoryImage({ slug: i.categorySlug, image_url: null });
