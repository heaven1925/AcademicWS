# EXPERIMENTAL SETUP AND EVALUATION

Burada artık:

Bu architecture çalışıyor mu?

sorusunu cevaplayacağız.

A. Experimental Setup

Test environment:

target hardware,
FreeRTOS,
input generation,
telemetry/monitoring,
SystemView,
test infrastructure.
B. Real-Time Execution Evaluation

Burada tezdeki:

scheduling,
task execution,
synchronization,
CPU behavior,
SystemView observations

kullanılır.

Fakat burada önemli bir çalışma yapmamız gerekecek.

Elimizde hangi quantitative real-time metrics olduğunu ayrıca çıkaracağız.

Örneğin varsa:

task period,
execution time,
CPU load,
scheduling behavior,
deadline behavior.

Bunları tezden birebir kontrol etmeliyiz.

C. Functional Scenario Evaluation

Tezdeki çok sayıdaki scenario'nun tamamını conference paper'a koymak doğru olmaz.

Temsil gücü yüksek birkaç scenario seçebiliriz.

Örneğin kategorik olarak:

Nominal behavior

Dynamic steering behavior

Braking behavior

Complex maneuver

gibi.

Böylece paper scenario kataloğuna dönüşmez.

D. Verification Evidence

Burada:

requirements,
unit tests,
CUnit,
traceability,
code coverage,
static analysis,
complexity analysis,
CI pipeline

kullanılabilir.

Ancak bu kısmı özellikle kısa tutmamızı öneriyorum.

Çünkü bunu fazla büyütürsek daha önce planladığımız Verification/CI paper'ının alanına girmeye başlarız.

Buradaki mesaj yalnızca:

Proposed architecture was not evaluated solely through functional demonstrations; structured verification evidence was also collected.

olmalı.

