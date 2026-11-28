# myportofolio_mobile
[![CI](https://github.com/vlixl/myportofolio_mobile/actions/workflows/main.yaml/badge.svg)](https://github.com/vlixl/myportofolio_mobile/actions/workflows/main.yaml)


## Local Development Setup

This guide explains how to run the MyPortfolio Flutter app on your machine.

### Prerequisites

- Flutter SDK with Dart 3.12 or later (check with `flutter --version`)
- One of the following targets:
  - An Android emulator, set up through Android Studio's Device Manager
  - Google Chrome
- The MyPortfolio Django backend on https://github.com/vlixl/myportofolio (Follow its `SETUP.md`)

### 1. Build

From the project root:

```bash

# Install the packages listed in pubspec.yaml
flutter pub get

# Generate the .g.dart files for the models in lib/models/
dart run build_runner build --delete-conflicting-outputs

```

### 2. Run the app

1. Option A: Android emulator

```bash
# Start an android emulator 
flutter run
```

2. Option B: Chrome

```bash
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
```

### Configuration

The backend address is set in `lib/config.dart` and can be overridden at launch:

```bash
flutter run --dart-define=API_BASE_URL=<backend URL>
```

- Android emulator: `http://10.0.2.2:8000` (default)
- Chrome: `http://localhost:8000` 


### Troubleshooting

1. Projects fail to load and the backend terminal shows no request: 
    Check that the backend is running (`python manage.py runserver`) and that you are using the correct URL for your target.

2. The backend responds with `400 Bad Request`: 
    The host is not in the backend's `ALLOWED_HOSTS`.

3. Errors mention a missing `.g.dart` file:   
    Run the code generation step again.


### Quick Commands for PWS 

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs

flutter run -d chrome --dart-define=API_BASE_URL=https://leow-vincent-myportofolio.pws.cs.ui.ac.id
```

# Pertanyaan-Pertanyaan Refleksi

## Tugas 7

### AI Declaration
Dalam pengerjaan tugas 7, AI digunakan dalam memahami beberapa konsep-konsep flutter seperti widget tree, state, serta mengidentifikasi fungsi dan kegunaan masing-masing widget. Secara umum, AI berguna dalam memahami dan berdiskusi tentang hal-hal yang tidak tertera dalam dokumentasi. Contohnya, AI dapat membantu menjelaskan bagaimana masing-masing widget saling berinteraksi dalam suatu aplikasi, serta bagaimana arsitektur pemrograman yang cocok digunakan dalam persoalan tertentu. 

### Jawaban
1. Widget tree dalam flutter adalah kerangka hierarkis yang menunjukkan hubungan antar-widget dalam sebuah antarmuka. Dalam ini, hubungan parent-child secara umum berarti parent widget akan membungkus child widget di dalamnya. Sebagai contoh, widget Center yang membungkus widget Text akan mengetengahkan widget Text tersebut.

2. Widget-widget yang digunakan meliputi:
    - MyApp	        Widget utama aplikasi yang mengembalikan MaterialApp.
    - MaterialApp	Mengatur konfigurasi aplikasi, seperti tema, judul, dan halaman utama.
    - MyHomePage	Widget yang menampilkan halaman utama aplikasi.
    - Scaffold	    Menyediakan struktur dasar halaman, termasuk appBar dan body.
    - AppBar	    Menampilkan bilah atas dengan judul MyPortfolio.
    - Text	        Menampilkan teks, seperti nama, NPM, kelas, dan label tombol.
    - Padding	    Memberikan jarak di sekitar widget anak.
    - Column	    Menyusun widget secara vertikal.
    - Row	        Menyusun widget secara horizontal, khususnya ketiga InfoCard.
    - InfoCard	    Widget buatan sendiri untuk menampilkan informasi NPM, nama, dan kelas.
    - Card	        Menampilkan informasi dalam bentuk kartu dengan efek elevasi.
    - Container	    Mengatur ukuran, padding, dan tampilan widget anak.
    - SizedBox	    Memberikan jarak kosong antar-widget.
    - Center	    Memosisikan widget anak di tengah.
    - GridView	    Menyusun tombol menu dalam grid dengan tiga kolom.
    - ItemCard	    Widget buatan sendiri yang menampilkan tombol menu berdasarkan data ItemHomepage.
    - Material	    Memberikan permukaan Material dengan warna dan sudut membulat pada tombol.
    - InkWell	    Mendeteksi interaksi pengguna dan memberikan efek visual ketika tombol ditekan.
    - Icon	        Menampilkan ikon pada setiap tombol menu.
    - SnackBar	    Menampilkan pesan sementara ketika pengguna menekan tombol menu.

3. Dikutip dari dokumentasi, MaterialApp adalah "An application that uses Material Design." 
    MaterialApp merupakan widget yang menyediakan konfigurasi aplikasi Flutter berdasarkan Material Design. Fungsinya meliputi:
    - Mengatur tema aplikasi melalui theme.
    - Mengatur navigasi antarlayar melalui sistem routing.
    - Menentukan halaman awal melalui home.
    MaterialApp umumnya digunakan sebagai root widget karena semua widget di bawahnya memerlukan konfigurasi yang disediakan oleh MaterialApp.

4. `StatelessWidget` adalah widget yang tidak memiliki state internal. Widget ini cocok untuk menampilkan elemen yang tidak memerlukan perubahan state akibat interaksi pengguna. Hal ini meliputi teks, icon, dll. Sedangkan, `StatefulWidget` adalah widget yang memiliki objek `State` untuk menyimpan data yang dapat berubah selama aplikasi berjalan. Ketika state berubah, metode `setState()` akan membangun ulang widget berdasarkan data yang baru. 
    Oleh karena itu, `StatelessWidget` sebaiknya digunakan untuk hal-hal yang tidak perlu mengelola state internal yang berubah, sedangkan `Stateful Widget` sebaiknya digunakan untuk hal-hal yang dinamis dan interaktif, sehingga membutuhkan perubahan state.

5. `BuildContext` adalah objek yang merepresentasikan lokasi suatu widget dalam widget tree. Hal ini penting karena konteks memungkinkan widget untuk mengakses informasi dari widget ancestor, seperti Theme, ukuran layar, dll. 
    Dalam flutter, `BuildContext` diterima sebagai parameter pada metode `build(BuildContext context)` dan digunakan ketika membangun widget. Sebagai contoh, `Theme.of(context).colorScheme.primary` digunakan untuk mengambil warna utama dari tema aplikasi.

6. _Hot reload_ adalah fitur Flutter yang memungkinkan developer menerapkan perubahan kode pada aplikasi yang sedang berjalan tanpa perlu dijalankan ulang. Fitur ini mempertahankan state aplikasi sehingga berguna saat mengubah tampilan atau memperbaiki kode. 
    Sementara itu, _Hot restart_ menjalankan ulang aplikasi Flutter dari awal dan menghapus state yang sebelumnya tersimpan. Hot restart digunakan ketika terdapat perubahan yang tidak dapat diterapkan melalui hot reload, seperti perubahan dalam `initState()`, karena fungsi tersebut tidak dijalankan pada hot reload. 
    Terakhir, _full restart_ diperlukan ketika terdapat perubahan yang memerlukan aplikasi dijalankan ulang sepenuhnya, seperti perubahan pada kode native Android atau iOS.


## Tugas 8

### AI Declaration
Dalam pengerjaan tugas 8, saya menggunakan ChatGPT sebagai alat bantu untuk memahami konsep navigasi, struktur widget, layout, dan validasi form pada Flutter. AI juga digunakan untuk memeriksa kesesuaian penjelasan dengan implementasi kode pada repository.


### Jawaban
1. Perbedaan ketiga aksi navigator:
    - `Navigator.push()` membuka sebuah page baru dan menambahkannya pada _navigation stack_, dengan page sebelumnya tetap berada di bawahnya
    - `Navigator.pushReplacement()` membuka sebuah page baru, menggantikan page sebelumnya dalam stack
    - `Navigator.pop()` menghapus route teratas dari navigation stack, sehingga route sebelumnya kembali ditampilkan.

    Kartu aksi menggunakan `Navigator.push()` untuk membuka `ProjectFormPage`. Opsi Home pada drawer menavigasi kembali pada home screen, diimplementasi dengan menggunakan `pushReplacement()` untuk menggantikan page yang sedang aktif dalam navigation stack.

2. `Scaffold` memberikan struktur dasar dari page, `AppBar` memberikan header dari page, dan `Drawer` memberikan menu navigasi yang konsisten. Menggunakan kembali widget-widget ini dalam aplikasi membuat page-page berbeda memiliki layout dan navigasi yang konsisten. 
    Sebagai contoh, portfolio ini menggunakan indigo sebagai tema warna utama. Sebagai contoh, indigo digunakan untuk `AppBar` dan tombol save dalam project form, serta untuk drawer header. 

3. Form dalam aplikasi menggunakan `Column` untuk menyusun input field secara vertikal, membuatnya mudah untuk dibaca dan diisi. Masing-masing field dibungkus dalam `Padding` untuk memberikan spacing, sedangkan `Align` mengetengahkan tombol save dalam sumbu horizontal.
    `SingleChildScrollView` menyediakan scroll vertikal kepada user ketika panjang form melebihi panjang layar, seperti pada tampilan kecil atau ketika ada keyboard yang muncul. Hal ini mencegah _vertical overflow_ dan membuat form lebih mudah untuk digunakan.

4. `GlobalKey<FormState>` memberikan akses pada `State` dari form tersebut. Masing-masing _validator_ mendefinisikan aturan-aturan validasi untuk field-nya, yang mana `validate()` mengeksekusi validator-validator tersebut ketika tombol `Save` ditekan. Dialog berhasil akan muncul hanya bila semua validasi tuntas.

    Sebagai contoh, field nama project menolak input yang kosong atau hanya memiliki whitespace karena nama projek wajib diisi. Validator tersebut menggunakan `trim().isEmpty` dalam implementasinya.

    Memilih jenis input atau papan ketik saja belum cukup karena hal tersebut hanya memengaruhi bagaimana pengguna memasukkan informasi, tanpa menjamin sebuah input yang valid. Validator tetap dibutuhkan untuk memastikan bahwa input memenuhi syarat yang ditetapkan.

## Tugas 9

### AI Declaration
Dalam tugas 9, AI yang digunakan adalah Claude dan ChatGPT. Dalam hal ini, setiap AI memiliki kelebihan dan kekurangan masing-masing. ChatGPT lebih cocok untuk mencari ide dan draf untuk desain aplikasi, namun lemah dalam mengerjakan hal-hal teknis. Sedangkan, Claude lebih efisien dalam mengatasi persoalan-persoalan yang teknis seperti membuat kode backend, tetapi lebih sulit untuk menyelesaikan masalah-masalah abstrak yang tidak selalu memiliki objektif yang jelas. 

Untuk tugas ini secara khusus, saya menggunakan ChatGPT untuk brainstorming ide, sedangkan Claude digunakan untuk debugging kode dan memilah dokumentasi Flutter. Saya juga menggunakan keduanya untuk memahami konsep-konsep dalam tugas.

### Jawaban
1. Sebuah model dengan `@JsonSerializable` memeriksa nama dan tipe field dalam compile time dan mengubah `awardLabel` menjadi `award_label` secara otomatis, sehingga tidak bisa terkirim dengan key atau tipe yang salah seperti bila dilakukan dengan map mentah. `@JsonKey(includeToJson: false)` memastikan bahwa `id` yang diberikan server tidak terkirim dalam request `POST`. 

    _Bug yang dicegah:_ Field `month` pada form `Achievement` awalnya disimpan sebagai `"January"`. Namun, model memiliki `int month` yang membuatnya menjadi compile error, daripada error 400 dari Django saat runtime.

2. `build()` dapat dijalankan beberapa kali, sehingga sebuah `Future` yang diinisialisasi di situ akan mengirim request baru setiap rebuild dan akan terus mengulang spinner loading. `initState()` berjalan sekali, `_reload()` menghasilkan `Future` yang baru hanya ketika di-refresh. 

    Melempar `ApiException` menjaga status code, sehingga app dapat mengatasi sebuah 401 dengan meminta untuk login kembali. `FutureBuilder` mengubahnya menjadi tampilan error dengan retry. Sebuah `null` menutupi apa yang bermasalah, dan mudah untuk terlupakan.

3. `SessionAuthentication` menggunakan sebuah cookie yang dikirim otomatis oleh browser ditambah proteksi CSRF, sehingga lebih cocok digunakan oleh website. Sedangkan, `TokenAuthentication` bekerja dengan mengirim `Authorization: Token <key>` dalam request header tanpa cookies atau CSRF, sehingga lebih cocok digunakan dalam mobile app. Hal itu adalah alasan app flutter menggunakannya. Session auth tetap diaktifkan untuk website Django, admin, dan browsable API DRF yang diakses melalui browser."

4. `build` (very_good_workflows) memeriksa kualitas kode dimulai dari `pub get`, `build_runner`, memeriksa format, `flutter analyze`, dan `flutter test` dengan coverage. Sedangkan, `build_apk` berjalan hanya bila `build` telah pass. Hal ini akan membangun APK yang menunjuk pada backend PWS dan mengunggahnya sebagai `app-release-apk`.

    `*.g.dart` dimasukkan gitignore karena kode tersebut di-generate dari model, sehingga meng-commit file tersebut merisikokan pengunggahan berkas yang outdated, dan diff yang berantakan. CI meng-generate-nya dengan `build_runner` sebelum analisis dan building.