# IEEE Paper Figure and Content Mapping Plan

## Proposed Paper Structure

``` text
Abstract
Index Terms

I. INTRODUCTION

II. RELATED WORK
    A. Model-Based Development in Embedded Systems
    B. Component-Based Embedded Software Architectures
    C. Hybrid Development Approaches for Real-Time Systems

III. PROPOSED HYBRID EMBEDDED SOFTWARE ARCHITECTURE
    A. Architectural Design Principles
    B. Layered Software Architecture
    C. Component Interaction and Data Exchange
    D. Real-Time Execution Model

IV. REFERENCE IMPLEMENTATION
    A. Implementation Environment
    B. Component-Based Software Implementation
    C. Model-Based Software Integration
    D. RTOS-Based Scheduling and Synchronization

V. CASE STUDY: ELECTRONIC DIFFERENTIAL CONTROL
    A. Electronic Differential Control Model
    B. Model-Based Control Implementation
    C. Mapping to the Proposed Architecture

VI. EXPERIMENTAL SETUP AND EVALUATION
    A. Experimental Setup
    B. Real-Time Execution Evaluation
    C. Functional Scenario Evaluation
    D. Verification Evidence

VII. RESULTS AND DISCUSSION
    A. Architectural Integration
    B. Real-Time Behavior
    C. Modularity and Separation of Concerns
    D. Limitations and Generalizability

VIII. CONCLUSION

REFERENCES
```

------------------------------------------------------------------------

## 1. Genel Görsel Kullanım Stratejisi

Tezdeki bütün şekilleri makaleye taşımak yerine, yalnızca makalenin
temel araştırma sorusuna ve katkısına hizmet eden şekiller
kullanılmalıdır.

Makalenin ana anlatı akışı:

> **Generic Hybrid Architecture → Reference Implementation → Electronic
> Differential Case Study → Evaluation**

Bu nedenle tezde özellikle aşağıdaki bölümler makale açısından
önemlidir:

-   **Bölüm 3.4:** Katmanlı mimari, iş parçacıkları, zamanlama ve veri
    paylaşımı
-   **Bölüm 4.2:** Model-generated code entegrasyonu ve wrapper yapısı
-   **Bölüm 4.5:** Fonksiyonel deney senaryoları
-   **Bölüm 4.6:** Verification, traceability, static analysis ve CI
    kanıtları

Ackermann tabanlı Electronic Differential çalışması makalenin ana
yeniliği olarak değil, önerilen generic hybrid embedded software
architecture'ın **case study** uygulaması olarak konumlandırılmalıdır.

------------------------------------------------------------------------

## 2. Paper Bölümü → Tez Bölümü → Görsel Eşleştirmesi

  ----------------------------------------------------------------------------
  Paper Bölümü      Tezden Kaynak      Kullanılabilecek   Önerilen Karar
                                       Görsel             
  ----------------- ------------------ ------------------ --------------------
  I. Introduction   Bölüm 1            Şekil 1.1 -- Model Doğrudan
                                       Tabanlı ve         kullanılmamalı
                                       Geleneksel Yazılım 
                                       Geliştirmenin      
                                       Birlikteliği       

  II\. Related Work Bölüm 2            Şekil 2.1, 2.2,    Kullanılmamalı
                                       2.3                

  III-A             3.3--3.4           Şekil 3.8 vb.      Metinsel temel
  Architectural                                           olarak kullanılmalı
  Design Principles                                       

  III-B Layered     **3.4**            **Şekil 3.12 --    **Yeniden
  Software                             Sistemin Mimari    çizilmeli**
  Architecture                         Tasarım Şeması**   

  III-C Component   **3.4.1 / 3.4.3**  Şekil 3.12'deki    **Yeni figure
  Interaction and                      ilişkiler          oluşturulmalı**
  Data Exchange                                           

  III-D Real-Time   **3.4.1--3.4.2**   Şekil 3.12 ve      **Generic yeni
  Execution Model                      zamanlama yapısı   figure**

  IV-A              Bölüm 4.1          Şekil 4.1 --       Kullanılabilir; VI-A
  Implementation                       Direksiyon/Pedal   daha uygun
  Environment                          Düzeneği           

  IV-B              3.3.4              Şekil 3.7--3.11    Büyük ölçüde metne
  Component-Based                                         dönüştürülmeli
  Software                                                
  Implementation                                          

  IV-C Model-Based  **4.2**            **Şekil 4.2 +      **Birleştirilerek
  Software                             4.3**              yeniden
  Integration                                             tasarlanmalı**

  IV-D RTOS         3.4.2 + Bölüm 4    **Şekil 4.4 -- EDS **Kullanılmalı /
  Scheduling and                       Sistemsel          sadeleştirilmeli**
  Synchronization                      Zamanlama          
                                       Diyagramı**        

  V-A Electronic    **3.1**            **Şekil 3.1 --     **Kullanılmalı /
  Differential                         Ackermann          yeniden çizilmeli**
  Control Model                        Matematiksel       
                                       Modeli**           

  V-B Model-Based   3.1 + 4.2          **Şekil 3.2 / 3.3  Tek figure'a
  Control                              -- Simulink        indirilmeli
  Implementation                       modelleri**        

  V-C Mapping to    3.4 + 4.2          Şekil 3.12'den     **Yeni mapping
  Proposed                             türetilebilir      table/figure**
  Architecture                                            

  VI-A Experimental **4.1**            **Şekil 4.1**      **Burada
  Setup                                                   kullanılmalı**

  VI-B Real-Time    **3.4 + Bölüm 4**  **Şekil 3.13 +     **Çok önemli**
  Execution                            Şekil 4.4**        
  Evaluation                                              

  VI-C Functional   **4.5**            Şekil 4.5--4.25    3--4 temsilci
  Scenario                                                seçilmeli
  Evaluation                                              

  VI-D Verification **4.6**            Şekil 4.32, 4.33,  Tek composite
  Evidence                             4.36 vb.           figure/table

  VII\. Results and Bölüm 5            Önceki sonuçlardan Yeni figure zorunlu
  Discussion                           türetilecek        değil

  VIII\. Conclusion Bölüm 6            ---                Figure
                                                          kullanılmamalı
  ----------------------------------------------------------------------------

------------------------------------------------------------------------

# 3. III. Proposed Hybrid Embedded Software Architecture

Bu bölüm makalenin temel bilimsel katkısını taşımalıdır.

## 3.1. Ana Mimari Görsel

Tezdeki:

> **Şekil 3.12 -- Sistemin Mimari Tasarım Şeması**

temel alınmalıdır.

Ancak tezdeki implementation-specific detaylar azaltılarak makale için
daha generic bir mimari oluşturulmalıdır.

### Önerilen Fig. 1

**Fig. 1. Proposed Hybrid Embedded Software Architecture**

``` text
              HYBRID EMBEDDED SOFTWARE ARCHITECTURE

 ┌─────────────────────────────────────────────────────┐
 │                Application Software                 │
 │             Handwritten Components                  │
 └─────────────────────────┬───────────────────────────┘
                           │
 ┌─────────────────────────▼───────────────────────────┐
 │              Shared Data / Interfaces               │
 └──────────────┬──────────────────────┬───────────────┘
                │                      │
 ┌──────────────▼─────────┐   ┌────────▼──────────────┐
 │ Model-Based Software   │   │    Basic Software     │
 │ Generated Control Code │   │ Handwritten C         │
 └──────────────┬─────────┘   └────────┬──────────────┘
                └───────────┬──────────┘
                            │
                  ┌─────────▼─────────┐
                  │       RTOS        │
                  └─────────┬─────────┘
                            │
                  ┌─────────▼─────────┐
                  │     Hardware      │
                  └───────────────────┘
```

Bu figure paper'ın **hero figure**'ı olmalıdır.

Burada Electronic Differential, Ackermann veya STM32 gibi
case-study-specific kavramlar mümkün olduğunca bulunmamalıdır. Amaç
önerilen mimarinin generic yapısını göstermektir.

------------------------------------------------------------------------

## 3.2. Component Interaction and Data Exchange

Tezdeki `SharedSignalStore` yaklaşımı ayrı bir figure ile anlatılabilir.

### Önerilen veri akışı

``` text
BSW
 │
 │ raw data
 ▼
SharedSignalStore
 │
 ▼
MBD Runner
 │
 │ processed/model output
 ▼
SharedSignalStore
 │
 ▼
ASW
 │
 │ command
 ▼
SharedSignalStore
```

Bu figure aşağıdaki kavramları göstermek için kullanılmalıdır:

-   Loose coupling
-   Shared data interface
-   Raw / processed / command data separation
-   Snapshot-based data access
-   MBD ile handwritten components arasındaki veri alışverişi

Tezde bunun için tek başına ideal bir figure bulunmadığından, tez
mimarisindeki bilgilerden **yeni akademik figure** oluşturulması
önerilir.

------------------------------------------------------------------------

# 4. IV. Reference Implementation

## 4.1. Model-Generated Code Integration

Tezdeki:

-   **Şekil 4.2 -- Üretilen Kaynak Kodu**
-   **Şekil 4.3 -- Sarmalayıcı Kaynak Kodu**

bu bölümün temelini oluşturabilir.

Ancak iki ayrı source-code screenshot yerine model entegrasyon
mekanizmasını anlatan yeni bir diagram daha uygundur.

### Önerilen Fig. 2

**Fig. 2. Integration of Model-Generated Control Code into the
Component-Based RTOS Architecture**

``` text
 MATLAB / Simulink
        │
        ▼
  Control Model
        │
        │ Code Generation
        ▼
 Generated C Code
 initialize()
 step()
 terminate()
        │
        ▼
 ┌────────────────┐
 │ Wrapper Layer  │
 └───────┬────────┘
         │
         ▼
 ┌────────────────┐
 │  MBD Component │
 │ / MBD Runner   │
 └───────┬────────┘
         │
         ▼
     FreeRTOS
```

Bu figure paper'ın temel araştırma sorularından birine doğrudan cevap
verir:

> Model-generated control software, handwritten component-based embedded
> software içerisine nasıl entegre edilmiştir?

------------------------------------------------------------------------

## 4.2. RTOS Scheduling and Synchronization

Tezdeki:

> **Şekil 4.4 -- EDS Çalışması Sistemsel Zamanlama Diyagramı**

bu bölüm için güçlü bir kaynaktır.

Paper için:

> **Fig. 3. RTOS-Based Scheduling of the Reference Implementation**

şeklinde sadeleştirilebilir.

Bu görselde özellikle:

-   BSW
-   MBD Runner
-   ASW
-   Task periods
-   Priorities
-   Semaphore-based activation
-   RTOS scheduler

ilişkisi açıkça gösterilmelidir.

------------------------------------------------------------------------

# 5. V. Case Study: Electronic Differential Control

Bu bölümde generic architecture'dan Electronic Differential uygulamasına
geçilir.

## 5.1. Ackermann Model

Tezdeki:

> **Şekil 3.1 -- Ackermann Matematiksel Modeli**

kullanılabilir.

Paper'da yeniden çizilerek:

> **Fig. 4. Ackermann-Based Electronic Differential Model Used as the
> Case Study**

şeklinde kullanılabilir.

Burada amaç Ackermann geometrisini yeni bir yöntem olarak sunmak
değildir.

Ackermann modeli:

> önerilen hybrid architecture'ın uygulanması ve değerlendirilmesi için
> kullanılan kontrol uygulamasıdır.

------------------------------------------------------------------------

## 5.2. Simulink Implementation

Tezdeki:

-   Şekil 3.2 -- Ackermann Yönteminin Simulink Temel Modeli
-   Şekil 3.3 -- Pozitif Dönüş Açısı Açık Simulink Modeli

iki ayrı büyük figure olarak kullanılmamalıdır.

Bunların yerine modelin temel bloklarını gösteren **tek sadeleştirilmiş
model figure** tercih edilmelidir.

------------------------------------------------------------------------

## 5.3. Generic Architecture → Case Study Mapping

Bu bölümde figure yerine küçük bir mapping table kullanılması daha
etkili olabilir.

### Önerilen Table I

**Table I --- Mapping of the Proposed Architecture to the Electronic
Differential Case Study**

  Generic Architecture Element   Reference Implementation
  ------------------------------ -----------------------------------------
  Basic Software                 ADC / Hardware Interface Components
  Model-Based Software           Ackermann Electronic Differential Model
  Application Software           Control and Safety Components
  Shared Data Interface          SharedSignalStore
  Execution Platform             FreeRTOS
  Target Hardware                STM32F407

Bu tablo generic architecture ile gerçek implementation arasındaki
bağlantıyı açıkça gösterir.

------------------------------------------------------------------------

# 6. VI. Experimental Setup and Evaluation

## 6.1. Experimental Setup

Tezdeki:

> **Şekil 4.1 -- Çalışmada kullanılan 3B yazıcı üretimi direksiyon/pedal
> düzeneği**

burada kullanılmalıdır.

Önerilen caption:

> **Fig. 5. Experimental Setup Used for the Electronic Differential Case
> Study**

Implementation Environment bölümünde tekrar kullanılmasına gerek yoktur.

------------------------------------------------------------------------

# 7. VI-B. Real-Time Execution Evaluation

Burada en önemli tez görsellerinden biri:

> **Şekil 3.13 -- SystemView Çıktısı: İşletim Sistemi Zamanlama ve CPU
> Yük Haritası**

Paper için:

> **Fig. 6. Runtime Task Execution Observed Using SEGGER SystemView**

olarak değerlendirilebilir.

Bu figure real-time execution iddiasının doğrudan kanıtlarından biridir.

Mümkün olması halinde yalnızca screenshot ile yetinmeyip sayısal
sonuçlar da tablo haline getirilmelidir.

### Önerilen Real-Time Performance Table

  --------------------------------------------------------------------------
  Task            Period     Priority         Avg.         Max.     Deadline
                                         Execution    Execution         Miss
                                              Time         Time 
  --------- ------------ ------------ ------------ ------------ ------------
  BSW               1 ms         High          TBD          TBD          TBD

  MBD               5 ms       Medium          TBD          TBD          TBD
  Runner                                                        

  ASW              10 ms          Low          TBD          TBD          TBD
  --------------------------------------------------------------------------

**Not:** Tezde bulunmayan sayısal değerler eklenmemeli veya tahmin
edilmemelidir. Bu tablo yalnızca mevcut ölçüm verileri destekliyorsa
oluşturulmalıdır.

------------------------------------------------------------------------

# 8. VI-C. Functional Scenario Evaluation

Tezde çok sayıda functional scenario bulunmaktadır:

-   Şekil 4.5 -- Hız Basamak Merdiveni
-   Şekil 4.6 -- Çok Frekanslı Direksiyon Süpürme
-   Şekil 4.7 -- Eşzamanlı Gaz ve Direksiyon Rampası
-   Şekil 4.12 -- Gaz-Fren Harman
-   Şekil 4.13 -- Serbest Yavaşlama
-   Şekil 4.14 -- Kademeli Fren
-   Şekil 4.15 -- Frenlemede Yön Değişimi
-   Şekil 4.16 -- Düşük Hız Park
-   Şekil 4.17 -- Acil Fren
-   Şekil 4.18 -- Şerit Değişimi (S-Eğrisi)
-   Şekil 4.22 -- Şehir İçi Dur-Kalk
-   Şekil 4.23 -- Çift Şerit Kaçınma
-   Şekil 4.24 -- Ada Girişi/Çıkışı
-   Şekil 4.25 -- Yokuş İnişi

Bunların tamamının paper'a aktarılması önerilmez.

## Önerilen dört temsilci senaryo

### (a) Multi-Frequency Steering Sweep --- Thesis Fig. 4.6

Amaç:

-   Steering dynamics
-   Inner/outer wheel speed differentiation
-   Model response

göstermek.

### (b) Simultaneous Throttle and Steering Ramp --- Thesis Fig. 4.7

Amaç:

-   Multiple inputs
-   Longitudinal + lateral processing
-   Hybrid architecture altında eş zamanlı işlem

göstermek.

### (c) Emergency Braking --- Thesis Fig. 4.17

Amaç:

-   Application-level logic
-   Safety-related behavior
-   Control override

göstermek.

### (d) Double-Lane Avoidance veya Roundabout Entry/Exit --- Thesis Fig. 4.23 / 4.24

Amaç:

-   Daha karmaşık ve dinamik bir kullanım senaryosu
-   Electronic differential davranışının birleşik manevra altında
    gösterilmesi

------------------------------------------------------------------------

## Composite Figure Önerisi

Dört ayrı figure yerine:

> **Fig. 7. Representative Functional Scenarios: (a) Multi-Frequency
> Steering Sweep, (b) Simultaneous Throttle-Steering Ramp, (c) Emergency
> Braking, and (d) Complex Maneuver.**

şeklinde tek bir composite figure kullanılabilir.

Bu yöntem IEEE conference paper sayfa alanını önemli ölçüde azaltır.

------------------------------------------------------------------------

# 9. VI-D. Verification Evidence

Tezde Şekil 4.26--4.39 arasında çok sayıda verification ve CI görseli
bulunmaktadır.

Bunların tamamını kullanmak makalenin odağını hybrid architecture'dan
verification/CI konusuna kaydırabilir.

Bu nedenle aşağıdaki görsellerin paper'da doğrudan kullanılmaması
önerilir:

-   Şekil 4.27 -- Cppcheck logosu
-   Şekil 4.29 -- Lizard logosu
-   Şekil 4.35 -- GitLab BrakeProcessor ekranı
-   Şekil 4.38 -- GitLab Pages ekranı

Bunlar ayrı bir **verification/CI paper** için daha değerlidir.

## Bu paper için en önemli verification kaynakları

-   **Şekil 4.32 -- Gereksinimden teste çift yönlü izlenebilirlik
    akışı**
-   **Şekil 4.33 -- CUnit test sonucu**
-   **Şekil 4.36 -- Geçen pipeline ve aşamaları**

Ancak bunların screenshot olarak ayrı ayrı verilmesi yerine tek bir sade
diagram oluşturulması önerilir.

### Önerilen Fig. 8

**Fig. 8. Verification Workflow Used to Provide Implementation
Evidence**

``` text
Requirement
    │
    ▼
Component Requirement
    │
    ▼
Implementation
    │
    ▼
Unit Test
    │
    ▼
CUnit
    │
    ▼
Coverage / Static Analysis
    │
    ▼
CI Quality Gate
```

Bu figure verification'ın paper'daki ana contribution olmadığını, fakat
önerilen mimarinin sistematik biçimde doğrulandığını gösterecektir.

Tezdeki **Tablo 4.1 -- GitLab Pipeline Politikası** bu paper için
zorunlu değildir ve gelecekteki verification odaklı çalışmaya
bırakılabilir.

------------------------------------------------------------------------

# 10. Önerilen Nihai Figure Seti

Paper'ın ana figure/table setinin aşağıdaki şekilde oluşturulması
önerilir.

  -------------------------------------------------------------------------
  No.               Tez Kaynağı       Paper'daki Nihai    İşlem
                                      İçerik              
  ----------------- ----------------- ------------------- -----------------
  **Fig. 1**        Thesis Fig. 3.12  **Proposed Hybrid   Yeniden çiz
                                      Embedded Software   
                                      Architecture**      

  **Fig. 2**        Thesis Fig. 4.2 + **Model-Generated   Yeniden çiz
                    4.3               Code Integration    
                                      Flow**              

  **Fig. 3**        Thesis Fig. 4.4   **RTOS Scheduling   Sadeleştir
                                      and                 
                                      Synchronization**   

  **Fig. 4**        Thesis Fig. 3.1   **Ackermann         Yeniden çiz
                                      Electronic          
                                      Differential        
                                      Model**             

  **Table I**       Thesis 3.4 + 4.2  **Generic           Yeni oluştur
                                      Architecture → Case 
                                      Study Mapping**     

  **Fig. 5**        Thesis Fig. 4.1   **Experimental      Mevcut görsel
                                      Setup**             

  **Fig. 6**        Thesis Fig. 3.13  **SystemView        Mevcut /
                                      Real-Time Execution temizlenmiş
                                      Evidence**          

  **Fig. 7 (a--d)** Thesis Fig. 4.6,  **Representative    Composite figure
                    4.7, 4.17,        Functional          
                    4.23/4.24         Scenarios**         

  **Fig. 8**        Thesis Fig.       **Verification      Yeniden çiz
                    4.32 + CI yapısı  Evidence Flow**     
  -------------------------------------------------------------------------

------------------------------------------------------------------------

# 11. Paper'ın Görsel Hikâyesi

Nihai figure sıralaması okuyucuya aşağıdaki soruların cevaplarını
sırayla vermelidir:

### Fig. 1 --- Önerilen şey nedir?

Generic hybrid embedded software architecture.

↓

### Fig. 2 --- Model-generated software bu mimariye nasıl entegre edilmektedir?

Model → Generated C → Wrapper → MBD Component → RTOS.

↓

### Fig. 3 --- Mimari gerçek zamanlı olarak nasıl yürütülmektedir?

RTOS scheduling, task periods ve synchronization.

↓

### Fig. 4 --- Mimari hangi uygulama ile sınanmaktadır?

Ackermann-based Electronic Differential.

↓

### Table I --- Generic architecture gerçek sisteme nasıl map edilmektedir?

Generic architecture element → concrete reference implementation.

↓

### Fig. 5 --- Sistem hangi deney düzeneğinde uygulanmıştır?

STM32 tabanlı experimental setup.

↓

### Fig. 6 --- Gerçek zamanlı çalıştığına dair kanıt nedir?

SystemView runtime execution evidence.

↓

### Fig. 7 --- Fonksiyonel olarak doğru çalıştığına dair kanıt nedir?

Representative functional scenarios.

↓

### Fig. 8 --- Sistematik olarak doğrulandığına dair kanıt nedir?

Requirements → tests → analysis → CI quality gates.

------------------------------------------------------------------------

# 12. Temel Tasarım İlkesi

Paper boyunca şu ayrım korunmalıdır:

``` text
PROPOSED CONTRIBUTION
        │
        ▼
Generic Hybrid Embedded Software Architecture
        │
        ▼
REFERENCE IMPLEMENTATION
FreeRTOS + Handwritten C + Model-Generated C
        │
        ▼
CASE STUDY
Ackermann-Based Electronic Differential
        │
        ▼
EVALUATION
Real-Time Execution
Functional Scenarios
Verification Evidence
```

Bu ayrım özellikle önemlidir.

Electronic Differential çalışması paper'ın **uygulama alanıdır**.

Ackermann geometrisi paper'ın **algoritmik yeniliği değildir**.

Paper'ın temel katkısı:

> **Model-Based Development ile component-based handwritten embedded
> software'un RTOS tabanlı bir gerçek zamanlı yazılım mimarisi
> içerisinde sistematik olarak bütünleştirilmesidir.**

Bu nedenle figure seçimi ve paper anlatımı sürekli olarak bu ana
contribution'ı desteklemelidir.
