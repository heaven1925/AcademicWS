# templates/ — Format Şablonları

Her alt klasör, bir yayın formatının (IEEE, Springer LNCS, Elsevier, ders
raporu vb.) **tek başına derlenebilen, modüler** şablonudur. Paper'lar
`tools/new-paper.ps1` ile buradan kopyalanır; şablonlar doğrudan düzenlenmez,
yalnızca format iyileştirmesi için güncellenir.

## 1. Mevcut Şablonlar

| Klasör | Sınıf | Kullanım | Önizleme |
| --- | --- | --- | --- |
| [ieee/](ieee/README.md) | `IEEEtran` (`conference`) | IEEE konferans bildirisi, 2 sütun | `ieee/out/main.pdf` |

---

## 2. Şablon Sözleşmesi

Tüm araçlar (`build.ps1`, `new-paper.ps1`, LaTeX Workshop) bu yapıya güvenir:

```
templates/<format>/
├─ README.md          # format kuralları, dosya haritası (paper'a kopyalanmaz)
├─ main.tex           # ZORUNLU giriş noktası: yalnızca \documentclass + \input + kaynakça
├─ preamble.tex       # paketler ve format ayarları
├─ metadata.tex       # başlık, yazarlar, kurum
├─ sections/
│  ├─ 00-abstract.tex # özet (+ anahtar kelimeler)
│  ├─ 01-...tex       # gövde bölümleri (01–89)
│  ├─ 90-...tex       # arka bölümler: teşekkür, ekler (90–98)
│  └─ 99-...tex       # yalnızca şablona ait notlar (paper'da silinir)
├─ references.bib     # BibTeX veritabanı
├─ figures/           # görseller (\graphicspath{{figures/}})
├─ _original/         # "_" ile başlayan her şey şablona özeldir, kopyalanmaz
└─ out/               # önizleme derlemesi (kopyalanmaz)
```

Kurallar:

- `main.tex` **içerik taşımaz**; bölüm sırası sadece oradaki `\input` listesiyle belirlenir.
- Her section dosyasının ilk satırı: `% !TEX root = ../main.tex`
  (kök dizindeki `preamble.tex`/`metadata.tex` için `% !TEX root = main.tex`).
- `% !TEX program = ...` **yazılmaz** (LaTeX Workshop recipe'lerini devre dışı bırakır).
- Dosya adları küçük harf, boşluksuz ASCII: `03-system-architecture.tex`, `figures/block-diagram.pdf`.
- Format'ın zorunlu tuttuğu ayarlar (kenar boşluğu, font, satır aralığı) değiştirilmez.
- Şablon, `build.ps1` ile **exit code 0** ve *LaTeX errors* olmadan derlenmelidir.

---

## 3. Ortak Dosyalar ve Sınıf Arama

- Standart sınıflar (`IEEEtran`, `llncs`, `elsarticle`, `acmart` …) MiKTeX'ten gelir,
  kopyalanmaz. Kontrol: `kpsewhich <ad>.cls`.
- Dağıtımda olmayan özel `.cls/.sty/.bst` dosyaları **`tools/tex/<format>/`** altına konur.
  `build.ps1` ve LaTeX Workshop recipe'leri `tools/tex//`'i `TEXINPUTS`/`BSTINPUTS`
  başına ekler (sondaki `//` = alt klasörlerde recursive arama). Böylece sınıf
  dosyası paper'lara kopyalanmaz, tek yerden güncellenir.

---

## 4. Yeni Format Ekleme (agent için adım adım)

1. `templates/<format>/` oluştur; kullanıcının verdiği orijinal dosyayı
   **değiştirmeden** `_original/` altına koy.
2. Sınıfı kontrol et: `kpsewhich <sınıf>.cls`. Yoksa ve kullanıcı dosyayı verdiyse
   `tools/tex/<format>/` altına koy.
3. Orijinali §2'deki sözleşmeye göre böl:
   - `\documentclass` → `main.tex`; paket/ayar satırları → `preamble.tex`;
     `\title`/`\author` → `metadata.tex`;
   - her `\section` (veya mantıksal grup) → `sections/NN-*.tex`;
   - `thebibliography` → `references.bib` (formatın `.bst`'si ile);
   - eksik/boşluklu görseller → `figures/` altında boşluksuz adlı yer tutucu.
4. Derle: `powershell -NoProfile -ExecutionPolicy Bypass -File tools/build.ps1 templates/<format>`.
5. Doğrula: exit code `0`; özetteki uyarıları incele; PDF'i orijinal ile görsel karşılaştır
   (`pdftoppm -png -r 70 templates/<format>/out/main.pdf <tmp>/p`).
6. `templates/<format>/README.md` yaz ([ieee/README.md](ieee/README.md) örnek alınır):
   sınıf, dosya haritası, format kuralları, orijinale göre farklar.
7. Bu dosyadaki §1 tablosuna satır ekle.
8. Test: `new-paper.ps1 -Template <format> -Name zz-test` → derle → test klasörünü sil.
