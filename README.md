# AcademicWS — LaTeX Paper Development Framework

Akademik çalışmaları (makale, bildiri, rapor) **modüler `.tex` dosyalarından
PDF'e** üretmek için kurulmuş çalışma ortamı. Kaynak materyal (Word, PDF, TXT
vb.) `Papers/<id>/References/` altına konur; seçilen formatın (ör. IEEE)
şablonundan bir paper iskeleti oluşturulur ve içerik section section yazılır.

Bu doküman hem insan hem de AI agent için **tek giriş noktasıdır**.

| Doküman | İçerik |
| --- | --- |
| [README.md](README.md) | Workspace, klasör yapısı, önkoşullar, derleme, araçlar |
| [templates/README.md](templates/README.md) | Şablon sözleşmesi, mevcut formatlar, yeni format ekleme |
| [templates/ieee/README.md](templates/ieee/README.md) | IEEE konferans şablonu |
| [Papers/README.md](Papers/README.md) | Paper yazım düzeni (modüler), yazım ve format kuralları |
| [Papers/01/README.md](Papers/01/README.md) | **Aktif çalışma:** Paper 01 durumu, MDPI gönderimi, verilmiş kararlar, açık işler (yeni oturum buradan devam eder) |

---

## 1. Genel Akış

```mermaid
flowchart LR
    SRC["Papers/ID/References/<br/>docx · pdf · txt"] -->|extract-text.ps1| TXT[".extracted.txt"]
    TPL["templates/FORMAT/"] -->|new-paper.ps1| P["Papers/ID/Output/LaTeX/<br/>main.tex + sections/"]
    TXT -->|içerik yazılır| P
    P -->|"build.ps1 -PublishTo<br/>pdflatex → bibtex → pdflatex ×2"| PDF["Papers/ID/Output/PDF/main.pdf"]
```

1. Format şablonu `templates/<format>/` altında hazır ve derlenebilir durumdadır.
2. `new-paper.ps1` paper klasörünü oluşturur, şablonu `Papers/<id>/Output/LaTeX/` altına kopyalar.
3. Kaynaklar `References/` altına konur, `extract-text.ps1` ile metne çevrilir.
4. İçerik `sections/NN-*.tex` dosyalarına, kaynakça `references.bib`'e yazılır.
5. `build.ps1` PDF'i `out/` altına üretir ve hata/uyarı özetini verir.

---

## 2. Klasör Yapısı

```
AcademicWS/
├─ README.md                 # bu dosya
├─ .vscode/
│  ├─ settings.json          # LaTeX Workshop recipe'leri (varsayılan: tools/build.ps1)
│  └─ extensions.json        # james-yu.latex-workshop önerisi
├─ tools/                    # ORTAK ALTYAPI
│  ├─ build.ps1              # derleme (pdflatex + bibtex, rapor, exit code)
│  ├─ new-paper.ps1          # şablondan yeni paper oluşturma
│  ├─ extract-text.ps1       # docx/pdf/txt → düz metin
│  └─ tex/                   # ortak .cls/.sty/.bst (TEXINPUTS'a otomatik eklenir)
├─ templates/                # format şablonları (her biri tek başına derlenir)
│  ├─ README.md
│  └─ ieee/                  # IEEEtran conference
│     ├─ main.tex, preamble.tex, metadata.tex, references.bib
│     ├─ sections/, figures/
│     ├─ _original/          # orijinal monolitik şablon (kopyalanmaz)
│     └─ out/main.pdf        # şablon önizleme PDF'i
├─ Papers/                   # çalışmalar
│  ├─ README.md
│  └─ 01/
│     ├─ About.txt           # başlık + araştırma sorusu (paper kimliği)
│     ├─ References/         # kullanıcının verdiği ham materyal
│     ├─ Workaround/         # bölüm bazlı çalışma notları
│     └─ Output/
│        ├─ LaTeX/           # main.tex, sections/, figures/, references.bib, out/
│        └─ PDF/main.pdf     # yayımlanan taslak
└─ examples/                 # referans alınan örnek PDF'ler
```

---

## 3. Önkoşullar

| Bileşen | Not |
| --- | --- |
| **MiKTeX** (veya TeX Live) | Bu makinede kullanıcı kurulumu: `%LOCALAPPDATA%\Programs\MiKTeX\miktex\bin\x64`. PATH'te olmasa da betikler bu yolu dener. Gerekli paketler: `IEEEtran`, `cite`, `amsmath`, `algorithms`, `graphicx`, `xcolor`, `url`. |
| **PowerShell 5.1+** | Windows ile gelir. Tüm araçlar PowerShell betiğidir. |
| **LaTeX Workshop** | VS Code eklentisi `james-yu.latex-workshop` (kaydedince derleme + PDF sekmesi). |
| `pdftotext` | MiKTeX ile gelir; PDF kaynaklardan metin çıkarmak için. |
| Perl | **Gerekmez.** `latexmk` Perl istediği için kullanılmıyor; zincir doğrudan `pdflatex`/`bibtex` ile çalışır. |

Paket kontrolü: `kpsewhich IEEEtran.cls` bir yol döndürmeli. MiKTeX'in
"you have not checked for MiKTeX updates" uyarısı zararsızdır; `build.ps1` bunu gizler.

---

## 4. Derleme

### 4.1 Terminal (agent'lar için önerilen)

```powershell
# Paper klasörü veya .tex yolu verilebilir (klasör → main.tex)
powershell -NoProfile -ExecutionPolicy Bypass -File tools/build.ps1 Papers/01/Output/LaTeX -PublishTo Papers/01/Output/PDF
powershell -NoProfile -ExecutionPolicy Bypass -File tools/build.ps1 templates/ieee
# temizlik (out/ klasörünü siler)
powershell -NoProfile -ExecutionPolicy Bypass -File tools/build.ps1 Papers/01/Output/LaTeX -Clean
```

`build.ps1` adımları:

1. `pdflatex` / `bibtex`'i PATH'te, yoksa MiKTeX varsayılan konumunda bulur.
2. `tools/tex//`'i `TEXINPUTS` ve `BSTINPUTS` başına ekler.
3. `pdflatex` → (`.aux` içinde `\bibdata` varsa) `bibtex` → `pdflatex` ×2.
   Bibliyografi yoksa `pdflatex` ×2. İlk geçişte hata olursa durur.
4. Log'u tarar ve gruplar: **LaTeX errors**, **Undefined refs/cites**,
   **Overfull hbox**, **BibTeX warnings**.
5. Exit code: `0` = PDF üretildi, `1` = hata veya PDF güncellenmedi.

> Betik her zaman ayrı `powershell -File` süreciyle çağrılır; uzun süren bir
> derleme sırasında aynı terminale komut göndermek oturumu bozabilir.
> Göreli yollar çalışılan dizine göredir; emin değilsen mutlak yol ver.

### 4.2 VS Code (kaydedince otomatik)

`.vscode/settings.json`:

- Varsayılan recipe **AcademicWS build (tools/build.ps1)** → terminal ile birebir aynı sonuç.
- Yedek recipe'ler: `pdflatex -> bibtex -> pdflatex x2`, `pdflatex x2 (no bibliography)`.
- `autoBuild.run: onSave`, `outDir: %DIR%/out`, PDF VS Code sekmesinde açılır.
- `_original/` ve `out/` kök dosya aramasından hariç tutulur.

Section dosyalarının ilk satırı `% !TEX root = ../main.tex` olduğu için bir
section kaydedildiğinde **ana dosya** derlenir.
`% !TEX program = ...` magic comment'i **kullanılmaz** (recipe'leri devre dışı bırakır, bibtex çalışmaz).

---

## 5. Araçlar

| Betik | Kullanım | İşlev |
| --- | --- | --- |
| `tools/build.ps1` | `build.ps1 <klasör\|.tex> [-PublishTo <klasör\|.pdf>] [-Clean]` | Derleme + log özeti; `-PublishTo` PDF'i hedefe kopyalar |
| `tools/new-paper.ps1` | `new-paper.ps1 -Name 02 [-Template ieee] [-Force]` | `Papers/<Name>/` altında `References/`, `Workaround/`, `Output/PDF/` ve `About.txt` taslağını oluşturur; şablonu `Output/LaTeX/` altına kopyalar (`README.md`, `out/`, `_*` hariç). Ad doğrulanır (`..`, `/` reddedilir); mevcut dosyalar korunur, `main.tex` varsa `-Force` olmadan durur. |
| `tools/mdpi-submission.ps1` | `mdpi-submission.ps1 <MDPI klasörü> [-Out d] [-Name manuscript]` | MDPI gönderim paketi: modüler kaynağı **tek `main.tex`**'e düzleştirir (`\input` ve `\lstinputlisting` gömülür, iç yorum satırları atılır), `Definitions/`, `references.bib` ve yalnızca kullanılan görselleri kopyalar, derler, `.bbl`'i ekler; `<Out>/upload/` altına `manuscript.tex` + `manuscript.pdf` + `manuscript.zip` (tüm kaynaklar) yazar. `<Out>` (varsayılan `<kaynak>/Submission`) her çalıştırmada yeniden üretilir, elle düzenlenmez. |
| `tools/extract-text.ps1` | `extract-text.ps1 <dosya\|klasör...> [-OutDir d] [-NoLayout] [-Force]` | Klasörler recursive taranır. `.docx`: gövde sırası korunur, başlık → `#`, liste → `-`, tablo → `\| a \| b \|`, denklem metni korunur; izli silmeler ve alan kodları atlanır. `.pdf`: `pdftotext` (+`=== Page N ===`). `.txt/.md/.tex/.csv`: BOM → UTF-8 → Windows-1254 (Türkçe ANSI). Çıktı `<ad>.extracted.txt` (UTF-8); kaynaktan yeniyse atlanır. Hatalı dosyada diğerleri işlenir, exit `1`. `.doc` desteklenmez. |

Hepsi `powershell -NoProfile -ExecutionPolicy Bypass -File tools/<betik>.ps1 ...` ile çağrılır.

---

## 6. Bilinen Tuzaklar

| Sorun | Çözüm |
| --- | --- |
| `latexmk` çalışmıyor | Perl yok. `build.ps1` veya LaTeX Workshop varsayılan recipe'ini kullan. |
| Görsel bulunamıyor / boşluklu dosya adı | Görseller `figures/` altında, **boşluksuz ASCII** adla (`system-architecture.pdf`). `\graphicspath{{figures/}}` preamble'da tanımlı. |
| Kaynakça boş, `[?]` görünüyor | `\cite` anahtarı `references.bib`'de yok ya da bibtex çalışmadı. Build özetindeki *Undefined refs/cites* ve *BibTeX warnings* kısmına bak. |
| VS Code'da bibtex çalışmıyor | Kök dosyada `% !TEX program` satırı olmamalı. |
| `.cls/.sty not found` (özel format) | Dosyayı `tools/tex/<format>/` altına koy; `TEXINPUTS` otomatik. |
| MiKTeX eksik paketi indirmek istiyor | MiKTeX Console → *Settings* → "Always install missing packages on-the-fly". |
| Terminalde `cd` sonrası betik bulunamıyor | Mutlak yol kullan veya komutu workspace kökünden çalıştır. |

---

## 7. Agent İçin İş Akışı (adım adım)

1. **Oku:** bu dosya → [Papers/README.md](Papers/README.md) → ilgili şablonun README'si.
2. **Paper oluştur:** `new-paper.ps1 -Name <id> -Template <format>`.
3. **Kaynakları çıkar:** `extract-text.ps1 Papers/<id>/References` (tüm klasör).
4. **Yaz:** Şablon rehber section'larını sil, paper yapısına göre
   `sections/NN-*.tex` oluştur, `main.tex` içindeki `\input` listesini güncelle,
   `metadata.tex`'i doldur, kaynakları `references.bib`'e ekle.
5. **Derle:** `build.ps1 Papers/<id>/Output/LaTeX -PublishTo Papers/<id>/Output/PDF` → exit code `0` olmalı.
6. **Doğrula:** özetteki uyarıları sıfırla (undefined ref/cite, overfull hbox),
   gerekirse PDF'i görsel kontrol et
   (`pdftoppm -png -r 70 out/main.pdf <tmp>/p`).
7. **Yeni format** gerekiyorsa: [templates/README.md](templates/README.md) §4.

---

## 8. Aktif Çalışma

Paper 01, MDPI *Applied Sciences*'a gönderildi. Kaldığı yerden devam etmek için
[Papers/01/README.md](Papers/01/README.md) okunur: güncel durum, gönderim paketi
(`tools/mdpi-submission.ps1`), verilmiş kararlar, SuSy form yanıtları, açık işler ve bilinen tuzaklar.
