# AGENT.md

Bu depoda çalışan coding agent için kurallar.

## Alan kuralları
- Aşama geçişleri yalnızca `Candidate#move_to!` ile yapılır; `stage` doğrudan güncellenmez.
- Geçiş tablosu `Candidate::TRANSITIONS`, süreler `STAGE_SLA_DAYS` ve `OFFER_VALID_DAYS` sabitlerindedir.
- Puan girilmiş adayın değerlendirme formu değiştirilemez.
- Zaman kuralı testleri `travel_to` kullanır.

## Çalışma düzeni
- Her değişiklikten sonra GitHub Actions'taki `test` iş akışının yeşil olduğunu kontrol et; görmeden "çalışıyor" deme.
- Gerçek kişisel veri ve gizli anahtar depoya girmez. `SECRET_KEY_BASE` Render ortam değişkenidir.
- Orijinal ürünün adı ve logosu arayüzde kullanılmaz.

## Yaşanmış hatalar
- Üretimde `database:` yolu boş bırakılınca uygulama açılmadı (`config/database.yml`).
- Geliştirme bilgisayarında Windows uygulama denetimi Ruby uzantısını engelliyor; korumayı kapatma, testleri CI'da çalıştır.
