# Uydurma ornek veriler (gercek kisi yok)
return if Job.exists?

technical = ScorecardTemplate.create!(name: "Teknik mülakat", criteria: "Ruby bilgisi\nProblem çözme\nTest yazma")
culture = ScorecardTemplate.create!(name: "İletişim mülakatı", criteria: "İletişim\nEkip çalışması")
job = Job.create!(title: "Junior Ruby Geliştirici", department: "Yazılım")

job.candidates.create!(name: "Deniz Örnek", email: "deniz@example.com", scorecard_template: technical)
job.candidates.create!(name: "Ekin Deneme", email: "ekin@example.com", scorecard_template: culture,
                       stage: "screening", stage_changed_at: 9.days.ago)
job.candidates.create!(name: "Toprak Test", email: "toprak@example.com", scorecard_template: technical,
                       stage: "offer", offer_expires_at: 5.days.from_now)
