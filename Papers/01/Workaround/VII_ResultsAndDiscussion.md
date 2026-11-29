# RESULTS AND DISCUSSION

Evaluation ile Discussion'ı ayırmak bence önemli.

VI:

Ne yaptık / ne ölçtük?

VII:

Bunlar ne anlama geliyor?

A. Architectural Integration

Araştırma sorusuna ilk cevap:

Model-generated ve handwritten component'ların aynı architecture içerisinde birlikte çalışması.

B. Real-Time Behavior

RTOS execution sonuçlarının değerlendirilmesi.

Deterministic execution/synchronization ile ilgili ölçebildiğimiz kadar konuşacağız.

Ölçmediğimiz şeyi iddia etmeyeceğiz.

C. Modularity and Separation of Concerns

MBD logic'in diğer software component'lardan ayrılması;

platform/control/application responsibilities'in ayrılması.

D. Limitations and Generalizability

Bunu özellikle koymamızı öneriyorum.

Çünkü title:

...for Real-Time Systems

diyor.

Ama evaluation:

Electronic Differential

üzerinden yapılıyor.

Dolayısıyla açıkça:

Architecture is application-independent at the structural level, whereas the current experimental validation is based on a single automotive control case study.

gibi bir sınır çizmek akademik olarak daha güvenli olur.

Ayrıca:

single case study,
limited hardware platform,
HIL olmaması,
kapsamlı WCET/jitter analizi eksikliği

gibi gerçekten geçerli olan limitation'ları sonuçlara göre koyabiliriz.