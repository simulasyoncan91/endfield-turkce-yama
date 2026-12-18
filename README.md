# ⚠️ ÖNEMLİ UYARI: HESAP YAPTIRIMI RİSKİ

> [!WARNING]
> **BU YAMA OYUN DOSYALARINI DEĞİŞTİRİR. GRYPHLINE'IN [RESMÎ FAIR PLAY BİLDİRİMİ](https://endfield.gryphline.com/en-us/news/8900), OYUN KURULUM DOSYALARININ AÇILMASINI, DEĞİŞTİRİLMESİNİ VE BU DOSYALARA MÜDAHALE EDİLMESİNİ KESİNLİKLE YASAKLAR. YAMAYI KULLANMAK, HESABIN GEÇİCİ OLARAK ASKIYA ALINMASI VEYA KALICI OLARAK YASAKLANMASI DAHİL HESAP YAPTIRIMLARI RİSKİ TAŞIR.**
>
> **BU PROJE RESMÎ BİR YERELLEŞTİRME DEĞİLDİR. ÇEVİRİ AMACI TAŞIMASI, YAYIMCIDAN İZİN ALINDIĞI VEYA HESABA YAPTIRIM UYGULANMAYACAĞI ANLAMINA GELMEZ.**
>
> **YAMAYI KURMA VE KULLANMA KARARI KULLANICIYA AİTTİR. KURAN VE KULLANAN KİŞİ BU RİSKİ GÖZE ALARAK HAREKET EDER. PROJE EKİBİ, YAMANIN KURULUMUNDAN VEYA KULLANIMINDAN DOĞABİLECEK HESAP YAPTIRIMLARI, HESAP YA DA İLERLEME KAYBI VE DİĞER ZARARLAR İÇİN SORUMLULUK KABUL ETMEZ. KANUNEN SINIRLANDIRILAMAYAN SORUMLULUKLAR SAKLIDIR.**

---

# Arknights Endfield Türkçe Yama

Bu topluluk yaması, Windows’ta Arknights: Endfield’in İngilizce metinlerini Türkçeye çevirir. Kurucu oyun güncellendiğinde değişmeyen metinlerin çevirilerini yeni sürüme aktarır.

**v0.3.1 · Epic PC 29645590** — Mimino’nun öyküsü, replikleri ve becerileriyle Şanslı Havuç’un kart oyunlarına 1.239 yeni Türkçe karşılık eklendi. Toplam 176.833 kaydın 143.793’ü Türkçe. Özel adlar, simgeler ve boş alanlar dâhil 33.040 kayıt özgün hâlinde kaldı.

[**v0.3.1 kurulum paketini indir**](https://github.com/simulasyoncan91/endfield-turkce-yama/releases/download/v0.3.1/endfield-turkce-yama-v0.3.1.zip) · [Sürüm notları](docs/SURUM_NOTLARI.md) · [Güncel kapsam](translations/v0.3/progress.json)

**Daha önce kurduysan** v0.3.0 otomatik güncellemeyle yeni metinleri alır. Epic kurulumunu bulamıyorsan yeni paketi mevcut yama klasörüne çıkar, `state/` klasörünü ve `config.json` dosyanı koru, ardından **Kur.cmd** dosyasını çalıştır. v0.2.0 kurucusu 143.788 karşılık alır. Yüzde işareti içeren beş ek metin için yeni paketi kur.

## Amaç ve dosya değişikliği hakkında

Bu proje, dil engelini aşarak Arknights: Endfield’in hikâyesini ve oyun içi metinlerini Türkçe okuyabilmek için geliştirilen bir topluluk çeviri aracıdır. Ekrandaki yazıyı OCR ile okuyup üzerine çeviri yerleştirmek yerine, çeviri metinlerini oyunun yerel dil tablosuna uygular. Amaç oynanışta avantaj sağlamak değildir.

Araç oyun dosyalarını değiştirir. Projenin çeviri amacı taşıması, yapımcının bu değişikliğe resmî izin verdiği anlamına gelmez. Yapımcının bunu nasıl sınıflandıracağına veya hesap yaptırımı uygulanmayacağına ilişkin garanti verilmez. Oyunun yayımladığı kurallar ve yapımcının kararları geçerlidir.

Paketleri okumak ve yeniden hazırlamak için kullanılan iki açık kaynak VFS dosyasının görevleri, sabit değerlerin niteliği ve yapılan değişikliğin sınırları [teknik açıklamada](docs/AMAC_VE_TEKNIK_ACIKLAMA.md) anlatılır.

## Kurulum

**v0.3.1, Epic PC 29645590 oyun dosyalarıyla doğrulandı.** Kurucu, Epic Games Launcher’ın yeni kurulum kayıtlarını da tanır. Oyun içi ekran yerleşimi, Steam ve doğrudan kurulumlar bu sürümde sınanmadı.

1. [Yayın ZIP'ini](https://github.com/simulasyoncan91/endfield-turkce-yama/releases/tag/v0.3.1) oyun klasörünün dışında bir yere çıkar. Güncelleme yapıyorsan mevcut yama klasörünü ve oradaki `state/` yedeklerini koru.
2. Dosya Gezgini'nde **çıkarılan yama klasörünü** aç. Adres çubuğuna `powershell` yazıp Enter'a bas. Bu yeni pencerede `pwsh --version` en az **7.5**, `python --version` en az **3.9** göstermeli. `python` komutu yoksa `py -3 --version` kullan. Eksikse [PowerShell](https://learn.microsoft.com/powershell/scripting/install/installing-powershell-on-windows) veya [Python](https://www.python.org/downloads/windows/) kurup yeni bir pencere aç.
3. Resmî oyun güncellemesini bitir, oyunu ve oyuna ait başlatıcıyı kapat. Tek kurulum varsa **Kur.cmd**'ye çift tıkla. Hem Epic hem Steam varsa açtığın pencerede Epic için `.\Kur.cmd -Platform Epic`, Steam için `.\Kur.cmd -Platform Steam` çalıştır. Kurucu seçimini sonraki açılışlar için kaydeder. Masaüstü kısayolu istiyorsan seçtiğin komuta `-CreateShortcut` ekle. Tek kurulum için örnek komut `.\Kur.cmd -CreateShortcut`.
4. Aynı platformda birden fazla kopya varsa kurucunun listelediği tam veri yolunu da ver. Örneğin Epic için aşağıdaki komutta örnek yolu kendi **Endfield_Data** klasörünle değiştir.

```powershell
.\Kur.cmd -Platform Epic -GameData 'D:\Oyunlar\Arknights Endfield\Endfield_Data'
```

Sonraki açılışlarda **Turkce-Ile-Baslat.cmd** veya oluşturduğun kısayolu kullan. Oyun metin dilini **English / İngilizce** seç.

Otomatik güncelleme açıksa başlatıcı, GitHub’daki çeviri listesiyle kurulu oyun verisini denetler. Yeni bir liste indirdiğinde boyutunu ve SHA-256 değerini kontrol eder. Bu değer, dosyanın içeriğinin değişip değişmediğini gösterir. Bağlantı yoksa doğrulanmış yerel listeyi kullanır. Kurucu güncellemeleri için yeni sürüm paketini indirmen gerekir.

Kurulum yeri listelenmiyorsa `.\Kur.cmd -GameData 'D:\Oyunlar\Arknights Endfield\Endfield_Data'` komutundaki örnek yolu kendi klasörünle değiştir. Oyunu açmadan aynı başlatıcıyı denemek için `.\Turkce-Ile-Baslat.cmd -NoLaunch` çalıştır. Bu komut gerektiğinde yamayı uygular. Yalnız durum sorgulamak için manuel rehberdeki `-Mode Check` adımını kullan.

İndirilen betik için imza hatası görürsen [Windows'un indirme işaretini kontrol et](docs/MANUEL_KURULUM.md#windows-indirilen-betiği-engellerse).

[Adım adım manuel kurulum](docs/MANUEL_KURULUM.md), [çevirinin nasıl yapıldığı](docs/CEVIRI_NASIL_YAPILIR.md) ve [katkı rehberi](docs/KATKI.md) ayrı belgelerde açıklanır.

## Oyun güncellendiğinde

Çeviri kataloğu ve özgün sürüm yedekleri oyun klasörünün dışında kalır. Başlatma girişindeki otomatik kontrol, yeni paket adını ve metin konumlarını gerçek indekslerden belirler. Kaynak özeti ve bağlamı değişmeyen çeviriler yeniden uygulanır; değişen kayıtlar İngilizce kalıp `needs_review.json` raporuna ayrılır. Tanınmayan biçimde dosyaya yazılmadan durulur.

Resmî başlatıcı, bu kontrolden **sonra** da içerik güncelleyebilir. Böyle bir ilk oturumda bazı metinler İngilizce görünebilir. Sarmalayıcı açık oyuna yazmaz; oyun/başlatıcı oturumu tamamen kapandıktan sonra tekrar denetleyerek sonraki açılış için onarır. Her gelecekteki sürümde ilk oturumun yüzde yüz Türkçe olacağı sözü verilmez.

Steam sürümü güncellemelerini Steam'den alır; GRYPHLINK ile güncellenmez. [GRYPHLINE Steam SSS](https://steamcommunity.com/app/4732690/discussions/0/525387344813142877/). Epic ve doğrudan kurulumlarda kendi resmî başlatıcının güncellemesini kullan. Her platformun özgün paketleri ayrı ele alınır; bir mağazanın `.chk/.blc` dosyası diğerine kopyalanmaz.

## Kontrol ve geri alma

| Komut | İşlem |
|---|---|
| `-Mode Check` | Kurulu sürümü ve yama durumunu kontrol eder. |
| `-Mode Prepare` | Çeviriyi çalışma kopyasında hazırlar; oyuna kurmaz. |
| `-Mode Apply` | Hazırlama, doğrulama ve yedekli kurulumu yürütür. |
| `-Mode Restore` | Aynı sürüm için kayıtlı özgün dosyalara döner. |

Yedekler, özgün kaynaklar ve uygulama kayıtları yerel `state/` alanında tutulur. Oyun güncellemesiyle dosyalar değişmişse eski sürüm yedeği yeni sürümün üzerine yazılmaz. Kurulum bir dosya değişikliği tespit ederse durur; raporu incele.

## Kapsam ve test durumu

Metinler oyunun İngilizce dil tablosunun üzerine uygulanır. Yeni bir Türkçe dil seçeneği eklenmez. İkili tablo okuması, kimlik ve işaret koruması ile paket bütünlüğü kontrolleri, oyun içi yazı taşması ve anlatım kontrolünden ayrıdır. İlk küçük denemedeki “Karakterler” metni oyun ekranında görüldü; geniş sürümlerin ekran kontrolleri katkı ve hata bildirimleriyle sürdürülür.

Görsellere veya videolara gömülü yazıların ve kod içindeki olası sabit metinlerin tamamı bu kapsamda sayılmaz. `Arayüz hazır` ifadesi, kaynakta arayüz olarak sınıflandırılan kayıtların hazırlanmış olduğunu belirtir; bütün ekranların oyun içinde incelendiği anlamına gelmez.

## Proje dosyaları

- `translations/`: Türkçe karşılıklar ve sürüm eşleştirme bilgileri.
- `bin/`: yerel çıkarma, kontrol ve yeniden paketleme desteği.
- `docs/`: kurulum, çeviri ve katkı belgeleri.
- `state/`: yalnız yerel özgün kaynaklar, yedekler ve kayıtlar; Git'e eklenmez.

Depoda oyunun `.chk`, `.blc`, `.dll`, `.bytes` dosyaları, tam özgün İngilizce ana tablo ve yerel yedekler yayımlanmaz. Proje bağımsız bir topluluk çalışmasıdır; Hypergryph veya GRYPHLINE tarafından yayımlanmış resmi bir yerelleştirme değildir.

## Kaynak araçlar

VFS ve SparkBuffer okuma desteği [Variante AnimeStudio](https://github.com/Variante/AnimeStudio/tree/19ae4808c23069bd901e17f962e60a5fb87475c5) kaynaklarından uyarlanmıştır. [Endfield Research Kit](https://github.com/Variante/endfield_research_kit) veri yapılarının incelenmesinde kullanılmıştır. Üçüncü taraf kaynak ve lisans bildirimleri [bildirimler dosyasında](docs/THIRD_PARTY_NOTICES.md) korunur.
