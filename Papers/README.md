# Papers/ — Akademik Çalışmalar

Her çalışma `Papers/<id>/` altında, bir format şablonundan türetilmiş,
**tek başına derlenebilen** bir LaTeX projesidir.

## 1. Yeni Paper

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools/new-paper.ps1 -Name 02 -Template ieee
powershell -NoProfile -ExecutionPolicy Bypass -File tools/extract-text.ps1 Papers/02/References
powershell -NoProfile -ExecutionPolicy Bypass -File tools/build.ps1 Papers/02/Output/LaTeX -PublishTo Papers/02/Output/PDF
```

`<id>` iki haneli sıra numarasıdır (`01`, `02`, …; yalnızca harf, rakam, `.`, `_`, `-`).
Klasör zaten varsa mevcut dosyalar korunur; `Output/LaTeX/main.tex` varsa `-Force` gerekir.

## 2. Paper Klasörü

```
Papers/<id>/
├─ About.txt             # başlık + araştırma sorusu (paper kimliği, kullanıcıdan)
├─ References/           # ham materyal: .docx, .pdf, .txt, .md, görseller, veri
│  └─ *.extracted.txt    # extract-text.ps1 çıktısı (yeniden üretilebilir, git dışı)
├─ Workaround/           # kullanıcının bölüm bazlı çalışma notları / planı
└─ Output/
   ├─ LaTeX/             # LaTeX projesi (derleme kökü)
   │  ├─ main.tex        # yalnızca \documentclass + \input + kaynakça
   │  ├─ preamble.tex    # format paketleri (+ paper'a özel paketler en sona)
   │  ├─ metadata.tex    # başlık, yazarlar
   │  ├─ sections/NN-*.tex
   │  ├─ references.bib
   │  ├─ figures/
   │  └─ out/main.pdf    # ara derleme çıktısı
   └─ PDF/main.pdf       # yayımlanan taslak (-PublishTo)
```

---

## 3. Rapor Yazım Düzeni (modüler)

### Ana dosya (`main.tex`)

```latex
% Template: ieee (IEEEtran, conference) -- entry point; content lives in the \input'ed files.
\documentclass[conference]{IEEEtran}
\input{preamble}
\input{metadata}

\begin{document}
\maketitle
\input{sections/00-abstract}

\input{sections/01-introduction}
\input{sections/02-related-work}
\input{sections/03-architecture}
\input{sections/04-implementation}
\input{sections/05-evaluation}
\input{sections/06-conclusion}

\input{sections/90-acknowledgment}

\bibliographystyle{IEEEtran}
\bibliography{references}
\end{document}
```

### Section dosyası (`sections/NN-name.tex`)

```latex
% !TEX root = ../main.tex
% Source: References/draft.docx, Chapter 3
\section{System Architecture}\label{sec:architecture}
...
\begin{figure}[t]
  \centering
  \includegraphics[width=\columnwidth]{block-diagram}
  \caption{Hybrid software architecture of the electronic differential.}
  \label{fig:block-diagram}
\end{figure}
```

### Numaralandırma

| Aralık | Anlam |
| --- | --- |
| `00` | Özet + anahtar kelimeler |
| `01`–`89` | Gövde (sıra = numara; araya ekleme için boşluk bırakılabilir: `03`, `05`) |
| `90`–`98` | Arka bölümler: teşekkür, ekler |
| `99` | Yalnızca şablona ait (paper'da **bulunmaz**) |

Bölüm eklemek: dosyayı oluştur + `main.tex`'e `\input` satırı ekle. Silmek: ikisini birlikte kaldır.

---

## 4. Yazım ve Format Kuralları

### İçerik

- **Dil:** Hedef formatın dili (IEEE → İngilizce, akademik ve edilgen/nesnel üslup).
  Türkçe yayınlarda teknik terimler ilk kullanımda İngilizce karşılığıyla `\emph{}` içinde verilir.
- **Kaynak sadakati:** İçerik yalnızca `References/` ve kullanıcının talimatından gelir.
  Sayı, sonuç, atıf **uydurulmaz**; eksik bilgi `% TODO: ...` yorumu olarak bırakılır ve kullanıcıya bildirilir.
- Her section dosyasının 2. satırına kaynak notu: `% Source: References/<dosya>, <bölüm>`.
- Şablon rehber metni (`02-`–`05-`, `91-`, `99-` IEEE için) paper'da tutulmaz.

### LaTeX

- Etiket önekleri: `sec:`, `fig:`, `tab:`, `eq:`, `alg:` — ör. `\label{fig:block-diagram}`.
- Çapraz referanslar daima yumuşak: `\eqref{eq:torque}`, `Fig.~\ref{fig:x}`, `Table~\ref{tab:x}`,
  `Section~\ref{sec:x}`; elle "(1)" yazılmaz.
- `\label` her zaman `\caption`'dan **sonra**.
- `eqnarray` kullanılmaz → `align` / `IEEEeqnarray`.
- Birimler SI; ondalıkta baştaki sıfır: `0.25`. Sayı–birim arası `~`: `5~ms`.
- Paper'a özel paketler `preamble.tex` sonuna eklenir; format ayarlarına dokunulmaz.

### Görseller ve tablolar

- Dosyalar `figures/` altında, **boşluksuz küçük harf ASCII** ad: `yaw-rate-response.pdf`.
- Grafik/diyagram → vektör (`.pdf`); ekran görüntüsü/fotoğraf → `.png`/`.jpg`.
- Tek sütun: `width=\columnwidth`; iki sütun: `figure*` + `width=\textwidth`.
- Yerleşim `[t]` (veya `[b]`); metinde atıflandıktan sonra gelir.

### Kaynakça

- Tüm girdiler `references.bib`'de; anahtar biçimi `soyadYILkelime`: `kingma2013auto`.
- DOI/URL varsa `doi` / `url` alanına; özel isimler başlıkta `{}` ile korunur: `{AUTOSAR}`.
- Yalnızca atıflanan girdiler basılır; `\nocite{*}` kullanılmaz.

---

## 5. Teslim Öncesi Kontrol Listesi

- [ ] `build.ps1` exit code `0`; *LaTeX errors* yok.
- [ ] *Undefined refs/cites* ve *BibTeX warnings* yok (bilinçli istisnalar not edildi).
- [ ] *Overfull hbox* yok (gerekirse cümle/şekil genişliği düzeltildi).
- [ ] Şablon rehber metni ve `99-*` notları kaldırıldı; `\thanks` dolduruldu ya da silindi.
- [ ] Yazar bilgileri, başlık, anahtar kelimeler doğru; başlık/özette matematik yok.
- [ ] Sayfa sınırı sağlanıyor; PDF görsel olarak kontrol edildi.
