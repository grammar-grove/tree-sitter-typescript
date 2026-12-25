; Copied from https://github.com/grammar-grove/tree-sitter-javascript (queries/locals.scm)
; at d780f6d20f489d89885dff753bae677fd0471ea6. MIT license, see ../../LICENSE.

; Scopes
;-------

[
  (statement_block)
  (function_expression)
  (arrow_function)
  (function_declaration)
  (method_definition)
] @local.scope

; Definitions
;------------

(pattern/identifier) @local.definition

(variable_declarator
  name: (identifier) @local.definition)

; References
;------------

(identifier) @local.reference
