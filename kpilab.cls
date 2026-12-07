% Single file* TeX class for KPI report for laboratory and practice works
% 
% Repository: https://github.com/ltlaitoff/tex-for-kpi
% Author: Ivan Shchedrovsky<ltlaitoff@gmail.com>
% 
% * - it has some dependencies right now, in separate files...
% ** - we still need minimum of 3 files. TeX + cls + bib...
% 
% With repository DEPENDENCIES(separate files):
% `biblatex-dstu` for formatting references. Github: https://github.com/iansadovy/biblatex-dstu
%
% External dependencies:
% - LuaLaTeX
% - Biber, for sources
% - Pygments, for code listings
% 
% How to use? See/copy example.tex
% 
% # Guide 
% 
% To create a report just copy this directory and rename example.tex to 
% name you need. Example .pdf file can be deleted as well
% 
% All images should be stored in ./images folder
% 
% 
% Main variables:
% \worktype - Type of the work. Example: "Практична робота №1"
% \coursename - Name of the course. Example: "Програмне забезпечення комп'ютерних систем"
% \worktitle - NOT REQUIRED. Title of the work. Example: "Управління командою"
%			   If worktitle is empty, it will be not rendered
% \author - Your position, group and name. 
%			Example: "студент групи ІМ-61мн\\Іван ЩЕДРОВСЬКИЙ". \\ can be used for multiple lines
% \supervisor - Who will check your work? Example: "старший викладач\\...."
% \cityyear - "Київ 2026"
%
%
% List:
% \begin{itemize}
% 	\item one;
% 	\item two;
% 	\item three.
% \end{itemize}
%  
%  
% Figure:
% На~\autoref{fig:labelname} показано ... .
% \begin{figure}[H]
% 	\centering
% 	\includegraphics[scale=0.8]{filename}
% 	\caption{Image title}
% 	\label{fig:labelname}
% \end{figure}
% 
% 
% Table: !custom!
% It's important that header will end only with \\, without \hline
% And it's important that every other row will end with \hline
% 
% Дані показані в~\autoref{ta:labelname}.
% \begin{dstutable}{Table name}{ta:labelname}{|c|l|c|c|L|}
% 	Header & Header & Header \\
% 	Row & Row & Row \\ \hline
% 	Row & Row & Row \\ \hline
% 	Row & Row & Row \\ \hline
% 	Row & Row & Row \\ \hline
% 	Row & Row & Row \\ \hline
% \end{dstutable}
% 
% 
% Code listings:
% Розрахунок X показаний на~\autoref{lst:labelname}.
% 
% \begin{listing}[H]
% 	\caption{Listing name}
% 	\label{lst:labelname}
% 	\begin{minted}{languagename}
% X = X / 255
% 	\end{minted}
% \end{listing}
% 
%  
% Formulas, as examole:
% X обчислюється за формулою~\eqref{f:accuracy}.
% 
% \begin{equation}
% 	\label{f:accuracy}
% 	\text{Result} = \frac{A_{\text{first}}}{B_{\text{second}}}
% \end{equation}
% 
% \noindent де $A_{\text{first}}$ --- ...; \\
% \hphantom{де }$B_{\text{second}}$ --- ....
% 
% References:
% ~\cite{...}




% ! Implementation
\ProvidesClass{kpilab}[Report for laboratory and practice works for KPI]
\typeout{AUTHOR: Ivan Shchedrovsky<ltlaitoff@gmail.com>}
\NeedsTeXFormat{LaTeX2e}

\RequirePackage{iftex}
\RequireLuaTeX % You can change it if it will compile ._.

% Loadings
\LoadClass[14pt, a4paper]{extarticle}
\usepackage[english, ukrainian]{babel}

% Base packages
\RequirePackage{amsmath}				% For math
\RequirePackage{unicode-math}			% For math

\RequirePackage{graphicx}				% For images
\graphicspath{{images/}{images/}} 		% Images folder is `./images/`

\RequirePackage{caption}				% Images and tables descriptions
\DeclareCaptionLabelSeparator{emdash}{ --- }	% "Таблиця 1 — Назва" (ДСТУ 3008:2015)
\DeclareCaptionLabelFormat{dstuindent}{\hspace*{1.25cm}#1~#2}
\captionsetup[figure]{
	name=Рисунок,
	justification=centering,
	labelsep=emdash,
}
\captionsetup[table]{
	position = above,
	justification = raggedright,
	labelsep = emdash,
	name = Таблиця,
	singlelinecheck = false,
	labelformat = dstuindent,			% Абзацний відступ першого рядка (ДСТУ 7.6.8)
}
\captionsetup[listing]{
	name=Лістинг,
	justification=centering,
	labelsep=emdash,
}


% {{{ Block 1: Document Options & PassToClass
\RequirePackage[hidelinks]{hyperref}	% Reference to everything with additional text
\def\figureautorefname{рис.}					% "рис. 1" for images
\def\listingautorefname{ліст.}				% "ліст. 1" for images
\def\tableautorefname{табл.}		% "табл. 1" for images
\def\equationautorefname{формула}

\usepackage[
	style=dstu-8302,
	backend=biber,
	language=ukrainian,
	sorting=none,
	]{biblatex}
\bibliography{ref}
			
\usepackage{float} 						% Images should go after text [H]
% }}} End Block 1



% {{{{ Code Listing
\usepackage{minted}
\usemintedstyle{emacs}
\renewcommand{\theFancyVerbLine}{%
	\ttfamily\scriptsize\arabic{FancyVerbLine}%
}

\setminted{
	fontsize=\footnotesize,
	baselinestretch=1,
	linenos,
	numbersep=8pt,
	frame=leftline,
	framesep=6pt,
	xleftmargin=2em,
	breaklines,
	tabsize=2,
}

% }}}} LISTING



% {{{{ Tables (ДСТУ 3008:2015, п. 7.6)
% 
% Example:
%   \begin{dstutable}{Назва таблиці}{tb:label}{|l|c|L|C|}
%		Col1 & Col2 & Col3 & Col4 \\			% Table header, ends with \\
%		val1 & val2 & val3 & val4 \\ \hline		% Row ends with \\ \hline
%   \end{dstutable}
% The header is repeated automatically on every page, continuation parts get
% "Продовження таблиці N" without the title, and the table never leaves the margins.
% 
% Column types:
% - Default "l", "c", "r" or "p{2.5cm}"
% - "L" and "C" = column that wraps text and takes the remaining width (at
%   least one L or C is required).
% - "A" - How much width column will have from total width of all "A"'s
%   combined. For example, if we have 3 columns with "A" it means, in total, we
%   have 3, one of them can take 0.6 from 3, other 0.8 from 3, and last 1.6.

\RequirePackage{array}
\RequirePackage{xltabular}

\newcolumntype{L}{>{\raggedright\arraybackslash}X}
\newcolumntype{C}{>{\centering\arraybackslash}X}
\newcolumntype{A}[1]{>{\hsize=#1\hsize\raggedright\arraybackslash}X}

\makeatletter
\newenvironment{dstutable}[3]
{%
	\setlength{\LTcapwidth}{\textwidth}%
	\setlength{\LTpre}{14pt}%
	\setlength{\LTpost}{14pt}%
	\setstretch{1}\small
	\renewcommand{\arraystretch}{1.15}%
	\dstu@gethead{#1}{#2}{#3}%
}
{\endxltabular}

\long\def\dstu@gethead#1#2#3#4\\{%
	\xltabular{\textwidth}{#3}%
	\caption{#1}\label{#2}\\
	\hline
	#4\\
	\hline
	\endfirsthead
	\multicolumn{1}{@{}l@{}}{\normalsize\makebox[0pt][l]{\hspace{\parindent}Продовження таблиці~\thetable}}\\[4pt]
	\hline
	#4\\
	\hline
	\endhead
}
\makeatother
% }}}} TABLES



% \usepackage[backend=biber, style=gost-numeric, sorting=none]{biblatex}
% \addbibresource{ref.bib}

% \RequirePackage{amsmath,amssymb}		% ?
% \RequirePackage{booktabs}				% ?
% \RequirePackage{siunitx}				% ?
% \RequirePackage{xcolor}				% ?
% \RequirePackage{listings}				% ?
% \RequirePackage[hidelinks]{hyperref}	% ?

% Fonts
\RequirePackage{fontspec}
\setmainfont{Times New Roman}[Ligatures=TeX]

% Page and text (ДСТУ 3008:2015)
\RequirePackage[
	left=25mm, right=10mm, top=20mm, bottom=20mm,
	headheight=17pt, headsep=6mm
]{geometry}
\RequirePackage{setspace}

% Page number
\RequirePackage{fancyhdr}
\pagestyle{fancy}
\fancyhf{}
\fancyhead[R]{\thepage}
\renewcommand{\headrulewidth}{0pt}


% In Word for 14pt 1.5 interval gives us 24.2. In LaTeX base space for 14 is 17
% so we need to multiply 17 by '24.2 / 17'
\setstretch{1.423529}

\RequirePackage{indentfirst}
\setlength{\parindent}{1.25cm}
\setlength{\parskip}{0pt}

% Titles (ДСТУ 3008:2015)
\RequirePackage{titlesec}
\RequirePackage{etoolbox}

\titleformat{\section}[block]
{\normalfont\bfseries\centering}    	% Normal Font, bold, center
{\thesection}                        	% Number of the section
{1em}                                	% Distance beetween number and text
{\MakeUppercase}                     	% All uppercase

\titlespacing*{\section}
{0pt}                                	% Left padding. 0 because center
{0\baselineskip}                   		% Padding before
{0\baselineskip}                   		% Padding after


\titleformat{\subsection}[block]
{\normalfont\bfseries}               	% Normal font, bold
{\hspace*{\parindent}\thesubsection} 	% 1.1, 1.2 etc
{1em}                              		% Distance beetween number and text
{}                                   	% Name as it is

\titlespacing*{\subsection}
{1.25cm}                               	% Left padding
{1\baselineskip}                   		% Padding before
{1\baselineskip}                   		% Padding after

\titleformat{\subsubsection}[block]
{\normalfont\bfseries}               	% Normal font, bold
{\hspace*{\parindent}\thesubsubsection}	% 1.1.1, 1.1.2, ...
{1em}                              		% Distance beetween number and text
{}                                   	% Name as it is

\titlespacing*{\subsubsection}
{1.25cm}                               	% Left padding
{1\baselineskip}                   		% Padding before
{1\baselineskip}                   		% Padding after


% Each \section should start from the new page
% Adding offset beetween normal text and \section, which should not exist
% if we have \section and \subsection directly after
\makeatletter
\let\oldsection\section

\renewcommand{\section}{%
	\@ifstar{\my@sec@star}{\my@sec@nostar}%
}

\def\my@sec@star#1{%
	\clearpage
	\oldsection*{#1}%
	\my@sec@check
}

\def\my@sec@nostar{%
	\clearpage
	\@ifnextchar[
	{\my@sec@opt}
	{\my@sec@nopt}%
}

\def\my@sec@opt[#1]#2{%
	\oldsection[#1]{#2}%
	\my@sec@check
}

\def\my@sec@nopt#1{%
	\oldsection{#1}%
	\my@sec@check
}

\def\my@sec@check{%
	\@ifnextchar\subsection
	{}
	{
		\@afterindenttrue
		\indent
	}
}
\makeatother

%\let\oldsection\section
%\def\section{
	%	\@ifnextchar\subsection
	%		{\clearpage\oldsection}
	%		{\clearpage\oldsection 123}
	%}

% Text by width
\RequirePackage{microtype}

\babelprovide[import, main]{ukrainian}
\babelprovide[import]{english}

\sloppy
\setlength{\emergencystretch}{3em}
\tolerance=1000
\hyphenpenalty=400
\exhyphenpenalty=400
\doublehyphendemerits=10000
\finalhyphendemerits=5000

% List
\RequirePackage{enumitem}

\setlist[itemize]{
	label={--},
	nosep,
	leftmargin=0pt,
	itemindent=1.25cm,		% Offset of first line
}

\setlist[enumerate]{
	nosep,
	leftmargin=0pt,
	itemindent=1.25cm,		% Offset of first line
}

% Styles of references
\defbibenvironment{bibliography}
{
	\begin{enumerate}[
		nosep,
		leftmargin=0pt,
		itemindent=1.25cm,		% Offset of first line
		]
	}
	{\end{enumerate}}
{\item}

% Front page
\makeatletter
\newcommand{\coursename}[1]{\gdef\@coursename{#1}}
\def\@worktitle{}
\newcommand{\worktitle}[1]{\gdef\@worktitle{#1}}
\newcommand{\worktype}[1]{\gdef\@worktype{#1}}
\newcommand{\supervisor}[1]{\gdef\@supervisor{#1}}
\newcommand{\cityyear}[1]{\gdef\@cityyear{#1}}
\cityyear{Київ \the\year}

\renewcommand{\maketitle}{
	\begin{titlepage}
		\singlespacing
		\centering
		Міністерство освіти і науки України\\
		Національний технічний університет України\\
		«Київський політехнічний інститут імені Ігоря Сікорського»\\
		Факультет інформатики та обчислювальної техніки\\
		Кафедра обчислювальної техніки
		
		\vspace{6cm}
		
		{\fontsize{24pt}{26pt}\selectfont \textbf{\@worktype}}\\[0.8em]
		{\fontsize{18pt}{22pt}\selectfont {з дисципліни «\@coursename»}}\\[0.4em]
		\ifx\@worktitle\@empty\else
		{\fontsize{18pt}{22pt}\selectfont {на тему «\@worktitle»}}\\
		\fi
		
		\vspace{4.5cm}
		
		\begin{flushright}
			\begin{tabular}{l}
				Виконав: \@author \\[1em]
				Перевірив: \@supervisor
			\end{tabular}
		\end{flushright}
		
		\vfill
		
		\@cityyear
	\end{titlepage}
	\newpage
	\setcounter{page}{2}
}
\makeatother
