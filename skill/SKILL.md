---
name: nakupovani
description: >-
  Týdenní nákup na Rohlík.cz. Naplánuje teplá jídla na týden z repertoáru
  receptů (s ohledem na aktuální slevy a historii vaření), sestaví nákupní
  seznam pro domácnost, ověří zásoby trvanlivých surovin doptáním nebo z fotek
  a přidá položky do košíku na rohlik.cz přes Chrome. Spouštět manuálně
  jednou týdně.
---

# Týdenní nákup na Rohlík

Skill pro plánování a nákup týdenního jídla. Spouští se **manuálně jednou týdně**.

## Předpoklady

- Běží přes **Chrome integraci** Claude Code. Pokud není připojená, požádej uživatele,
  ať spustí `claude --chrome` (nebo v běžící session `/chrome`).
- Uživatel je na rohlik.cz **přihlášený ve svém Chromu**. Když narazím na přihlašovací
  stránku nebo CAPTCHA, **zastavím se a nechám přihlášení na uživateli**.
- Oprávnění Chrome extension by mělo být omezené jen na rohlik.cz.

## Vstupní data (přečti na začátku)

- `zasoby.md` — **konfigurace domácnosti (porční model!)** + co kupovat vždy
  + trvanlivé suroviny, na které se ptát
- `recepty.md` — repertoár receptů
- `historie.md` — **celé minulé nákupy** (jídla + položky s počty); nejnovější záznam
  = **výchozí stav** pro tento týden

## Porční model

Počet jídel na týden, porce a složení domácnosti **čti ze sekce Konfigurace
v `zasoby.md`** — neměj je zadrátované. Pokud recept uvádí jiný počet porcí,
přepočítej.

## Postup

### 1. Naplánuj jídla

**1a. Průzkum akcí na Rohlíku (udělej jako první).**
- Otevři na rohlik.cz sekci slev / akcí („cenové trháky", akční nabídka) a projdi,
  které **suroviny jsou teď ve slevě** (hlavně maso, ryby, zelenina, sýry, těstoviny…).
- Poznač si zlevněné suroviny, které se objevují v receptech.

**1b. Spáruj akce s repertoárem.**
- Projdi `recepty.md` a najdi recepty, jejichž **hlavní suroviny jsou ve slevě**.
- Přečti `historie.md` a **vyřaď recepty z posledních ~2 týdnů**.

**1c. Navrhni jídla.**
- Upřednostni recepty napárované na akce (1b), doplň mixem z **Naše recepty**,
  občas **Doporučené**.
- U každého návrhu **napiš důvod** (např. „kuřecí stehna jsou tento týden v akci").

**1d. Akceptace / rotace.**
- **Ukaž uživateli návrh jídel** a nabídni mu volbu:
  - **Akceptovat** → pokračuj krokem 2.
  - **Rotovat** → uživatel řekne, které jídlo (nebo „všechna") chce vyměnit. Za vyměněná
    navrhni jiná z repertoáru, která **ještě nebyla navržena v tomto běhu** a nejsou
    z posledních ~2 týdnů; zase upřednostni akce.
  - Smyčku **opakuj, dokud uživatel výběr neakceptuje.** ✅

### 2. Sestav nákupní seznam
- **Vyjdi z posledního nákupu v `historie.md` jako výchozího stavu** (stálé položky a osvědčené
  počty) a jen ho uprav: vyměň ingredience podle nově vybraných jídel, doplň slevy a zohledni pantry-check.
- Sečti ingredience všech vybraných receptů (přepočtené na porční model z konfigurace).
- **Přílohy**: pokud má recept poznámku „Příloha: …", přidej k němu vhodnou přílohu
  (knedlík / rýže / brambory / těstoviny); když je na výběr víc, nech rozhodnout uživatele.
- Přidej **týdenní základ**, **položky pro děti** a **drogerii** ze `zasoby.md`
  (sekce „kupovat vždy").
- **Pečivo**: řiď se konfigurací v `zasoby.md` (mrazák → nákup na zásobu).
- **Množství u týdenního základu NEpodceňuj** — počítej na **celý týden** pro celou
  domácnost (orientační počty jsou u položek v `zasoby.md`). Trvanlivé věci
  (sýr, šunka, voda) klidně ber s rezervou — vydrží.

### 3. Pantry-check (fotky + doptání)
- Na začátku kroku nabídni uživateli, ať (volitelně) pošle **fotky zásob** — jednu nebo
  víc: **lednice**, **mrazák**, **spíž**. Stačí přetáhnout do Claude Code nebo dát cestu
  k souboru.
- **Fotky z iPhonu (HEIC)** nejdřív převeď na JPG, jinak je nepřečteš:
  `sips -s format jpeg vstup.HEIC --out /tmp/out.jpg`.
- **Co je na fotce jasně vidět (vejce, máslo, …), defaultně NEKUPUJ**; když uživatel řekne
  „máme to", věř mu a vyřaď ze seznamu.
- **Z fotek přečti, co je v zásobě**, a podle toho uprav nákup:
  - **lednice** → čerstvé (plátkový sýr, jogurty, máslo, zelenina, …)
  - **mrazák** → kolik je ještě **pečiva** → podle toho dokup míň
  - **spíž** → suché trvanlivé (brambory, olej, mouka, rýže, těstoviny, džem, …)
  - Co je viditelně v dostatečném množství → **vyřaď ze seznamu**.
- **Doptej se** jen na to, co na fotkách **nevidíš** nebo u čeho **neodhadneš množství**
  (např. „Kolik zbývá oleje?"). U trvanlivých ze `zasoby.md`, které fotka nepokryla,
  postupuj jako dřív — zeptej se.
- Když uživatel **žádnou fotku nepošle**, udělej celý pantry-check **otázkami**.
- Zohledni `historie.md` — co se kupovalo minulý týden spíš ještě bude doma.
- Ukaž **finální seznam** ke schválení. ✅

### 4. Nákup na Rohlíku (Chrome)
- Pro každou položku vyhledej na rohlik.cz a **přidej do košíku**.
- **Preferuj zlevněnou variantu**, když existuje a dává smysl.
- U nejednoznačných položek (značka, velikost balení) se rozhodni rozumně,
  nejasné nahlas.
- **Neobjednávej.** Košík nech na finální kontrolu uživateli. ✅

**Praktické (osvědčeno z reálného běhu — drž se toho):**
- **Přidávej po jedné položce a ověř počítadlo košíku, než hledáš další.** Kombinace
  „klik na + a hned hledat další" se nestihne zaregistrovat a položka se nepřidá.
- **Vyhledávej psaním do vyhledávacího pole + Enter**, ne přes přímou URL
  (`/hledat?q=…` navigací nevrací výsledky).
- Klikej **přesně na zelené „+"**. Když se omylem otevře detail produktu, přidej tlačítkem **„Do košíku"**.
- **Okno „Sortiment a čas doručení…" (adresa) vyskakuje opakovaně** — vždy ho **zavři (×) a pokračuj**;
  adresu nezadávej (nech na uživateli).
- **Počty nastav až nakonec v košíku**; konkrétní položku rychle najdeš nástrojem **`find`** a pak
  klikej „+" (nemusíš zdlouhavě rolovat). Víc kliknutí „+" jde dávkovat najednou.
- **Čerstvě pečené / množstevně omezené položky** (např. rohlíky „Objednávejte s dodáním od po 2:30")
  mají limit na doručovací slot — když jich bereš víc na mrazák, **upozorni uživatele**, ať zvolí pozdější slot.
- Při dlouhém běhu může **spadnout spojení** („Browser extension is not connected") — popros uživatele
  o **`/chrome` → „Reconnect"**; košík zůstává uložený na Rohlíku, nic se neztratí.

### 5. Zapiš historii
- Po naplnění košíku přidej do `historie.md` nový týden (nahoru): datum, přibližná cena,
  **vybraná jídla a CELÝ nákup** (všechny položky + počty) a co bylo vyřazeno (měli doma).
- Tenhle záznam je **výchozí stav pro příští týden** — napiš ho tak, aby z něj šlo rovnou vyjít.

## Zásady
- Když si nejsem jistý množstvím nebo variantou, **zeptám se**, nehádám.
- **Neobjednávám automaticky** — finální krok (odeslání objednávky) dělá uživatel.
