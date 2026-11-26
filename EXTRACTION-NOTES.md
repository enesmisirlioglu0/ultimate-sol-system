# Çıkarım notları

Birincil kaynak: mod yazarının oyun ilerlemesi başlamadan hemen sonra oluşturduğu
GÜNEŞ sistemi kayıt kopyası.

Bulunan başlangıç sistemi:

```text
galactic_object id: 853
sistem adı: GÜNEŞ
kaynak initializer: sol_system_initializer
başlangıç gezegeni: DÜNYA (planet id 3)
```

Bu mod, kaynak sistemin gezegen/yıldız düzenini yeni bir `custom_empire` system initializer olarak yeniden yazar. Vanilla `sol_system_initializer` bayrakları (`sol`, `sol_system` ve insan-özel olayları) bilinçli olarak kopyalanmaz; böylece mod vanilla Sol olaylarıyla çakışmaz.

Bu notlar kaynak kaydın ilk incelemesini korur. Yayınlanacak layout-only sürümde
depozitler, blocker'lar, gezegen özellikleri ve kalıcı modifier'lar kullanılmaz;
oyuncu ilerlemesine ait ülke, kolonileşme, pop, filo, yapı, istasyon, sahiplik ve
inşa kuyruğu verileri de özellikle çıkarılmıştır.

Kaynak sistemde ayrıca bir nebula, başlangıç aşamasında bir gateway ve harap bir hyper
relay vardı. Bunlar yeni bir devletin normal teknoloji ilerlemesini korumak ve sistemin
Galaxy Forge ile serbestçe düzenlenmesini sağlamak için başlangıç varyantına aktarılmaz.

Kaynakta bir `pc_astral_scar` gövdesi vardır. Yapısal düzeni korumak için modda tutulur. Bu sınıf Astral Planes içeriğinde tanımlıdır; testte bir sorun oluşturursa gövdeyi vanilla bir dış kaya gezegenine dönüştüren uyumlu bir varyant hazırlanacaktır.
