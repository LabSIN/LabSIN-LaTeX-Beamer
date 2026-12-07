\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{lslmpresentation}[LabSIN Presentation Class Wrapper]

% Pass standard Beamer or custom options (like 'hd') to the base class
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{lslm-base}}
\ProcessOptions\relax

% Hardcode the presentation option
\LoadClass[presentation]{lslm-base}