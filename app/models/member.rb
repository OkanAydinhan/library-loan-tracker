# Uye modeli - kutuphaneye kayitli her bir kullaniciyi temsil eder
class Member < ApplicationRecord
  # uye silinirse ona ait odunc kayitlari da silinsin
  has_many :loans, dependent: :destroy

  validates :name, presence: true
  # ayni e-posta ile iki uye olusturulamaz
  validates :email, presence: true, uniqueness: true
end
