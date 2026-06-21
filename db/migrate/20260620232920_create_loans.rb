# odunc kayitlari tablosu - hangi kitabin hangi uyeye ne zaman verildigini tutar
class CreateLoans < ActiveRecord::Migration[8.1]
  def change
    create_table :loans do |t|
      t.references :book, null: false, foreign_key: true
      t.references :member, null: false, foreign_key: true
      t.date :loan_date
      t.date :due_date
      # bos ise kitap henuz iade edilmemis demektir
      t.datetime :returned_at

      t.timestamps
    end
  end
end
