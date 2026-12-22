# Geliştirme Günlüğü

## 2026-12-22

### Tamamlananlar
- Godot 4 için temel proje ayarları oluşturuldu.
- Windows 10–11 ve Android 12–16 hedeflerine uygun hafif 2D başlangıç seçildi; GL Compatibility renderer etkinleştirildi.
- Kule savunma oyunu için yatay ekran yönü ayarlandı.
- Açılış sahnesi ve dinamik ana menü oluşturuldu.
- Oyna / Haritalar, Ayarlar ve Geri akışları eklendi.
- Dar ekranlarda menü paneli genişliği, kısa mobil ekranlarda dikey boşluklar ve harita üst çubuğu uyumu iyileştirildi.
- Yeşil Vadi ve Kıyı Geçidi olmak üzere iki farklı yol düzeni ve kule yerleşim alanları içeren harita önizlemeleri eklendi.
- README dosyası güncellendi.

### Kontroller
- Ana sahne, menü scripti, iki harita sahnesi ve harita scripti GitHub'dan tekrar okunarak dosya yolları gözden geçirildi.
- GDScript ve TSCN içerikleri metin üzerinden kontrol edildi; sahne/script referansları oluşturulan dosya yollarıyla eşleşiyor.
- Bu çalışma ortamında Godot çalıştırılabilir dosyası bulunmadığından motor içi parse, çalıştırma veya export testi yapılamadı.
- Gerçek Windows ve Android cihaz testi yapılmadı; hatasız çalışma bu aşamada garanti edilemez.

### Kalan işler
- Godot 4 editöründe projeyi içe aktarıp parse ve sahne açılış kontrollerini çalıştır.
- Android export preset ve Windows export ayarlarını ekle.
- Kule yerleştirme, düşman hareketi, dalga sistemi ve temel ekonomi mekaniklerini geliştir.
- Ses ve gerçek ayarlar ekranını tamamla.

### Sonraki çalışma
1. Godot 4'te projeyi açıp script/sahne hatalarını motor içinde doğrula ve düzelt.
2. Harita önizlemelerine ilk kule yerleştirme etkileşimini ekle.
3. Basit bir düşman yolu ve ilk dalgayı oluştur.
4. Windows ve Android dışa aktarma ayarlarını hazırla.

## 2026-12-22 — devam kontrolü

### İncelenen mevcut dosyalar
- `project.godot`, `scripts/main_menu.gd`, `scripts/map_scene.gd`
- `scenes/main_menu.tscn`, `scenes/maps/map_01.tscn`, `scenes/maps/map_02.tscn`
- `README.md` ve bu geliştirme günlüğü

### Yapılan düzeltme
- Ana menü panelinin minimum genişliği dar telefon ekranlarında taşma riskini azaltacak şekilde 280 px'den 220 px'e indirildi; geniş ekran üst sınırı korundu.
- Mevcut sahneler ve script yolları birbiriyle eşleşiyor. İki harita aynı çizim scriptini farklı `map_index` değerleriyle kullanıyor; bu, gereksiz kopya kodu önlüyor.

### Kontroller ve sınırlar
- GitHub'daki tüm belirtilen dosyalar okundu; ana sahne ve iki harita sahnesinin script referansları kontrol edildi.
- Bu çalışma ortamında Godot/Godot 4 çalıştırılabilir dosyası bulunmadığından motor içi GDScript parse, sahne çalıştırma veya export testi yapılamadı.
- Windows ve Android gerçek cihaz testi yapılmadı.
- Mevcut haritalar çizim tabanlı önizlemedir; kule yerleştirme, düşman dalgaları ve oyun döngüsü henüz uygulanmış değildir.
- Dar ekran genişliği için statik düzeltme yapıldı; farklı ekran oranlarında gerçek görünüm doğrulaması Godot editöründe yapılmalıdır.

### Sonraki çalışma
1. Godot 4 editöründe projeyi açıp parse ve sahne başlatma testlerini çalıştır.
2. Menü ve harita HUD düzenini dar telefon ekranlarında doğrula.
3. Harita üstüne kule seçme/yerleştirme etkileşiminin ilk çalışan sürümünü ekle.
4. Ardından yol üzerinde basit düşman hareketi ve ilk dalgayı kur.
