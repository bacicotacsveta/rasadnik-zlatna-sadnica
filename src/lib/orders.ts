// Slanje porudžbine. Cene i ukupan iznos računa baza (RPC create_order) — šaljemo samo id i količinu.
import { sendOrderEmail } from "@/lib/order-emails";
import { supabase } from "@/lib/supabase";

export interface OrderCustomer {
  firstName: string;
  lastName: string;
  phone: string;
  email: string;
  address: string;
  city: string;
  postalCode: string;
}

export interface OrderResult {
  order_id: string;
  order_number: number;
  subtotal: number;
  shipping_cost: number;
  total: number;
}

const GENERIC_ERROR =
  "Porudžbina nije poslata. Proverite internet vezu i pokušajte ponovo, ili nas pozovite.";

export async function placeOrder(
  customer: OrderCustomer,
  items: { id: string; qty: number }[],
): Promise<OrderResult> {
  const { data, error } = await supabase.rpc("create_order", {
    p_first_name: customer.firstName,
    p_last_name: customer.lastName,
    p_phone: customer.phone,
    p_email: customer.email,
    p_address: customer.address,
    p_city: customer.city,
    p_postal_code: customer.postalCode,
    p_items: items.map((i) => ({ plant_id: i.id, quantity: i.qty })),
  });
  // P0001 = raise exception iz create_order; te poruke su napisane za kupca, na srpskom.
  if (error) throw new Error(error.code === "P0001" ? error.message : GENERIC_ERROR);
  const order = data as OrderResult;
  rememberOrder(order);
  // Potvrda kupcu i obaveštenje vlasniku. Ne čekamo je — porudžbina je već upisana.
  void sendOrderEmail("order_confirmation", order.order_id);
  return order;
}

// --- Pregled porudžbine za kupca (link / QR kod) ---------------------------------

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
export const isOrderId = (value: string) => UUID.test(value);

/** Adresa stranice na kojoj kupac vidi svoju porudžbinu. Id je tajni ključ — ne ide u analitiku. */
export const orderPath = (orderId: string) => `/porudzbina/${orderId}`;

const LAST_ORDER_KEY = "poslednja-porudzbina";

/** Pamti id upravo poslate porudžbine za stranicu „Hvala” (namerno ne ide u adresu stranice). */
function rememberOrder(order: OrderResult): void {
  try {
    sessionStorage.setItem(
      LAST_ORDER_KEY,
      JSON.stringify({ id: order.order_id, number: order.order_number }),
    );
  } catch {
    // privatni režim / pun storage: stranica „Hvala” samo neće imati QR kod
  }
}

/** Id porudžbine sa tim brojem, ako je poslata u ovom tabu. Zvati samo u pregledaču (effect). */
export function rememberedOrderId(orderNumber: number): string | null {
  try {
    const saved = JSON.parse(sessionStorage.getItem(LAST_ORDER_KEY) ?? "null") as {
      id?: unknown;
      number?: unknown;
    } | null;
    return saved &&
      saved.number === orderNumber &&
      typeof saved.id === "string" &&
      isOrderId(saved.id)
      ? saved.id
      : null;
  } catch {
    return null;
  }
}

export type PublicOrderStatus = "new" | "in_preparation" | "shipped" | "cancelled" | "returned";

export const publicStatusLabel: Record<PublicOrderStatus, string> = {
  new: "Primljena",
  in_preparation: "U pripremi",
  shipped: "Poslata",
  cancelled: "Otkazana",
  returned: "Vraćena",
};

export interface PublicOrder {
  order_number: number;
  status: PublicOrderStatus;
  created_at: string;
  first_name: string;
  last_name: string;
  address: string;
  city: string;
  postal_code: string;
  subtotal: number;
  shipping_cost: number;
  total: number;
  items: { plant_name: string; unit_price: number; quantity: number; line_total: number }[];
}

/** Porudžbina po tajnom id-u (RPC get_order_public). null = ne postoji ili je obrisana. */
export async function fetchPublicOrder(orderId: string): Promise<PublicOrder | null> {
  if (!isOrderId(orderId)) return null;
  const { data, error } = await supabase.rpc("get_order_public", { p_order_id: orderId });
  if (error)
    throw new Error("Porudžbina se trenutno ne može prikazati. Pokušajte ponovo ili nas pozovite.");
  return (data as PublicOrder | null) ?? null;
}
