\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{lslm-base}[Unified LABSIN and LABMASSA Class]

% ======================================================================
% 1. OPTION PROCESSING & GLOBALS
% ======================================================================
\newif\if@isposter
\@isposterfalse

\newif\if@landscape
\@landscapefalse

\newif\if@isenglish
\@isenglishfalse

% Define the TOC conditional globally so LaTeX's scanner always recognizes it
\newif\iffirsttocitem 

% Toggle for Document Type
\DeclareOption{poster}{\@ispostertrue}
\DeclareOption{presentation}{\@isposterfalse}

% Poster Options
\DeclareOption{landscape}{\@landscapetrue}
\DeclareOption{portrait}{\@landscapefalse}

% Language Options
\DeclareOption{english}
{
    \@isenglishtrue
    \PassOptionsToPackage{english}{babel}
    \PassOptionsToPackage{style=english}{csquotes}
}
\DeclareOption{portuguese}
{
    \@isenglishfalse
    \PassOptionsToPackage{brazilian}{babel}
    \PassOptionsToPackage{style=brazilian}{csquotes}
}

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{beamer}}
\ProcessOptions\relax

% Set Translation Variables
\if@isenglish
    \newcommand{\lslmAgendaTitle}{Agenda}
    \newcommand{\lslmThanksText}{Thank you!}
    \newcommand{\lslmRefsTitle}{References}
\else
    \newcommand{\lslmAgendaTitle}{Agenda}
    \newcommand{\lslmThanksText}{Obrigado!}
    \newcommand{\lslmRefsTitle}{Referências}
\fi

% ======================================================================
% 2. BASE CLASS
% ======================================================================
\LoadClass{beamer}

% ======================================================================
% 3. SHARED PACKAGES & CONFIGURATIONS
% ======================================================================
\input{lslm-packages.tex}

% ABNT Bibliography Configuration
\addbibresource{references.bib}
\renewcommand{\familydefault}{\sfdefault}
\pgfplotsset{compat=1.18}
\usetikzlibrary{arrows.meta, calc, fadings, shapes.geometric, positioning}

\setbeamertemplate{navigation symbols}{}

\input{lslm/lslm-palette}

% Shared Bibliography Colors
\setbeamercolor{bibliography item}{fg=black}
\setbeamercolor{bibliography entry author}{fg=black}
\setbeamercolor{bibliography entry title}{fg=black}
\setbeamercolor{bibliography entry location}{fg=black}
\setbeamercolor{bibliography entry note}{fg=black}

% ======================================================================
% 4. POSTER SPECIFIC CONFIGURATION
% ======================================================================
\if@isposter

    \if@landscape
      \RequirePackage[scale=1, size=a0, orientation=landscape]{beamerposter}
    \else
      \RequirePackage[scale=1, size=a0, orientation=portrait]{beamerposter}
    \fi

    \setbeamercolor{background canvas}{bg=white}
    \setbeamercolor{normal text}{fg=black}
    \usebeamercolor[fg]{normal text}
    \setbeamersize{text margin left=120pt, text margin right=120pt}
    \setbeamercolor{caption name}{fg=black}
    \setbeamercolor{caption}{fg=black}
    \sisetup{per-mode=symbol}

    \setbeamertemplate{headline}
    {
        \begin{tikzpicture}[inner sep=0pt, outer sep=0pt]
        \useasboundingbox (0,0) rectangle (\paperwidth, 300pt);
        \fill[labdarkblue] (0,0) rectangle (\paperwidth, 300pt);
        \draw[lablightblue, line width=10pt] (0,0) -- (\paperwidth, 0);
        
        \node[anchor=west] at (120pt, 150pt) {\includegraphics[height=200pt]{lslm/images/Logo_UFSC_white.png}};
        \node[anchor=west] at (320pt, 150pt) {\includegraphics[height=200pt]{lslm/images/Logo_LSLM_horizontal_white.png}};
        
        \node[anchor=east, text=white, font=\Huge\bfseries, align=right] at ($(\paperwidth, 0) + (-120pt, 200pt)$) {\inserttitle};
        \node[anchor=east, text=white, font=\LARGE, align=right] at ($(\paperwidth, 0) + (-120pt, 110pt)$) {\insertauthor};
        \node[anchor=east, text=white, font=\Large, align=right] at ($(\paperwidth, 0) + (-120pt, 50pt)$) {\insertinstitute};
        \end{tikzpicture}
    }

    \setbeamertemplate{footline}
    {
        \begin{tikzpicture}[inner sep=0pt, outer sep=0pt]
        \useasboundingbox (0,0) rectangle (\paperwidth, 120pt);
        \shade[bottom color=lablightblue, top color=labdarkblue] (0,0) rectangle (\paperwidth, 120pt);
        \node[anchor=center, text=white, font=\Large\bfseries] at ($(0.5*\paperwidth, 60pt)$) {\labSIN \& \labMASSA \quad|\quad Universidade Federal de Santa Catarina};
        \end{tikzpicture}
    }

    \setbeamertemplate{block begin}
    {
        \vspace*{20pt}
        {\color{labdarkblue}\LARGE\bfseries\insertblocktitle}\\[5pt]
        {\color{lablightblue}\rule{\linewidth}{6pt}}\\[20pt]
        \usebeamerfont{block body}
        \color{black}
        \setlength{\parskip}{5pt}
    }
    \setbeamertemplate{block end}{\vspace*{40pt}}

    \newcommand{\makeReferencesBlock}
    {
        \begin{block}{\lslmRefsTitle}
        \AtNextBibliography{\small}
        \printbibliography
        \end{block}
    }
    
% ======================================================================
% 5. PRESENTATION SPECIFIC CONFIGURATION
% ======================================================================
\else
    \setbeamertemplate{caption}[numbered]

    % Standard 640pt x 360pt Variables
    \geometry{papersize={640pt, 360pt}}
    \newcommand{\leftMarginBegins}{40pt}
    \newcommand{\rightMarginBegins}{600pt}
    \newcommand{\halfTextWidth}{240pt}
    \newcommand{\fullTextWidth}{560pt}
    \newcommand{\contentVerticalLocation}{180pt}
    \newcommand{\bannerBottom}{300pt}
    \newcommand{\footerVerticalCoordinate}{30pt}
    \newcommand{\leftTextCenter}{240pt}
    \newcommand{\rightTextCenter}{480pt}
    \newcommand{\leftBannerText}{20pt}
    \newcommand{\rightBannerText}{620pt}
    \newcommand{\bannerAuthorText}{340pt}
    \newcommand{\bannerTitleText}{315pt}
    \newcommand{\leftLogo}{160pt}
    \newcommand{\fadeStart}{290pt}
    \newcommand{\bottomLogoY}{20pt}
    \newcommand{\bottomLogoHeight}{42pt}
    \newcommand{\footerSecLogoX}{40pt}
    \newcommand{\footerLogoHeight}{28pt}
    \newcommand{\titleY}{220pt}
    \newcommand{\authorY}{64pt}
    \newcommand{\instituteY}{40pt}
    \newcommand{\tocFontSize}{\Huge}
    \newcommand{\tocWidth}{300pt}
    \newcommand{\thanksFontSize}{\Huge}
    \newcommand{\thanksAuthorY}{140pt}
    \newcommand{\tocPadding}{10pt}
    \newcommand{\tocItemFont}{\LARGE}
    \newcommand{\tocIndent}{20pt}
    \newcommand{\bannerLineWidth}{2pt}
    \newcommand{\tocLineWidth}{1pt}
    \newcommand{\clipTop}{380pt}
    \newcommand{\clipBottom}{-20pt}
    \newcommand{\clipRight}{660pt}
    \newcommand{\halfPaperWidth}{320pt}
    \newcommand{\clipCtrlOneX}{240pt}
    \newcommand{\clipCtrlOneY}{240pt}
    \newcommand{\clipCtrlTwoX}{400pt}
    \newcommand{\clipCtrlTwoY}{120pt}

    % Helper Macros
    \newcommand{\genericFade}[5]
    {
        \shade[bottom color=lablightblue, top color=labdarkblue, shading angle=#1] (#2, #3) rectangle (#4, #5);
    }
    
    \newcommand{\halfPageFade}[1]
    {
        \genericFade{#1}{\fadeStart}{0pt}{\paperwidth}{\paperheight}
    }
    
    \newcommand{\titlePageFade}
    {
        \halfPageFade{45}
    }
    
    \newcommand{\setContentsColor}[1]
    {
        \setbeamercolor{normal text}{fg=#1}
        \setbeamercolor{item}{fg=#1}
        \setbeamercolor{caption name}{fg=#1}
        \usebeamercolor[fg]{normal text}
        \setlength{\parskip}{5pt}
    }

    \newcommand{\makeFrameNumber}[1]
    {
        \node[anchor=north east, font=\normalsize, color=#1, inner sep=2pt] (framenum) at (\rightBannerText, \footerVerticalCoordinate) {\insertframenumber};
    }
    
    \newcommand{\makeTitleBanner}
    {
        % Soft downward shadow fading to pure transparency
        \fill[black, opacity=0.15, path fading=south] (0pt, \bannerBottom) rectangle (\paperwidth, \dimexpr\bannerBottom - 10pt\relax);
        % Banner fill and bottom accent line
        \fill[labdarkblue] (0pt, \paperheight) rectangle (\paperwidth, \bannerBottom);
        \draw[lablightblue, line width=\bannerLineWidth](0pt, \bannerBottom) -- (\paperwidth, \bannerBottom);
    }

    % ==========================================
    % CUSTOM VISUAL HELPERS
    % ==========================================

    % Global list spacing
    \AtBeginEnvironment{itemize}{\setlength{\itemsep}{5pt}}

    % Compact display math inside cards
    \newcommand{\lslmCompactMath}{%
        \setlength{\abovedisplayskip}{2pt}%
        \setlength{\belowdisplayskip}{2pt}%
        \setlength{\jot}{2pt}%
    }

    % Framed raster image with rounded corners and soft shadow
    \newcommand{\lslmImage}[2][width=0.8\textwidth]{%
        \begin{tcolorbox}[
            enhanced,
            hbox,
            clip upper,
            colframe=lablightblue,
            colback=white,
            boxrule=2pt,
            arc=10pt,
            boxsep=0pt,
            left=0pt, right=0pt, top=0pt, bottom=0pt,
            fuzzy shadow={0pt}{-2pt}{0pt}{0.4pt}{black, fill opacity=0.03}
        ]
            \includegraphics[#1]{#2}
        \end{tcolorbox}%
    }

    % Framed TikZ / external figure input
    \newcommand{\lslmFigureBox}[1]{%
        \begin{tcolorbox}[
            enhanced,
            colback=white,
            colframe=lablightblue,
            boxrule=1.2pt,
            arc=10pt,
            left=8pt, right=8pt, top=10pt, bottom=10pt,
            halign=center,
            fuzzy shadow={0pt}{-2pt}{0pt}{1pt}{black!50!white}
        ]
            \input{#1}
        \end{tcolorbox}%
    }

    % Shared base style for titled cards: args = {accent color}{title}
    \tcbset{
        lslmCardBase/.style 2 args={
            enhanced,
            before skip=0pt,
            after skip=0pt,
            colback=lablightblue!10,
            colframe=#1,
            boxrule=0.8pt,
            arc=10pt,
            left=10pt, right=10pt, top=14pt, bottom=10pt,
            fuzzy shadow={0pt}{-2pt}{0pt}{1pt}{black!50!white},
            title={#2},
            fonttitle=\bfseries\normalsize,
            coltitle=white,
            attach boxed title to top left={
                xshift=10pt,
                yshift*=-\tcboxedtitleheight/2
            },
            boxed title style={
                colback=#1,
                colframe=labvdarkblue,
                arc=10pt,
                boxrule=0pt,
                left=8pt, right=8pt, top=3pt, bottom=3pt,
                fuzzy shadow={0pt}{-1pt}{0pt}{1pt}{black!50!white}
            }
        }
    }

    % Light-blue titled card (supports optional tcolorbox keys in #1)
    \newtcolorbox{lslmCard}[2][]{
        lslmCardBase={lablightblue}{#2},
        #1
    }

    % Dark-navy titled card (for side-by-side contrast)
    \newtcolorbox{lslmDarkCard}[2][]{
        lslmCardBase={labdarkblue}{#2},
        #1
    }

    % Titleless light-blue hero box (e.g., for key formulas)
    \newtcolorbox{lslmHeroBox}[1][]{
        enhanced,
        before skip=0pt,
        after skip=0pt,
        colback=lablightblue!10,
        colframe=lablightblue,
        boxrule=0.8pt,
        arc=10pt,
        left=10pt, right=10pt, top=10pt, bottom=10pt,
        halign=center,
        fuzzy shadow={0pt}{-2pt}{0pt}{1pt}{black!50!white},
        #1
    }

    % Dark-navy punchline / callout box
    \newtcolorbox{lslmCallout}[1][]{
        enhanced,
        before skip=0pt,
        after skip=0pt,
        colback=labdarkblue,
        colframe=labvdarkblue,
        colupper=white,
        collower=white,
        boxrule=0.8pt,
        arc=10pt,
        left=12pt, right=12pt, top=10pt, bottom=10pt,
        fuzzy shadow={0pt}{-2pt}{0pt}{1pt}{black!50!white},
        before upper={%
            \setbeamercolor{normal text}{fg=white}%
            \setbeamercolor{itemize body}{fg=white}%
            \setbeamercolor{itemize/enumerate body}{fg=white}%
            \setbeamercolor{item}{fg=lablightblue}%
            \usebeamercolor[fg]{normal text}%
        },
        #1
    }

    % Rounded sky-blue pill badge (uniform height across descenders)
    \newcommand{\lslmPill}[1]{%
        \tikz[baseline=(pill.base)]{%
            \node[
                fill=lablightblue,
                text=white,
                font=\small\bfseries,
                rounded corners=8pt,
                inner xsep=10pt,
                inner ysep=4pt,
                text height=1.5ex,
                text depth=0.35ex
            ] (pill) {#1};
        }%
    }

    % Inline credit badge for captions: \lslmBadge[optional icon]{Name}{URL/Text}
    \newcommand{\lslmBadge}[3][]{%
        \tcbox[
            enhanced,
            nobeforeafter,
            tcbox raise base,
            colback=lablightblue!10,
            colframe=lablightblue!50,
            boxrule=0.6pt,
            arc=6pt,
            left=6pt, right=8pt, top=2.5pt, bottom=2.5pt
        ]{%
            \if\relax\detokenize{#1}\relax\else
                \raisebox{-0.25\height}{\includegraphics[height=12pt]{#1}}\hspace{5pt}%
            \fi
            {\scriptsize\color{labdarkblue}\textbf{#2} \;\textbar\; \texttt{#3}}%
        }%
    }

    % ==========================================
    % SLIDE LAYOUT & HEADER/FOOTER MACROS
    % ==========================================
    \newcommand{\titlePageClip}
    {
        \clip (\halfPaperWidth, \clipTop) .. controls (\clipCtrlOneX, \clipCtrlOneY) and (\clipCtrlTwoX, \clipCtrlTwoY) .. (\halfPaperWidth, \clipBottom) -- (\clipRight, \clipBottom) -- (\clipRight, \clipTop) -- cycle;
    }
    
    \newcommand{\makeTitleText}[1]
    {
        \node[anchor=base west, text width=400pt, align=left, font=\scriptsize\bfseries, color=#1] at (\leftBannerText, \bannerAuthorText) {\insertsection};
    }
    
    \newcommand{\makeTitleLogos}
    {
        \node[anchor=center] at (\leftLogo, \contentVerticalLocation){\includegraphics[width=0.4\textwidth]{lslm/images/Logo_LSLM.png}};
        \node[anchor=south] at (\leftLogo, \bottomLogoY){\includegraphics[height=\bottomLogoHeight]{lslm/images/Logo_UFSC.png}};
    }
    
    \newcommand{\makeAuthorText}[1]
    {
        \node[anchor=base east, align=right, font=\scriptsize\bfseries, color=#1] at (\rightBannerText, \bannerAuthorText) {\inserttitle};
    }
    
    \newcommand{\makeSlideHeader}[3]
    {
        \makeTitleText{#3}
        \makeAuthorText{#2}
        \node[anchor=base west, font=\LARGE\bfseries, color=#3] at (\leftBannerText, \bannerTitleText) {#1};
    }
    
    \newcommand{\makeSlideFooter}[3][true]
    {
        \node[anchor=west] (logo1) at (\leftBannerText, \footerVerticalCoordinate) {\includegraphics[height=\footerLogoHeight]{#3}};

        \node[anchor=west, inner sep=0pt] (logo2) at ([xshift=10pt]logo1.east) {\includegraphics[height=\footerLogoHeight]{#2}};

        \def\drawlineflag{true}
        \def\inputflag{#1}
        \ifx\drawlineflag\inputflag
            \draw[lablightblue, line width=\tocLineWidth] ([yshift=-5pt]logo2.north east) -- ([xshift=-4pt,yshift=-5pt]framenum.north east |- logo2.north east) coordinate (lineEnd);
            \fill[lablightblue] (lineEnd) circle (2pt);
        \fi
    }
    
    \newcommand{\makeLeftSlide}[3][\halfTextWidth]
    {
        \node[anchor=west, inner sep=0pt] at (\leftMarginBegins, \contentVerticalLocation){\begin{minipage}{#1}\setContentsColor{#2}#3\end{minipage}};
    }
    
    \newcommand{\makeRightSlide}[3][\halfTextWidth]
    {
        \node[anchor=east, inner sep=0pt] at (\rightMarginBegins, \contentVerticalLocation){\begin{minipage}{#1}\setContentsColor{#2}#3\end{minipage}};
    }

    \setbeamertemplate{section in toc}
    {
        \begin{tikzpicture}
            \node[anchor=base west, text width=\halfTextWidth, align=left, inner xsep=0pt, inner ysep=0pt, text height=24pt, text depth=15pt, font=\tocItemFont\color{labdarkblue}] (tocitem) {\hspace{\tocIndent}\inserttocsection};
            \useasboundingbox (tocitem.south west) rectangle (tocitem.north east);
        
            \iffirsttocitem
                \global\firsttocitemfalse
            \else
                \draw[lablightblue, line width=\tocLineWidth] (tocitem.north west) -- (tocitem.north east);
            \fi
        \end{tikzpicture}
    }

    \newcommand{\makePictureTitleFrame}[2]
    {
    \begin{frame}[plain]
        \begin{tikzpicture}[remember picture, overlay]
        
            \node[anchor=center, inner sep=0pt] at ([xshift=100pt]current page.center) {\includegraphics[height=\paperheight]{lslm/images/TitleBackground.png}};

            \shade[top color=lablightblue,bottom color=labvdarkblue,shading angle=45,opacity=0.6] (current page.south west) rectangle (current page.north east);

            \def\bottomleftbox{160pt}
        
            \fill[white, rounded corners=10pt] ([xshift=-20pt, yshift=-20pt]current page.south west) -- ([xshift=-20pt, yshift=72pt]current page.south west) -- ([xshift=\bottomleftbox, yshift=36pt]current page.south west) -- ([xshift=\bottomleftbox, yshift=-36pt]current page.south west) -- cycle;
        
            \node[anchor=west, inner sep=0pt] (pic2) at ([xshift=10pt, yshift=24pt]current page.south west) {\includegraphics[height=30pt]{lslm/images/Logo_UFSC.png}};
        
            \node[anchor=west, inner sep=0pt] (pic3) at ([xshift=10pt]pic2.east) {\includegraphics[height=20pt]{lslm/images/EQA_AZUL.png}};
        
            \node[anchor=west, inner sep=0pt] (pic4) at ([xshift=10pt]pic3.east) {\includegraphics[height=20pt]{lslm/images/Petrobras.png}};
        
            \def\outerradius{280.5pt}
            \def\innerradius{279.5pt}
        
            \coordinate (RingCenter) at ([xshift=10pt]current page.west);
        
            \shade[top color=white,bottom color=white,middle color=white,shading angle=90,even odd rule] (RingCenter) circle (\outerradius) (RingCenter) circle (\innerradius);

            \def\circleSize{6pt}
            \shade[top color=white, bottom color=lablightblue, shading angle=45] ([shift={(0:\outerradius)}]RingCenter) circle (\circleSize);
            \shade[top color=white, bottom color=lablightblue, shading angle=45] ([shift={(12:\outerradius)}]RingCenter) circle (\circleSize);
            \shade[top color=white, bottom color=lablightblue, shading angle=45] ([shift={(24:\outerradius)}]RingCenter) circle (\circleSize);
            \shade[top color=white, bottom color=lablightblue, shading angle=45] ([shift={(36:\outerradius)}]RingCenter) circle (\circleSize);
        
            \fill[top color=labdarkblue,bottom color=lablightblue] ([xshift=10pt]current page.west) circle (95pt);
        
            \node[anchor=west, text=white, align=left] at ([xshift=10pt]current page.west) {\Huge \textbf{PD\&I}};
        
            \node[anchor=west, text=white, align=left] at ([xshift=150pt]current page.west) {\Huge \textbf{2026}};
        
            \node[anchor=south west, text=white, align=left, text width=300pt] at ([xshift=320pt]current page.west) {\Huge \textbf{#1}};
        
            \node[anchor=north west, text=white, align=left, text width=300pt] at ([xshift=320pt]current page.west) {\Large #2};
        \end{tikzpicture}
    \end{frame}
    }

    % Slide Construction Macros
    \newcommand{\makeTitleFrame}[1][lslm/images/DefaultCover.png]
    {
        \begin{frame}[plain]
            \begin{tikzpicture}[remember picture, overlay, shift={(current page.south west)}]
                \begin{scope}
                    \titlePageClip
                    \begin{scope}\titlePageFade\end{scope}
                    \begin{scope}[blend mode=multiply, opacity=0.75]
                        \node[anchor=center] at (\rightTextCenter, \contentVerticalLocation){\includegraphics[height=\paperheight]{#1}};
                    \end{scope}
                \end{scope}
                \makeTitleLogos
                \node[anchor=center, text width=\halfTextWidth, align=left, font=\tocFontSize\bfseries, color=white] at (\rightTextCenter, \titleY) {\inserttitle};
                \node[anchor=center, text width=\halfTextWidth, align=left, font=\normalsize\bfseries, color=white] at (\rightTextCenter, \authorY) {\insertauthor};
                \node[anchor=center, text width=\halfTextWidth, align=left, font=\normalsize, color=white] at (\rightTextCenter, \instituteY) {\insertinstitute};
            \end{tikzpicture}
        \end{frame}
    }

    \newcommand{\makeImageBackgroundSlide}[5][0pt]
    {
        \begin{frame}[plain]
            \begin{tikzpicture}[remember picture, overlay, shift={(current page.south west)}]
                % 0. Strictly clip everything to the slide boundaries
                \clip (0pt, 0pt) rectangle (\paperwidth, \paperheight);
                
                % 1. Render the background image with an adjustable x-shift
                \node[anchor=south west, inner sep=0pt, xshift=#1] at (0pt, 0pt) {\includegraphics[height=\paperheight]{#3}};
                
                % 2. Render standard class UI elements
                \makeSlideHeader{#2}{labdarkblue}{labdarkblue}
                \makeFrameNumber{black}
                \makeSlideFooter[false]{lslm/images/Logo_LSLM_horizontal.png}{lslm/images/Logo_UFSC.png}
                
                % 3. Render the main slide content
                \node[anchor=center, inner sep=0pt] at (0.5\paperwidth, \contentVerticalLocation) {\begin{minipage}{\fullTextWidth}\setContentsColor{black}#4\end{minipage}};
                
                % 4. Render the bottom-aligned text centrally in the footer area
                \node[anchor=south, inner sep=0pt] at (0.5\paperwidth, 50pt) {\begin{minipage}{600pt}\centering\setContentsColor{black}#5\end{minipage}};
            \end{tikzpicture}
        \end{frame}
    }

    \newcommand{\makeTableOfContents}
    {
        \begin{frame}[plain]
            \begin{tikzpicture}[remember picture, overlay, shift={(current page.south west)}]
                % 1. Oversized background watermark logo (clipped to slide boundaries)
                \begin{scope}
                    \clip (0pt, 0pt) rectangle (\paperwidth, \paperheight);
                    \node[anchor=center, inner sep=0pt, opacity=0.15] at (0.65\paperwidth, \contentVerticalLocation) {
                        \includegraphics[height=1.5\paperheight]{lslm/images/Logo.png}
                    };
                \end{scope}

                % 2. Standard TOC slide elements
                \makeTitleText{labdarkblue}
                \makeAuthorText{labdarkblue}
                
                \node[anchor=east, inner sep=2pt] (framenum) at (\rightBannerText, \footerVerticalCoordinate) {};               
                \makeSlideFooter[false]{lslm/images/Logo_LSLM_horizontal.png}{lslm/images/Logo_UFSC.png}
                
                \node[anchor=center, font=\tocFontSize\bfseries, color=labdarkblue] at (\rightTextCenter, \contentVerticalLocation) {\lslmAgendaTitle};
                \node[anchor=west, inner sep=0pt] at (\leftMarginBegins, \contentVerticalLocation) {
                    \begin{minipage}{\tocWidth}
                        \setlength{\parskip}{0pt}
                        \offinterlineskip
                        \global\firsttocitemtrue
                        \tableofcontents
                    \end{minipage}
                };
            \end{tikzpicture}
        \end{frame}
        \setcounter{framenumber}{0}
    }

    \newcommand{\makeSlide}[2]
    {
        \begin{frame}[plain]
            \begin{tikzpicture}[remember picture, overlay, shift={(current page.south west)}]
                \makeTitleBanner
                \makeSlideHeader{#1}{white}{white}
                \makeFrameNumber{black}
                \makeSlideFooter[true]{lslm/images/Logo_LSLM_horizontal.png}{lslm/images/Logo_UFSC.png}
                \node[anchor=center, inner sep=0pt] at (0.5\paperwidth, \contentVerticalLocation) {\begin{minipage}{\fullTextWidth}\setContentsColor{black}#2\end{minipage}};
            \end{tikzpicture}
        \end{frame}
    }

    \newcommand{\makeDualSlideCL}[4][50]
    {
        \begin{frame}[plain]
            \begin{tikzpicture}[remember picture, overlay, shift={(current page.south west)}]
                \genericFade{0}{0pt}{0pt}{\dimexpr\paperwidth*#1/100\relax}{\paperheight}
                \makeSlideHeader{#2}{labdarkblue}{white}
                \makeFrameNumber{black}
                \makeSlideFooter[false]{lslm/images/Logo_LSLM_horizontal_white.png}{lslm/images/Logo_UFSC_white.png}
                \makeLeftSlide[\dimexpr\paperwidth*#1/100 - 60pt\relax]{white}{#3}
                \makeRightSlide[\dimexpr 580pt - \paperwidth*#1/100\relax]{black}{#4}
            \end{tikzpicture}
        \end{frame}
    }

    \newcommand{\makeDualSlideCR}[4][50]
    {
        \begin{frame}[plain]
            \begin{tikzpicture}[remember picture, overlay, shift={(current page.south west)}]
                \genericFade{0}{\dimexpr\paperwidth*#1/100\relax}{0pt}{\paperwidth}{\paperheight}
                \makeSlideHeader{#2}{white}{labdarkblue}
                \makeFrameNumber{white}
                \makeSlideFooter[false]{lslm/images/Logo_LSLM_horizontal.png}{lslm/images/Logo_UFSC.png}
                \makeLeftSlide[\dimexpr\paperwidth*#1/100 - 60pt\relax]{black}{#3}
                \makeRightSlide[\dimexpr 580pt - \paperwidth*#1/100\relax]{white}{#4}
            \end{tikzpicture}
        \end{frame}
    }

    \newcommand{\makeDualSlide}[4][50]
    {
        \begin{frame}[plain]
            \begin{tikzpicture}[remember picture, overlay, shift={(current page.south west)}]
                \makeTitleBanner
                \makeSlideHeader{#2}{white}{white}
                \makeFrameNumber{black}
                \makeSlideFooter[true]{lslm/images/Logo_LSLM_horizontal.png}{lslm/images/Logo_UFSC.png}
                \makeLeftSlide[\dimexpr\paperwidth*#1/100 - 60pt\relax]{black}{#3}
                \makeRightSlide[\dimexpr 580pt - \paperwidth*#1/100\relax]{black}{#4}
            \end{tikzpicture}
        \end{frame}
    }

    \newcommand{\makeFinalFrame}
    {
        \begin{frame}[plain]
            \begin{tikzpicture}[remember picture, overlay, shift={(current page.south west)}]
                \begin{scope}
                    \titlePageClip
                    \begin{scope}\titlePageFade\end{scope}
                \end{scope}
                \makeTitleLogos
                \node[anchor=center, text width=\halfTextWidth, align=center, font=\thanksFontSize\bfseries, color=white] at (\rightTextCenter, \contentVerticalLocation) {\lslmThanksText};
                \node[anchor=center, text width=\halfTextWidth, align=center, font=\normalsize\bfseries, color=white] at (\rightTextCenter, \thanksAuthorY) {\insertauthor};
            \end{tikzpicture}
        \end{frame}
    }

    \setbeamercolor{block title}{bg=labdarkblue, fg=white}
    \setbeamercolor{block body}{bg=lablightblue!5, fg=black}
    \setbeamercolor{block title line}{bg=lablightblue}
    
    \setbeamertemplate{block begin}
    {
        \vspace{\medskipamount}
        \ifx\insertblocktitle\@empty
            \begin{tcolorbox}
            [
                colframe=labdarkblue,
                colback=lablightblue!5,
                arc=5pt,
                auto outer arc,
                boxrule=1pt,
                left=1ex,
                right=1ex,
                top=1ex,
                bottom=1ex
            ]
        \else
            \begin{tcolorbox}
            [
                title=\insertblocktitle,
                colframe=labdarkblue,
                colback=lablightblue!5,
                coltitle=white,
                colbacktitle=labdarkblue,
                arc=5pt,
                auto outer arc,
                boxrule=1pt,
                left=1ex,
                right=1ex,
                top=1ex,
                bottom=1ex,
                toptitle=1ex,
                bottomtitle=1ex,
                fonttitle=\Large\bfseries
            ]
        \fi
        \usebeamerfont{block body}
    }

    \setbeamertemplate{block end}
    {
        \end{tcolorbox}
        \vspace{\smallskipamount}
    }

    \newcommand{\makeReferencesSlide}{\makeSlide{\lslmRefsTitle}{\printbibliography}}
\fi

\endinput