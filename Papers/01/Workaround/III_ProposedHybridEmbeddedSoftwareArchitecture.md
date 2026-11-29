# PROPOSED HYBRID EMBEDDED SOFTWARE ARCHITECTURE

Burada Electronic Differential'a mümkün olduğunca az değinmeliyiz.

Çünkü burası bizim:

Generic hybrid embedded software architecture

katmanımız.

A. Architectural Design Principles

Burada mimariyi neden bu şekilde kurduğumuzu anlatırız.

Temel prensipler:

separation of concerns,
component-based decomposition,
model-generated / handwritten software separation,
explicit interfaces,
deterministic execution,
shared-data management,
portability.

Burada architecture'ın hedeflerini tanımlarız.

B. Layered Software Architecture

Burada tezdeki genel architecture'ı generic hale getiririz.

Örneğin:
Application Software
        │
Model-Based Software
        │
Interface / Shared Data
        │
Basic Software
        │
RTOS
        │
Hardware

Fakat bunu doğrudan tez figürünü kopyalayarak değil, paper için yeniden tasarlanmış generic architecture figure olarak oluşturmalıyız.

Muhtemelen paper'ın en önemli figürü:

Fig. 1. Proposed hybrid model-based and component-based embedded software architecture.

olacak.

. Component Interaction and Data Exchange

Burada architecture'ın nasıl haberleştiğini açıklayacağız.

Özellikle:

component interfaces,
SharedSignalStore,
producer/consumer ilişkileri,
signal read/write,
data consistency,
snapshot mechanism

gibi yapılar.

Ama yine Electronic Differential'a özel signal isimlerini kullanmamaya çalışacağız.

Örneğin:

SteeringAngle

yerine generic gösterimde:

Input Signal

gibi.

D. Real-Time Execution Model

Burada:

RTOS threads/tasks,
scheduling,
runnable execution,
periodic execution,
semaphore-based synchronization,
execution order

anlatılır.

Mantıksal olarak:

BSW → MBSW → ASW

execution chain'i açıklanabilir.

Bu subsection mimarinin neden “Real-Time Systems” olarak adlandırılabildiğinin temelini oluşturacak.

