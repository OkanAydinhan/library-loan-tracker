# Rack tabanli sunucularin (Puma vb.) uygulamayi baslatmak icin kullandigi dosya

require_relative "config/environment"

run Rails.application
Rails.application.load_server
