# /books.json istegi icin tum kitaplari json dizisi olarak doner
json.array! @books, partial: "books/book", as: :book
