# test ve demo amacli ornek kitap, uye ve odunc kayitlari olusturur
books = [
  { title: "1984", author: "George Orwell" },
  { title: "Suç ve Ceza", author: "Fyodor Dostoyevski" },
  { title: "Yüzüklerin Efendisi", author: "J.R.R. Tolkien" },
  { title: "Sapiens", author: "Yuval Noah Harari" }
].map { |attrs| Book.find_or_create_by!(title: attrs[:title]) { |b| b.author = attrs[:author] } }

members = [
  { name: "Ahmet Yılmaz", email: "ahmet@example.com" },
  { name: "Elif Kaya", email: "elif@example.com" },
  { name: "Mert Demir", email: "mert@example.com" }
].map { |attrs| Member.find_or_create_by!(email: attrs[:email]) { |m| m.name = attrs[:name] } }

# bu kayit kasten gecmis bir teslim tarihiyle olusturuldu, "gecikmis" durumunu test etmek icin
Loan.find_or_create_by!(book: books[0], member: members[0]) do |loan|
  loan.loan_date = 10.days.ago.to_date
  loan.due_date = 4.days.ago.to_date
end

# bu kayit ise hala suresi gecmemis aktif bir odunc ornegi
Loan.find_or_create_by!(book: books[1], member: members[1]) do |loan|
  loan.loan_date = 2.days.ago.to_date
  loan.due_date = 12.days.from_now.to_date
end

puts "Seed verisi yüklendi: #{Book.count} kitap, #{Member.count} üye, #{Loan.count} ödünç kaydı."
