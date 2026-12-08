%% resume.cls -- single-column resume class (XeLaTeX / LuaLaTeX).
%% Visual style follows the author's original AltaCV-based resume (LianTze Lim, LPPL 1.3),
%% minus the photo, brain icons, and extra accent colors. Distributed under the LPPL.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{resume}[2026/11/16 Resume class, original AltaCV look]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{extarticle}}
\ProcessOptions\relax
\LoadClass[11pt,letterpaper]{extarticle}

%% ---- Page ----------------------------------------------------------
\RequirePackage[letterpaper,left=0.75in,right=0.75in,top=0.5in,bottom=0.5in]{geometry}
\pagestyle{empty}
\setlength{\parindent}{0pt}

%% ---- Fonts (bundled in fonts/) -------------------------------------
\RequirePackage{iftex}
\ifPDFTeX\ClassError{resume}{This class needs XeLaTeX or LuaLaTeX, not pdfLaTeX}{Set the compiler to XeLaTeX (Overleaf: Menu > Compiler; VS Code: use the xelatex recipe; or run `make`).}\fi
\RequirePackage{fontspec}
\setmainfont{Roboto}[
  Path=fonts/, Extension=.ttf, UprightFont=*-Regular, BoldFont=*-Bold,
  ItalicFont=*-Italic, BoldItalicFont=*-BoldItalic, Ligatures=TeX]
\newfontface\FA{FontAwesome.otf}[Path=fonts/]
\newcommand{\faicon}[1]{{\FA\symbol{"#1}}}

%% ---- Colors: monochrome, as in the original ------------------------
\RequirePackage{xcolor}
\definecolor{linkblue}{HTML}{003278}
\colorlet{heading}{black}
\colorlet{accent}{black}
\definecolor{emphasis}{HTML}{2E2E2E}
\definecolor{body}{HTML}{444444}
\AtBeginDocument{\color{body}\raggedright}

\RequirePackage[colorlinks=true,urlcolor=linkblue,linkcolor=linkblue]{hyperref}
\RequirePackage{etoolbox,enumitem,tikz}

%% ---- Header --------------------------------------------------------
\newcommand{\name}[1]{\def\cv@name{#1}}
\newcommand{\tagline}[1]{\def\cv@tagline{#1}}
\newcommand{\contact}[1]{\def\cv@contact{#1}}
\newcommand{\printinfo}[2]{\mbox{\textcolor{accent}{\normalfont #1}\hspace{0.5em}#2\hspace{2em}}}
\newcommand{\ci}[2]{\printinfo{\faicon{#1}}{#2}}   % contact item: icon hex + text
\newcommand{\makecvheader}{%
  {\raggedright\color{emphasis}
   {\Huge\bfseries\cv@name\par}\medskip
   {\large\bfseries\cv@tagline\par}\medskip
   {\footnotesize\bfseries\cv@contact\par}}\medskip}

%% ---- Sections and rules --------------------------------------------
\newcommand{\cvsection}[1]{%
  \vspace{9pt}\par\nobreak
  {\color{heading}\Large\bfseries\MakeUppercase{#1}\par}\nobreak\vspace{-1ex}
  {\color{heading}\rule{\linewidth}{1pt}}\par\nobreak\medskip}
\newcommand{\divider}{\par\vspace{2pt}\noindent{\color{body!30}%
  \leaders\hbox to 5pt{\vrule height 0.6pt width 3pt\hss}\hfill\kern0pt}\par\vspace{5pt}}

%% ---- Tags (outlined pills) -----------------------------------------
\newcommand{\cvtag}[1]{%
  \tikz[baseline]\node[anchor=base,draw=body!30,rounded corners,inner xsep=1ex,
    inner ysep=0.75ex,text height=1.5ex,text depth=.25ex]{#1};\hspace{1pt}}

%% ---- Roles and projects --------------------------------------------
%% \cvtitle{title}{dates}; \cvorg{organization}{location}; \cvrole = both (single title)
%% Stack several \cvtitle lines before one \cvorg to show a promotion.
%% Use the same metadata size for employment and education dates.
\newcommand{\cvdate}[1]{{\small\color{emphasis}#1}}
\newcommand{\cvtitle}[2]{\par\smallskip\nobreak
  {\textbf{\color{emphasis}#1}\hfill\cvdate{#2}\par}\nobreak}
\newcommand{\cvorg}[2]{\smallskip
  {\small\faicon{F041}\hspace{0.5em}#1\ifstrempty{#2}{}{, #2}\par}\nobreak\smallskip}
\newcommand{\cvrole}[4]{\cvtitle{#1}{#4}\cvorg{#2}{#3}}
%% \cvkeyskills{text}
\newcommand{\cvkeyskills}[1]{{\small\textbf{\color{emphasis}Key skills:} #1\par}\smallskip}

\newlist{cvprojects}{itemize}{1}
\setlist[cvprojects]{label={\small\faicon{F061}},leftmargin=1.5em,labelsep=0.5em,
  itemsep=0.35\baselineskip,topsep=2pt,parsep=0pt,beginpenalty=10000}
\newlist{cvbullets}{itemize}{1}
\setlist[cvbullets]{label={\small\textbullet},leftmargin=*,labelsep=0.5em,
  itemsep=0.25\baselineskip,topsep=2pt,parsep=0pt,font=\small,beginpenalty=10000}
\newcommand{\cvproject}[1]{\item {\color{emphasis}\textbf{#1}}\par\nobreak\vspace{2pt}}

%% ---- Education and skills ------------------------------------------
\newcommand{\cvedu}[3]{%
  \par\smallskip{\textbf{\color{accent}#1}, \color{emphasis}#2\hfill\hspace{0.5em}\cvdate{#3}\par}\smallskip}
\newcommand{\cvskill}[2]{\par\smallskip\hangindent=1em{\small\textbf{\color{emphasis}#1:} #2\par}}
