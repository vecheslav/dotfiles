; Highlights for Sui Move (grammar: MystenLabs/sui external-crates/move/tooling/tree-sitter)
; Uses standard nvim-treesitter captures. Later patterns take precedence.

; Identifiers (fallbacks)
(identifier) @variable

(variable_identifier) @variable

; Constants by naming convention (EErrorCode, MAX_VALUE); overridden by type/call positions below
((identifier) @constant
  (#lua-match? @constant "^E[A-Z]%w*$"))

((identifier) @constant
  (#lua-match? @constant "^[A-Z][A-Z0-9_]+$"))

; Types
(primitive_type) @type.builtin

(type_parameter_identifier) @type

(apply_type
  (module_access
    member: (identifier) @type))

((apply_type
  (module_access
    member: (identifier) @type.builtin))
  (#eq? @type.builtin "vector"))

(struct_identifier) @type

(enum_identifier) @type

(ability) @type.qualifier

; Modules
(module_identifier) @module

(module_identity
  address: (module_identifier) @module)

; Constants
(constant_identifier) @constant

; Fields
(field_identifier) @variable.member

(dot_expression
  access: (name_expression
    access: (module_access
      member: (identifier) @variable.member)))

; Functions
(function_identifier) @function

(macro_function_definition
  name: (function_identifier) @function.macro)

(native_function_definition
  name: (function_identifier) @function)

(call_expression
  (name_expression
    access: (module_access
      member: (identifier) @function.call)))

(macro_call_expression
  access: (macro_module_access
    access: (module_access
      member: (identifier) @function.macro)))

(macro_call_expression
  access: (macro_module_access
    "!" @function.macro))

; Parameters
(function_parameter
  name: (variable_identifier) @variable.parameter)

(lambda_binding
  bind: (bind_var
    (variable_identifier) @variable.parameter))

; Macro parameters ($f)
(module_access
  "$" @variable.parameter
  (identifier) @variable.parameter)

; Packs / unpacks / enum variants
(pack_expression
  (name_expression
    access: (module_access
      member: (identifier) @type)))

(bind_unpack
  (name_expression
    access: (module_access
      member: (identifier) @type)))

(variant
  variant_name: (variant_identifier) @constructor)

(variant_identifier) @constructor

; Enum::Variant
(name_expression
  access: (module_access
    module: (module_identifier) @type
    member: (identifier) @constructor)
  (#lua-match? @type "^[A-Z]"))

; Uses
(use_member
  member: (identifier) @type
  (#lua-match? @type "^[A-Z]"))

((use_member
  member: (identifier) @module.builtin)
  (#eq? @module.builtin "Self"))

(use_member
  alias: (identifier) @type)

(use_module
  alias: (module_identifier) @module)

; Self in paths
((identifier) @variable.builtin
  (#eq? @variable.builtin "self"))

; Labels
(label
  "'" @label
  (identifier) @label)

; Annotations / attributes (#[test], #[error], ...)
(annotation
  "#[" @attribute
  "]" @attribute)

(annotation_item
  (annotation_expr
    name: (identifier) @attribute))

; Literals
(num_literal) @number

(bool_literal) @boolean

(address_literal) @constant.builtin

(hex_string_literal) @string.special

(byte_string_literal) @string

(string_literal) @string

; Comments
[
  (line_comment)
  (block_comment)
] @comment @spell

((line_comment) @comment.documentation
  (#lua-match? @comment.documentation "^///[^/]"))

((line_comment) @comment.documentation
  (#lua-match? @comment.documentation "^///$"))

((block_comment) @comment.documentation
  (#lua-match? @comment.documentation "^/[*][*][^*].*[*]/$"))

; Keywords
[
  "module"
  "struct"
  "enum"
  "const"
  "has"
  "friend"
  "phantom"
  "address"
] @keyword

"fun" @keyword.function

"macro" @keyword.function

"use" @keyword.import

[
  "public"
  "package"
  "entry"
  "native"
  "mut"
] @keyword.modifier

(mut_ref) @keyword.modifier

"let" @keyword

[
  "if"
  "else"
  "match"
] @keyword.conditional

[
  "while"
  "loop"
  "break"
  "continue"
] @keyword.repeat

"return" @keyword.return

"abort" @keyword.exception

[
  "move"
  "copy"
  "as"
] @keyword.operator

((identifier) @keyword
  (#eq? @keyword "extend")
  (#has-ancestor? @keyword module_extension_definition))

; Builtin types / abilities given as keywords
[
  "u8"
  "u16"
  "u32"
  "u64"
  "u128"
  "u256"
  "bool"
  "signer"
] @type.builtin

; Operators
[
  (binary_operator)
  (unary_op)
  "="
  "=>"
  "->"
  "@"
  "&"
  "*"
  ".."
] @operator

; Punctuation
[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(type_arguments
  [
    "<"
    ">"
  ] @punctuation.bracket)

(type_parameters
  [
    "<"
    ">"
  ] @punctuation.bracket)

"vector[" @function.builtin

[
  ","
  ";"
  ":"
  "::"
  "."
] @punctuation.delimiter

"|" @punctuation.bracket
