# e-posta gonderen siniflarinin kalitim aldigi temel sinif (su an proje icinde mail gonderimi kullanilmiyor)
class ApplicationMailer < ActionMailer::Base
  default from: "from@example.com"
  layout "mailer"
end
