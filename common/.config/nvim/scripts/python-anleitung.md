# Python programmieren mit dieser Neovim-Config

Die Config basiert auf **LazyVim** mit aktiviertem Python-Extra. Installiert sind `pyright` (Sprachserver), `ruff` (Linter), `black` (Formatierer) und `debugpy` (Debugger), außerdem neotest mit pytest-Adapter.

> `<leader>` ist die **Leertaste**. Wenn du sie drückst und kurz wartest, zeigt dir which-key alle möglichen Tastenkombinationen an.

---

## 1. Projekt anlegen

```bash
mkdir ~/projekte/meinprojekt && cd ~/projekte/meinprojekt
python3 -m venv .venv          # virtuelle Umgebung anlegen
source .venv/bin/activate
pip install requests pytest    # Pakete nach Bedarf
nvim .
```

**Wichtig:** Lege für jedes Projekt eine eigene `.venv` an. Nur dann erkennt pyright die installierten Pakete, und du bekommst keine falschen `Import could not be resolved`-Fehler.

## 2. venv in Neovim auswählen

| Taste | Aktion |
|---|---|
| `<leader>cv` | virtuelle Umgebung auswählen (venv-selector, braucht `fd`) |

Wähle hier `.venv/bin/python` aus. Die Auswahl wird gespeichert und beim nächsten Öffnen automatisch geladen. Wenn du Neovim aus einem Terminal mit aktivierter venv startest, wird diese meistens schon automatisch erkannt.

## 3. Dateien finden und navigieren

| Taste | Aktion |
|---|---|
| `<leader><leader>` oder `<leader>ff` | Datei suchen |
| `<leader>/` | Text im ganzen Projekt suchen (grep) |
| `<leader>e` | Dateibaum ein- und ausblenden |
| `<S-h>` / `<S-l>` | vorheriger / nächster Buffer (Tab) |
| `<leader>bd` | Buffer schließen |
| `<C-h/j/k/l>` | zwischen Fenstern wechseln |

## 4. Code-Intelligenz (LSP: pyright + ruff)

| Taste | Aktion |
|---|---|
| `gd` | zur Definition springen |
| `gr` | alle Verwendungen anzeigen |
| `K` | Dokumentation und Typ unter dem Cursor |
| `gK` | Signatur-Hilfe (Funktionsparameter) |
| `<leader>ca` | Code-Aktionen (z. B. Import hinzufügen, Fehler beheben) |
| `<leader>co` | Imports sortieren und aufräumen (ruff) |
| `<leader>cr` | Symbol umbenennen (im ganzen Projekt) |
| `<leader>ss` | Symbole der Datei (Funktionen, Klassen) |
| `<C-o>` | zurück an die vorherige Position springen |

**Autovervollständigung** (blink.cmp) öffnet sich beim Tippen von selbst:
- `<C-n>` / `<C-p>`: nächster / vorheriger Vorschlag
- `<CR>` (Enter): Vorschlag übernehmen
- `<C-Space>`: Vorschläge manuell öffnen

## 5. Fehler und Warnungen

| Taste | Aktion |
|---|---|
| `]d` / `[d` | nächste / vorherige Diagnose |
| `]e` / `[e` | nächster / vorheriger Fehler |
| `<leader>cd` | Diagnose der aktuellen Zeile als Popup |
| `<leader>xx` | alle Probleme als Liste (Trouble) |

## 6. Formatieren

Beim **Speichern** (`:w`) formatiert **black** die Datei automatisch.

| Taste | Aktion |
|---|---|
| `<leader>cf` | jetzt formatieren |
| `<leader>uf` | Auto-Format ein/aus (global) |
| `<leader>uF` | Auto-Format ein/aus (nur dieser Buffer) |

## 7. Code ausführen

| Taste / Befehl | Aktion |
|---|---|
| `<C-/>` | Terminal unten öffnen/schließen, dann z. B. `python main.py` |
| `:!.venv/bin/python %` | aktuelle Datei mit dem venv-Python ausführen (`%` = aktuelle Datei) |
| `:!python3 %` | aktuelle Datei mit dem System-Python ausführen |

Im Terminal kommst du mit `<Esc><Esc>` in den Normal-Modus, um zu scrollen oder zu kopieren.

## 8. Debuggen (nvim-dap + debugpy)

| Taste | Aktion |
|---|---|
| `<leader>db` | Breakpoint setzen/entfernen |
| `<leader>dB` | bedingter Breakpoint |
| `<leader>dc` | Debugger starten / weiterlaufen lassen |
| `<leader>di` | in die Funktion hineinspringen (step into) |
| `<leader>dO` | über die Zeile springen (step over) |
| `<leader>do` | aus der Funktion heraus (step out) |
| `<leader>du` | Debug-Oberfläche ein/aus |
| `<leader>de` | Ausdruck auswerten (auch im Visual-Modus) |
| `<leader>dt` | Debugger beenden |
| `<leader>dPt` | Testmethode debuggen |
| `<leader>dPc` | Testklasse debuggen |

Bei `<leader>dc` fragt dich der Debugger nach einer Konfiguration. Für ein normales Skript wählst du **„file“**. In der Config ist `justMyCode = false` gesetzt. Dadurch kannst du auch in den Code von Bibliotheken hineinsteppen.

## 9. Tests (neotest + pytest)

Testdateien heißen `test_*.py`, Testfunktionen `test_*`.

| Taste | Aktion |
|---|---|
| `<leader>tr` | Test unter dem Cursor |
| `<leader>tt` | alle Tests der Datei |
| `<leader>tT` | alle Tests im Projekt |
| `<leader>tl` | letzten Test wiederholen |
| `<leader>ts` | Testübersicht ein/aus |
| `<leader>to` | Ausgabe des Tests anzeigen |
| `<leader>td` | Test unter dem Cursor debuggen |

## 10. Schnelles Editieren

| Taste | Aktion |
|---|---|
| `gcc` | Zeile aus- oder einkommentieren (`gc` im Visual-Modus) |
| `s` | Sprung zu einer beliebigen Stelle (flash) |
| `vaf` / `vif` | ganze Funktion / Funktionsinhalt markieren |
| `vac` / `vic` | ganze Klasse / Klasseninhalt markieren |
| `]f` / `[f` | nächste / vorherige Funktion |
| `<A-j>` / `<A-k>` | Zeile nach unten / oben verschieben |
| `<leader>sr` | Suchen und Ersetzen im Projekt (grug-far) |

## 11. Wenn etwas nicht geht

| Befehl | Wofür |
|---|---|
| `:LspInfo` | Läuft pyright bzw. ruff für diese Datei? |
| `:Mason` | Tools installieren oder aktualisieren |
| `:Lazy` | Plugins verwalten oder updaten |
| `:checkhealth` | allgemeine Diagnose |
| `:ConformInfo` | Welcher Formatierer greift? |

**Typische Probleme:**
- **Imports werden rot markiert:** Es ist keine venv ausgewählt. Wähle sie mit `<leader>cv` und starte bei Bedarf mit `:LspRestart` neu.
- **Debugger startet nicht:** Prüfe in `:Mason`, ob `debugpy` installiert ist.
- **Tests werden nicht gefunden:** `pytest` muss in der ausgewählten venv installiert sein.
- **Neue Maschine:** `scripts/setup-python.sh` installiert alles. Mit `--basedpyright` läuft es ohne Node. Für `<leader>cv` zusätzlich `brew install fd`.

---

## Typischer Ablauf

1. `cd projekt && source .venv/bin/activate && nvim .`
2. Datei öffnen mit `<leader><leader>`
3. Code schreiben, mit `K` und `gd` nachschlagen, Fehler mit `<leader>ca` beheben
4. `:w` speichern, black formatiert dabei automatisch
5. Mit `<C-/>` das Terminal öffnen und `python main.py` ausführen
6. Tests mit `<leader>tt` laufen lassen
7. Bei Bugs: Breakpoint mit `<leader>db` setzen, dann `<leader>dc` und „file“ wählen
