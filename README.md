# CoordinatorExample 🚀

Bu proje, iOS uygulamalarında ekran navigasyonunu View Controller'lardan ayırmak için kullanılan **Coordinator Pattern** mimarisinin minimalist bir örneğidir.

## 📌 Özellikler

*   **Loose Coupling:** Ekranlar birbirini tanımaz; tüm geçişler `MainCoordinator` üzerinden yönetilir.
*   **Programmatic UI:** Storyboard kullanılmadan, tamamen kod ile (`UIStackView` ve Auto Layout) tasarlanmıştır.
*   **Hafıza Yönetimi:** Güvenli ekran geçişleri için closure yapıları `[weak self]` ile sarmalanarak *Retain Cycle* (hafıza sızıntısı) engellenmiştir.

---

## 🛠️ Proje Yapısı

*   `Coordinator.swift`: Tüm koordinatörlerin uyması gereken temel protokol.
*   `MainCoordinator.swift`: Ekranların hangi sıra ve animasyonla açılacağını yöneten ana sınıf.
*   `ViewControllers`: Sadece UI çizimi ve buton tıklamalarını koordinatöre bildirmekle görevli ekranlar.

---

## 💻 Kurulum

Proji klonlayın ve Xcode üzerinden doğrudan çalıştırın:
```bash
git clone [https://github.com/eceakcay/CoordinatorExample.git](https://github.com/eceakcay/CoordinatorExample.git)
```
