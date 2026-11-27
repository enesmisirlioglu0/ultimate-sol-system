# Ultimate Sol System

![Ultimate Sol System sistem görünümü](mod/thumbnail.png)

[Steam Atölyesi](https://steamcommunity.com/sharedfiles/filedetails/?id=3846231789) · [GitHub deposu](https://github.com/enesmisirlioglu0/ultimate-sol-system)

`Ultimate Sol System`, Stellaris 4.6 için seçilebilir bir özel başlangıç sistemi modudur.
Yeni imparatorluk oluştururken başlangıç sistemi listesinden **Ultimate Sol System** seçilir. Oyun normal ve rastgele bir galaksi üretir; yalnızca oyuncunun başlangıç sistemi bu moddaki düzenle gelir.

Bu bir senaryo değildir. Kaynaklar, gezegensel özellikler ve sistemin gelişim yönü senin kontrolündedir.

## Kaynaktan korunan yerleşim

Mod, oyun ilerlemesi başlamadan hemen sonra alınan bir kaynak kayıttaki `GÜNEŞ`
başlangıç sisteminden çıkarılmıştır:

- G sınıfı yıldız
- Kaynaktaki 25 gövdenin tamamı: 1 yıldız, 17 doğrudan yörüngedeki gövde ve 7 uydu
- Gezegen sınıfları, boyutları, halkası olan Satürn, uydu ilişkileri ve yörünge düzeni
- Altı asteroid kuşağı

Bu sürüm bilinçli olarak **yerleşim-yalın** tutulmuştur: mod kaynak kaydındaki
depozitleri, blocker'ları, gezegen modifier'larını, özel gezegen özelliklerini,
nebula efektini veya megayapıları taşımaz. Böylece isteğe bağlı Galaxy Forge
düzenlemeleri için temiz bir başlangıç şablonu olur.

Başlangıç gezegeninin normal oynanabilir durumda üretilmesi için Stellaris bazı
doğal kaynakları veya yüzey blocker'larını kendi başlangıç üretiminde ekleyebilir.
Bunlar kaynak kayıttan sabit biçimde taşınmış veriler değildir; her yeni oyunun
normal üretim mantığının sonucudur.

## Kendi sistemini şekillendir

Ultimate Sol System, gökcisimlerinin yerleşimini, boyutlarını, yörüngelerini,
uydularını ve asteroid kuşaklarını hazır bir temel olarak sunar. Kaynaklar,
blocker'lar, gezegensel özellikler ve özel yapılar bilinçli olarak sabitlenmez.

Sistemi Stellaris'in doğal üretimiyle bırakabilir veya Galaxy Forge ile kendi oyun
tarzına göre düzenleyebilirsin. **Sistemin iskeleti bizden; galaksinin geri kalanı senden.**

[Stellaris Galaxy Forge](https://steamcommunity.com/sharedfiles/filedetails/?id=3805578137)
GitHub deposu bağlamında isteğe bağlı bir düzenleme aracıdır: sistemi oyun tarzına
göre elle değiştirmek istersen kullanabilirsin. Ultimate Sol System'ın çekirdeği
tek başına oynanabilir kalır. Steam Atölyesi sürümünde ise kullanıcı isteğiyle
Galaxy Forge, **Gerekli Öğeler** bölümüne eklenmiştir.

## Bilerek taşınmayan save verileri

Kaydın oynanmış durumuna ait filolar, pop'lar, binalar, liderler, imparatorluk sahipliği,
araştırmalar, istasyonlar, koloniler, inşa kuyrukları ve ülke/politika etkileri aktarılmaz.
Gateway ve hyper relay de başlangıç varyantına dahil edilmez.

Bu ayrım, modun yeni oyunlarda tekrar kullanılmasını ve başka kayıtların durumundan bağımsız kalmasını sağlar.

## Yerel test

1. `local-descriptor.mod.template` içindeki yer tutucu `path` değerini bu projenin `mod` klasörünün mutlak yoluyla değiştir.
2. Dosyayı `~/Documents/Paradox Interactive/Stellaris/mod/` içine `ultimate_sol_system.mod` adıyla koy.
3. Stellaris Launcher'da **Ultimate Sol System** modunu etkinleştir.
4. Yeni imparatorluk oluştururken başlangıç sistemi listesinden **Ultimate Sol System** seç.
5. Oyunu başlatıp yıldız ve gezegen düzenini doğrula.

## Yayın notu

`source-save/` klasörü yerel doğrulama içindir ve `.gitignore` ile dışarıda tutulur.
Steam Atölyesi'ndeki oynanabilir paket `mod/` içindeki bağımsız mod dosyalarından
oluşur; GitHub deposu bunlara ek olarak dokümantasyon ve doğrulama aracını içerir.

Steam Atölyesi açıklaması için hazır BBCode metni
[`WORKSHOP-DESCRIPTION.txt`](WORKSHOP-DESCRIPTION.txt) dosyasındadır; aynı metin,
Launcher'ın yüklemesi için [`mod/description.txt`](mod/description.txt) içine de
eklenmiştir.

## Yerel Workshop görsel arşivi

`workshop-art/` klasörü, onaylanmış kapak görselini yeniden üretebilmek için
kullanılan ham üstten sistem haritasını, Stellaris'in yeşil kolonileştirilebilir
dünya simge sayfasını, kaynak ekran görüntülerini ve erken kapak denemelerini
yerelde saklar. Oyun tarafından yüklenmez ve GitHub'a gönderilmez.

Buradaki `final/01-cover-ultimate-sol-system-green-sprites.jpg`, yayımlanan
yeşil gezegen ve uydu simgeli kapaktır. `scripts/` altındaki nihai renderer,
bu görselin tekrar gerekmesi hâlinde kullanılmak üzere aynı arşivde tutulur.

### v0.2.1

- Sistem yarıçapı uyarısını gidermek için altı dış asteroid kuşağı güvenli,
  25 birim aralıklı yörüngelere alındı.
- Workshop için kullanılan kapak görseli eklendi.
