RHIT BIOLOGY THESIS PROPOSAL TEMPLATE

Most students should work in these files:
  thesis_info.tex
  references.bib
  content/abstract.tex
  content/dedication.tex
  content/frontmatter_lists.tex
  content/introduction.tex
  content/materials_methods.tex
  content/results.tex
  content/discussion.tex
  content/appendices.tex
  figures/

Use user_preamble.tex only when you need an additional package or custom command.
Files in template/ folder control formatting and normally should not be edited.

DRAFTING
Set \instructionstrue in thesis_info.tex to display template guidance.
Set \instructionsfalse before submitting a final proposal.

PARTIAL COMPILATION
Set \compilemode{...} in thesis_info.tex. Supported modes are:
  full, body, introduction, methods, predictions, timeline-budget, appendices

Compile the full document at least once before relying on cross-references in a
partial compile. LaTeX stores reference and counter information in auxiliary
files produced by the full compile.
