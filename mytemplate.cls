% mytemplate.cls

% Definisci il tipo di documento
\ProvidesClass{mytemplate}
\newcommand{\mytemplateincluded}{}


\LoadClass[ a4paper,twoside,9pt]{book}  % invece di book  openany

\setlength{\columnsep}{0.6cm}  % Imposta la distanza a 0.4cm

\usepackage[dvipsnames,svgnames]{xcolor}
\usepackage{tikz}

\usepackage{chessboard}  % Per diagrammi personalizzati
\usepackage{xskak}

\usepackage{parskip} 
\sloppy 

\usepackage{microtype}
\microtypesetup{expansion=false}  % Disabilita solo l'espansione
\usepackage{wrapfig} % Nel preambolo
\usepackage[utf8]{inputenc}
\usepackage[italian]{babel}
\usepackage{geometry}
\usepackage{setspace}
\usepackage{parskip}
\usepackage{hyperref}
\usepackage{tcolorbox}
\usepackage{enumitem}
\usepackage{courier}
\usepackage{longtable}
\usepackage[T1]{fontenc}
% \usepackage{chessfss} % Pacchetto più moderno per gli scacchi
%\usepackage{varwidth} % Per l'ambiente varwidth

% \usepackage{chessfss} % Alternativa moderna a xskak

\usepackage{varwidth}
\usepackage{multicol}
\usepackage{xcolor}


\usetikzlibrary{arrows.meta} % necessario per le punte moderne

\parindent=0pt
\setstretch{1.15} %  115% dell'interlinea normale, quindi leggermente più ariosa del default

\geometry{
    a4paper,
    %left=1.2cm,   % Margine sinistro
    %right=1.2cm,  % Margine destro
    top=1.5cm,      % Margine superiore
    bottom=1.5cm,   % Margine inferiore
    % Se vuoi gestire specificamente le pagine speculari:
    inner=2cm,
    outer=1cm
}
% \geometry{margin=2.5cm}


% Comando personalizzato per i capitoli
\newcommand{\mychapter}[1]{%
  \ifdefined\mainIncluded
    \chapter{#1}      % Nel documento principale: numerato
  \else
    \chapter*{#1}      % Nel capitolo singolo: non numerato
    \addcontentsline{toc}{chapter}{#1} % Opzionale: aggiungi comunque al sommario
  \fi
}

\newcommand{\mysection}[1]{%
  \ifdefined\mainIncluded
    \section{#1}
  \else
    \section*{#1}
    \addcontentsline{toc}{section}{#1}
  \fi
}

\newcommand{\mysubsection}[1]{%
  \ifdefined\mainIncluded
    \subsection{#1}
  \else
    \subsection*{#1}
    \addcontentsline{toc}{subsection}{#1}
  \fi
}


% stile TikZ per la freccia
\tikzset{
  myarrow/.style={
    draw=green!80!black,
    line width=2pt,
    -{Stealth}    % usa la sintassi di arrows.meta
  }
}
% black, white, red, green, blue, cyan, magenta, yellow


%\newcommand{\LastMove}[3][blue!70!black]{
  % #1 = colore (opzionale, default verde)
  % #2 = casa di partenza
  % #3 = casa di arrivo
%  addpgf={\draw[#1, line width=2pt, -{Stealth[length=4pt,width=4pt]}, opacity=0.3, shorten >=2pt, shorten <=2pt] (#2.center) -- (#3.center);}%
%}

\newcommand{\LastMove}[3][blue!70!black]{%
  \draw[#1,
    line width=2pt,
    -{Stealth[length=4pt,width=4pt]},
    opacity=0.3,
    shorten >=2pt,
    shorten <=2pt
  ] (#2.center) -- (#3.center);
}

\newcommand{\chessboardTiny}{%
  \chessboard[
    boardfontsize=10pt,
    tinyboard,
    showmover=false
  ]%
  \newline
}
\newcommand{\chessboardSmall}{%
  \chessboard[
    boardfontsize=10pt,
    smallboard,
    showmover=false
  ]%
  \newline
}

\newcommand{\HighlightSquares}[2][yellow!50]{%
  addpgf={%
    \foreach \sq in {#2} {
      \fill[#1, opacity=0.5] (\sq.south west) rectangle (\sq.north east);%
    }
  }%
}




\newcommand{\segnacasa}[3]{%
  \node at ({(#1-0.5)/8}, {(#2-0.5)/8}) {\small\sffamily\bfseries #3};
}

\newcommand{\boardconumeri}[2]{%
  \begin{tikzpicture}
    \node[anchor=south west, inner sep=0pt] (board) at (0,0) {
        \chessboard[tinyboard, showmover=false, #1]
    };
    \begin{scope}[x={(board.south east)}, y={(board.north west)}]
        #2
    \end{scope}
  \end{tikzpicture}
}



\endinput
