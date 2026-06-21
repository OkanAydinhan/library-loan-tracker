# /loans.json istegi icin tum odunc kayitlarini json dizisi olarak doner
json.array! @loans, partial: "loans/loan", as: :loan
