# uygulama acilirken ilk calisan dosya, gem'leri ve hizlandirma araclarini ayarlar
ENV["BUNDLE_GEMFILE"] ||= File.expand_path("../Gemfile", __dir__)

require "bundler/setup" # Gemfile'daki gem'leri kullanima hazirlar
require "bootsnap/setup" # acilis suresini hizlandirmak icin onbellekleme yapar
