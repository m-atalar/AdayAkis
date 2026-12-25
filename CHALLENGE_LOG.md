# CHALLENGE_LOG: Ödev 4, Öldür ya da Büyüt

## Başlangıç noktası

- Klonlanan ürün: Greenhouse (işe alım takip sistemi). Uygulama: AdayAkış.
- Canlı: https://adayakis.onrender.com
- Geçen haftanın son commit'i: https://github.com/m-atalar/AdayAkis/commit/844a406
- Kim para ödüyor, neden: işe alım yapan şirketler adayları tek yerde takip etmek için ödüyor. Örnek: DoorDash ([müşteri hikâyesi](https://www.greenhouse.com/customer-stories/customer-testimonial-lindsay-varney-doordash)).

## Acı

İşe alım yöneticileri ürünü kullanmakta zorlanıyor: "we do get quite a lot of critical feedback from hiring managers on how difficult it is to use for them" ([Capterra](https://www.capterra.com/p/133100/Greenhouse/reviews/)).

## Bu haftanın vaadi

"Aday akışını, zaman kurallarını ve değerlendirme formunu getirdim; üzerine yöneticinin yalnızca bekleyen işlerini gördüğü tek ekranı ve aynı listenin agent'lar için JSON çıktısını ekleyeceğim."

## Yapılanlar ve kanıt

- Commit: https://github.com/m-atalar/AdayAkis/commit/f5e4424
- Test: [`test/integration/today_test.rb`](test/integration/today_test.rb), GitHub Actions'ta yeşil.
- Fark katmanı (agent-first): `/today.json` geciken adayları, süresi yaklaşan teklifleri ve her biri için izin verilen sonraki aşamaları döndürür.
- Demo: [/today](https://adayakis.onrender.com/today) → geciken adayda "Mülakat" düğmesi → aday listeden düşer. Sonra [/today.json](https://adayakis.onrender.com/today.json).

Yapılmayanlar:

- JSON çıktısı salt okunur; agent aşama değiştiremez (kimlik doğrulama yok).
- LLM özelliği eklemedim.
- Greenhouse ile yan yana karşılaştırma yapmadım; bu ekranın onda olmadığını iddia etmiyorum.
- Gerçek bir işe alım yöneticisiyle denemedim.

## Zaman

- İnsan zamanı: yönlendirme ve karar; ölçülmedi.
- Agent zamanı: Claude Code ile tek oturumda, bir saatten kısa; dakikası ölçülmedi.

## Karar

**Büyüt.** Ana akış canlıda çalışıyor ve yeni ekran küçük bir eklemeyle yöneticinin işini doğrudan gösteriyor. Sıradaki mantıklı adım kullanıcı girişi, ardından agent için yazma yetkisi.
