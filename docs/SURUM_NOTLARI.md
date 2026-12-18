# Sürüm notları

## v0.3.1

Epic PC’nin **29645590** sürümüne **1.239 yeni Türkçe karşılık** eklendi. Mimino’nun öyküsü, replikleri ve becerileriyle Şanslı Havuç’un Harika Oyunları, Cadının Kara Yirmi Biri ve Grubun İsyanı artık Türkçe.

- 176.833 kaydın 143.793’ü Türkçeye çevrildi. Özel adlar, simgeler ve boş alanlar dâhil 33.040 kayıt özgün hâlinde kaldı.
- Önceki 142.554 çevirinin tamamı korundu. Kullanıldığı yer değişen dört metin yeniden kontrol edildi.
- Kurucu, Epic Games Launcher’ın yeni kurulum kayıtlarını da okuyor. Böylece Epic ve GRYPHLINK aynı bilgisayarda kuruluysa Epic kopyasını seçebilirsin.

### Nasıl güncellenir?

v0.3.0 kullanıyorsan otomatik güncelleme açıkken **Turkce-Ile-Baslat.cmd** yeni metinleri alır. Yeni Epic algılama desteğini de kullanmak için **endfield-turkce-yama-v0.3.1.zip** dosyasını mevcut yama klasörüne çıkar. `state/` yedeklerini ve `config.json` dosyanı koru. Oyunu ve başlatıcısını kapatıp **Kur.cmd** dosyasını çalıştır. Birden fazla kurulum varsa yama klasöründe PowerShell açıp `.\Kur.cmd -Platform Epic` komutunu kullan. Oyun metin dilini **English (İngilizce)** seç.

v0.2.0 kurucusu, v0.2.2 güncellemesiyle 143.788 karşılık alır. Eski kurucunun yüzde işaretini yanlış okuduğu beş metin için v0.3.1 paketini kur.

### Kapsam ve doğrulama

Her iki çeviri listesi de Epic oyun verisiyle kayıt kayıt karşılaştırıldı. Oyun içi ekran yerleşimi, Steam ve doğrudan kurulumlar bu sürümde sınanmadı. Paket İngilizce dil tablosuna uygulanır. Ayrı oyun betiklerinde yer alan kart ve posta düzenlemeleri pakete dâhil değildir.

## v0.3.0

Epic PC’nin 29286495 numaralı sürümünde 175.562 dil tablosu kaydının 142.554’ü için Türkçe karşılık doğrulandı. Önceki yayına göre 7.161 çeviri kimliği eklendi, 336 eski kimlik güncel çeviri listesinden çıktı. Net artış 6.825 kayıt. Karakter aramasının geri sayımı, fabrika görünümündeki fare komutları ve Yarasız Liao’nun adı toplam 20 metinde düzeltildi.

Yama, üç üretim ipucu ve iki kart açıklamasındaki yüzde 50 olasılığı Türkçede `%50` biçiminde gösterir. v0.2.0 kurucusu aynı beş İngilizce cümledeki yüzde işaretini biçim kodu olarak okuduğundan kendi otomatik güncelleme kanalında (v0.2.1) 142.549 karşılık alır. Tüm karşılıklar için v0.3.0 ZIP’ini mevcut yama klasörüne çıkarıp `Kur.cmd` çalıştır. Eski yedeklerini ve `config.json` dosyanı koru.

Doğrulamada yeniden oluşturulan dil tablosu özgün Epic verisiyle kayıt kayıt karşılaştırıldı. 33.008 kayıt özgün değerini koruyor. Bu sayı özel adları ve boş alanları da içerir. Sürüm, İngilizce dil tablosunu günceller. Ayrı Lua dosyalarındaki kart ve posta arayüzü düzenlemeleri bu paketin kapsamı dışında. Oyun içi ekran yerleşimi ile Steam ve doğrudan kurulum sürümleri ayrıca doğrulanmalı.

## v0.2.0

Epic PC'nin 27950529 numaralı oyun verisinde **135.729 Türkçe karşılık** doğrulandı. 167.300 metin kaydından 31.571'i özgün haliyle kaldı. Önceki çalışma kataloğundan yedi metin, oyun güncellemesiyle kullanıldıkları bağlam değiştiği için ayrıldı. Yeni 34 kayıtta da özgün metin korunur.

Kurulum için bu sürümün ZIP dosyasını açıp `Kur.cmd` çalıştırın. Oyunda metin dili **English** olmalıdır. 0.1.x kurucularının sınırı 32 MiB olduğu için onların veri yolu v0.1.2'de tutulur. Yeni kurucu, geniş kataloğu paketle birlikte getirir ve sonraki açılışlarda güncellemeleri `translations/current/latest.json` üzerinden denetler. Eski kurulumun aynı klasörüne açarken kişisel `state/` ve `config.json` dosyalarınızı koruyun.

Yeni katalogda yalnızca çeviriler, kayıt kimlikleri, kaynak özetleri, bağlam tanımları ve korunması gereken biçim işaretleri yayımlanır. İki yüzde ifadesinin denetimi yalnızca doğrulanmış metin çiftlerine uygulanır. Güncel Epic kurulumunda 167.300 kayıt geri okunup karşılaştırıldı. Dağıtımdaki katalog ve kurucu aynı kaynaktan oyuna kurulmuş dil tablosunu bayt bayt yeniden üretti. Tüm oyun ekranlarında görünüm ve metin taşması denetimi sürmektedir. Steam ve doğrudan kurulumların oyun içi uyumluluğu ayrıca doğrulanmalıdır.

## v0.1.2

27533267 kaynak sürümü için kamu kataloğu 11.312 karşılıktan **17.648 Türkçe karşılığa** yükseldi. c33m2 grubu tamamlandı; c31m3 **Savaşçının Azmi** açılışındaki dört sahne ile görev başlığı ve açıklaması için 105 kayıt işlendi: 67 çeviri, 38 korunan özel ad. c31m3 grubunun tamamı henüz bitmedi.

Hazır çalışma kataloğunda 17.649 çeviri bulunur. Bunlardan tek bir yüzde ifadesi, mevcut v0.1.0 ve v0.1.1 kurucularının biçim doğrulamasıyla uyum için kamu veri kanalına eklenmedi. Bu kayıt oyunda İngilizce kalır. Kamu sayıları: 17.648 Türkçe, 7.983 korunan, 141.635 bekleyen kayıt.

Yeni kurucu, düz yüzde ifadesi için tam kimlik ve kaynak eşleşmesine bağlı dar doğrulama desteği içerir; gerçek etiket ve değişken kaybı yine reddedilir. Açıkça yerel katalog seçildiğinde eski indirme önbelleğinin bu seçimi geçersiz kılması düzeltildi. Ağ denetimi açıkken doğrulanmış çevrimdışı önbellek davranışı korunur.

Mevcut kurucular kamu veri güncellemesini alabilir. Yeni kurucu kodunu kullanmak için sürüm ZIP'ini oyun klasörü dışındaki yama klasörüne çıkarın; kendi `config.json` ve `state/` alanınızı koruyun. Kurulum adımları README içindedir.

Bu yayın sırasında oyun dosyalarına kurulum yapılmadı ve oyun başlatılmadı. Metin verisi, kaynak eşleşmesi ve kurucu testleri oyun içindeki görünüm ve taşma testlerinden ayrıdır. Geniş oyun içi yerleşim kontrolü devam ediyor; bu sürüm ön yayın olarak sunulur.
