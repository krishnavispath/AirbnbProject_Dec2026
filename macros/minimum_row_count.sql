{% test minimum_row_count(model, min_rows) %}
    select *
    from {{ model }}
    where (select count(*) from {{ model }}) < {{ min_rows }}
{% endtest %}