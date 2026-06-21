# bir odunc kaydinin json'da hangi alanlarla gosterilecegini tanimlar
json.extract! loan, :id, :book_id, :member_id, :loan_date, :due_date, :returned_at, :created_at, :updated_at
json.url loan_url(loan, format: :json)
