{% macro md5_gen_id(columns_lst) %}

{%set fields = [] %}
{% for i in columns_lst %}
{% do fields.append("coalesce(cast("~i~" as varchar),'NA')")%}

{% endfor %}

md5({{fields | join ("|| '-' || ")}})

{% endmacro %}