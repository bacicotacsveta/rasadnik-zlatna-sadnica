// Admin pregled kupaca (view customer_stats). Radi samo sa admin sesijom — RLS odbija sve ostale.
import { sendOrderEmail } from "@/lib/order-emails";
import { supabase } from "@/lib/supabase";

export interface AdminCustomer {
  id: string;
  first_name: string;
  last_name: string;
  email: string;
  phone: string;
  address: string;
  city: string;
  postal_code: string;
  created_at: string;
  orders_count: number;
  /** ne računa otkazane i vraćene porudžbine */
  total_spent: number;
  last_order_at: string | null;
}

/** Svi kupci sa brojem porudžbina i ukupno potrošenim; prvo oni koji su poslednji naručivali. */
export async function listCustomers(): Promise<AdminCustomer[]> {
  const { data, error } = await supabase
    .from("customer_stats")
    .select(
      "id,first_name,last_name,email,phone,address,city,postal_code,created_at,orders_count,total_spent,last_order_at",
    )
    .order("last_order_at", { ascending: false, nullsFirst: false });
  if (error) throw new Error("Podaci se nisu učitali. Proverite internet vezu i pokušajte ponovo.");
  return data as AdminCustomer[];
}

const DELETE_ERROR = "Kupac nije obrisan. Proverite internet vezu i pokušajte ponovo.";

/**
 * Trajno briše kupca i SVE njegove porudžbine (stavke porudžbina idu zajedno sa njima).
 * Baza ne dozvoljava brisanje kupca dok ima porudžbine, zato se one brišu prve.
 * Za porudžbine koje još nisu poslate kupcu pre brisanja ide mejl da su otkazane.
 * Ako drugi korak ne uspe, kupac ostaje bez porudžbina i brisanje se može ponoviti.
 */
export async function deleteCustomer(id: string): Promise<void> {
  const open = await supabase
    .from("orders")
    .select("id")
    .eq("customer_id", id)
    .in("status", ["new", "in_preparation"]);
  if (open.error) throw new Error(DELETE_ERROR);
  for (const order of open.data as { id: string }[])
    await sendOrderEmail("order_cancelled", order.id);

  const orders = await supabase.from("orders").delete().eq("customer_id", id);
  if (orders.error) throw new Error(DELETE_ERROR);
  const { error } = await supabase.from("customers").delete().eq("id", id).select("id").single();
  if (!error) return;
  if (error.code === "23503")
    throw new Error("Kupac je u međuvremenu napravio novu porudžbinu. Pokušajte ponovo.");
  if (error.code === "42501" || error.code === "PGRST116")
    throw new Error("Brisanje nije dozvoljeno ili kupac više ne postoji. Osvežite stranicu.");
  throw new Error(DELETE_ERROR);
}
