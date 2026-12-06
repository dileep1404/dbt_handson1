with cte as (
    select 
    {{my_new_project.md5_gen_id(['book_category','book_description'])}} as MD5_ID,
    Book_availability,
    book_category,
    book_description

    from {{ref('books')}}
)

select * from cte