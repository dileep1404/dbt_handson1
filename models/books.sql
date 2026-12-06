with src as (
    select coalesce(books_raw:availability,'NA') as book_availability
    from {{ source('raw_dl2_data','books_dl2')}}
)

select * from src