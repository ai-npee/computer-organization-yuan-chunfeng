% Book-specific proof class, calibrated from individually reviewed original pages.
% The trim is printed in the original; decision gates still apply for release.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{yrorganization}[2026/12/18 Yuan organization second edition]
\LoadClass[UTF8,fontset=none,twoside,openany]{ctexbook}
\RequirePackage{fontspec,amsmath,amssymb,xcolor,geometry,graphicx,tikz,enumitem,booktabs,array,caption,refcount}
\usetikzlibrary{calc}
\RequirePackage{yrchoices}
\RequirePackage[unicode,bookmarksnumbered,hidelinks]{hyperref}
\setCJKmainfont[Path=../fonts/,BoldFont=NotoSerifCJKsc-Bold.otf]{NotoSerifCJKsc-Regular.otf}
\setCJKsansfont[Path=../fonts/,BoldFont=NotoSansCJKsc-Bold.otf]{NotoSansCJKsc-Regular.otf}
\setCJKfamilyfont{yrkai}{FandolKai-Regular.otf}
\setmainfont[Path=../fonts/,BoldFont=LiberationSerif-Bold.ttf,ItalicFont=LiberationSerif-Italic.ttf,BoldItalicFont=LiberationSerif-BoldItalic.ttf]{LiberationSerif-Regular.ttf}
\geometry{paperwidth=185mm,paperheight=260mm,inner=10.5mm,outer=17.3mm,top=22.3mm,bottom=14mm,noheadfoot}
\pagestyle{empty}
\makeatletter
\renewcommand{\normalsize}{\@setfontsize\normalsize{11.2pt}{16.35pt}%
 \abovedisplayskip=5pt plus 2pt minus 1pt\belowdisplayskip=\abovedisplayskip
 \abovedisplayshortskip=3pt\belowdisplayshortskip=3pt}
\makeatother
\linespread{1}\normalfont\normalsize
\setlength\parindent{2em}\setlength\parskip{0pt}
\newif\ifyrfolio
\newif\ifyrchapterdisplay
\newcommand\yrrunningchapter{}
\newcommand\yrsetrunningchapter[1]{\gdef\yrrunningchapter{#1}}
\renewcommand\chaptermark[1]{\yrsetrunningchapter{#1}}
\newfontfamily\yrcircledfont[Path=../fonts/]{DejaVuSans.ttf}
\newcommand\yrcircled[1]{%
 \begingroup\yrcircledfont\ifcase\numexpr#1\relax\or①\or②\or③\or④\or⑤\or⑥\or⑦\or⑧\or⑨\or⑩\else\textcircled{#1}\fi\endgroup}
\renewcommand\thefootnote{\yrcircled{\arabic{footnote}}}
\ctexset{section={format=\centering\sffamily\bfseries\fontsize{16pt}{19pt}\selectfont,number=\thesection,name={},aftername=\hspace{1em},beforeskip=3.25ex,afterskip=1.75ex,afterindent=true},chapter={pagestyle=empty,number=\arabic{chapter},name={第\space,\space 章}}}
\makeatletter
\renewcommand\@makechapterhead[1]{%
 \global\yrchapterdisplaytrue
 \vspace*{12mm}\noindent
 \begin{tikzpicture}[x=1mm,y=1mm]
 \path[use as bounding box] (0,-20) rectangle (\textwidth,8);
 \draw[line width=.28pt,black!65] (0,0) -- (16,0) (36,0) -- (\textwidth,0);
 \node[anchor=south west,inner sep=0pt,font=\sffamily\fontsize{24pt}{28pt}\selectfont] at (3,2){第};
 \node[anchor=center,inner sep=0pt,font=\bfseries\fontsize{50pt}{52pt}\selectfont] at (25,-.2){\thechapter};
 \node[anchor=south west,inner sep=0pt,font=\sffamily\fontsize{24pt}{28pt}\selectfont] at (36,2){章};
 \node[anchor=north east,inner sep=0pt,font=\sffamily\bfseries\fontsize{19.5pt}{23pt}\selectfont] at (\textwidth,-2.25){#1};
 \end{tikzpicture}\par\nobreak\vspace{13mm}}
\newcommand*\yr@circlestyle[1]{\yrcircled{#1}}
\newcommand*\yrcirclestyle[1]{\expandafter\yr@circlestyle\csname c@#1\endcsname}
\AddEnumerateCounter{\yrcirclestyle}{\yr@circlestyle}{⑩}
\NewDocumentCommand\bookstep{m}{\item\begingroup\edef\@currentlabel{\number\value{bookstepsi}}\label{#1}\endgroup}
\makeatother
\newlist{booksteps}{enumerate}{1}
\setlist[booksteps]{label=\yrcirclestyle*,leftmargin=0pt,wide=2em,itemindent=2em,noitemsep,topsep=0pt,parsep=0pt}
\newcommand\bookitemref[1]{\hyperref[#1]{\yrcircled{\getrefnumber{#1}}}}
\newlist{yrrequirements}{enumerate}{1}
\setlist[yrrequirements]{label=（\arabic*）,wide=2em,leftmargin=0pt,topsep=0pt,itemsep=0pt,parsep=0pt,labelsep=0pt}
\NewDocumentEnvironment{bookobjective}{}{\par\indent\textbf{主要教学目标：}\ignorespaces}{\par}
\NewDocumentEnvironment{bookrequirements}{}{\par\indent\textbf{基本学习要求：}\par\begin{yrrequirements}}{\end{yrrequirements}}
\newcounter{yrsummary}[section]
\NewDocumentEnvironment{booksummaryitem}{m}{\par\indent\refstepcounter{yrsummary}\textbf{\theyrsummary.\enspace #1}\par\indent\ignorespaces}{\par}
\newcounter{yrinlineitem}
\NewDocumentEnvironment{bookinlineitems}{}{%
 \setcounter{yrinlineitem}{0}%
 \renewcommand\item{\stepcounter{yrinlineitem}\unskip\nobreak\yrcircled{\arabic{yrinlineitem}}\ignorespaces}\ignorespaces}{\unskip}
\NewDocumentEnvironment{bookfrontmatter}{}{\clearpage\yrfoliofalse\pagestyle{empty}}{\clearpage\yrfoliotrue}

\newsavebox\yrboardcontents
\NewDocumentEnvironment{bookboard}{m}{%
 \def\yrboardtitle{#1}\clearpage\thispagestyle{empty}\vspace*{23.5mm}%
 \begin{lrbox}{\yrboardcontents}\begin{minipage}{126mm}
 \CJKfamily{yrkai}\fontsize{13pt}{22pt}\selectfont\raggedright
 \begin{tabbing}\hspace{25mm}\=\kill
 }{%
 \end{tabbing}\end{minipage}\end{lrbox}\noindent\hspace*{5.8mm}
 \begin{tikzpicture}[x=1mm,y=1mm]
 \fill[black!18] (3,-3) rectangle (146,-111);
 \filldraw[fill=white,draw=black!64,line width=.36pt] (0,0) rectangle (142.5,-108);
 \fill[black!71,rounded corners=2mm] (0,-10.0) rectangle (110.0,-21.0);
 \fill[black!71] (0,-10.0) rectangle (20,-21.0);
 \node[anchor=west,inner sep=0pt,text=white,font=\sffamily\fontsize{13.5pt}{16pt}\selectfont] at (3,-15.4){\yrboardtitle};
 \node[anchor=north west,inner sep=0pt] at (8,-29){\usebox\yrboardcontents};
 \end{tikzpicture}\par\clearpage}
\newcommand\bookboardrow[2]{\makebox[22.5mm][l]{#1}：\> #2\\}
\NewDocumentEnvironment{bookroster}{}{\begin{tabular}{@{}*{5}{p{16.5mm}}@{}}}{\end{tabular}}

\yrfoliotrue
\newcommand\yrbooktitle{计算机组成与系统结构习题解答和教学指导（第 2 版）}
\AddToHook{shipout/foreground}{%
 \ifyrfolio
 \ifyrchapterdisplay
 \global\yrchapterdisplayfalse
 \else
 \begin{tikzpicture}[remember picture,overlay,x=1mm,y=1mm]
 \ifodd\value{page}
 \draw[line width=.22pt,black!55] ([xshift=-10.4mm,yshift=-19.0mm]current page.north east)
    -- ++(0,-26mm) ( [xshift=-10.4mm,yshift=-19.0mm]current page.north east) -- ++(-30,0);
 \node[anchor=south east,inner sep=0pt,text=black!85,font=\fontsize{10.85pt}{12pt}\selectfont\mdseries\CJKfamily{yrkai}]
    at ([xshift=-11.8mm,yshift=-18.4mm]current page.north east){\yrrunningchapter};
 \node[inner sep=0pt,align=center,text=black!85,font=\fontsize{10.2pt}{15.5pt}\selectfont]
    at ([xshift=-5.7mm,yshift=-29.6mm]current page.north east){第\\\thechapter\\章};
 \fill[black!56] ([xshift=-10.4mm,yshift=-39.7mm]current page.north east) rectangle ++(8.7,-5.2);
 \node[inner sep=0pt,text=white,font=\fontsize{10.25pt}{11pt}\selectfont]
    at ([xshift=-6.1mm,yshift=-42.3mm]current page.north east){\thepage};
 \else
  \draw[line width=.22pt,black!55] ([xshift=11.2mm,yshift=-17.0mm]current page.north west)
    -- ++(0,-25.5mm) ( [xshift=11.2mm,yshift=-17.0mm]current page.north west) -- ++(97,0);
  \node[anchor=south west,inner sep=0pt,text=black!85,font=\fontsize{10.85pt}{12pt}\selectfont\mdseries\CJKfamily{yrkai}]
    at ([xshift=12.5mm,yshift=-16.5mm]current page.north west){\yrbooktitle};
  \fill[black!56] ([xshift=2.6mm,yshift=-37.7mm]current page.north west) rectangle ++(8.6,-5.2);
  \node[inner sep=0pt,text=white,font=\fontsize{10.25pt}{11pt}\selectfont]
    at ([xshift=6.9mm,yshift=-40.3mm]current page.north west){\thepage};
 \fi\end{tikzpicture}\fi\fi}
\newlist{bookmeasureanalysis}{enumerate}{1}
\setlist[bookmeasureanalysis]{label=措施（\arabic*）：,ref=\arabic*,wide=2em,leftmargin=0pt,topsep=0pt,itemsep=0pt,parsep=0pt,labelsep=0pt}
\newcounter{yrfaq}[section]
\NewDocumentEnvironment{bookfaq}{m}{\par\indent\refstepcounter{yrfaq}\textbf{\theyrfaq.\enspace #1}\par\nobreak}{\par}
\NewDocumentEnvironment{bookshortanswer}{O{mark}}{\par\indent\def\yransmode{#1}\def\yranssilent{silent}\ifx\yransmode\yranssilent\else 答：\fi\ignorespaces}{\par}
\NewDocumentEnvironment{bookselectsection}{m}{\begin{booksection}{#1}\setcounter{bookexno}{0}}{\end{booksection}}
\NewDocumentEnvironment{bookanswerkey}{}{\par\indent\textbf{【参考答案】}\par\setlength\tabcolsep{3.4pt}\tabular{@{}*{10}{p{.078\linewidth}}@{}}}{\endtabular\par}
\newcommand\bookanswercell[2]{\ref{#1}.\, #2}
\NewDocumentEnvironment{bookcontinuation}{O{indent}}{\par\def\yrcontmode{#1}\def\yrcontflush{flush}\ifx\yrcontmode\yrcontflush\noindent\else\indent\fi\ignorespaces}{\par}
\raggedbottom

\newcommand\yrfrontbanner[2]{%
 \vspace*{6.5mm}\noindent
 \begin{tikzpicture}[x=1mm,y=1mm]
 \path[use as bounding box] (0,-14) rectangle (\textwidth,18);
 \node[anchor=south east,inner sep=0pt,font=\sffamily\bfseries\fontsize{35pt}{42pt}\selectfont] at (\textwidth,2){#1};
 \draw[black!68,line width=.35pt] (0,0)--(\textwidth,0);
 \filldraw[fill=black!39,draw=black!67,line width=.35pt] (0,0) rectangle (40,-8.6);
 \node[text=white,font=\sffamily\bfseries\fontsize{15pt}{17pt}\selectfont] at (20,-4.55){#2};
 \end{tikzpicture}\par\vspace{21mm}}
\NewDocumentEnvironment{bookpreface}{}{\yrfrontbanner{前\qquad 言}{FOREWORD}}{\par}
\NewDocumentEnvironment{bookprefacepoints}{}{\begin{yrrequirements}}{\end{yrrequirements}}
\NewDocumentEnvironment{bookprefacesign}{}{\begin{flushright}\vspace{3mm}}{\end{flushright}}
\NewDocumentEnvironment{bookprose}{}{\par}{\par}
\NewDocumentEnvironment{bookabstract}{}{\par\begin{center}\bfseries 内容简介\end{center}}{\par}
\NewDocumentEnvironment{bookterm}{m m}{\par\indent{\bfseries #1\if\relax\detokenize{#2}\relax\else\hspace{.12em}(#2)\fi}\par\nobreak\indent\ignorespaces}{\par}
\NewDocumentEnvironment{bookchapter}{m}{\chapter{#1}}{}
\NewDocumentEnvironment{booksection}{m}{\section{#1}}{}
\newcounter{bookexno}[chapter]
\renewcommand{\thebookexno}{\arabic{bookexno}}
\providecommand*{\theHbookexno}{\theHchapter.\arabic{bookexno}}
\NewDocumentEnvironment{bookexercise}{o}{\par\indent\refstepcounter{bookexno}\IfValueT{#1}{\label{#1}}\thebookexno.\enspace\ignorespaces}{\par}
\newcounter{bookexampleno}[chapter]
\NewDocumentEnvironment{bookexample}{o}{\par\indent\refstepcounter{bookexampleno}\IfValueT{#1}{\label{#1}}}{\par}
\NewDocumentEnvironment{booksolution}{}{\par\indent}{\par}
\NewDocumentEnvironment{bookanalysis}{}{\par\indent}{\par}
\newcolumntype{C}[1]{>{\centering\arraybackslash}p{\dimexpr#1\linewidth-2\tabcolsep\relax}}
\NewDocumentEnvironment{bookgrid}{m}{\renewcommand\arraystretch{1.19}\tabular{#1}}{\endtabular}
\newcommand\bookgridhead{\specialrule{.68pt}{0pt}{0pt}}
\newcommand\bookgridfoot{\specialrule{.68pt}{0pt}{0pt}}
\NewCommandCopy\yroptionsbase\bookchoices
\RenewDocumentCommand\bookchoices{O{}mmmm}{\par\begingroup\advance\leftskip by 4.0em\advance\linewidth by -4.0em\yroptionsbase[#1]{#2}{#3}{#4}{#5}\endgroup}
\newcommand\bookblank{（\hspace{1.35em}）}
\renewcommand\thetable{\thechapter.\arabic{table}}
\renewcommand\thefigure{\thechapter.\arabic{figure}}
\NewDocumentEnvironment{booktable}{m m}{\par\smallskip\refstepcounter{table}\label{#2}%
 \begingroup\centering{\bfseries\fontsize{9.8pt}{12pt}\selectfont 表\hspace{.25em}\thetable\quad #1\par}%
 \smallskip\fontsize{10.5pt}{14pt}\selectfont\ignorespaces}{\par\endgroup\smallskip}
\NewDocumentEnvironment{bookfigure}{m m}{\par\begingroup\centering\def\yrcaption{#1}\refstepcounter{figure}\label{#2}}{\par{\bfseries 图\hspace{.25em}\thefigure\quad\yrcaption\par}\endgroup}
\newcommand\booktabref[1]{\hyperref[#1]{表\hspace{.18em}\ref*{#1}}}
\newcommand\bookfigref[1]{\hyperref[#1]{图\hspace{.18em}\ref*{#1}}}
\newcommand\bookinput[1]{\input{#1}}
\makeatletter
\newcommand\bookmaketoc{%
 \bookbookmarkmodule{目录}{org_contents}%
 \global\yrchapterdisplaytrue
 \yrfrontbanner{目\qquad 录}{CONTENTS}%
 \begingroup\setlength\parskip{0pt}\@starttoc{toc}\endgroup\par}
\makeatother
\newcommand\bookbookmarkmodule[2]{\clearpage\pdfbookmark[0]{#1}{#2}}
\endinput
