# 🛒 Rohlík nákup — skill pro Claude Code

Skill pro [Claude Code](https://code.claude.com), který **zautomatizuje týdenní nákup
potravin na [rohlik.cz](https://www.rohlik.cz)**:

1. 🏷️ Projde aktuální **akce** („cenové trháky") na Rohlíku
2. 🍽️ **Navrhne jídla na týden** z vašeho repertoáru receptů — přednostně z akčních
   surovin a tak, aby se neopakovala jídla z minulých týdnů (návrh schvalujete /
   rotujete, dokud nesedí)
3. 📋 Sestaví **nákupní seznam**: ingredience receptů + týdenní základ (mléko, pečivo,
   jogurty, …) podle konfigurace vaší domácnosti
4. 📸 Udělá **pantry-check** — z fotek lednice/mrazáku/spíže (nebo doptáním) vyřadí,
   co už doma máte
5. 🛒 **Naplní košík na rohlik.cz** ve vašem přihlášeném Chromu (preferuje zlevněné
   varianty); **objednávku neodesílá** — finální kontrola a odeslání je na vás
6. 📝 Zapíše nákup do **historie** — příští týden z něj vyjde jako z výchozího stavu

Bezpečnostní model: **žádné heslo se nikam neukládá.** Skill pracuje ve vašem
prohlížeči, kde jste na Rohlíku normálně přihlášení. Na přihlašovací stránce nebo
CAPTCHA se Claude zastaví a nechá akci na vás.

## Požadavky

- **Claude Code ≥ 2.0.73** (CLI)
- **Google Chrome** (nebo Edge) + rozšíření
  [Claude in Chrome](https://chromewebstore.google.com/detail/claude/fcoeoabgfenejglbffodgkkbkcdhcgfn) (≥ 1.0.36)
- **Přímý Anthropic plán** (Pro / Max / Team / Enterprise) — Chrome integrace
  nefunguje přes Bedrock / Vertex / Foundry
- Účet na **rohlik.cz**, přihlášený v Chromu
- macOS / Linux (Windows: viz omezení Chrome integrace v dokumentaci Claude Code)

> 🔐 Doporučení: v nastavení rozšíření omezte Claudovi oprávnění **jen na rohlik.cz**.

## Instalace

```bash
git clone <URL-tohoto-repa>
cd rohlik-nakup-skill
./install.sh
```

Skript nakopíruje skill do `~/.claude/skills/nakupovani/`. Při opakovaném spuštění
aktualizuje jen workflow (`SKILL.md`) — **vaše recepty, zásoby a historie se nikdy
nepřepíšou**.

Ruční alternativa: zkopírujte obsah složky `skill/` do `~/.claude/skills/nakupovani/`.

## Přizpůsobení (důležité — udělejte před prvním spuštěním)

Skill je šablona; vlastní data si doplníte v `~/.claude/skills/nakupovani/`:

1. **`zasoby.md`** — sekce *Konfigurace domácnosti*: počet členů rodiny, počet jídel
   a porcí na týden, jestli máte mrazák. Dál upravte týdenní základ (značky jogurtů,
   nápoje, množství pečiva…) a seznam trvanlivých, na které se má skill ptát.
2. **`recepty.md`** — do sekce *Naše recepty* doplňte jídla, která běžně vaříte
   (název + suroviny s množstvím; formát okopírujte z ukázek). Pár obecných receptů
   je předvyplněných v sekci *Doporučené*.
3. **`historie.md`** — nechte prázdné, plní se samo po každém nákupu.

## Použití

```bash
claude --chrome        # nebo v běžící session: /chrome
```

a pak:

```
/nakupovani
```

Průběh: návrh jídel (akceptace/rotace) → nákupní seznam → pantry-check (fotky
lednice/mrazáku/spíže jen přetáhněte do terminálu) → plnění košíku → vy zadáte
adresu, slot a odešlete objednávku.

## Jak je to postavené

```
~/.claude/skills/nakupovani/
├── SKILL.md      ← workflow (instrukce pro Clauda) — aktualizuje se z repa
├── recepty.md    ← váš repertoár receptů          — vaše data
├── zasoby.md     ← konfigurace + stálý nákup       — vaše data
└── historie.md   ← log nákupů, výchozí stav        — plní se samo
```

Všechno jsou obyčejné markdown soubory — můžete je kdykoli upravit ručně
(přidat recept, změnit množství) a skill změny při dalším spuštění načte.

## Známá omezení

- Čerstvě pečené pečivo má na Rohlíku limity podle doručovacího slotu — skill na to
  upozorní, ale výběr slotu je na vás.
- Při velmi dlouhém běhu se může odpojit Chrome extension — v Claude Code spusťte
  `/chrome` → *Reconnect extension*; košík na Rohlíku zůstává uložený.
- Skill je psaný česky a cílí na rohlik.cz; pro Knuspr/Gurkerl/Kifli by chtěl
  drobné úpravy textů.

## Licence

MIT — používejte, upravujte, sdílejte. Skill není nijak spojený s Rohlik.cz.
