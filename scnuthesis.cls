\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{scnuthesis}[2026/08/27 SCNU 0854 professional master thesis class]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax

\LoadClass[UTF8,a4paper,zihao=-4,openright]{ctexbook}

\RequirePackage{iftex}
\ifXeTeX\else
  \ClassError{scnuthesis}{This template requires XeLaTeX}{Compile with XeLaTeX on Overleaf or locally.}
\fi

\RequirePackage{fontspec}
\RequirePackage{xeCJK}
\RequirePackage{geometry}
\RequirePackage{setspace}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{titletoc}
\RequirePackage{caption}
\RequirePackage{booktabs}
\RequirePackage{tabularx}
\RequirePackage{longtable}
\RequirePackage{array}
\RequirePackage{amsmath,amssymb,bm}
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{enumitem}
\RequirePackage{hyperref}
\RequirePackage[backend=biber,style=gb7714-2015,sorting=none,gbnamefmt=lowercase]{biblatex}

\defaultfontfeatures{Ligatures=TeX}
\IfFontExistsTF{Times New Roman}{\setmainfont{Times New Roman}}{\setmainfont{TeX Gyre Termes}}
\IfFontExistsTF{Arial}{\setsansfont{Arial}}{\setsansfont{TeX Gyre Heros}}
\IfFontExistsTF{Courier New}{\setmonofont{Courier New}}{\setmonofont{TeX Gyre Cursor}}

\IfFontExistsTF{SimSun}{
  \setCJKmainfont[BoldFont=SimHei,ItalicFont=KaiTi]{SimSun}
  \setCJKsansfont{SimHei}
  \setCJKmonofont{FangSong}
  \setCJKfamilyfont{zhsong}{SimSun}
  \setCJKfamilyfont{zhhei}{SimHei}
  \setCJKfamilyfont{zhkai}{KaiTi}
  \setCJKfamilyfont{zhfs}{FangSong}
}{
  \IfFontExistsTF{Noto Serif CJK SC}{
    \setCJKmainfont[BoldFont=Noto Sans CJK SC,ItalicFont=FandolKai-Regular]{Noto Serif CJK SC}
    \setCJKsansfont{Noto Sans CJK SC}
    \setCJKmonofont{FandolFang-Regular}
    \setCJKfamilyfont{zhsong}{Noto Serif CJK SC}
    \setCJKfamilyfont{zhhei}{Noto Sans CJK SC}
    \setCJKfamilyfont{zhkai}{FandolKai-Regular}
    \setCJKfamilyfont{zhfs}{FandolFang-Regular}
  }{
    \setCJKmainfont[BoldFont=FandolHei-Regular,ItalicFont=FandolKai-Regular]{FandolSong-Regular}
    \setCJKsansfont{FandolHei-Regular}
    \setCJKmonofont{FandolFang-Regular}
    \setCJKfamilyfont{zhsong}{FandolSong-Regular}
    \setCJKfamilyfont{zhhei}{FandolHei-Regular}
    \setCJKfamilyfont{zhkai}{FandolKai-Regular}
    \setCJKfamilyfont{zhfs}{FandolFang-Regular}
  }
}

\newcommand{\song}{\CJKfamily{zhsong}}
\newcommand{\hei}{\CJKfamily{zhhei}}
\newcommand{\kai}{\CJKfamily{zhkai}}
\newcommand{\fs}{\CJKfamily{zhfs}}
\providecommand{\upcite}{}
\renewcommand{\upcite}[1]{\textsuperscript{\cite{#1}}}
\newcommand{\scnu@captionfont}{\hei\zihao{-4}}

\geometry{
  a4paper,
  top=2.5cm,
  bottom=2.5cm,
  left=2.5cm,
  right=2.5cm,
  headheight=1.0cm,
  headsep=0.5cm,
  footskip=1.5cm
}
\onehalfspacing
\setlength{\parindent}{2em}
\setlength{\parskip}{0pt}

\ctexset{
  chapter = {
    format = \centering\hei\zihao{-2},
    name = {},
    number = \arabic{chapter},
    aftername = \quad,
    beforeskip = 24pt,
    afterskip = 18pt,
    fixskip = true
  },
  section = {
    format = \raggedright\hei\zihao{-3},
    aftername = \quad,
    beforeskip = 18pt,
    afterskip = 9pt
  },
  subsection = {
    format = \raggedright\hei\zihao{4},
    aftername = \quad,
    beforeskip = 12pt,
    afterskip = 6pt
  },
  subsubsection = {
    format = \raggedright\hei\zihao{-4},
    aftername = \quad
  }
}

\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{3}
\numberwithin{figure}{chapter}
\numberwithin{table}{chapter}
\numberwithin{equation}{chapter}
\renewcommand{\thefigure}{\thechapter.\arabic{figure}}
\renewcommand{\thetable}{\thechapter.\arabic{table}}
\renewcommand{\theequation}{\thechapter-\arabic{equation}}

\DeclareCaptionFont{scnuxiaosihei}{\scnu@captionfont}
\captionsetup{
  font=scnuxiaosihei,
  labelsep=quad,
  justification=centering,
  singlelinecheck=false
}
\captionsetup[figure]{position=bottom}
\captionsetup[table]{position=top}
\renewcommand{\figurename}{图}
\renewcommand{\tablename}{表}

\hypersetup{
  colorlinks=true,
  linkcolor=black,
  citecolor=black,
  urlcolor=black,
  pdfborder={0 0 0}
}

% 个人信息及中英文定稿年月均由 thesis_info.tex 单独提供。
\newcommand{\scnu@titlecn}{}
\newcommand{\scnu@titleen}{}
\newcommand{\scnu@author}{}
\newcommand{\scnu@studentid}{}
\newcommand{\scnu@major}{}
\newcommand{\scnu@direction}{}
\newcommand{\scnu@school}{}
\newcommand{\scnu@supervisor}{}
\newcommand{\scnu@cosupervisor}{}
\newcommand{\scnu@datecn}{}
\newcommand{\scnu@dateen}{}
\newcommand{\scnu@classification}{}
\newcommand{\scnu@udc}{}
\newcommand{\scnu@secret}{公开}
\newcommand{\scnu@authoren}{}
\newcommand{\scnu@supervisoren}{}
\newcommand{\scnu@majoren}{}
\newcommand{\scnu@directionen}{}
\newcommand{\scnu@schoolen}{}
\newcommand{\thesisauthoren}[1]{\renewcommand{\scnu@authoren}{#1}}
\newcommand{\supervisoren}[1]{\renewcommand{\scnu@supervisoren}{#1}}
\newcommand{\majoren}[1]{\renewcommand{\scnu@majoren}{#1}}
\newcommand{\researchdirectionen}[1]{\renewcommand{\scnu@directionen}{#1}}
\newcommand{\schoolnameen}[1]{\renewcommand{\scnu@schoolen}{#1}}
\newcommand{\coverbreak}{}

\newcommand{\thesistitlecn}[1]{\renewcommand{\scnu@titlecn}{#1}}
\newcommand{\thesistitleen}[1]{\renewcommand{\scnu@titleen}{#1}}
\newcommand{\thesisauthor}[1]{\renewcommand{\scnu@author}{#1}}
\newcommand{\studentid}[1]{\renewcommand{\scnu@studentid}{#1}}
\newcommand{\major}[1]{\renewcommand{\scnu@major}{#1}}
\newcommand{\researchdirection}[1]{\renewcommand{\scnu@direction}{#1}}
\newcommand{\schoolname}[1]{\renewcommand{\scnu@school}{#1}}
\newcommand{\supervisor}[1]{\renewcommand{\scnu@supervisor}{#1}}
\newcommand{\cosupervisor}[1]{\renewcommand{\scnu@cosupervisor}{#1}}
\newcommand{\datecn}[1]{\renewcommand{\scnu@datecn}{#1}}
\newcommand{\dateen}[1]{\renewcommand{\scnu@dateen}{#1}}
\newcommand{\classification}[1]{\renewcommand{\scnu@classification}{#1}}
\newcommand{\udc}[1]{\renewcommand{\scnu@udc}{#1}}
\newcommand{\secretlevel}[1]{\renewcommand{\scnu@secret}{#1}}

\newcommand{\makethesistitle}{%
  \begingroup
  % 横线及标签均在版心内。各行以实测字高排版，避免表格行距随正文放大。
  \newcommand{\scnu@centerline}[1]{\hbox to \textwidth{\hfil##1\hfil}}%
  \newcommand{\scnu@emptydate}{}%
  \newcommand{\scnu@field}[2]{%
    \lower\dimexpr2.3mm+.4pt\relax\vbox{\hbox to ##1{\hfil\vrule width0pt height5mm depth1.7mm##2\hfil}%
          \kern.6mm\hrule height.4pt}}%
  \newcommand{\scnu@cnrow}[2]{%
    \scnu@centerline{\makebox[52mm][s]{##1}：\hskip2mm\scnu@field{88mm}{##2}}%
    \kern2.4mm}%
  \newcommand{\scnu@enrow}[2]{%
    \scnu@centerline{\makebox[46mm][l]{\bfseries ##1}\hskip3mm%
      \scnu@field{101mm}{##2}}\kern4mm}%
  \newcommand{\scnu@titlerule}{\par\kern1.8mm\hrule height.4pt}%
  \renewcommand{\coverbreak}{\scnu@titlerule\kern4mm\nointerlineskip}%
  \begin{titlepage}
    \thispagestyle{empty}%
    \song\zihao{4}%
    \vbox to \textheight{%
      \offinterlineskip\kern1mm
      \scnu@centerline{\makebox[80mm][l]{分类号：\scnu@classification}%
                       \makebox[60mm][l]{密级：\scnu@secret}}%
      \kern3mm
      \scnu@centerline{\makebox[80mm][l]{UDC：\scnu@udc}%
                       \makebox[60mm][l]{学号：\scnu@studentid}}%
      \vfil
      \scnu@centerline{\IfFileExists{figures/title.pdf}%
        {\includegraphics[width=93mm]{figures/title.pdf}}%
        {\hei\zihao{1}华南师范大学}}%
      \kern1.8mm
      \scnu@centerline{\zihao{3}\bfseries\itshape South China Normal University}%
      \kern9mm
      \scnu@centerline{\song\zihao{-0}硕\hskip.40em 士\hskip.40em 学\hskip.40em 位\hskip.40em 论\hskip.40em 文}%
      \kern4mm
      \scnu@centerline{\song\zihao{-2}（专业学位）}%
      \vfil
      \vbox{\hsize=\textwidth\centering\hei\zihao{2}%
        \scnu@titlecn\scnu@titlerule}%
      \vfil
      \scnu@cnrow{学\hfill 位\hfill 申\hfill 请\hfill 人}{\scnu@author}%
      \scnu@cnrow{学\hfill 科\hfill 专\hfill 业}{\scnu@major}%
      \scnu@cnrow{论\hfill 文\hfill 研\hfill 究\hfill 方\hfill 向}{\scnu@direction}%
      \scnu@cnrow{所\hfill 在\hfill 学\hfill 院}{\scnu@school}%
      \scnu@cnrow{导\hfill 师\hfill 姓\hfill 名\hfill 及\hfill 职\hfill 称}{\scnu@supervisor}%
      \scnu@cnrow{校外（行业）导师姓名}{\scnu@cosupervisor}%
      \vfil
      \scnu@centerline{\ifx\scnu@datecn\scnu@emptydate
          \underline{\hspace{22mm}}年\quad\underline{\hspace{12mm}}月%
        \else\scnu@datecn\fi}%
      \kern5mm
    }%
  \end{titlepage}
  \cleardoublepage
  \begin{titlepage}
    \thispagestyle{empty}%
    \zihao{4}%
    \vbox to \textheight{%
      \offinterlineskip
      \kern20mm
      \scnu@centerline{\zihao{2}\bfseries South China Normal University}%
      \kern16mm
      \scnu@centerline{\zihao{-2}\bfseries A Dissertation Submitted for the Degree of Master}%
      \vfil
      \vbox{\hsize=\textwidth\centering\zihao{2}\bfseries
        \scnu@titleen\scnu@titlerule}%
      \vfil
      \scnu@enrow{Supervisor:}{\scnu@supervisoren}%
      \scnu@enrow{Candidate:}{\scnu@authoren}%
      \scnu@enrow{Major:}{\scnu@majoren}%
      \scnu@enrow{Research direction:}{\scnu@directionen}%
      \scnu@enrow{Department/School:}{\shortstack[c]{\scnu@schoolen}}%
      \vfil
      \scnu@centerline{\ifx\scnu@dateen\scnu@emptydate
          \scnu@field{52mm}{}%
        \else\scnu@dateen\fi}%
      \kern16mm
    }%
  \end{titlepage}
  \cleardoublepage
  \endgroup
}

\fancypagestyle{scnumain}{%
  \fancyhf{}
  \fancyhead[CO]{\song\zihao{5}\scnu@titlecn}
  \fancyhead[CE]{\song\zihao{5}华南师范大学硕士学位论文}
  \fancyfoot[C]{\song\zihao{5}\thepage}
  \renewcommand{\headrulewidth}{1.5pt}
}

\fancypagestyle{plain}{%
  \fancyhf{}
  \fancyfoot[C]{\song\zihao{5}\thepage}
  \renewcommand{\headrulewidth}{0pt}
}

\newcommand{\frontchapter}[1]{%
  \chapter*{#1}
  \addcontentsline{toc}{chapter}{#1}
}
