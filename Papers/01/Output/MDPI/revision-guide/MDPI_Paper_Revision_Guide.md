# Makale Revizyon Rehberi — MDPI İçerik Güncellemesi

**Çalışma:** *A Lifecycle-Oriented Model-Based and Component-Based Software Development Approach for Real-Time Embedded Systems*  
**Dayanaklar:** `LaTeX.zip`, `main-mdpi.pdf`, önceki IEEE/LaTeX sürümü ve tezdeki doğrulanabilir teknik bilgiler.  
**Hedef:** Mevcut makaleyi baştan yazmadan, altı odaklı revizyonu uygulamak; önerilen yaklaşım ile gösterilen kanıtları birbirinden ayırmak.

> **ÖNEMLİ KAYNAK NOTU:** `LaTeX.zip` içindeki `LaTeX/main.tex` dosyası `\documentclass[conference]{IEEEtran}` kullanıyor. Bu ZIP, MDPI sınıfına ait gerçek ana kaynak proje değildir. İçerikler MDPI PDF ile büyük ölçüde eşleşir; aşağıdaki dosya/satır konumları ZIP'in **IEEE LaTeX kaynakları** içindir. MDPI sürümünün `.tex` dosyası mevcutsa aynı metin değişiklikleri o sürümde de uygulanmalıdır. Şablon dönüşümü varsayılmamalı.

## 0. Çalışma kuralları

- Genel hiyerarşiyi koru: Abstract → Introduction → Related Work → Proposed Approach → Reference Implementation → Case Study → Evaluation → Discussion → Conclusion.
- Yenilik iddiası **yeni Ackermann algoritması**, **yeni RTOS mekanizması**, **yeni lifecycle modeli** veya **AUTOSAR uyumluluğu** değildir. Katkı, model-generated ve manually developed component-based yazılımların ortak lifecycle, arayüz, execution ve verification sözleşmesi içinde sistematik bütünleştirilmesidir.
- Var olan denklemleri ve `\label{...}`, `\ref{...}`, `\eqref{...}`, `\cite{...}` anahtarlarını, gerekli olmadıkça değiştirme.
- Veri, ölçüm, WCET, jitter, test sonucu, coverage oranı, hardware iddiası veya bibliyografik kayıt **uydurma**.
- “Önerilen yöntem / referans gerçekleştirimde gözlemlenen / henüz doğrulanmayan” ayrımını makale boyunca koru.
- Yalnızca tezde veya kaynakta desteklenen teknik gerçekleri kullan. Yapılmamış deneyleri sonuç diye yazma.
- Değişiklik sonrası LaTeX'i derle; `undefined references/citations`, `overfull hbox`, taşma, küçük grafik metinleri ve şekil numaralarını kontrol et.

## 1. Dosya–değişiklik haritası

| No | İçerik | Kaynak dosya | Odak |
|---|---|---|---|
| 1 | SSS / AUTOSAR RTE benzetmesi | `LaTeX/sections/03-approach.tex` | § Component Interaction and Data Exchange; mevcut ilk paragraf |
| 1b | Snapshot / timestamp sınırı | aynı dosya | `\eqref{eq:ops}` sonrası paragraf |
| 2a | Wrapper rate-adaptation sınırı | `LaTeX/sections/03-approach.tex` | § Real-Time Execution Model, `\eqref{eq:modelrate}` çevresi |
| 2b | Başlangıç output durumu | `LaTeX/sections/04-implementation.tex` | § Model-Based Software Integration, wrapper açıklaması |
| 2c | Listing ve gerçek konfigürasyon | aynı dosya | Listing `lst:wrapper` ve `TODO(data)` |
| 3 | Requirements → Test → CI | `LaTeX/sections/06-evaluation.tex` | § Verification Evidence ve `fig:verifexample` |
| 4a | Real-time scope | `LaTeX/sections/03-approach.tex` | § Real-Time Execution Model |
| 4b | Discussion real-time | `LaTeX/sections/07-discussion.tex` | § Real-Time Behavior |
| 4c | Timing evidence table | `LaTeX/sections/06-evaluation.tex` | `tab:rtevidence`, isteğe bağlı sadeleştirme |
| 5a | Figure 1 | `LaTeX/figures/fig-lifecycle.tex` | TikZ kutular / oklar / okunabilirlik |
| 5b | Figure 7 | `LaTeX/figures/systemview-trace.png` | Orijinal izi koruyarak yayın ölçeği |
| 5c | Figure 8 | `LaTeX/figures/scripts/plot_scenarios.py` | Grafik fontu/legend/çizgiler; CSV gerek |
| 5d | Figure 9 | `LaTeX/figures/fig-verification-example.tex`, `LaTeX/figures/code/*.c` | Kutular, kod satırı, CI pipeline |
| 6 | Results & Discussion | `LaTeX/sections/07-discussion.tex` | § Integration / Real-Time / Limitations / Research Question / Comparison |
| Final | Sonuç uyumu | `LaTeX/sections/08-conclusion.tex` | Gerekirse 1–2 cümle terminoloji uyumu |

---

## 2. Değişiklik 1 — SSS / AUTOSAR RTE ilişkisinin sadeleştirilmesi

**Yer:** `sections/03-approach.tex`, `\subsection{Component Interaction and Data Exchange}` başlığından hemen sonra bulunan, `The SSS takes over...` diye başlayan paragraf.

**Problem:** SSS, AUTOSAR RTE'nin fonksiyonlarını üstleniyormuş gibi anlaşılabiliyor. Doğru iddia: AUTOSAR RTE'nin *sender–receiver* haberleşme fikrinden ilham alan, daha sınırlı bir veri alışverişi arayüzü.

**Yerine kullanılacak metin (LaTeX):**

```latex
The Shared Signal Store (SSS) adopts a lightweight
communication concept inspired by the sender--receiver
mechanisms of the AUTOSAR Runtime Environment
(RTE)~\cite{autosar2025classic}. It provides a common
interface through which software components exchange
signals without direct dependencies on one another.
Unlike a full AUTOSAR RTE, the SSS is limited to
controlled data exchange and consistency management
using RTOS synchronization primitives. Formally,
the store is a triple of partitions
```

**Korunacak içerik:** `eq:store`, `eq:owner`, `eq:ops` denklemleri, raw/processed/command bölümleme ve tek yazıcı politikası.

**`\eqref{eq:ops}` sonrası açıklamaya eklenecek cümleler:**

```latex
Snapshot consistency prevents consumers from observing
partially updated shared data. It does not, by itself,
ensure that all signals in a snapshot originate from
the same execution cycle. The stored timestamps and
validity flags can support application-specific
freshness checks, where implemented.
```

**Sınır:** Mevcut kaynakta freshness enforcement gösterilmediği için “stale data are automatically rejected” gibi yeni bir iddia eklenmeyecek. SSS, AUTOSAR uyumlu ya da bire bir RTE muadili diye sunulmayacak.

---

## 3. Değişiklik 2 — Wrapper'ın sınır koşullarının tamamlanması

### 2A. Model sample time ile görev periyodu ilişkisi

**Yer:** `sections/03-approach.tex`, `\subsection{Real-Time Execution Model}` içinde `\label{eq:modelrate}` çevresi.

Mevcut `T_s = N T_M` denklemi **korunmalı**. `last valid outputs` ifadesi model henüz step çalıştırmamışsa her zaman doğru değildir.

**Mevcut açıklamanın uygun bölümünü şununla değiştir:**

```latex
Runnables are mapped to tasks by time base rather
than solely by component ownership (P6). A runnable
that must stay aligned with the model step can
therefore execute in $\tau_M$ even if its component
is owned by ASW. For the simple wrapper used here,
the model sample time is a positive integer multiple
of the MBSW task period. The wrapper executes the
generated step function on every $N$-th activation
and holds its most recently computed outputs between
step executions, giving
\begin{equation}
  T_s = N\,T_M, \qquad N \in \mathbb{N}^{+},
  \label{eq:modelrate}
\end{equation}
Other sample-time relationships require a different
scheduling or rate-adaptation strategy; the model-
generated code itself is not modified.
```

> **Teknik sınır:** Bu wrapper **tam sayı bölme** destekler; genel fractional/asynchronous sample-rate conversion yaptığı iddia edilemez.

### 2B. İlk geçerli çıktı davranışı

**Yer:** `sections/04-implementation.tex`, `\subsection{Model-Based Software Integration}`, `On its first invocation...` diye başlayan paragraf.

**Yerine kullanılacak metin:**

```latex
On its first invocation, the wrapper initializes
the generated model. It then invokes the model's
\texttt{step()} function according to the configured
integer rate ratio $N$ in~\eqref{eq:modelrate}.
Between successive step executions, it returns the
previously computed output values.

Before the first step execution, no model-computed
control output is available. Any output returned
in this initial interval reflects the model's
initialized output state; it must not be described
as a validated control result without an explicit
output-validity policy. The wrapper maintains the
invocation schedule and I/O mapping outside the
generated code, allowing model regeneration without
manual edits to the generated source.
```

**Listing:** `lst:wrapper` kodunu gerçek implementasyonun doğrulanmış davranışını değiştirmeden koru. Özellikle `s_inited`, `s_cnt`, `ACK_CALL_EVERY_N`, `rtU` ve `rtY` davranışını tutarlı göster.

**Kaynak doğrulama notları:**
- `N >= 1` konfigürasyonu güvenceye alınmalı; `N=0` modulo sıfıra neden olur. Bu kontrol gerçek kodda yoksa eklenmiş gibi yazılmamalı.
- Kaynakta MBSW **5 ms** olarak verilirken eski wrapper yorumlarında **10 ms / 20 ms** örneği bulunabiliyor. Bu notun hangi firmware build'i anlattığı teyit edilmeden tek bir örnekleme zamanı uydurulmamalı.
- Modelin `initialize()` çağrısının `rtY` değerlerini güvenli/valid biçimde hazırladığı doğrulanmadıkça böyle bir garanti verilmemeli.
- Modelin yeniden üretilmesinin tüm testleri otomatik olarak geçersiz kılmadığı iddia edilmemeli; model değişiklikleri regression test gerektirebilir.

---

## 4. Değişiklik 3 — Gereksinim / kod / test kanıtının ölçülü ve genel anlatımı

**Yer:** `sections/06-evaluation.tex`, `\subsection{Verification Evidence}` içinde ilk büyük paragraf.

**Problem:** `each of its 19 component requirements is linked one-to-one` ifadesi gereksiz kesinlik taşıyor; tezde bazı test gereksinimleri birden fazla komponent gereksinimini kapsıyor. Burada izlenebilirlik mekanizmasını vurgulamak yeterli.

**Mevcut paragrafı daha kısa biçimde aşağıdaki metinle değiştir:**

```latex
Verification follows the requirements-to-evidence
chain of the proposed lifecycle. High-level
requirements are decomposed into component-level
requirements, which inform implementation and
corresponding unit-test requirements. A traceability
structure links requirements, implementation
artifacts, tests, and analysis reports.

The \texttt{BrakeProcessor} provides a representative
example of this workflow. Figure~\ref{fig:verifexample}
illustrates a requirement together with a related
implementation excerpt, an illustrative unit test,
and the CI pipeline. Unit testing with
CUnit~\cite{cunit2025}, static analysis with
Cppcheck~\cite{cppcheck2025}, complexity analysis
with Lizard~\cite{lizard2025}, and coverage analysis
with gcovr~\cite{gcovr2025} provide complementary
verification evidence. Hardware-dependent
interfaces are replaced by stubs where appropriate
so that component tests can run under controlled
conditions.

The recorded CI run for this representative
component completed successfully under the
configured quality-gate policy. Testing the
component in both Windows and containerized Linux
environments provides limited evidence of build
reproducibility, but does not establish full
platform portability under ISO/IEC~25010~\cite{iso25010}.
```

**Caption:** `fig:verifexample` için:

```latex
\caption{Representative requirements-to-verification
workflow: (a) component requirement,
(b) corresponding implementation excerpt,
(c) illustrative unit test, and
(d) continuous-integration stages and quality gates.}
```

**Kritik not:** Fig. 9'daki `REQ-BRKP-13` ile `UTR-BRKP-13` örneği kaynakla karşılaştırılmalı. Test kodu temsili ise *illustrative* açıklaması korunmalı. Başarı ölçütleri ve quality-gate eşikleri ancak mevcut CI artefaktlarıyla desteklendiği ölçüde kesin sonuç sayılabilir; `>90%` ile `>=90%` aynı anlamda değildir. Test edilmiş model-generated yazılımın tamamı için genelleme yapılmamalı.

---

## 5. Değişiklik 4 — Real-time analysis'ı ikincil konuma almak

**Amaç:** Bu çalışma formal schedulability/performance makalesi değil; önerilen geliştirme yaklaşımının farklı RTOS ortamlarında **değerlendirilebilir bir yürütme modeli** sunduğunu göstermeyi amaçlıyor.

### 4A. Section 3.4

**Yer:** `sections/03-approach.tex` içindeki rate-monotonic ordering paragrafının sonu.

```latex
The resulting periodic execution structure
provides a basis for application-specific
timing and schedulability analysis, if required.
Such analysis must use actual task execution
bounds, priorities, synchronization effects,
release behavior, and deadlines; it is not
claimed as part of the present feasibility
evaluation.
```

### 4B. Section 7.2'yi kısa tut

**Yer:** `sections/07-discussion.tex`, `\subsection{Real-Time Behavior}`.

**`eq:rm` utilization denklemini ve onu çevreleyen analizi kaldır.** (Denkleme başka atıf varsa temizle; `eq:period` korunacak.) Bölüm için:

```latex
\subsection{Real-Time Behavior}\label{sec:disc-rt}
The execution model explicitly defines task
periods, priorities, release mechanisms, and
synchronization boundaries. This allows
established timing-analysis and schedulability
methods to be applied when an application
requires them, provided that the complete task
set and relevant blocking and release effects
are included.

In the reference implementation, SystemView
traces illustrate the observed task organization.
They do not establish quantitative timing
bounds or a formal real-time guarantee. The
primary focus is the development and integration
approach rather than a schedulability proof.
```

### 4C. Table 4 ve Evaluation

`sections/06-evaluation.tex` içindeki `tab:rtevidence` tablosunu **korumak** akademik şeffaflık açısından güvenli. Ancak ana temaya göre kısaltmak istenirse üç satıra indirilebilir:

| Category | Evidence | 
|---|---|
| Configuration | Task periods, priorities and release primitives |
| Observation | Qualitative SystemView task/CPU-activity traces |
| Quantitative timing proof | Not performed; requires raw timing traces and task/deadline data |

Gerçek ölçüm olmadıkça CPU utilization, WCET, jitter veya deadline miss sayısı ekleme. Yalnızca kısa görüntüye dayanarak süre/istatistik çıkarma. Kullanıcının tercihi gereği yeni bir timing experiment zorunlu görev haline getirilmemeli.

**Teknik uyarı:** Formal analiz bir gün yapılacaksa SM/OSM, timer-service task, mutex kaynaklı blocking ve release jitter hesaba katılmalı. Üç görevli rate-monotonic yeterlilik denklemi bütün sistemi kanıtlamaz.

---

## 6. Değişiklik 5 — Figure 1, 7, 8, 9 yayın ölçeği

### 5A. Figure 1 — Lifecycle (`figures/fig-lifecycle.tex`)

**Mevcut durum:** Dar `text width=14.4mm` kutular ve manuel kelime bölmeleri (`require\-ments`, `Implemen\-tation`) okunabilirliği azaltıyor.

**Yap:**
1. Dokuz lifecycle aşamasını ve sıralamasını koru; metinleri hiç çıkarmadan tasarımı iyileştir.
2. Kutu genişliklerini ve node koordinatlarını **birlikte** düzenle. Tek başına `text width` büyütmek taşma yaratabilir.
3. Gerekiyorsa iki satırlı akış yap; Development (1–5) ve Verification (6–9) gruplarını ayırt et.
4. Requirements ↔ verification traceability görselde izlenebilir olmalı; yeni bir yaşam döngüsü icat ediliyormuş izlenimi verilmemeli.
5. MDPI tek sütun sayfa genişliği ve IEEE iki sütun genişliği farklıdır; hedef formatta PDF render ile kontrol et.
6. Kelimeleri gereksiz tireyle bölme; metinler yayın boyutunda okunmalı.

**Başlangıç stili (yalnızca geometri yeniden tasarlanırsa):**

```latex
\tikzset{st/.style={
  blk, fill=white,
  text width=19mm,
  minimum height=12mm,
  font=\footnotesize
}}
```

**Not:** Bu ayar tek başına uygulanacak bir yama değildir; dokuz kutunun konumu ve figure width buna göre yeniden hesaplanmalı.

### 5B. Figure 7 — SystemView (`figures/systemview-trace.png`)

- Orijinal SystemView izini ve task/CPU bilgilerini koru.
- Boş kenarları kırp; okunabilirliği artıracak boyut/yerleşim düzeni yap.
- Kaynak uygulamadan yüksek çözünürlüklü export alınabiliyorsa onu tercih et.
- Grafik üzerine elle süre, WCET, CPU yüzdesi, jitter veya deadline sayısı ekleme.
- Orijinal yazılar büyütülmüyorsa pikselleşmiş rastgele upscale yerine en iyi mevcut görüntüyü kullan.
- LaTeX yerleşiminde `fig:systemview` etiketini koru.

### 5C. Figure 8 — Functional Scenarios (`figures/scripts/plot_scenarios.py`)

- Script dört adet `figures/data/<scenario>.csv` bekliyor; **CSV'ler verilen ZIP'te yok**. Kaynak veriler olmadan grafikleri yeniden hesaplama, manuel grafik uydurma.
- CSV elde edilirse yalnızca sunum parametrelerini değiştirerek PDF/SVG vektör plot üret: font 9–11 pt, daha kalın çizgiler, sade legend, düşük tick yoğunluğu, gri tonlarında ayırt edilir çizgi stilleri ve işaretleyiciler.
- Mevcut `figures/scenario-*.png` grafiklerinin gerçek değerlerini değiştirme; tüm senaryo sırası ve caption ilişkisi korunmalı.
- Dört panelin karşılaştırılması için ikiye iki düzeni koru; hedef şablonda tek panelin eksen yazıları okunabilir olmalı.

**Yalnızca veri sağlandığında kullanılabilecek başlangıç rcParams:**

```python
plt.rcParams.update({
    "font.family": "serif",
    "font.size": 10,
    "axes.labelsize": 10,
    "legend.fontsize": 9,
    "xtick.labelsize": 9,
    "ytick.labelsize": 9,
    "legend.frameon": False,
    "pdf.fonttype": 42,
})
```

### 5D. Figure 9 — Verification (`figures/fig-verification-example.tex`)

- `REQ-BRKP-13 → implementation → illustrative unit test → CI pipeline` anlatımını koru.
- Üç üst panel ve alt pipeline, hedef yayın ölçeğine uygun fontlarla düzenlensin; kod kısaltılırsa davranışı/uygunluğu bozma.
- `figures/code/apply_slew.c` ve `figures/code/test_slew.c` **temsili excerpt** olarak anılmalı; kullanıcı verisinde olduğu kanıtlanmamış yeni assertion veya ölçüm eklenmemeli.
- Pipeline'daki `build/test/analyze/report/deploy` sırası korunmalı.
- Görselde quality-gate eşiklerinin gerçek CI tanımıyla uyumu kontrol edilmeli; doğrulanmamış sayıları değiştirme.
- LaTeX etiketi `fig:verifexample` korunmalı.

**Kısa caption (Bkz. Bölüm 4):** “Representative requirements-to-verification workflow...”

---

## 7. Değişiklik 6 — Results and Discussion'ı üç net soruya bağlamak

**Yer:** `sections/07-discussion.tex`.

### 6A. Ne sağlıyoruz? — Section 7.1

`\subsection{Integration Within the Development Approach}` başlığı kalabilir. Paragrafı şununla değiştir:

```latex
The proposed approach establishes a common
development lifecycle and an explicit
architectural integration contract for
model-generated and manually developed
component-based software. This contract
specifies functional ownership, data-exchange
interfaces, execution contexts, and model
integration boundaries, while the lifecycle
links these decisions to requirements and
verification activities. The reference
implementation demonstrates how these elements
can coexist in a single embedded control system.
```

### 6B. Ne gösterdik? — Results sınırı

Section 7.1 veya kısa takip cümlesi:

```latex
Within the evaluated electronic-differential
case study, the runtime observations, functional
scenarios, and representative component-level
verification artifacts support the feasibility
of the proposed integration approach. They do
not establish superiority over alternative
engineering processes or execution platforms.
```

### 6C. Neyi henüz göstermedik? — Section 7.4

`\subsection{Limitations}` paragrafı:

```latex
The evidence is limited to one embedded control
case study and establishes feasibility rather
than general effectiveness. The work does not
quantify performance improvements over competing
development approaches, development time or
cost reductions, or portability across different
RTOS and microcontroller platforms. Formal
real-time guarantees, hardware-in-the-loop
validation, and systematic system-level fault
injection are outside the reported evaluation.
Detailed requirements-to-test evidence is shown
for one representative component, and the
architecture is AUTOSAR-inspired rather than
AUTOSAR-conformant. Further case studies and
comparative evaluations are needed to assess
these properties.
```

### 6D. Research Question — Section 7.5

Mevcut `(i) ... (v)` maddeleri **koru**. Mevcut son cümleyi gerektiğinde aşağıdakiyle genişlet:

```latex
Accordingly, the electronic differential
provides one implementation example of this
pattern. Other periodically executed control
models may be integrated under the same
architectural rules, but broader effectiveness
remains to be evaluated in additional systems.
```

### 6E. Literatür karşılaştırması — Section 7.6 / Table 5

Mevcut tabloyu koru, ancak:
- `Tooling effort` satır adını **`Tooling characteristics`** şeklinde değiştir.
- “high tooling effort” gibi nitel yorumları ölçüm sonucuymuş gibi sunma; gerekirse “extensive configuration toolchain” gibi betimleme kullan.
- AUTOSAR ile model-implementation çalışmalarına göre **konumlandırma** yapılabilir, fakat hız, maliyet veya kalite üstünlüğü iddia edilemez.

### 6F. Conclusion hizalaması

`sections/08-conclusion.tex` kısa kalsın. Üç sonucu korusun: (i) tanımlanan yaklaşım, (ii) tek case study'de uygulanabilirlik kanıtı, (iii) gelecekte nicel zamanlama, HIL ve farklı platform çalışmaları. Yeni test sonucu ekleme.

---

## 8. Son kalite kontrol ve teslim kriterleri

### İçerik bütünlüğü

- [ ] Bütün paragraflar **approach / implementation / evidence / future work** ayrımını koruyor.
- [ ] SSS “AUTOSAR RTE replacement” değil, sender–receiver ilkesinden esinlenmiş arayüz.
- [ ] Snapshot consistency, cross-cycle freshness garantisiymiş gibi aktarılmıyor.
- [ ] Wrapper için `N >= 1`, yalnızca tam sayı oran ve ilk geçerli output ayrımı doğru.
- [ ] Component ownership ile execution task context karıştırılmıyor.
- [ ] Verification kısmında bir-bir eşleme ve model-generated yazılımın eksiksiz test edildiği gibi iddialar yok.
- [ ] RTOS timing kanıtı qualitative; formal guarantee veya WCET değeri yok.
- [ ] Discussion, “sağlanan yaklaşım / gösterilen feasibility / henüz gösterilmeyen faydalar” ayrımını içeriyor.
- [ ] Tezle uyumsuz yeni sayısal değer, test sonucu veya bibliyografik referans eklenmedi.

### Grafik ve LaTeX

- [ ] Figure 1, 7, 8, 9 yayın ölçeğinde okunabilir.
- [ ] Figure 7 ve 8'de kaynak veriler/görüntüler değiştirilmedi.
- [ ] Fig. 9'un kod parçaları illustrative olarak etiketlendi.
- [ ] Tüm `\label`, `\ref`, `\eqref`, `\cite` bağlantıları çalışıyor.
- [ ] PDF derleniyor; warning/overflow kontrolü yapıldı.
- [ ] ZIP'te kaynak olmayan **MDPI** şablonu varmış gibi hareket edilmedi. MDPI ana kaynak yoksa güncellenmiş IEEE LaTeX teslim edilir ve MDPI'ye aktarım açıkça sonraki adım olarak belirtilir.

## 9. İstenen çıktı

1. Güncellenmiş **gerçek LaTeX kaynak projesi** (`.tex`, figürler, bibliyografya).
2. Derlenebilir **PDF** (ortam izin veriyorsa).
3. `CHANGELOG.md`: dosya/düzenleme/kaynak kanıtı/sınır notları.
4. `UNRESOLVED_ITEMS.md`: doğrulanamayan konfigürasyonlar, eksik CSV/ham SystemView verileri, MDPI kaynak eksikliği gibi açık maddeler.
5. Hiçbir dosyayı sessizce silme; gerekiyorsa grafik kaynaklarının orijinallerini koru.
