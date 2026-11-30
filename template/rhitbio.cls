%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% RHIT Biology Thesis Proposal class
% Formatting infrastructure for the student template. Students normally should
% not edit this file.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{rhitbio}[2026/10/07 RHIT Biology Thesis Proposal]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[11pt]{article}

% -----------------------------------------------------------------------------
% Core packages owned by the template
% -----------------------------------------------------------------------------
\RequirePackage[margin=1in]{geometry}
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage{xcolor}
\RequirePackage{graphicx}
\RequirePackage{float}
\RequirePackage{multirow}
\RequirePackage{tabularx}
\RequirePackage{array}
\RequirePackage{booktabs}
\RequirePackage{enumitem}
\RequirePackage{setspace}
\RequirePackage{caption}
\RequirePackage{natbib}
\RequirePackage{appendix}
\RequirePackage{pdfpages}
\RequirePackage{etoolbox}
\RequirePackage{hyperref}
\RequirePackage[nameinlink,noabbrev]{cleveref}

\graphicspath{{figures/}}

\hypersetup{
  colorlinks=true,
  linkcolor=blue,
  citecolor=blue,
  urlcolor=blue
}

%\captionsetup{font={stretch=1.5}}
% Caption formatting
\captionsetup{
  font={small},
  labelfont={small,bf}
}
\setlength{\parindent}{15pt}
\setlength{\parskip}{0pt}
\setcounter{secnumdepth}{0}

% Genetics-style in-text cross-reference appearance.
% #2 and #3 begin/end the hyperlink, so the entire reference is clickable.
\crefformat{figure}{#2\textbf{Fig.~#1}#3}
\Crefformat{figure}{#2\textbf{Fig.~#1}#3}

\crefformat{table}{#2\textbf{Table~#1}#3}
\Crefformat{table}{#2\textbf{Table~#1}#3}

% -----------------------------------------------------------------------------
% Student metadata
% -----------------------------------------------------------------------------
\newcommand{\@subtitle}{}
\newcommand{\@studentname}{Student Name}
\newcommand{\@studentlastname}{Student}
\newcommand{\@thesisyear}{0000}
\newcommand{\@thesismonth}{May}
\newcommand{\@degree}{Biology}
\newcommand{\@degreeshort}{Bio}
\newcommand{\@advisor}{}

\newcommand{\subtitle}[1]{\gdef\@subtitle{#1}}
\newcommand{\studentname}[1]{\gdef\@studentname{#1}\author{#1}}
\newcommand{\studentlastname}[1]{\gdef\@studentlastname{#1}}
\newcommand{\thesisyear}[1]{\gdef\@thesisyear{#1}}
\newcommand{\thesismonth}[1]{\gdef\@thesismonth{#1}}
\newcommand{\degree}[2]{\gdef\@degree{#1}\gdef\@degreeshort{#2}}
\newcommand{\advisor}[1]{\gdef\@advisor{#1}}

% -----------------------------------------------------------------------------
% Draft instructions
% -----------------------------------------------------------------------------
\newif\ifinstructions
\instructionstrue
\definecolor{RHITInstructionBackground}{RGB}{246,244,232}
\definecolor{RHITInstructionBorder}{RGB}{120,100,35}

\newcommand{\instruction}[1]{%
  \ifinstructions
    \par\medskip
    \noindent
    \begingroup
      \setlength{\fboxsep}{8pt}%
      \fcolorbox{RHITInstructionBorder}{RHITInstructionBackground}{%
        \parbox{\dimexpr\linewidth-2\fboxsep-2\fboxrule\relax}{%
          \textbf{Template instruction.} #1%
        }%
      }%
    \endgroup
    \par\medskip
  \fi
}

\newcommand{\instructionwarning}{%
  \ifinstructions
    \par\vspace{1.5em}
    \begingroup
      \setlength{\fboxsep}{8pt}%
      \fcolorbox{RHITInstructionBorder}{RHITInstructionBackground}{%
        \parbox{0.74\textwidth}{\centering\bfseries
          DRAFT WARNING: Template instructions are still enabled.\\[0.35em]
          Set \texttt{\string\instructionsfalse} in
          \texttt{thesis\_info.tex} before submitting the final proposal.}%
      }%
    \endgroup
    \par
  \fi
}

% -----------------------------------------------------------------------------
% Friendly partial-compilation modes
% -----------------------------------------------------------------------------
\newcommand{\RHITCompileMode}{full}
\newcommand{\compilemode}[1]{\gdef\RHITCompileMode{#1}}

\newcommand{\applycompilemode}{%
  \ifdefstring{\RHITCompileMode}{full}{}{%
  \ifdefstring{\RHITCompileMode}{body}{%
    \includeonly{content/introduction,content/materials_methods,content/results,content/discussion,template/bibliography,content/appendices}%
  }{%
  \ifdefstring{\RHITCompileMode}{introduction}{%
    \includeonly{content/introduction}%
  }{%
  \ifdefstring{\RHITCompileMode}{methods}{%
    \includeonly{content/materials_methods}%
  }{%
  \ifdefstring{\RHITCompileMode}{results}{%
    \includeonly{content/results}%
  }{%
  \ifdefstring{\RHITCompileMode}{discussion}{%
    \includeonly{content/discussion}%
  }{%
  \ifdefstring{\RHITCompileMode}{appendices}{%
    \includeonly{content/appendices}%
  }{%
    \ClassWarning{rhitbio}{Unknown compile mode `\RHITCompileMode'. Compiling the full document}%
  }}}}}}}%
}

% -----------------------------------------------------------------------------
% Title and abstract formatting
% -----------------------------------------------------------------------------
\renewcommand{\maketitle}{%
  \thispagestyle{empty}%
  \begin{center}
    \doublespacing
    \vspace*{\fill}
    {\Large \bfseries\@title\par}
    \ifstrempty{\@subtitle}{}{\vspace{0.35em}{\bfseries\@subtitle\par}}
    \vspace{1.5em}
    A Thesis\par
    {\small \textit{Submitted to the Faculty of}}\par
    Rose-Hulman Institute of Technology\par
    {\small \textit{by}}\par
    {\large \textbf{\@studentname}}\par
    {\small \textit{In Partial Fulfillment of the Requirements for the Degree of}}\par
    Bachelor of Science in \@degree\par
    \@thesismonth\ \@thesisyear\par
    \instructionwarning
    \vspace*{\fill}
    \copyright\ \@thesisyear\ \@studentname
  \end{center}
  \clearpage
}

\newcommand{\abstractpreamble}{%
  \noindent
  \@studentlastname, \@studentname\\
  B.S. \@degreeshort, Rose-Hulman Institute of Technology\\
  \@thesismonth\ \@thesisyear\\
  \@title\ifstrempty{\@subtitle}{}{:\ \@subtitle}\\
  \ifstrempty{\@advisor}{}{Thesis Advisor: \@advisor\\}
  \medskip
}

\renewenvironment{abstract}
  {\begin{center}\bfseries\abstractname\end{center}\doublespacing}
  {\par}

% -----------------------------------------------------------------------------
% Proposal-specific table environments
% -----------------------------------------------------------------------------
\newenvironment{timeline}{%
  \par\medskip\noindent
  \renewcommand{\arraystretch}{1.2}%
  \tabularx{\linewidth}{>{\bfseries}p{0.24\linewidth}X}
  \toprule
  Time period & Planned work \\
  \midrule
}{%
  \bottomrule
  \endtabularx
  \par\medskip
}

\newenvironment{budget}{%
  \par\medskip\noindent
  \renewcommand{\arraystretch}{1.2}%
  \tabularx{\linewidth}{X X >{\raggedleft\arraybackslash}p{0.18\linewidth}}
  \toprule
  Item & Purpose & Estimated cost \\
  \midrule
}{%
  \bottomrule
  \endtabularx
  \par\medskip
}

% -----------------------------------------------------------------------------
% Useful warnings for unfinished template metadata
% -----------------------------------------------------------------------------
\AtBeginDocument{%
  \ifdefstring{\@title}{A Thesis About Biology Stuff \& Other Things}{%
    \ClassWarning{rhitbio}{The default thesis title is still present}%
  }{}%
  \ifdefstring{\@studentname}{First Middle Last}{%
    \ClassWarning{rhitbio}{The default student name is still present}%
  }{}%
}
