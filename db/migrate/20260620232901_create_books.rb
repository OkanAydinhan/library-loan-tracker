# kitaplar tablosunu olusturur
# not: isbn alani sonradan kaldirildi, bkz. remove_isbn_from_books migration'i
class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :title
      t.string :author
      t.string :isbn

      t.timestamps
    end
  end
end
