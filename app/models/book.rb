# Kitap modeli - kutuphanedeki her bir kitabi temsil eder
class Book < ApplicationRecord
  # kitap silinirse ona ait odunc kayitlari da silinsin
  has_many :loans, dependent: :destroy

  validates :title, presence: true
  validates :author, presence: true

  # kitabin su anda aktif (iade edilmemis) bir odunc kaydi var mi
  def currently_on_loan?
    loans.active.exists?
  end
end
