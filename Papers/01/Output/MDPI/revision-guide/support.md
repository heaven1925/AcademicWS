. En önemli bilimsel sorunlar
A. Gereksinim–test eşlemesi bire bir değil
Makalenin Section 6.4 bölümünde, BrakeProcessor'a ait 19 komponent gereksiniminin her birinin bire bir unit-test requirement ile eşlendiği ifade ediliyor. main-mdpi.pdf

Ancak tezinizin eklerinde UTR-BRKP-01'in hem REQ-BRKP-01 hem de REQ-BRKP-10'u, UTR-BRKP-03'ün de REQ-BRKP-03 ile REQ-BRKP-19'u kapsadığı görülüyor.
Dolayısıyla eşleme one-to-one değil, izlenebilirlik matrisi üzerinden tanımlanmış bir requirement-to-test mapping.
Bu yalnızca ifade tercihi değil, kaynak belgeyle tutarlılık meselesi. Düzeltilmeli.
B. Lifecycle'ın tamamına ilişkin doğrulama kanıtı aynı güçte değil
Makale, yaklaşımın iki yazılım geliştirme yöntemini gereksinimlerden CI'a kadar taşıdığını söylüyor. Ancak ayrıntılı CUnit ve coverage kanıtı özellikle manuel geliştirilmiş BrakeProcessor için verilmiş.
Model-generated kodun kendi gereksinimlerine göre nasıl test edildiği, model değiştiğinde hangi regression testlerinin koştuğu ve bütünleşik sürümün hangi kabul kriterlerinden geçtiği aynı açıklıkta gösterilmiyor.
Burada önerilen genel süreç ile referans uygulamada kanıtlanan süreç ayrılmalı. Aksi durumda kapsamlı bir lifecycle doğrulaması tamamlanmış izlenimi oluşabilir.
C. Gerçek zamanlılık kanıtı sınırlı
MDPI sürümünde doğru bir tercih yapılarak Table 4 ile mevcut ve eksik zamanlama kanıtı açıkça ayrılmış. Fig. 7'de kısa bir SystemView izi mevcut; fakat execution time, jitter, deadline-miss ve WCET ölçümleri raporlanmıyor. main-mdpi.pdf

Bu haliyle periyodik çalışma davranışının gözlemlendiği söylenebilir, fakat zamanlama garantisi ya da schedulability kanıtı sunulamaz.
Bu eksiklik bir development approach çalışmasını tek başına geçersiz kılmaz. Ancak tam dergi makalesinde, özellikle gerçek zamanlı mimari ana katkılardan biriyken, önemli bir hakem eleştirisi doğurabilir.
D. RTOS zamanlama analizinin matematiksel sınırları netleştirilmeli
Section 7.2'de rate-monotonic utilization koşulu veriliyor:
\[
U=\sum_d\frac{C_d}{T_d}\leq n(2^{1/n}-1)
\]

Denklem doğru bir klasik yeterlilik testine dayanıyor. Ancak mevcut sistemin tamamına doğrudan uygulanabileceği izlenimi teknik açıdan sorunlu. main-mdpi.pdf

Çünkü mimaride yalnızca BSW, MBSW ve ASW yok. Ayrıca SM/OSM, timer-service task ve mutex kaynaklı blocking de bulunuyor.
Dolayısıyla gerçek bir schedulability analizi yapılacaksa şunlar hesaba katılmalı:
- Bütün ilgili görevlerin execution-time değerleri ve deadline'ları.
- Shared Signal Store mutex'inin oluşturabileceği blocking.
- Timer-service task'ın çalışma süresi ve önceliği.
- Release jitter ve olası semaphore coalescing/overrun durumları.
Önerim: Denklemi kaldırmayın; ancak üç görevli basitleştirilmiş bir model için örnek olduğunu açıklayın. Gerçek gerçekleştirimin analizi için tüm görevler, blocking ve release jitter hesaba katılmalıdır.
Ayrıca 1 ms'lik BSW periyodunun FreeRTOS software timer ile gerçekleştirilebilmesi için RTOS tick çözünürlüğünün uygun olduğu configTICK_RATE_HZ üzerinden doğrulanmalı. Makalede bu parametrenin değeri bulunmuyor.
E. SSS ile AUTOSAR RTE arasındaki ilişki fazla güçlü anlatılıyor
Section 3.3'te SSS'nin, AUTOSAR Runtime Environment'ın görevini sadeleştirilmiş biçimde üstlendiği söyleniyor. main-mdpi.pdf

Bu, mimari benzetme olarak yararlı; fakat AUTOSAR RTE çok daha geniş bir mekanizma.
SSS esas olarak kontrollü veri alışverişi, veri sahipliği ve senkronizasyon sağlıyor. RTE'nin bütün hizmetlerini gerçekleştirmiyor.
Ben şu kavramsal tanımlamayı tercih ederdim:
The SSS is inspired by the sender–receiver communication principles of the AUTOSAR Runtime Environment, providing a lightweight data-exchange abstraction over RTOS synchronization primitives.

Ayrıca SSS'nin atomik snapshot sağlaması, bütün verilerin aynı kontrol çevrimine ait olduğunu garanti etmez. Bir snapshot içerisinde farklı görev periyotlarından gelen veriler bulunabilir.
Timestamp ve validity alanlarının kullanılmasına rağmen veri tazeliğinin (data freshness) nasıl değerlendirildiği açıkça gösterilmiyor. Bunun ya arayüz sözleşmesinde netleştirilmesini ya da sınırlılık olarak belirtilmesini öneririm.
F. Wrapper anlatımında iki sınır koşulu eksik
Wrapper makalenin en önemli teknik bileşenlerinden. Ancak iki konu netleştirilmeli:
İlk model çıktısı: ACK_CALL_EVERY_N değeri 1'den büyükse ilk model step çağrısından önce döndürülen değer gerçekten “last valid output” mu, yoksa modelin başlangıç değeri mi? Bu ayrım açık olmalı.
Sample-time uyumu:
\[
T_s=NT_M
\]

ilişkisi yalnızca model sample time'ın MBSW periyodunun pozitif tam sayı katı olduğu durumları kapsıyor. Dolayısıyla wrapper her türlü farklı örnekleme hızını destekliyormuş gibi anlatılmamalı.
Burada önerilen entegrasyonun kapsamı daha kesin sınırlandırılabilir. main-mdpi.pdf


3. Bölüm bazında MDPI değerlendirmesi
Bölüm	Olgunluk	Değerlendirme
Abstract	Yüksek	İdeal uzunluğa yakın, problemi ve katkıyı açık aktarıyor
1. Introduction	Yüksek	Problem, araştırma sorusu ve katkılar uyumlu
2. Related Work	Orta–yüksek	Doğru literatür eksenleri var; gap daha güçlü kanıtlanabilir
3. Proposed Approach	Yüksek	Makalenin teknik ve kavramsal çekirdeği
4. Reference Implementation	Yüksek	Gerçekleştirim açıklayıcı, wrapper özellikle değerli
5. Case Study	Yüksek	Genel yaklaşımın somut örneğe eşlenmesi başarılı
6. Evaluation	Orta	İşlevsel kanıt var; sistem düzeyinde nicel kanıt sınırlı
7. Results and Discussion	Orta–yüksek	Sade ve anlaşılır; karşılaştırma daha analitik olabilir
8. Conclusion	Yüksek	Kısa ve ana araştırma katkısına odaklanıyor
MDPI yayın hazırlığı	Tamamlanmamış	Metadata, beyanlar ve görsel düzenlemeler gerekiyor
Abstract ve Keywords
Abstract'ın kısaltılması doğru karar. MDPI sürümünde amaç, yöntem, vaka çalışması ve sonuç yaklaşık bir paragrafta aktarılıyor. Gereksiz implementasyon ayrıntıları bulunmuyor. main-mdpi.pdf

Yalnız Keywords açısından küçük bir önerim var: Component-Based Development başlığın iki ana unsurundan biri olmasına rağmen anahtar kelimelerde yok.
“Mechatronics” ilgili ama oldukça geniş. Beş kelimede kalınacaksa bunun yerine component-based development kullanılması akademik indeksleme açısından daha hedefli olabilir.
Introduction ve Related Work
Introduction'daki dört katkı artık tutarlı. Buna karşılık dördüncü katkının farklı embedded RTOS'larda kullanılabilecek genel primitiflere dayandığını söylemesi, tek FreeRTOS gerçekleştirimiyle kanıtlanmış bir portability sonucu olarak anlaşılmamalı.
Related Work'ta ise iki ayrı karşılaştırma var: Table 1 araştırma alanlarının odaklarını özetliyor; Table 5 ise teknik entegrasyon tarzlarını karşılaştırıyor. Bunları koruyabilirsiniz. Ancak Table 1'in sınıflandırması yazar değerlendirmesi olduğu için nesnel ölçüm gibi sunulmamalı.
Table 5'teki tooling effort karşılaştırması da ölçülmüş bir iş gücü/verimlilik sonucu değil, nitel bir değerlendirmedir. main-mdpi.pdf

Proposed Software Development Approach
Bu bölüm güçlü ve ana iskeletini korumanızı öneriyorum.
Ancak Figure 1'deki görsel daha çok ardışık bir lifecycle workflow'a benziyor. “V-Model-oriented” ifadesini desteklemek için development faaliyetleriyle karşılık gelen verification faaliyetleri arasındaki bağlantıları daha görünür hale getirirseniz yöntem daha güçlü sunulur.
Ayrıca model-generated kodun kendi doğrulaması ile manuel komponentlerin doğrulamasını ayrı birer etkinlik olarak göstererek lifecycle'ın iki yazılım kökenini gerçekten kapsadığını netleştirebilirsiniz.
Reference Implementation ve Case Study
Section 4'te genel çözüm prensipleri, Section 5'te uygulama ayrıntıları ele alınıyor. Bu ayrım doğru.
Ancak Table 2'deki görev konfigürasyonu gerçek gerçekleştirimin bir örneği olarak kalmalı. Genel yaklaşımın zorunlu task period değerleri olarak anlaşılmamalı.
Case Study'de ise fiziksel direksiyon düzeneğinin ±450° hareket aralığından modelin kullandığı merkezî direksiyon açısına nasıl geçildiğini kısaca açıklamak faydalı olur. Aynı şekilde modelde \(\delta=0\) çevresindeki sayısal sınır davranışı, varsa mevcut kod/gereksinim kanıtıyla desteklenmeli.
Experimental Setup and Evaluation
Burası hâlâ en yüksek akademik getiriyi sağlayabilecek bölüm.
Tezinizdeki Section 4.5 başlığı “Simülasyon Ortamında Algoritma Performans Analizi”. Makalede ise fiziksel rig, çevrim içi izleme ve senaryolar birlikte anlatılıyor.
Dolayısıyla Fig. 8'deki sonuçların hangilerinin model/simülasyon koşumu, hangilerinin STM32 üzerinde çalışan sistemden kaydedilmiş sonuçlar olduğu net biçimde ayrılmalı.
Bu ayrım yapılmazsa hakem, simülasyon verisini donanım üstünde ölçülmüş veri sanabilir.
Ayrıca mümkünse dört senaryonun sadece görsel değerlendirmesi yerine doğrudan mevcut izlerden hesaplanabilen küçük bir sonuç tablosu ekleyebilirsiniz: örneğin teorik ve gözlenen wheel-speed difference arasındaki hata. Ancak böyle bir tablo gerçek kaynak veriler olmadan oluşturulmamalı.
Results and Discussion
Bölümün kısaltılması doğru. Fakat Section 7.6'nın Table 5 ile karşılaştırması biraz daha analitik hale getirilebilir.
Şu üç soru açık cevaplanırsa güçlenir:
Neyi sağlıyoruz? Tanımlı lifecycle ve mimari entegrasyon sözleşmesi.
Neyi göstermiş olduk? Tek referans uygulamada işlevsel ve yapısal uygulanabilirlik.
Neyi henüz gösteremedik? Daha iyi performans, daha düşük geliştirme maliyeti, geniş platform bağımsızlığı veya formal real-time guarantee.
Bu ayrım makalenin bilimsel katkısını daha savunulabilir hale getirir.