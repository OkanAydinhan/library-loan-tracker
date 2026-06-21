# tum controller'larin kalitim aldigi ana controller
class ApplicationController < ActionController::Base
  # sadece modern tarayicilara izin verir (webp, web push, import maps vb. destekleyen)
  allow_browser versions: :modern

  # importmap degisirse html yanitlarinin cache'i (etag) gecersiz sayilir
  stale_when_importmap_changes
end
