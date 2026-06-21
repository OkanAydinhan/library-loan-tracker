# bir kitabin json'da hangi alanlarla gosterilecegini tanimlar (isbn artik yok)
json.extract! book, :id, :title, :author, :created_at, :updated_at
json.url book_url(book, format: :json)
