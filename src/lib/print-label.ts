// Štampa etikete za slanje porudžbine (format 100 × 150 mm — standardna etiketa za
// termalne štampače, a odštampa se uredno i na A4).
// Pregledač ne sme da štampa bez dijaloga; dijalog se otvara sam, a potpuno tiha štampa
// radi ako se Chrome pokrene sa opcijom --kiosk-printing (vidi docs).
import { createElement } from "react";
import { renderToStaticMarkup } from "react-dom/server";
import { QRCodeSVG } from "qrcode.react";
import { site } from "@/config/site";
import { formatPrice } from "@/lib/catalog";
import { listOrderItems, type AdminOrder, type AdminOrderItem } from "@/lib/admin-orders";

const esc = (v: unknown) =>
  String(v ?? "")
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;");

function labelHtml(order: AdminOrder, items: AdminOrderItem[], qrUrl: string): string {
  const qr = renderToStaticMarkup(
    createElement(QRCodeSVG, { value: qrUrl, size: 96, marginSize: 0 }),
  );
  const count = items.reduce((n, i) => n + i.quantity, 0);
  const rows = items
    .map((i) => `<tr><td>${i.quantity}×</td><td>${esc(i.plant_name)}</td></tr>`)
    .join("");
  const a = site.address;
  return `<!doctype html><html lang="sr-Latn"><head><meta charset="utf-8">
<title>Etiketa #${order.order_number}</title>
<style>
  @page { size: 100mm 150mm; margin: 0; }
  * { box-sizing: border-box; }
  html, body { margin: 0; padding: 0; }
  body { width: 100mm; height: 150mm; padding: 5mm; font-family: Arial, Helvetica, sans-serif; color: #000; display: flex; flex-direction: column; gap: 3mm; }
  .box { border: 0.4mm solid #000; border-radius: 2mm; padding: 3mm; }
  .eyebrow { font-size: 7pt; font-weight: bold; letter-spacing: .12em; text-transform: uppercase; }
  .head { display: flex; justify-content: space-between; align-items: flex-start; gap: 3mm; }
  .num { font-size: 22pt; font-weight: 900; line-height: 1; }
  .to { font-size: 15pt; font-weight: bold; line-height: 1.2; margin-top: 1.5mm; }
  .addr { font-size: 12pt; line-height: 1.3; }
  .city { font-size: 15pt; font-weight: 900; margin-top: 1mm; }
  .phone { font-size: 13pt; font-weight: bold; margin-top: 1.5mm; }
  .cod { display: flex; justify-content: space-between; align-items: center; background: #000; color: #fff; border-radius: 2mm; padding: 3mm; -webkit-print-color-adjust: exact; print-color-adjust: exact; }
  .cod b { font-size: 17pt; }
  .from { font-size: 8.5pt; line-height: 1.35; }
  table { width: 100%; border-collapse: collapse; font-size: 8pt; }
  td { padding: .4mm 0; vertical-align: top; }
  td:first-child { width: 8mm; font-weight: bold; }
  .items { flex: 1; overflow: hidden; }
</style></head><body>
  <div class="head">
    <div>
      <div class="eyebrow">Porudžbina</div>
      <div class="num">#${order.order_number}</div>
      <div style="font-size:8pt;margin-top:1mm">${esc(new Date(order.created_at).toLocaleDateString("sr-Latn-RS"))} · ${count} kom.</div>
    </div>
    ${qr}
  </div>
  <div class="box">
    <div class="eyebrow">Primalac</div>
    <div class="to">${esc(order.first_name)} ${esc(order.last_name)}</div>
    <div class="addr">${esc(order.address)}</div>
    <div class="city">${esc(order.postal_code)} ${esc(order.city)}</div>
    <div class="phone">Tel: ${esc(order.phone)}</div>
  </div>
  <div class="cod"><span class="eyebrow">Otkupnina (pouzeće)</span><b>${esc(formatPrice(order.total))}</b></div>
  <div class="box items">
    <div class="eyebrow" style="margin-bottom:1mm">Sadržaj pošiljke</div>
    <table>${rows}</table>
  </div>
  <div class="from"><span class="eyebrow">Pošiljalac</span><br>
    <b>${esc(site.name)}</b><br>${esc(a.street)}, ${esc(a.postalCode)} ${esc(a.city)} · Tel: ${esc(site.phone)}
  </div>
</body></html>`;
}

/** Odštampa etiketu kroz skriveni iframe (ne otvara novi prozor, pa ga blokator ne zaustavlja). */
export async function printShippingLabel(order: AdminOrder, items?: AdminOrderItem[]) {
  const list = items ?? (await listOrderItems(order.id));
  const qrUrl = `${window.location.origin}/admin/porudzbine?p=${order.order_number}`;
  const frame = document.createElement("iframe");
  frame.setAttribute("aria-hidden", "true");
  frame.style.cssText = "position:fixed;right:0;bottom:0;width:0;height:0;border:0;";
  document.body.appendChild(frame);
  const doc = frame.contentDocument;
  const win = frame.contentWindow;
  if (!doc || !win) {
    frame.remove();
    throw new Error("Štampa nije dostupna u ovom pregledaču.");
  }
  doc.open();
  doc.write(labelHtml(order, list, qrUrl));
  doc.close();
  await new Promise((r) => setTimeout(r, 150));
  win.focus();
  win.print();
  // print() čeka dok se dijalog ne zatvori; posle toga iframe nije potreban.
  setTimeout(() => frame.remove(), 1000);
}

const AUTO_KEY = "zs-admin-auto-print";
export const getAutoPrint = () => localStorage.getItem(AUTO_KEY) === "1";
export const setAutoPrint = (on: boolean) => localStorage.setItem(AUTO_KEY, on ? "1" : "0");
