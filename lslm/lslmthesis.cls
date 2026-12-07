\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{lslmthesis}[LabSIN and LabMASSA Thesis Class]

% ======================================================================
% 1. OPTION PROCESSING & GLOBALS
% ======================================================================
\newif\if@isenglish
\@isenglishfalse

\DeclareOption{english}{
    \@isenglishtrue
    \PassOptionsToPackage{english}{babel}
    \PassOptionsToPackage{style=english}{csquotes}
}
\DeclareOption{brazilian}{
    \@isenglishfalse
    \PassOptionsToPackage{brazilian}{babel}
    \PassOptionsToPackage{style=brazilian}{csquotes}
}

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}}
\ProcessOptions\relax

% Set Translation Variables
\if@isenglish
    \newcommand{\lslmFigListTitle}{LIST OF FIGURES}
    \newcommand{\lslmTabListTitle}{LIST OF TABLES}
    \newcommand{\lslmTocTitle}{CONTENTS}
    \newcommand{\lslmApxTitle}{APPENDIX}
    \newcommand{\lslmAnxTitle}{ANNEX}
    \newcommand{\lslmAckTitle}{ACKNOWLEDGMENTS}
    \newcommand{\lslmSiglasTitle}{LIST OF ABBREVIATIONS AND ACRONYMS}
    \newcommand{\lslmSimbolosTitle}{LIST OF SYMBOLS}
    \newcommand{\lslmRefTitle}{REFERENCES}
\else
    \newcommand{\lslmFigListTitle}{LISTA DE FIGURAS}
    \newcommand{\lslmTabListTitle}{LISTA DE TABELAS}
    \newcommand{\lslmTocTitle}{SUMÁRIO}
    \newcommand{\lslmApxTitle}{APÊNDICE}
    \newcommand{\lslmAnxTitle}{ANEXO}
    \newcommand{\lslmAckTitle}{AGRADECIMENTOS}
    \newcommand{\lslmSiglasTitle}{LISTA DE ABREVIATURAS E SIGLAS}
    \newcommand{\lslmSimbolosTitle}{LISTA DE SÍMBOLOS}
    \newcommand{\lslmRefTitle}{REFERÊNCIAS} % <-- Add this line
\fi

% ======================================================================
% 2. BASE CLASS & MARGINS (ABNT Standard)
% ======================================================================
\LoadClass[12pt, a4paper, oneside]{report}
\RequirePackage[a4paper, left=3cm, top=3cm, right=2cm, bottom=2cm, headsep=0.5cm, headheight=15pt]{geometry}

% ======================================================================
% 3. SHARED PACKAGES
% ======================================================================
\input{lslm-packages.tex}

% These packages are strictly for the thesis structure
\RequirePackage{setspace}
\RequirePackage{indentfirst}
\RequirePackage{titlesec}

% ABNT Bibliography Configuration
\addbibresource{references.bib}
\defbibheading{bibliography}[\lslmRefTitle]{%
    \chapter*{#1}%
    \singlespacing
}
\setlength{\bibitemsep}{\baselineskip}

% ======================================================================
% 4. GLOBAL VARIABLES & METADATA
% ======================================================================
\newcommand{\@orientador}{}
\newcommand{\orientador}[1]{\renewcommand{\@orientador}{#1}}

\newcommand{\@coorientador}{}
\newcommand{\coorientador}[1]{\renewcommand{\@coorientador}{#1}}

\newcommand{\@local}{Florianópolis}
\newcommand{\local}[1]{\renewcommand{\@local}{#1}}

\newcommand{\@data}{\the\year}
\newcommand{\data}[1]{\renewcommand{\@data}{#1}}

\newcommand{\@programa}{Programa de Pós-graduação em Engenharia Química}
\newcommand{\programa}[1]{\renewcommand{\@programa}{#1}}

\newcommand{\@natureza}{Dissertação}
\newcommand{\natureza}[1]{\renewcommand{\@natureza}{#1}}

\newcommand{\@dataaprovacao}{Data da defesa}
\newcommand{\dataaprovacao}[1]{\renewcommand{\@dataaprovacao}{#1}}

\newcommand{\@bancadois}{Membro da Banca 2}
\newcommand{\bancadois}[1]{\renewcommand{\@bancadois}{#1}}

\newcommand{\@bancatres}{}
\newcommand{\bancatres}[1]{\renewcommand{\@bancatres}{#1}}

% ======================================================================
% 5. FORMATTING & TYPOGRAPHY
% ======================================================================
\setlength{\parindent}{1.25cm}
\setlength{\parskip}{5pt}
\onehalfspacing
\setcounter{secnumdepth}{4}
\setcounter{tocdepth}{4}

% ABNT Captions Setup
\captionsetup{font=singlespacing}

% ABNT Direct Quotations (more than 3 lines)
\newenvironment{citacao}{
    \begin{list}{}{
        \setlength{\leftmargin}{4cm}
        \setlength{\rightmargin}{0cm}
        \setlength{\listparindent}{0cm}
        \setlength{\itemindent}{0cm}
        \setlength{\parsep}{0cm}
    }
    \item[]\singlespacing\small
}{
    \end{list}
}

% Heading Styles as per LABSIN/LABMASSA Guidelines
% Level 1 (Numbered Chapters): UPPERCASE, BOLD, LEFT ALIGNED
\titleformat{\chapter}[hang]{\normalfont\bfseries\MakeUppercase}{\thechapter}{5pt}{}
\titlespacing*{\chapter}{0pt}{-30pt}{20pt} 

% Heading Styles as per ABNT Standards
% Level 1 (Numbered Chapters): UPPERCASE, BOLD, LEFT ALIGNED
\titleformat{\chapter}[hang]{\normalfont\bfseries\MakeUppercase}{\thechapter}{0.5em}{}
\titlespacing*{\chapter}{0pt}{0pt}{1.5\baselineskip} 

% Level 1 (Unnumbered Chapters): UPPERCASE, BOLD, CENTERED
\titleformat{name=\chapter,numberless}[block]{\normalfont\bfseries\centering\MakeUppercase}{}{0pt}{}
\titlespacing*{name=\chapter,numberless}{0pt}{0pt}{1.5\baselineskip}

% Level 2: Sentence case, BOLD
\titleformat{\section}[hang]{\normalfont\bfseries}{\thesection}{0.5em}{}
\titlespacing*{\section}{0pt}{1.5\baselineskip}{1.5\baselineskip}

% Level 3: Sentence case, REGULAR (No Bold)
\titleformat{\subsection}[hang]{\normalfont}{\thesubsection}{0.5em}{}
\titlespacing*{\subsection}{0pt}{1.5\baselineskip}{1.5\baselineskip}

% Level 4: Sentence case, ITALIC
\titleformat{\subsubsection}[hang]{\normalfont\itshape}{\thesubsubsection}{0.5em}{}
\titlespacing*{\subsubsection}{0pt}{1.5\baselineskip}{1.5\baselineskip}

% Level 5: Sentence case, REGULAR
\titleformat{\paragraph}[hang]{\normalfont}{\theparagraph}{0.5em}{}
\titlespacing*{\paragraph}{0pt}{1.5\baselineskip}{1.5\baselineskip}

\RequirePackage{fancyhdr}
\fancyhf{} 
\renewcommand{\headrulewidth}{0pt} 

% Pre-load the page number format (10pt, top right)
\fancyhead[R]{\footnotesize\thepage}

% HIDE NUMBERS BY DEFAULT (For pre-textual pages)
\pagestyle{empty}
\fancypagestyle{plain}{
    \fancyhf{}
    \renewcommand{\headrulewidth}{0pt}
}

% COMMAND TO SHOW NUMBERS (Call this before your first chapter)
\newcommand{\textual}{
    \pagestyle{fancy}
    \fancypagestyle{plain}{
        \fancyhf{}
        \renewcommand{\headrulewidth}{0pt}
        \fancyhead[R]{\footnotesize\thepage}
    }
}

% ======================================================================
% 6. PRE-TEXTUAL MACROS (ABNT COMPLIANT)
% ======================================================================

% 2.1.1 Capa (Cover)
\newcommand{\makecover}{
    \begin{titlepage}
        \begin{center}
            \includegraphics[width=85pt]{lslm/images/Logo_UFSC.png}\\[14pt]
            
            \textbf{UNIVERSIDADE FEDERAL DE SANTA CATARINA}\\
            \textbf{LABSIN -- \MakeUppercase{\labSINFull}}\\
            \textbf{LABMASSA -- \MakeUppercase{\labMASSAFull}}
            
            \vspace{80pt}
            \textbf{\@author}
            
            \vspace{80pt}
            \textbf{\@title}
            
            \vfill
            \textbf{\@local}\\
            \textbf{\@data}
        \end{center}
    \end{titlepage}
}

% 2.2.1.1 Folha de Rosto (Title Page)
\newcommand{\maketitlepage}{
    \clearpage
    \setcounter{page}{1}
    \begin{center}
        \textbf{\@author}
        
        \vspace{80pt}
        \textbf{\@title}
        
        \vspace{57pt}
        \begin{flushright}
            \begin{minipage}{0.5\textwidth}
                \singlespacing
                Trabalho apresentado ao \@programa\ da Universidade Federal de Santa Catarina como requisito para a obtenção do grau de \@natureza.\\[14pt]
                Orientador: \@orientador
                \ifx\@coorientador\empty\else\\[3pt]Coorientador: \@coorientador\fi
            \end{minipage}
        \end{flushright}
        
        \vfill
        \textbf{\@local}\\
        \textbf{\@data}
    \end{center}
    \clearpage
}

% 2.2.1.3 Folha de Aprovação (Approval Sheet)
\newcommand{\makeapproval}{
    \clearpage
    \begin{center}
        \textbf{\MakeUppercase{\@author}}
        
        \vspace{30pt}
        \textbf{\MakeUppercase{\@title}}
        
        \vspace{30pt}
        \begin{flushright}
            \begin{minipage}{0.5\textwidth}
                \singlespacing
                Trabalho apresentado ao \@programa\ da Universidade Federal de Santa Catarina como requisito para a obtenção do grau de \@natureza.\\[14pt]
            \end{minipage}
        \end{flushright}
        
        \vspace{20pt}
        \begin{flushleft}
        Data de aprovação: \@dataaprovacao
        \end{flushleft}
        
        \vspace{30pt}
        Banca Examinadora:
        \vspace{30pt}
        
        \rule{280pt}{0.5pt}\\
        \@orientador\ (Orientador)
        
        \vspace{30pt}
        \rule{280pt}{0.5pt}\\
        \@bancadois
        
        \ifx\@bancatres\empty\else
        \vspace{30pt}
        \rule{280pt}{0.5pt}\\
        \@bancatres
        \fi
    \end{center}
    \clearpage
}

% 2.2.1.4 Dedicatória
\newenvironment{dedicatoria}{
    \clearpage
    \vspace*{400pt}
    \begin{flushright}
    \begin{minipage}{0.5\textwidth}
    \itshape
}{
    \end{minipage}
    \end{flushright}
    \clearpage
}

% 2.2.1.5 Agradecimentos
\newenvironment{agradecimentos}{
    \clearpage
    \chapter*{\lslmAckTitle}
}{
    \clearpage
}

% 2.2.1.6 Epígrafe
\newenvironment{epigrafe}{
    \clearpage
    \vspace*{400pt}
    \begin{flushright}
    \begin{minipage}{0.5\textwidth}
    \itshape
}{
    \end{minipage}
    \end{flushright}
    \clearpage
}

% 2.2.1.7 / 2.2.1.8 Abstracts
\newenvironment{resumo}[1]{
    \def\resumokeywords{#1}
    \clearpage
    \chapter*{RESUMO}
    \noindent
}{
    \vspace{11pt} \\
    \noindent\textbf{Palavras-chave:} \resumokeywords.
    \clearpage
}

\newenvironment{abstractenv}[1]{
    \def\abstractkeywords{#1}
    \clearpage
    \chapter*{ABSTRACT}
    \noindent
}{
    \vspace{11pt} \\
    \noindent\textbf{Keywords:} \abstractkeywords.
    \clearpage
}

% New Environments for Acronyms and Symbols
\newenvironment{siglas}{
    \clearpage
    \chapter*{\lslmSiglasTitle}
    \noindent
}{
    \clearpage
}

\newenvironment{simbolos}{
    \clearpage
    \chapter*{\lslmSimbolosTitle}
    \noindent
}{
    \clearpage
}

% Mandatory Lists & TOC Generator
% Mandatory Lists & TOC Generator
% Define custom glossary style OUTSIDE the \makelists command
\newglossarystyle{flushleft}{
  \setglossarystyle{long}
  \renewenvironment{theglossary}
    {
     \setlength{\LTleft}{0pt}
     \setlength{\LTright}{\fill}
     \begin{longtable}[l]{@{} l @{\hspace{42pt}} p{\glsdescwidth} @{}}
    }
    {\end{longtable}}
}

% Mandatory Lists & TOC Generator
\newcommand{\makelists}
{
    \renewcommand{\listfigurename}{\lslmFigListTitle}
    \listoffigures
    \clearpage
    
    \renewcommand{\listtablename}{\lslmTabListTitle}
    \listoftables
    \clearpage

    \begingroup
    \setlength{\parindent}{0pt}
    
    \printglossary[type=\acronymtype, title=\lslmSiglasTitle, style=flushleft]
    \printglossary[type=symbols, title=\lslmSimbolosTitle, style=flushleft]
    
    \endgroup
    
    \renewcommand{\contentsname}{\lslmTocTitle}
    \tableofcontents
    \clearpage
}

% ======================================================================
% 7. POST-TEXTUAL MACROS (ABNT COMPLIANT)
% ======================================================================
\newcommand{\startapendices}{
    \clearpage
    \appendix
    \renewcommand{\chaptername}{\lslmApxTitle}
    \titleformat{\chapter}[hang]{\normalfont\bfseries\MakeUppercase}{\chaptername\ \thechapter\ --}{5pt}{}
}

\newcommand{\startanexos}{
    \clearpage
    \appendix
    \renewcommand{\chaptername}{\lslmAnxTitle}
    \titleformat{\chapter}[hang]{\normalfont\bfseries\MakeUppercase}{\chaptername\ \thechapter\ --}{5pt}{}
}

\endinput