[
  (block)
  (named_fields)
  (positional_fields)
  (enum_variants)
  (field_initialize_list)
  (use_module_members)
  (match_expression)
  (arg_list)
  (function_parameters)
  (vector_expression)
  (bind_named_fields)
  (bind_positional_fields)
] @indent.begin

(module_definition
  module_body: (module_body
    "{")) @indent.begin

[
  "}"
  ")"
  "]"
] @indent.branch @indent.end

[
  (line_comment)
  (block_comment)
] @indent.auto
