// Traži slanje mejla o porudžbini (Supabase Edge Function "send-order-email").
// Ključ za slanje mejlova je samo na serveru; odavde se šalje samo tip mejla i id porudžbine.
import { supabase } from "@/lib/supabase";

export type OrderEmailType = "order_confirmation" | "status_change" | "order_cancelled";

const TIMEOUT_MS = 8000;

/**
 * NIKAD ne baca grešku i ne čeka duže od 8 sekundi: ako mejl ne prođe,
 * porudžbina, promena statusa i brisanje moraju da prođu. Greška se samo loguje.
 */
export async function sendOrderEmail(type: OrderEmailType, orderId: string): Promise<void> {
  try {
    const request = supabase.functions
      .invoke("send-order-email", { body: { type, order_id: orderId } })
      .then(({ error }) => {
        if (error) console.error("Mejl nije poslat:", error.message);
      });
    await Promise.race([request, new Promise((resolve) => setTimeout(resolve, TIMEOUT_MS))]);
  } catch (error) {
    console.error("Mejl nije poslat:", error);
  }
}
