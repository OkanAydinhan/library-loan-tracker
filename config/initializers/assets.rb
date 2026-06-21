# bu dosyayi degistirirsen sunucuyu yeniden baslatman gerekir

# asset (statik dosya) versiyonu - tum asset'lerin cache'ini gecersiz kilmak icin degistirilebilir
Rails.application.config.assets.version = "1.0"

# ek asset klasorlerini yukleme yoluna ekler
# Rails.application.config.assets.paths << Emoji.images_path
Rails.application.config.assets.paths << Rails.root.join("node_modules/bootstrap-icons/font")
