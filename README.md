# Kütüphane Ödünç Takip Sistemi

Bu proje, bir kütüphanedeki kitapların üyelere ödünç verilme sürecini takip etmek için geliştirilmiş basit bir web uygulamasıdır. Ruby on Rails framework'ü kullanılarak hazırlanmıştır.

## Projenin Amacı

Uygulama üç temel varlık üzerine kuruludur:

- **Kitap (Book):** Kütüphanedeki her bir kitabı temsil eder (başlık, yazar).
- **Üye (Member):** Kitap ödünç alabilen kullanıcıları temsil eder (ad, e-posta).
- **Ödünç Kaydı (Loan):** Hangi kitabın hangi üyeye hangi tarihte verildiğini ve ne zaman iade edileceğini/edildiğini tutar.

Bu üç model arasında ilişkisel bir yapı kurulmuştur ve sadece basit CRUD (oluştur, oku, güncelle, sil) işlemleriyle sınırlı kalınmamış, gerçek bir iş kuralı da uygulanmıştır:

> **Bir kitap, aktif olarak ödünçteyken (henüz iade edilmemişken) başka bir üyeye tekrar ödünç verilemez.**

Bu kural, `Loan` modelinde özel bir validasyon (`book_must_be_available`) ile sağlanmaktadır. Ayrıca her ödünç kaydının durumu otomatik olarak hesaplanır:

- **Ödünçte** — kitap hâlâ üyede, teslim tarihi geçmemiş
- **Gecikmiş** — kitap hâlâ üyede, teslim tarihi geçmiş
- **İade Edildi** — kitap geri teslim edilmiş

## Kullanılan Teknolojiler

| Teknoloji | Versiyon | Kullanım Amacı |
|---|---|---|
| **Ruby** | 3.3.11 | Uygulamanın yazıldığı programlama dili |
| **Ruby on Rails** | 8.1.3 | Web uygulama framework'ü (MVC mimarisi) |
| **SQLite3** | — | Geliştirme ortamında kullanılan veritabanı |
| **Propshaft** | — | Rails'in modern asset (statik dosya) pipeline'ı |
| **Turbo & Stimulus (Hotwire)** | — | Sayfa yenileme olmadan hızlı etkileşim (Rails'in varsayılan JS katmanı) |
| **Puma** | — | Uygulama sunucusu (web server) |

## Mimarinin Yapısı (MVC)

Proje, Rails'in standart **MVC (Model-View-Controller)** mimarisini takip eder:

- **Model** (`app/models`) — Veritabanı tablolarını temsil eder ve iş mantığını (validasyon, ilişkiler, durum hesaplama) barındırır.
- **Controller** (`app/controllers`) — Gelen HTTP isteklerini karşılar, model ile view arasında köprü kurar.
- **View** (`app/views`) — Kullanıcının tarayıcıda gördüğü HTML sayfalarını (`.erb` dosyaları) içerir.

Yönlendirmeler (route'lar) `config/routes.rb` dosyasında tanımlıdır.

## Veritabanı Yapısı

```
Book (kitap)
  ├── title    (başlık)
  └── author   (yazar)

Member (üye)
  ├── name     (ad)
  └── email    (e-posta, benzersiz)

Loan (ödünç kaydı)
  ├── book_id      (hangi kitap)
  ├── member_id    (hangi üye)
  ├── loan_date    (ödünç tarihi)
  ├── due_date     (teslim tarihi)
  └── returned_at  (iade tarihi, boşsa henüz iade edilmemiştir)
```

Bir `Book`'un birden çok `Loan`'u, bir `Member`'ın birden çok `Loan`'u olabilir (one-to-many ilişki).

## Projeyi Çalıştırma

### Gereksinimler

- Ruby 3.3+
- Rails 8.1+
- SQLite3

### Kurulum Adımları

```bash
# Proje klasörüne girin
cd library_loan_tracker

# Bağımlılıkları yükleyin
bundle install

# Veritabanını oluşturun ve migration'ları çalıştırın
ruby bin/rails db:create db:migrate

# (İsteğe bağlı) örnek veri ile doldurun
ruby bin/rails db:seed
```

### Sunucuyu Başlatma

```bash
ruby bin/rails server
```

Uygulama `http://localhost:3000` adresinde çalışmaya başlar.

## Öne Çıkan Kod Noktaları

- [`app/models/loan.rb`](app/models/loan.rb) — Aktif ödünç kontrolü, gecikme tespiti ve iade işlemi gibi iş mantığının bulunduğu dosya.
- [`app/controllers/loans_controller.rb`](app/controllers/loans_controller.rb) — `return_book` adında özel bir endpoint ile iade işlemi, klasik `update` aksiyonundan ayrı tutulmuştur.
- [`config/routes.rb`](config/routes.rb) — Standart kaynak (`resources`) route'larına ek olarak özel bir `member` route tanımı içerir.
