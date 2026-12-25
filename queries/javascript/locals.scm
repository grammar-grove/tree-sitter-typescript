; Copied from https://github.com/grammar-grove/tree-sitter-javascript (queries/locals.scm)
; at 28351cd36048b3d21fdd3312e2b807a08e4ee840. MIT license, see ../../LICENSE.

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
