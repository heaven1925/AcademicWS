# IEEE Conference Template (`IEEEtran`)

IEEE konferans bildirileri için modüler şablon. Kaynak: kullanıcının eklediği
resmi IEEE LaTeX şablonu ([_original/ieee-format.tex](_original/ieee-format.tex), değiştirilmedi).

- Sınıf: `\documentclass[conference]{IEEEtran}` (MiKTeX paketi `ieeetran`)
- Kaynakça stili: `IEEEtran.bst` (numaralı, atıf sırasına göre)
- Önizleme: [out/main.pdf](out/main.pdf) (3 sayfa)

## 1. Dosya Haritası

| Dosya | İçerik | Orijinaldeki karşılığı |
| --- | --- | --- |
| `main.tex` | Sınıf + `\input` sırası + kaynakça | iskelet |
| `preamble.tex` | `cite`, `amsmath`, `algorithmic`, `graphicx`, `textcomp`, `xcolor`, `url`; `\graphicspath`; `\BibTeX` | preamble |
| `metadata.tex` | `\title`, `\thanks`, 6 yazar bloğu | `\title`, `\author` |
| `sections/00-abstract.tex` | `abstract` + `IEEEkeywords` | Abstract, Index Terms |
| `sections/01-introduction.tex` | I. Introduction | §I |
| `sections/02-preparation.tex` | II. Prepare Your Paper…, A–B | §II-A, II-B |
| `sections/03-equations.tex` | Equations, LaTeX-Specific Advice | §II-C, II-D |
| `sections/04-style-guide.tex` | Common Mistakes, Authors, Headings | §II-E…II-G |
| `sections/05-figures-tables.tex` | Tablo + şekil örneği | §II-H |
| `sections/90-acknowledgment.tex` | Acknowledgment (numarasız) | Acknowledgment |
| `sections/91-references-guide.tex` | Atıf kuralları (şablon rehberi) | "References" metni |
| `sections/99-template-notice.tex` | Kırmızı "şablon metnini silin" notu | son paragraf |
| `references.bib` | `b1`–`b11` girdileri | `thebibliography` |
| `figures/placeholder.png` | Yer tutucu şekil | eksik ekran görüntüsü |

## 2. Orijinale Göre Farklar

| Değişiklik | Neden |
| --- | --- |
| `thebibliography` → `references.bib` + `IEEEtran.bst` | Modüler, yeniden kullanılabilir kaynakça; numaralar atıf sırasına göre otomatik. |
| `Ekran Resmi 2026-03-15 23.39.31.png` → `figures/placeholder.png` | Dosya yoktu ve adında boşluk vardı → derleme hatası. |
| "References" rehber başlığı → "Notes on References" | Kaynakça kendi "References" başlığını üretir; çift başlık önlendi. |
| Units maddesindeki tek tırnak (`` ` ``) ve fazla `)` düzeltildi | Açılış tırnakları hatalı görünüyordu. |
| `b8`–`b11` rehber metinde atıflandı | BibTeX yalnızca atıflanan girdileri basar. |
| Kırmızı not `{\color{red} ...}` grubuna alındı | Renk sonraki içeriğe sızmasın. |

Bilinen tek uyarı: `Warning--empty year in b5` (orijinalde de yıl yok, "in press" örneği).

## 3. Paper'da Kullanım

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools/new-paper.ps1 -Template ieee -Name 01
```

Ardından (ayrıntı: [Papers/README.md](../../Papers/README.md)):

1. `02-`–`05-`, `91-`, `99-` rehber section'larını sil; `main.tex`'ten `\input`'larını kaldır.
2. Paper yapısına göre gövde section'larını oluştur (ör. `02-related-work`, `03-architecture`, …).
3. `metadata.tex`: gerçek yazar sayısı kadar blok bırak; `\thanks` yoksa sil;
   başlıktaki `*` ve alt başlık notunu kaldır.
4. `references.bib`'i gerçek kaynaklarla değiştir.

## 4. IEEE Format Kuralları (özet)

- Kenar boşluğu, sütun genişliği, font ve satır aralığı **değiştirilmez**.
- Başlık ve özette sembol, özel karakter, dipnot ve matematik **kullanılmaz**; alt başlık kullanılmaz.
- Kısaltmalar metinde ilk kullanımda açılır (özette açılmış olsa bile).
- Denklemler numaralı; atıf `\eqref{eq:x}`; cümle başında "Equation \eqref{eq:x}".
- Şekil: `Fig.~\ref{fig:x}` (cümle başında da); başlık şeklin **altında**.
  Tablo: başlık tablonun **üstünde**; tablo dipnotları harfle.
- Şekil/tablo sütun üstüne veya altına (`[t]`/`[b]`); geniş olanlar `figure*`/`table*`.
- Atıflar `[1]` biçiminde; noktalama köşeli parantezden sonra; "Ref. [3]" yazılmaz.
- 6'dan az yazarlı kaynaklarda tüm yazarlar yazılır ("et al." yok).
- Teşekkür başlığı `\section*{Acknowledgment}` (Amerikan yazımı, "e" yok).
- Gönderimden önce **tüm şablon metni** silinmeli; sayfa sınırına uyulmalı.
- Journal varyantı gerekirse: `\documentclass[journal]{IEEEtran}` (yazar blokları farklıdır).
