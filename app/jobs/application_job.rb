# arka planda calisacak is (job) siniflarinin kalitim aldigi temel sinif (su an proje icinde job kullanilmiyor)
class ApplicationJob < ActiveJob::Base
  # deadlock olusan job'lari otomatik tekrar denemek icin (su an kapali)
  # retry_on ActiveRecord::Deadlocked

  # ilgili kayit artik yoksa job'u sessizce iptal etmek icin (su an kapali)
  # discard_on ActiveJob::DeserializationError
end
