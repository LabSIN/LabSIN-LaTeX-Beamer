\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{lslmreport}[LabSIN and LabMASSA Article Class]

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

% Intercept twocolumn and twoside to warn the user
\DeclareOption{twocolumn}{
    \ClassWarning{lslmreport}{The 'twocolumn' option is not supported and will be ignored.}
}
\DeclareOption{twoside}{
    \ClassWarning{lslmreport}{The 'twoside' option is not supported and will be ignored.}
}

% Pass remaining options to the base article class
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

% Set Translation Variables
\if@isenglish
    \newcommand{\lslmAbsTitle}{ABSTRACT}
    \newcommand{\lslmKeywordsTitle}{Keywords}
    \newcommand{\lslmRefTitle}{REFERENCES}
    \newcommand{\lslmApxTitle}{APPENDIX}
    \newcommand{\lslmAnxTitle}{ANNEX}
\else
    \newcommand{\lslmAbsTitle}{RESUMO}
    \newcommand{\lslmKeywordsTitle}{Palavras-chave}
    \newcommand{\lslmRefTitle}{REFERÊNCIAS}
    \newcommand{\lslmApxTitle}{APÊNDICE}
    \newcommand{\lslmAnxTitle}{ANEXO}
\fi

% ======================================================================
% 2. BASE CLASS & MARGINS
% ======================================================================
\LoadClass[12pt, a4paper]{article}

% FORCIBLY OVERRIDE GLOBAL OPTIONS:
% Standard LaTeX classes read the global options even if we intercepted them.
% This resets the kernel layout variables back to default before geometry loads.
\@twocolumnfalse
\@twosidefalse
\@mparswitchfalse
\onecolumn

% Explicitly pass `oneside` and `onecolumn` to geometry so it overrides 
% anything it tries to read from the global \documentclass options.
\RequirePackage[a4paper, left=72pt, top=72pt, right=72pt, bottom=72pt, twocolumn=false]{geometry}

% ======================================================================
% 3. SHARED PACKAGES
% ======================================================================
% CRITICAL: Structural packages MUST be loaded BEFORE hyperref and cleveref.
% Since cleveref is in lslm-packages.tex, we load these first.
\RequirePackage{setspace}
\RequirePackage{indentfirst}
\RequirePackage{titlesec}
\RequirePackage{authblk}

% Pass the ABNT style options to biblatex BEFORE it gets loaded by lslm-packages.tex
\PassOptionsToPackage{style=abnt, justify}{biblatex}

% Input the shared packages list
\input{lslm-packages.tex}

% ======================================================================
% 4. FORMATTING & TYPOGRAPHY
% ======================================================================
\setlength{\parskip}{3pt}
\singlespacing 

% Setup standard LaTeX headings FIRST (ABNT Compliant)
% Level 1 (Numbered): UPPERCASE, BOLD, LEFT ALIGNED
\titleformat{\section}[hang]{\normalfont\bfseries\MakeUppercase}{\thesection}{0.5em}{}
\titlespacing*{\section}{0pt}{1.5\baselineskip}{1.5\baselineskip} 

% Level 1 (Unnumbered): UPPERCASE, BOLD, CENTERED
\titleformat{name=\section,numberless}[block]{\normalfont\bfseries\centering\MakeUppercase}{}{0pt}{}
\titlespacing*{name=\section,numberless}{0pt}{1.5\baselineskip}{1.5\baselineskip} 

% Level 2: Sentence case, BOLD
\titleformat{\subsection}[hang]{\normalfont\bfseries}{\thesubsection}{0.5em}{}
\titlespacing*{\subsection}{0pt}{1.5\baselineskip}{1.5\baselineskip}

% Level 3: Sentence case, REGULAR (No Bold)
\titleformat{\subsubsection}[hang]{\normalfont}{\thesubsubsection}{0.5em}{}
\titlespacing*{\subsubsection}{0pt}{1.5\baselineskip}{1.5\baselineskip}

% Level 4: Sentence case, ITALIC
% Note: Changed from [runin] to [hang] to force ABNT block compliance
\titleformat{\paragraph}[hang]{\normalfont\itshape}{\theparagraph}{0.5em}{}
\titlespacing*{\paragraph}{0pt}{1.5\baselineskip}{1.5\baselineskip}

% ======================================================================
% 5. BIBLIOGRAPHY CONFIGURATION
% ======================================================================
% \RequirePackage{biblatex} is handled in lslm-packages.tex now
\defbibheading{bibliography}[\lslmRefTitle]{%
    \section*{#1}% Uses the standard article \section* for references
}

% ======================================================================
% 6. TITLE & ABSTRACT BLOCK
% ======================================================================

% Custom Title Header (Journal Style)
\renewcommand{\@maketitle}{
    \newpage
    \null
    \vspace{-3em}
    \begin{center}
        % Optional Lab branding at the very top
        {\footnotesize \MakeUppercase{\labSIN -- \labSINFull} \\
        \MakeUppercase{\labMASSA -- \labMASSAFull}\par}
        \vspace{2em}
        
        {\LARGE \bfseries \@title \par}
        \vspace{1.5em}
        {\large \@author \par}
        \vspace{1em}
        {\normalsize \@date \par}
    \end{center}
    \par
    \vspace{1.5em}
}

% Unified Abstract Environment (Takes keywords as an argument)
\newenvironment{lslmabstract}[1]{
    \def\abskeywords{#1}
    \vspace{0.5em}
    \begin{center}
        \textbf{\lslmAbsTitle}
    \end{center}
    \begin{quote}
    \small
    \noindent
}{
    \vspace{1em}
    \par\noindent\textbf{\lslmKeywordsTitle:} \abskeywords.
    \end{quote}
    \vspace{1.5em}
}

% ======================================================================
% 7. APPENDICES
% ======================================================================
\newcommand{\startapendices}{
    \appendix
    % Modify how the section number prints so it includes "APÊNDICE X"
    \renewcommand{\thesection}{\lslmApxTitle\ \Alph{section}}
}

\addbibresource{references.bib}

\endinput