# Paper 01 — Durum ve Devir Notu

Bu dosya, Paper 01 üzerinde yeni bir oturuma (insan veya AI agent) kaldığı yerden devam
edebilmek için gereken her şeyi özetler. Önce kökteki [README.md](../../README.md)'yi okuyun
(araçlar, derleme); sonra bu dosyayı.

Son güncelleme: 2026-11-29

## 1. Kimlik

| Alan | Değer |
| --- | --- |
| Başlık | A Lifecycle-Oriented Model-Based and Component-Based Software Development Approach for Real-Time Embedded Systems |
| Yazarlar | Atakan Ertekin (sorumlu yazar, ORCID 0000-0001-5680-1227), Assoc. Prof. Dr. Mustafa Engin (ORCID 0000-0001-7247-4545) |
| Kurum | Mechatronics Engineering, Faculty of Science, Ege University, 35040 Izmir, Türkiye |
| Hedef dergi | MDPI *Applied Sciences* (`applsci`), bölüm: Computing and Artificial Intelligence |
| Dayandığı tez | A. Ertekin, *Development of an Electronic Differential Application for Real-Time Operating Systems*, YL tezi, Ege Üniv. Fen Bilimleri Enstitüsü, 2026 (Türkçe); kaynakçada `ertekin2026thesis` = [9] |
| Araştırma sorusu ve iskelet | [About.txt](About.txt) |

## 2. Güncel Durum

- Makale MDPI SuSy üzerinden **gönderildi** (Kasım 2026).
- **2026-11-30 editör talebi** (Rujaya Thanurak, Assistant Editor): "shared data" teriminin
  anlamı ve verinin bir repository'de olup olmadığı soruldu; 2 gün içinde, e-postaya yanıt
  olarak ve **applsci@mdpi.com CC'de** gönderilecek. Düzeltme yapıldı (bkz.
  [CHANGELOG](Output/MDPI/CHANGELOG.md), 2026-11-30): "shared runtime data" + P5'te tanım +
  Data Availability'de GitLab `eds_application` linki. Hoca için işaretli PDF:
  `Output/MDPI/Revision/2026-11-30-shared-runtime-data/manuscript-changes.pdf`.
  Repo 2026-11-30'da public yapıldı (doğrulandı, HTTP 200). İçinde kaynak kodun yanında
  17 SystemView kaydı (`EDSRecords/*.SVdat`), test senaryoları ve değişken izleme kayıtları da
  var; beyan kullanıcı kararıyla yalnızca kaynak koddan bahsediyor.
- **Açık karar:** Danışmanın MDPI indirim kuponları var. Seçenekler:
  (a) kuponu mevcut gönderime uygulatmak: editoryal ofise (applsci@mdpi.com) "bu kupon
  uygulanabilir mi?" diye sorulacak; (b) geri çekip danışmanın hesabından yeniden göndermek.
  Kuponun ortak yazar tarafından kullanılabileceği bilgisi yalnızca gayriresmî bir MDPI blog
  yanıtına dayanıyor, doğrulanmadı. (b) seçilirse cover letter'daki "has not been submitted
  previously to any MDPI journal" cümlesi eski manuscript ID'yi beyan edecek şekilde
  değiştirilmeli.
- Author biography'ler (makale web sayfası için, 300–1500 **karakter**) kabulden önce
  SuSy'ye girilecek; metinler ChatGPT ile hazırlanıyor.

## 3. Klasör Haritası

| Yol | İçerik |
| --- | --- |
| `References/` | Tez (`MSC_Thesis.pdf` + `.extracted.txt`), bölüm notları, tez görselleri |
| `Workaround/` | Bölüm bazlı çalışma notları |
| `Output/LaTeX/` | **IEEE** sürümü (IEEEtran; `main.tex` + `main-blind.tex`). MDPI turundaki düzeltmeler buraya **uygulanmadı**. |
| `Output/MDPI/` | **MDPI** sürümü — aktif kaynak (modüler: `main.tex` + `sections/` + `figures/`) |
| `Output/MDPI/Submission/` | `tools/mdpi-submission.ps1` çıktısı; **her çalıştırmada yeniden üretilir, elle düzenlenmez** |
| `Output/MDPI/CoverLetter/` | Cover letter kaynağı (`cover-letter.tex`) |
| `Output/MDPI/CHANGELOG.md` | MDPI revizyon turları ve gönderim turu değişiklikleri |
| `Output/MDPI/UNRESOLVED_ITEMS.md` | Kaynaklarda olmayan veriler ve açık işler |
| `Output/MDPI/revision-guide/` | Hakem tarzı revizyon rehberi (uygulandı) |
| `Output/PDF/` | Yayımlanmış PDF sürümleri |

## 4. Derleme ve Gönderim Paketi

```powershell
# MDPI kaynağını derle (out/main.pdf)
powershell -NoProfile -ExecutionPolicy Bypass -File tools/build.ps1 Papers/01/Output/MDPI
# Gönderim paketini üret (VS Code task: mdpi-submission-01)
powershell -NoProfile -ExecutionPolicy Bypass -File tools/mdpi-submission.ps1 Papers/01/Output/MDPI
```

`mdpi-submission.ps1` modüler kaynağı tek `manuscript.tex`'e düzleştirir, görselleri, `.bib`,
`.bbl`, `Definitions/` ve `README.txt`'yi ekler, derler ve şunları üretir:

```
Output/MDPI/Submission/upload/
├─ manuscript.pdf               → SuSy: manuscript
├─ manuscript.zip               → SuSy: LaTeX kaynakları (supplementary DEĞİL)
├─ manuscript.tex
└─ CoverLetter/cover-letter.pdf → SuSy: cover letter
```

Son doğrulama (2026-11-30, bu makinede MiKTeX ile): 18 sayfa; zip boş klasörde pdflatex →
bibtex → pdflatex ×2 ile hatasız, tanımsız ref/cite, overfull hbox ve BibTeX uyarısı yok.
Yeni MiKTeX'in güncel fancyhdr'ı her sayfada `\headheight is too small` uyarısı verir;
değişiklikten önceki kaynakta da birebir aynı (mdpi.cls kaynaklı, zararsız). MDPI sınıfı
`mdpi.cls` v6.5e (12 Kasım 2026 şablonu); önceki v6.5a `templates/mdpi/old/` altında.

## 5. Verilmiş Kararlar (değiştirmeden önce kullanıcıya sorun)

- **Back matter:** Author Contributions (CRediT: A.E. kavram/yöntem/yazılım/doğrulama/taslak,
  M.E. kavram/inceleme/süpervizyon); Funding: yok; IRB/Consent: not applicable; Data
  (2026-11-30): harici/kamuya açık veri seti yok + "shared runtime data" tanımı + uygulama
  kaynak kodu GitLab `eds_application` + diğer veriler talep üzerine; Acknowledgments: tez
  beyanı + genel GenAI beyanı (araç adı yok); Conflicts: yok; Abbreviations listesi.
- **Tez beyanı:** Giriş'te bir cümle, Acknowledgments'ta beyan, tezden uyarlanan 6 şeklin
  başlığında "Adapted from [9]" (Şekil 2, 4, 5, 6, 7, 8).
- **Stil:** metinde "Figure~\ref" (Fig. değil); bölüm adı "Conclusions"; özette kısaltma yok,
  kısaltmalar metinde ilk kullanımda açılır.
- **Kaynakça:** `mdpi.bst` (ACS). DOI'ler Crossref'ten doğrulandı (28/43). Dergi adları ISO 4;
  `booktitle` içinde "Proc." yok (bst "In Proceedings of the" ekler); web kaynakları `@www` +
  `url` + `urldate`. Doğrulanamayan konum/sayfa bilgisi yazılmaz.
- **Şekil 8** (senaryo grafikleri) kullanıcı isteğiyle değiştirilmedi; ham CSV yok.
- **Supplementary:** yok (adım atlandı). **Copyright permission:** gerekmiyor (tüm materyal
  yazarlara ait, tez şekilleri atıflı).

## 6. SuSy Form Yanıtları (verilen/önerilen)

| Alan | Yanıt |
| --- | --- |
| Conflicts of interest | No |
| Use of GenAI | Yes — Claude (Anthropic, Claude Code / Claude Opus 5.5); kullanım: dil düzenleme, LaTeX/MDPI dönüşümü, TikZ, kaynakça biçimi ve DOI kontrolü; veri/sonuç üretimi yok |
| Published materials | Yes → **Theses** (Conference paper değil); tez künyesi + "thesis is not a peer-reviewed publication" |
| Recruiting reviewers | Yes |
| Open peer review | Kullanıcı kararı (öneri: Yes) |
| Funding | No |
| Alternative journals | Electronics, Software, Vehicles (öneri) |
| Data availability | Original data: Yes; public repo: No; template "Data available on request", metin makaleyle birebir. **2026-11-30:** makaledeki beyan GitLab linkini içeriyor; editör SuSy formunu da güncellemek isterse public repo: Yes (GitLab, eds_application) |

## 7. Açık İşler

1. Kupon / geri çekme kararı (§2).
2. GenAI: başka araç (ör. ChatGPT) kullanıldıysa form ve Acknowledgments güncellenecek;
   AI ilk taslak da yazdıysa Acknowledgments "drafting and language editing" olmalı.
3. Data availability: ham SystemView kaydı ve senaryo CSV'leri yok; daha dürüst ifade
   önerildi ("The raw SystemView recording … is not available"), kullanıcı onayı bekliyor.
   Değişirse makale + form birlikte güncellenir.
4. IEEE sürümü (`Output/LaTeX`) başka bir yere gönderildiyse dual submission riski — kontrol.
5. Cover letter iki yerde: claude.ai dokümanı
   (https://claude.ai/artifact/6WqC5VAyt8z2Pq5xAsGfGN) ve `CoverLetter/cover-letter.tex`.
   PDF `.tex`'ten üretilir; düzeltmeler `.tex`'e yapılmalı.
6. Hakem revizyonunda olası konular: Şekil 8 okunurluğu, ham zamanlama verisi, SystemView
   izindeki açıklanmamış görevler ("ProcessMe", "Task 0x1000288C").
7. Veri eksikleri: [UNRESOLVED_ITEMS.md](Output/MDPI/UNRESOLVED_ITEMS.md).

## 8. Bilinen Tuzaklar

| Sorun | Not |
| --- | --- |
| `sed` ile `\cite` eklemek | GNU sed yerine koymada `\c` dizisini kontrol karakterine çevirir (`\cite` → TAB+`te`). LaTeX komutu eklerken Edit aracı veya Python kullanın. |
| `.bib` yorumunda `@` | BibTeX `%` yorumlarını tanımaz, `@` gördüğü yerde girdi başlatır → hata. |
| İkinci `\bibliographystyle` | `mdpi.cls` stili kendisi tanımlar; `main.tex`'e eklemek BibTeX hatasıdır. |
| MiKTeX bibtex exit kodu | Hata olsa da 0 dönebilir; `build.ps1` artık `.blg`'deki "---line N of file" satırlarını da okur. |
| `Submission/` kilidi | Bir shell'in çalışma dizini oradaysa klasör silinemez; betik artık klasörü değil içini temizler. |
| TeX bu makinede | MiKTeX 2026-11-30'da winget ile kullanıcıya kuruldu (`%LOCALAPPDATA%\Programs\MiKTeX`), eksik paketler otomatik kurulur (`[MPM]AutoInstall=1`). `build.ps1` bu konumu kendisi bulur. |
| `mdpi-submission.ps1` derleme hatası | Betik derlemeden **önce** `Submission/` içini (upload dahil) boşaltır; derleme düşerse eski upload dosyaları `git restore` ile geri alınır. |
| latexdiff | MiKTeX'teki `latexdiff.exe` Perl modülü `Algorithm::Diff` ister; `latexdiff-so.exe` kullanın. Preamble karşılaştırılmaz: MDPI'da `\abstract{}` preamble'da olduğu için özetteki değişiklik elle işaretlenmeli (bkz. `Revision/*/markup-cleanup.pl`). |
| MDPI siteleri | mdpi.com ve blog.mdpi.com otomatik erişime 403 verir; şablon ve politika metinleri kullanıcıdan istenir. Crossref API erişilebilir. |
