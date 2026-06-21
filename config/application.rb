# uygulamanin baslangic ayarlarini yukler
require_relative "boot"

require "rails/all"

# Gemfile'da tanimli gem'leri (ortama gore: test, development, production) yukler
Bundler.require(*Rails.groups)

# tum uygulamanin ana yapilandirma sinifi
module LibraryLoanTracker
  class Application < Rails::Application
    # bu rails versiyonu icin varsayilan ayarlari kullan
    config.load_defaults 8.1

    # lib klasoru altinda otomatik yuklenmesini istemedigimiz alt klasorler
    config.autoload_lib(ignore: %w[assets tasks])

    # ortama ozel ayarlar config/environments altindaki dosyalarda tanimlanir
    # (development.rb, production.rb, test.rb)
    #
    # config.time_zone = "Central Time (US & Canada)"
    # config.eager_load_paths << Rails.root.join("extras")
  end
end
