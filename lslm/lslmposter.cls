\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{lslmposter}[LabSIN Poster Class Wrapper]

% Pass standard poster options (like 'landscape') to the base class
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{lslm-base}}
\ProcessOptions\relax

% Hardcode the poster option
\LoadClass[poster]{lslm-base}