# AdayAkış

[![test](https://github.com/m-atalar/AdayAkis/actions/workflows/test.yml/badge.svg)](https://github.com/m-atalar/AdayAkis/actions/workflows/test.yml)

YZM379 Ruby, Ödev 3: kurumsal bir SaaS'ın ana iş akışı (aort dilimi). İlham kaynağı: **Greenhouse** (işe alım takip sistemi). Marka adı ve logosu uygulamada kullanılmaz.

**Aort dilimi:** aday başvurur → ön eleme → mülakat → teklif → işe alım. Her adayda değerlendirme formu ve puanlar tutulur.

## Faz 1: Araştırma

| Soru | Bulgu | Kaynak |
|---|---|---|
| Fortune 500 ölçeği (2026) | Toplam gelir 21 trilyon $, toplam piyasa değeri 55 trilyon $ | [Fortune](https://fortune.com/2026/06/19/fortune-500-employment-profits-revenue-hiring-jobs-ai/) |
| Çalışan sayısı | Toplam 30,5 milyon. Listede 603 çalışanlı şirket de var (BitGo) | aynı yazı |
| Firma başına SaaS uygulaması | Ortalama şirkette 305 (Fortune 500'e özel değil) | [Zylo 2026](https://zylo.com/blog/saas-statistics) |
| Yıllık SaaS harcaması | 10.000+ çalışanlı şirketlerde 123,5 – 375,5 milyon $ | aynı yazı |
| Ödeyen Fortune 500 firması | DoorDash işe alımda Greenhouse kullanıyor | [Greenhouse müşteri hikâyesi](https://www.greenhouse.com/customer-stories/customer-testimonial-lindsay-varney-doordash) |

Tek tek şirketlerin en küçük ve en büyük değerleme ile çalışan sayısı aralığını kaynaklı olarak bulamadım.

## Faz 2: Maliyet tahmini

- **Ürünün büyüklüğü:** Greenhouse kapalı kaynak, satır sayısı yayımlanmış değil. Kaba tahminim birkaç yüz bin satır: aday takibi, takvim, e-posta, raporlama, API ve yetkilendirme modülleri düşünülerek. Bu ölçülmüş bir değer değil.
- **Çekirdeği üretmek (tahmin):** bir coding agent aboneliğiyle 2-3 gün.
- **Gerçekte harcanan:** bu dilim Claude Code ile bir oturumda, birkaç saat içinde üretildi. Token tüketimini ölçmedim.

## Zaman kuralları ve durum akışı

- Teklif 7 gün geçerli. Süresi dolan teklif `expired` olur ve kabul edilemez.
- Aşama süre sınırı: başvuru 3, ön eleme 5, mülakat 7 gün. Aşılırsa aday "Gecikti" görünür.
- Aşama atlanamaz. İşe alınan, reddedilen ve süresi dolan adaylar kapalıdır.

Kod: [`app/models/candidate.rb`](app/models/candidate.rb), testler: [`test/models/candidate_test.rb`](test/models/candidate_test.rb) (`travel_to`).

## Çözülen kullanıcı acısı

Capterra'daki bir Greenhouse yorumunda, işe alım yöneticilerinden ürünü kullanmanın zorluğu hakkında çok sayıda eleştiri geldiği yazıyor: "we do get quite a lot of critical feedback from hiring managers on how difficult it is to use for them" ([Capterra yorumları](https://www.capterra.com/p/133100/Greenhouse/reviews/)).

AdayAkış'ta yönetici [`/today`](https://adayakis.onrender.com/today) ekranında yalnızca yapması gerekenleri görür: geciken adaylar ve süresi dolmak üzere olan teklifler, tek tıkla aşama değiştirme düğmeleriyle. Aynı liste agent'lar için `/today.json` olarak da sunulur.

Ayrıca değerlendirme formu **aday bazında** seçilir ve puan girilene kadar değiştirilebilir.

## Çalıştırma

```
bundle install
bin/rails db:prepare db:seed
bin/rails server
bin/rails test
```

## Yapamadıklarım

- Kullanıcı girişi ve yetkilendirme yok; siteyi açan herkes veri girebilir. Gerçek kişisel veri girilmemeli.
- Veriler kalıcı değil (ücretsiz sunucu + SQLite): yeniden başlatmada örnek verilere dönülür.
- E-posta, takvim, özgeçmiş yükleme, raporlama yok.
- Fortune 500 değerleme ve çalışan aralığı eksik (bkz. Faz 1).
- Geliştirme bilgisayarında Windows uygulama denetimi Ruby'nin bir dosyasını engellediği için testler yerelde değil, GitHub Actions'ta çalıştırıldı.
