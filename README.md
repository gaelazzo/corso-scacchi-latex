# Corso di scacchi

Un corso di scacchi in italiano scritto in LaTeX, con diagrammi generati tramite
`xskak`/`chessboard` e una classe di documento dedicata (`mytemplate.cls`).

Autore: Gaetano Lazzo

📕 **[Scarica il libro completo in PDF](_main.pdf)**

## Contenuto

Il libro è organizzato in capitoli; ogni capitolo è un file `.tex` indipendente,
incluso dal documento principale [`_main.tex`](_main.tex).

### Le basi

| File | Argomento |
| --- | --- |
| [punteggio_pezzi.tex](punteggio_pezzi.tex) | Posizione iniziale e valore dei pezzi |
| [annotazione_mosse.tex](annotazione_mosse.tex) | Notazione algebrica delle mosse |
| [apertura.tex](apertura.tex) | Principi di apertura |
| [mediogioco.tex](mediogioco.tex) | Mediogioco: tattica, strategia, valutazione della posizione |
| [schemimatto.tex](schemimatto.tex) | Schemi di matto (Arabian, Boden, Epaulette, soffocato, Legal, Vukovic, …) |

### Tattiche

| File | Argomento |
| --- | --- |
| [ultimatraversa.tex](ultimatraversa.tex) | Il matto sull'ultima traversa |
| [inchiodatura.tex](inchiodatura.tex) | L'inchiodatura e lo spiedo |
| [scoperta.tex](scoperta.tex) | L'attacco di scoperta |
| [attaccodoppio.tex](attaccodoppio.tex) | L'attacco doppio |
| [diversione.tex](diversione.tex) | La diversione |
| [sgombero.tex](sgombero.tex) | Lo sgombero |
| [sovraccarico.tex](sovraccarico.tex) | Il sovraccarico |
| [forchetta_cavallo.tex](forchetta_cavallo.tex) | La forchetta di cavallo |
| [attrazione.tex](attrazione.tex) | L'attrazione |
| [interferenza.tex](interferenza.tex) | L'interferenza |

### Finali

| File | Argomento |
| --- | --- |
| [finali_elementari.tex](finali_elementari.tex) | Finali elementari |
| [finali_pedoni.tex](finali_pedoni.tex) | Finali di pedoni: opposizione, Re e pedone contro Re |
| [finali_torre.tex](finali_torre.tex) | Finali di torre |
| [ZugZwang.tex](ZugZwang.tex) | Lo zugzwang |

### Strategia

| File | Argomento |
| --- | --- |
| [struttura_pedoni.tex](struttura_pedoni.tex) | La struttura dei pedoni, l'impedonatura |
| [blocco_gioco.tex](blocco_gioco.tex) | Il pedone passato: blocco e gioco contro il blocco |
| [gioco_contro_inchiodatura.tex](gioco_contro_inchiodatura.tex) | Inchiodatura strategica e gioco contro l'inchiodatura |

### Appendici

| File | Argomento |
| --- | --- |
| [metodoallenamento.tex](metodoallenamento.tex) | Come allenarsi |
| [soluzioni.tex](soluzioni.tex) | Soluzioni degli esercizi di tutti i capitoli di tattica |

Molti capitoli di tattica terminano con una sezione **Esercizi**, le cui
soluzioni sono raccolte in `soluzioni.tex`.

## Compilazione

Serve una distribuzione LaTeX (TeX Live o MiKTeX) con i pacchetti `xskak`,
`chessboard`, `tikz`, `tcolorbox`, `microtype`, `babel` (italiano) e `wrapfig`.

Per compilare il libro completo:

```sh
pdflatex _main.tex
pdflatex _main.tex   # seconda passata, per indice e riferimenti
```

Ogni capitolo si può anche compilare da solo, ottenendo un PDF autonomo:

```sh
pdflatex finali_torre.tex
```

Questo funziona perché ogni file è racchiuso tra le guardie

```latex
\ifdefined\mytemplateincluded\else
\documentclass{mytemplate}
\fi

\ifdefined\mainIncluded\else
\begin{document}
\fi
```

che caricano classe e ambiente `document` solo quando il file non è incluso da
`_main.tex`.

## Struttura del progetto

- [`_main.tex`](_main.tex) — documento principale, definisce l'ordine dei capitoli
- [`mytemplate.cls`](mytemplate.cls) — classe del documento: layout, pacchetti e
  comandi personalizzati
- [`_____template_capitolo____.tex`](_____template_capitolo____.tex) — scheletro
  da copiare per creare un nuovo capitolo
- [`corso_scacchi.tex`](corso_scacchi.tex) — versione monolitica precedente del
  testo, non inclusa da `_main.tex`, conservata come materiale di riferimento

### Comandi di `mytemplate.cls`

La classe estende `book` (A4, fronte-retro) e definisce fra l'altro:

- `\mychapter`, `\mysection`, `\mysubsection` — titoli numerati quando il file è
  incluso nel libro, non numerati ma comunque a indice quando il capitolo viene
  compilato da solo
- `\chessboardSmall`, `\chessboardTiny` — scacchiere in formato ridotto
- `\HighlightSquares[colore]{case}` — evidenzia una o più case
- `\LastMove[colore]{da}{a}` — disegna una freccia sulla scacchiera
- `\boardconumeri{opzioni}{annotazioni}` e `\segnacasa{col}{riga}{testo}` —
  scacchiere con annotazioni sovrapposte

## PDF

Il libro completo già compilato è disponibile qui: [**_main.pdf**](_main.pdf).

## Note

I file generati dalla compilazione (`.aux`, `.log`, `.out`, `.toc`,
`.synctex.gz`) non sono versionati, così come i PDF dei singoli capitoli:
l'unico PDF nel repository è `_main.pdf`. Vedi [.gitignore](.gitignore).
