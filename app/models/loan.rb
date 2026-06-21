# Odunc kaydi modeli - bir kitabin bir uyeye ne zaman verildigini takip eder
class Loan < ApplicationRecord
  belongs_to :book
  belongs_to :member

  validates :loan_date, presence: true
  validates :due_date, presence: true
  # bu validasyon sadece kayit olusturulurken calisir, guncellemede tekrar kontrol etmiyoruz
  validate :book_must_be_available, on: :create

  # henuz iade edilmemis (returned_at bos olan) kayitlar
  scope :active, -> { where(returned_at: nil) }
  # aktif olup teslim tarihi gecmis kayitlar
  scope :overdue, -> { active.where("due_date < ?", Date.current) }

  # iade edilmis mi kontrolu
  def returned?
    returned_at.present?
  end

  # iade edilmemis ve teslim tarihi gecmis mi kontrolu
  def overdue?
    !returned? && due_date < Date.current
  end

  # kitabi iade edildi olarak isaretle
  def return!
    update(returned_at: Time.current)
  end

  private

  # bir kitap ayni anda sadece bir kisiye odunc verilebilir,
  # bu yuzden kitabin baska aktif bir odunc kaydi varsa yeni kayit reddedilir
  def book_must_be_available
    return if book.nil?

    if book.loans.active.where.not(id: id).exists?
      errors.add(:book, "şu anda başka bir üye tarafından ödünç alınmış durumda")
    end
  end
end
