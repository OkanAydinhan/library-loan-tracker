# bu dosyayi degistirirsen sunucuyu yeniden baslatman gerekir

# bu kelimelerle eslesen parametreler log dosyalarinda gizlenir (ornek: email, sifre)
# Member modelindeki email alani bu sayede loglarda acik gorunmez
Rails.application.config.filter_parameters += [
  :passw, :email, :secret, :token, :_key, :crypt, :salt, :certificate, :otp, :ssn, :cvv, :cvc
]
