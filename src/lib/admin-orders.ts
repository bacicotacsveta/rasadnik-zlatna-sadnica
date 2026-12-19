// Admin operacije nad porudžbinama. Rade samo sa admin sesijom — RLS u bazi odbija sve ostale.
import { sendOrderEmail } from "@/lib/order-emails";
import { supabase } from "@/lib/supabase";

export type OrderStatus = "new" | "in_preparation" | "shipped" | "cancelled" | "returned";

/** Porudžbina koja još nije poslata. Samo za takve brisanje šalje kupcu mejl o otkazivanju. */
export const isOpenOrder = (status: OrderStatus) => status === "new" || status === "in_preparation";

export const ORDER_STATUSES: { value: OrderStatus; label: string }[] = [
  { value: "new", label: "Nova" },
  { value: "in_preparation", label: "U pripremi" },
  { value: "shipped", label: "Poslata" },
  { value: "cancelled", label: "Otkazana" },
  { value: "returned", label: "Vraćena" },
];

export const orderStatusLabel = (status: OrderStatus) =>
  ORDER_STATUSES.find((s) => s.value === status)?.label ?? status;

export interface AdminOrder {
  id: string;
  order_number: number;
  customer_id: string;
  first_name: string;
  last_name: string;
  phone: string;
  email: string | null;
  address: string;
  city: string;
  postal_code: string;
  subtotal: number;
  shipping_cost: number;
  total: number;
  status: OrderStatus;
  created_at: string;
}

export interface AdminOrderItem {
  id: string;
  plant_name: string;
  unit_price: number;
  quantity: number;
  line_total: number;
}

const LOAD_ERROR = "Podaci se nisu učitali. Proverite internet vezu i pokušajte ponovo.";

const ORDER_COLS =
  "id,order_number,customer_id,first_name,last_name,phone,email,address,city,postal_code,subtotal,shipping_cost,total,status,created_at";

/** Porudžbine, najnovije prvo. Ako je prosleđen kupac, samo njegove. */
export async function listOrders(customerId?: string): Promise<AdminOrder[]> {
  let q = supabase.from("orders").select(ORDER_COLS).order("created_at", { ascending: false });
  if (customerId) q = q.eq("customer_id", customerId);
  const { data, error } = await q;
  if (error) throw new Error(LOAD_ERROR);
  return data as AdminOrder[];
}

export async function listOrderItems(orderId: string): Promise<AdminOrderItem[]> {
  const { data, error } = await supabase
    .from("order_items")
    .select("id,plant_name,unit_price,quantity,line_total")
    .eq("order_id", orderId)
    .order("plant_name");
  if (error) throw new Error(LOAD_ERROR);
  return data as AdminOrderItem[];
}

/** Jedino mesto gde se menja status porudžbine. Posle promene kupcu ide mejl za novi status. */
export async function setOrderStatus(id: string, status: OrderStatus): Promise<void> {
  const { error } = await supabase
    .from("orders")
    .update({ status })
    .eq("id", id)
    .select("id")
    .single();
  if (error)
    throw new Error(
      error.code === "42501" || error.code === "PGRST116"
        ? "Izmena nije dozvoljena ili porudžbina više ne postoji. Osvežite stranicu."
        : "Status nije promenjen. Proverite internet vezu i pokušajte ponovo.",
    );
  // Za „Nova" nema mejla. Ne čekamo slanje — status je već promenjen.
  if (status !== "new") void sendOrderEmail("status_change", id);
}

/**
 * Trajno briše porudžbinu (stavke se brišu zajedno sa njom).
 * Ako porudžbina još nije poslata, kupcu PRE brisanja ide mejl da je otkazana
 * (posle brisanja podaci više ne postoje). Ako mejl ne prođe, brisanje se ipak izvršava.
 */
export async function deleteOrder(order: AdminOrder): Promise<void> {
  if (isOpenOrder(order.status)) await sendOrderEmail("order_cancelled", order.id);
  const { error } = await supabase.from("orders").delete().eq("id", order.id).select("id").single();
  if (error)
    throw new Error(
      error.code === "42501" || error.code === "PGRST116"
        ? "Brisanje nije dozvoljeno ili porudžbina više ne postoji. Osvežite stranicu."
        : "Porudžbina nije obrisana. Proverite internet vezu i pokušajte ponovo.",
    );
}

const dateFormat = new Intl.DateTimeFormat("sr-Latn-RS", {
  dateStyle: "medium",
  timeStyle: "short",
});
export const formatDateTime = (iso: string) => dateFormat.format(new Date(iso));
