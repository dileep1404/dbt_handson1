with src as (
    select 
    coalesce(books_raw:availability,'NA') as book_availability,
    coalesce(books_raw:category,'NA') as book_category,
    coalesce(books_raw:description,'NA') as book_description
    from {{ source('raw_dl2_data','books_dl2')}}
)

select * from src