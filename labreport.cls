\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{labreport}[Report for laboratory and practice works for KPI]
\typeout{AUTHOR: Ivan Shchedrovsky<ltlaitoff@gmail.com>}

% IMPORTANT: Use LuaLaTeX or similar

% Loadings
\LoadClass[14pt,a4paper]{extarticle}
\usepackage[english, ukrainian]{babel}

% Base packages
\RequirePackage{unicode-math}			% For math

\RequirePackage{graphicx}				% For images
\graphicspath{{images/}{images/}} 		% Images folder is `./images/`

\RequirePackage{caption}				% Images and tables descriptions
\captionsetup[figure]{
	name=Рисунок,
	justification=centering,
	labelsep=endash,
}

\RequirePackage[hidelinks]{hyperref}	% Reference to everything with additional text
\def\figureautorefname{рис.}			% "рис. 1" for images

\usepackage[
	style=dstu-8302,
	backend=biber,
	language=ukrainian,
	sorting=none,
]{biblatex}
\bibliography{ref}

\usepackage{float} 						% Images should go after text [H]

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
\newcommand{\labnumber}[1]{\gdef\@labnumber{#1}}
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
		Факультет інформатики та обчислювальної техніки
		
		\vspace{6cm}
		
		{\fontsize{24pt}{26pt}\selectfont \textbf{\@labnumber}}\\[0.8em]
		з дисципліни «\@coursename»
		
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
