{% macro safe_to_number(column_name, precision=18, scale=2) -%}
    try_to_decimal({{ column_name }}, {{ precision }}, {{ scale }})
{%- endmacro %}
