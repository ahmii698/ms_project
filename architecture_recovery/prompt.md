You are helping recover the functional architecture of a React + Laravel web application.
Below is an EVIDENCE PACKAGE: for each component (controller file, model file, routed frontend page) it lists
route paths, methods, models, query-builder tables, code comments, response messages, and the API endpoints each page calls.

TASK: group ALL components into functional modules (feature areas) based only on demonstrated responsibility.
RULES:
1. Use only the evidence given. Do not invent components or relationships.
2. Every component must be assigned to exactly one module. Choose your own module names.
3. For each module return: name, members (component ids), evidence (short), confidence (high/medium/low).
4. Return a list "uncertain" of components whose assignment you are unsure about, with the reason.
5. Return a list "verify" of relationships that a human should check in the source.
Return JSON only.

EVIDENCE PACKAGE:
<contents of evidence_package.md>
