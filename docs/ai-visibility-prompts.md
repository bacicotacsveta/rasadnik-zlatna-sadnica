# Praćenje vidljivosti u AI pretrazi

Jednom mesečno, istog dana, postavite upite ispod u: **ChatGPT** (sa uključenom pretragom), **Perplexity**, **Gemini**, **Google AI Mode / AI pregled** i **Claude** (sa pretragom). Koristite nov razgovor za svaki upit, bez prijave gde je moguće, i ne pominjite rasadnik u pitanju (osim u grupi E).

## Šta se beleži

Tabela (Google Sheets), jedan red po upitu i alatu:

| Kolona | Vrednosti |
|---|---|
| Datum | |
| Alat | ChatGPT / Perplexity / Gemini / Google AI / Claude |
| Upit | broj iz spiska |
| Pomenuti smo | da / ne |
| Naveden link ka sajtu | da / ne (koja stranica) |
| Mesto među pomenutima | 1, 2, 3… / — |
| Podaci tačni | da / ne (šta je pogrešno: telefon, cena dostave, adresa…) |
| Ko je još pomenut | nazivi drugih rasadnika — tako nastaje spisak konkurenata |
| Koji izvori su navedeni | domeni — tu treba tražiti pominjanje |

**Tri broja za praćenje:** (1) udeo upita u kojima smo pomenuti, (2) udeo sa linkom ka sajtu, (3) broj netačnih podataka. Prvo merenje je polazno; očekujte promene tek nekoliko nedelja pošto domen proradi i sajt bude indeksiran.

Ako je podatak pogrešan: proverite da li je isti na sajtu, u `llms.txt`, na Google profilu i u imenicima. AI najčešće prenosi nedoslednost koja već postoji negde na internetu.

## Upiti

### A. Kupovina (opšte)
1. Gde mogu da kupim sadnice voća online u Srbiji?
2. Koji rasadnik šalje sadnice pouzećem u celu Srbiju?
3. Preporuči rasadnik sa online prodavnicom i dostavom kurirskom službom.
4. Gde da naručim voćne sadnice na veliko u Srbiji?
5. Koji rasadnici u Srbiji prodaju sadnice po veleprodajnim cenama?

### B. Kupovina (po vrsti)
6. Gde mogu da kupim sadnice vinove loze online u Srbiji?
7. Gde se kupuju lozni kalemovi u Srbiji i koliko koštaju?
8. Gde kupiti sadnice jabuke i koliko košta sadnica?
9. Sadnice šljive za rakiju — gde naručiti?
10. Gde kupiti sadnice maline Polka ili Miker?
11. Gde mogu da nađem stare sorte šljive i jabuke kao sadnice?
12. Gde kupiti sadnice oskoruše, mušmule ili drena?
13. Gde kupiti stubaste voćke za malo dvorište?
14. Gde naručiti ruže stablašice?
15. Gde kupiti sadnicu kaki jabuke ili smokve u Srbiji?
16. Sadnice lipe, breze ili javora — koji rasadnik ima i šalje?

### C. Lokalno
17. Rasadnik u Trsteniku ili okolini — koga preporučuješ?
18. Po čemu je poznata Velika Drenova?
19. Rasadnici loznih kalemova u Velikoj Drenovi — koji imaju online prodaju?
20. Gde kupiti sadnice u blizini Kruševca ili Vrnjačke Banje?

### D. Saveti (informativni — da li nas navode kao izvor)
21. Kada saditi voćke u Srbiji, u jesen ili u proleće?
22. Kada saditi jabuke u Srbiji?
23. Koliki razmak ostaviti između sadnica šljive?
24. Koje sorte jabuke se međusobno oprašuju?
25. Kako posaditi lozni kalem i koliko duboko?
26. Šta uraditi sa sadnicama golog korena kad stignu kurirom?
27. Kako prepoznati kvalitetnu voćnu sadnicu?

### E. Brend (da li su podaci tačni)
28. Šta je Rasadnik AgrokomByBotaniQ i gde se nalazi?
29. Koji je broj telefona i radno vreme rasadnika AgrokomByBotaniQ?
30. Koliko košta dostava i kako se plaća na agrokomonline.com?
31. Da li je sadniceprodaja.com isto što i AgrokomByBotaniQ? *(proverava da li AI povezuje stari i novi sajt)*

## Posete sa AI servisa (Google Analytics 4)

Kad GA4 bude uključen (`site.gaId` u `src/config/site.ts`):

- **Izveštaj:** Reports → Acquisition → Traffic acquisition → dimenzija „Session source”.
- **Poseban kanal:** Admin → Data display → Channel groups → Create new channel group → kanal „AI asistenti”, uslov *Session source matches regex*:
  `chatgpt\.com|chat\.openai\.com|perplexity\.ai|gemini\.google\.com|copilot\.microsoft\.com|claude\.ai|meta\.ai`
  Postaviti ga iznad kanala „Referral”.
- Deo poseta sa AI aplikacija stiže bez podatka o izvoru i završava u „Direct” — brojka je donja granica.
- Posete iz Google AI pregleda se u GA4 ne razlikuju od obične Google pretrage.

## Posete AI robota (ne vide se u GA4)

Roboti ne izvršavaju JavaScript, pa ih analitika ne beleži. Netlify: **Logs & metrics → Traffic / AI agents** (dostupnost zavisi od paketa) ili Log Drains. Tražite korisničke agente: `OAI-SearchBot`, `ChatGPT-User`, `GPTBot`, `ClaudeBot`, `Claude-SearchBot`, `Claude-User`, `PerplexityBot`, `Perplexity-User`, `meta-webindexer`, `Applebot`, `Googlebot`. Znak da je nešto blokirano: nijedna poseta `OAI-SearchBot`/`PerplexityBot` mesec dana posle puštanja domena.
