-- Ten posts on sleep and stress. Averages only, from a Huawei Health export,
-- joined with Strava rides.

insert into public.posts (slug, title, excerpt, body, published, published_at, cover_url, lang)
values (
  'skor-stres-jam-tangan',
  'Skor Stres di Jam Tangan: Apa yang Sebenarnya Diukur?',
  'Dari 510 hari data, skor stres saya bergerak bersama resting heart rate, dan hampir tidak ada hubungannya dengan tidur atau jumlah langkah.',
  $body$Dari semua yang dicatat jam tangan saya, cuma satu yang jelas bergerak bersama skor stresnya: **detak jantung istirahat (resting heart rate) hari itu**. Lama tidur, jumlah langkah, dan jam tidur hampir tidak ada hubungannya.

Saya menyimpulkan ini dari 510 hari data stres jam tangan Huawei saya, Juni 2024 sampai Desember 2026.

## Angkanya jarang ke mana-mana

Rata-rata skor stres harian saya 38. Dari 510 hari, 80% berada di antara 33 dan 43. Yang paling rendah 26, yang paling tinggi 54.

Di dalam satu hari ayunannya jauh lebih lebar. Titik terendahnya rata-rata 19 dan titik tertingginya 57. Begitu dirata-ratakan, hari yang berat dan hari yang santai terlihat hampir sama.

## Yang benar-benar menggerakkannya

<figure>
  <img src="/images/blog/tidur-data/stres-rhr.webp" alt="Grafik skor stres rata-rata menurut resting heart rate. Di bawah 54 bpm: 34,5. 54 sampai 56 bpm: 36,9. 57 sampai 59 bpm: 39,2. 60 bpm ke atas: 41,5." width="1000" height="640" loading="lazy">
  <figcaption>Skor stres rata-rata menurut resting heart rate di hari yang sama. 488 hari.</figcaption>
</figure>

Makin tinggi resting heart rate, makin tinggi skor stresnya. Korelasinya 0,58, dan itu satu-satunya hubungan yang kuat di data saya:

<div class="plain-table">

| Dibandingkan dengan skor stres | Korelasi |
| --- | ---: |
| Resting heart rate | 0,58 |
| HRV | -0,17 |
| Lama tidur semalam | -0,09 |
| Jumlah langkah | 0,06 |
| Jam mulai tidur | -0,04 |

</div>

Angka 1 berarti bergerak bersama sepenuhnya, dan 0 berarti tidak ada hubungan.

## Kenapa begitu

[Menurut Huawei](https://consumer.huawei.com/en/support/content/en-us00737129), jam tangannya menghitung stres dari variasi detak jantung, dan hanya saat Anda sedang diam. Tesnya berjalan otomatis kira-kira setiap 30 menit. Huawei juga menulis bahwa kafein, alkohol, dan nikotin bisa memengaruhi hasilnya.

Jadi skor ini membaca kondisi tubuh. Ia tidak tahu apakah Anda sedang pusing memikirkan sesuatu. Jantung yang berdetak lebih cepat karena kurang minum atau mulai demam bisa terlihat sama dengan stres.

## Stres hari ini terbawa ke besok

Ada satu pola lagi yang lumayan jelas. Skor stres hari ini berhubungan dengan skor besoknya, dengan korelasi 0,42. Hari dengan skor tinggi cenderung datang berurutan.

Tapi skor stres hari ini tidak berhubungan dengan lama tidur malamnya. Korelasinya cuma 0,07.

## Cara membacanya

- Jangan pusingkan skor satu hari. Di data saya, naik turun tiga atau empat poin itu biasa.
- Kalau skornya tinggi beberapa hari berturut-turut, lihat resting heart rate-nya. Itu angka yang lebih mudah dipahami.
- Untuk tahu apakah Anda sedang stres, bertanya ke diri sendiri tetap lebih baik daripada bertanya ke jam tangan.

Ini data satu orang dengan satu merek jam tangan, dan bukan saran medis. Hubungan stres dengan gowes saya bahas di [855 Malam Tidur, Stres, dan Gowes](/blog/tidur-stres-dan-gowes).$body$,
  true,
  '2026-12-22T17:12:00.000Z',
  'https://doniwirawan.xyz/images/blog/cover-stres-rhr.png',
  'id'
)
on conflict (slug) do nothing;

insert into public.posts (slug, title, excerpt, body, published, published_at, cover_url, lang)
values (
  'deep-sleep-dan-rem',
  'Deep Sleep dan REM: Porsinya Selalu Sama, Berapa Pun Lama Tidurnya',
  'Tidur empat jam atau delapan jam, sekitar seperempatnya deep sleep. Data 855 malam, dan seberapa jauh angka jam tangan bisa dipercaya.',
  $body$Kalau ingin deep sleep lebih banyak, dari data saya caranya cuma satu: **tidur lebih lama**. Porsinya hampir tidak pernah berubah. Mau tidur empat jam atau delapan jam, sekitar seperempatnya selalu deep sleep.

## Porsinya tetap, menitnya yang berubah

<figure>
  <img src="/images/blog/tidur-data/deep-rem.webp" alt="Grafik menit deep sleep dan REM menurut lama tidur. Di bawah 5 jam: deep 63, REM 51. 5 sampai 6 jam: 84 dan 72. 6 sampai 7 jam: 100 dan 87. 7 sampai 8 jam: 116 dan 99. 8 jam ke atas: 135 dan 117." width="1000" height="640" loading="lazy">
  <figcaption>Menit deep sleep dan REM per malam, menurut lama tidurnya. 855 malam.</figcaption>
</figure>

Setiap tambahan satu jam tidur memberi saya sekitar 16 menit deep sleep dan 15 menit REM. Kalau dilihat sebagai persentase, hampir rata:

<div class="plain-table">

| Lama tidur | Malam | Deep | REM |
| --- | ---: | ---: | ---: |
| Di bawah 5 jam | 100 | 25,1% | 20,3% |
| 5 sampai 6 jam | 157 | 25,3% | 21,6% |
| 6 sampai 7 jam | 193 | 25,6% | 22,3% |
| 7 sampai 8 jam | 230 | 25,9% | 21,9% |
| 8 jam ke atas | 175 | 26,2% | 22,8% |

</div>

REM paling rugi di malam yang sangat pendek, tapi selisihnya cuma dua sampai tiga poin persen.

## Tidur lebih awal tidak menambah porsi deep sleep

Ada anggapan bahwa tidur sebelum tengah malam lebih berkualitas. Di data saya, porsi deep sleep-nya sama saja: 25,0% kalau tidur sebelum 22.30, dan 26,2% kalau tidur antara 00.30 dan 01.30.

Tidur awal tetap lebih baik buat saya, tapi alasannya sederhana: tidurnya jadi lebih lama. Hitungannya ada di [Telat Tidur Satu Jam](/blog/telat-tidur-satu-jam).

## Seberapa akurat angka ini?

Jangan terlalu percaya angka satu malam. Jam tangan menebak tahap tidur dari gerakan dan detak jantung. Pengukuran yang sebenarnya memakai sensor di kepala.

[Sebuah meta-analisis](https://pubmed.ncbi.nlm.nih.gov/43207355) yang membandingkan perangkat konsumen dengan alat di laboratorium menemukan bahwa perangkat itu mengenali dengan benar sekitar 57% deep sleep dan 62% REM.

Porsi saya yang begitu rata mungkin sebagian juga berasal dari cara jam tangannya menghitung. Saya tidak bisa memastikannya dari data ini.

## Jadi apa gunanya?

Mengejar angka deep sleep rasanya percuma kalau porsinya selalu sama. Dua angka yang lebih berguna adalah lama tidur dan jam mulai tidur. Keduanya lebih bisa dipercaya, dan keduanya bisa diubah.

Rangkuman data tidurnya ada di [855 Malam Tidur, Stres, dan Gowes](/blog/tidur-stres-dan-gowes).$body$,
  true,
  '2026-12-22T17:14:00.000Z',
  'https://doniwirawan.xyz/images/blog/cover-deep-rem.png',
  'id'
)
on conflict (slug) do nothing;

insert into public.posts (slug, title, excerpt, body, published, published_at, cover_url, lang)
values (
  'utang-tidur-tidak-terbayar',
  'Utang Tidur Saya Tidak Pernah Terbayar: Data dari 257 Malam Pendek',
  'Setelah tidur di bawah enam jam, malam berikutnya cuma tiga menit lebih lama. Data 855 malam soal kurang tidur dan balas dendam tidur.',
  $body$Wajar kalau kita berharap malam yang kurang tidur akan diganti malam berikutnya. Di data saya itu tidak terjadi. Setelah tidur di bawah enam jam, malam berikutnya tidak lebih panjang. **Rata-ratanya 6 jam 46 menit, hampir sama dengan malam sesudah tidur normal, 6 jam 43 menit.**

Selisihnya tiga menit, dari 794 pasang malam. Secara statistik itu nol.

## Seberapa sering saya kurang tidur

Dari 855 malam, 257 malam tidurnya di bawah enam jam. Itu 30%. Rata-ratanya cuma 5 jam. Yang di bawah lima jam ada 100 malam.

Anjuran [American Academy of Sleep Medicine dan Sleep Research Society](https://pmc.ncbi.nlm.nih.gov/articles/PMC4434546/) untuk orang dewasa adalah tujuh jam atau lebih. Jadi setiap malam pendek saya kurang sekitar dua jam, dan malam berikutnya tidak menggantinya.

Setelah malam yang lebih parah, di bawah lima jam, hasilnya sama: malam berikutnya 6 jam 47 menit.

## Kabar baiknya: malam buruk jarang beruntun

<figure>
  <img src="/images/blog/tidur-data/utang-tidur.webp" alt="Grafik berapa malam pendek beruntun. Satu malam saja: 136 kali. Dua malam: 36 kali. Tiga malam: 9 kali. Empat malam atau lebih: 5 kali." width="1000" height="640" loading="lazy">
  <figcaption>Berapa malam berturut-turut saya tidur di bawah enam jam, dan berapa kali itu terjadi.</figcaption>
</figure>

Dari 186 kejadian, 136 cuma berlangsung satu malam. Yang tiga malam atau lebih hanya 14 kali, dan yang terpanjang enam malam.

Peluang saya kurang tidur lagi setelah malam pendek adalah 30%. Setelah malam normal juga 30%. Malam yang buruk tidak menular ke malam berikutnya, tapi juga tidak diganti.

## Apakah badan saya merasakannya?

Sedikit. Ini angka di hari setelah tidur pendek, dibandingkan dengan setelah tidur tujuh jam atau lebih:

<div class="plain-table">

| | Tidur di bawah 6 jam | Tidur 7 jam atau lebih |
| --- | ---: | ---: |
| Resting heart rate | 57,5 bpm | 56,8 bpm |
| Skor stres | 38,9 | 37,8 |
| HRV | 56 ms | 55 ms |

</div>

Resting heart rate dan stres naik tipis, HRV tidak berubah. Kalau saya hanya melihat angka jam tangan, saya bisa menyangka kurang tidur tidak ada akibatnya. Padahal jam tangan tidak mengukur fokus, suasana hati, atau reaksi saat menyetir.

## Yang saya ambil dari sini

Rencana "nanti malam dibalas" ternyata tidak jalan dengan sendirinya. Kalau mau diganti, saya harus sengaja tidur lebih awal. Dan yang paling gampang tetap mencegahnya: [satu jam telat tidur membuat saya kehilangan 36 menit](/blog/telat-tidur-satu-jam).

Data ini cuma menghitung tidur malam, tidak termasuk tidur siang. Ini juga data satu orang, bukan saran medis.$body$,
  true,
  '2026-12-22T17:16:00.000Z',
  'https://doniwirawan.xyz/images/blog/cover-utang-tidur.png',
  'id'
)
on conflict (slug) do nothing;

insert into public.posts (slug, title, excerpt, body, published, published_at, cover_url, lang)
values (
  'resting-heart-rate-dan-hrv',
  'Resting Heart Rate Turun Setelah Rutin Gowes? Lihat Grafiknya Dulu',
  'Turun dari 58,3 ke 56,3 bpm, tapi penurunannya mulai sebelum saya naik sepeda. Plus kenapa HRV harian terlalu berisik untuk dipercaya.',
  $body$Resting heart rate saya turun sekitar 2 bpm sejak rutin gowes. Itu terdengar seperti bukti yang bagus. Setelah saya lihat grafik lengkapnya, **sebagian penurunannya sudah terjadi sebelum saya naik sepeda**.

## Grafik lengkapnya

<figure>
  <img src="/images/blog/tidur-data/rhr.webp" alt="Grafik resting heart rate per tiga bulan. Juni 2024: 55,0. Lalu 58,8, 59,2, 58,9, 57,4, 56,1, 57,0, 55,8, 56,6, 56,8, dan 56,8 di akhir 2026." width="1000" height="640" loading="lazy">
  <figcaption>Resting heart rate rata-rata per tiga bulan, dalam bpm. Sumbunya mulai dari 54. Titik pertama hanya berisi Juni 2024.</figcaption>
</figure>

Setahun sebelum gowes, rata-ratanya 58,3 bpm. Sejak Agustus 2025 rata-ratanya 56,3 bpm. Kalau cuma dua angka itu yang saya tulis, ceritanya rapi.

Kalau dilihat per bulan, ada yang mendukung cerita itu dan ada yang tidak:

- Penurunan terbesar memang terjadi di Agustus 2025, bulan pertama saya gowes: dari 57,9 di Juli ke 54,6.
- Tapi angkanya sudah turun sekitar 1 bpm sejak April 2025, sebelum gowes pertama. Lari juga sudah masuk catatan saya sejak akhir Mei.
- Setelah itu angkanya naik lagi sedikit, ke kisaran 56 sampai 57.
- Di Juni 2024, jauh sebelum semua itu, angkanya malah 55.

Jadi gowes kemungkinan ikut berperan, tapi bukan satu-satunya sebab, dan efeknya lebih kecil daripada yang terlihat dari dua angka tadi.

Arahnya sesuai dengan penelitian. [Sebuah meta-analisis dari 191 studi](https://pmc.ncbi.nlm.nih.gov/articles/PMC6306777/) menemukan bahwa latihan daya tahan menurunkan resting heart rate sekitar 6%. Punya saya turun sekitar 3%.

## HRV: terlalu berisik untuk dibaca harian

HRV mengukur variasi jarak antar-detak jantung. Banyak aplikasi memakainya untuk menilai apakah badan sudah pulih.

Di data saya, HRV bergerak antara 17 dan 128 ms, dengan rata-rata 55. Dari hari ke hari ia bisa melonjak atau anjlok tanpa sebab yang bisa saya temukan:

<div class="plain-table">

| HRV rata-rata 2026 | |
| --- | ---: |
| Sehari sesudah gowes | 55,5 ms |
| Sehari sesudah tidak gowes | 55,0 ms |
| Setelah tidur di bawah 6 jam | 56,0 ms |
| Setelah tidur 7 jam atau lebih | 55,3 ms |

</div>

Hampir tidak ada bedanya. HRV saya baru tercatat sejak Januari 2026, sebanyak 196 hari, jadi mungkin polanya baru terlihat nanti.

## Setelah gowes jauh

Sehari setelah gowes 60 km atau lebih, resting heart rate saya rata-rata 57,9 bpm, dibandingkan 56,4 bpm setelah hari tanpa gowes. Masuk akal kalau badan masih memulihkan diri. Tapi itu baru dari 14 hari, jadi saya anggap petunjuk saja.

## Cara membaca keduanya

1. Lihat resting heart rate sebagai rata-rata per bulan. Perubahan 1 bpm dari kemarin tidak berarti apa-apa.
2. Untuk HRV, kumpulkan data beberapa bulan dulu sebelum menarik kesimpulan.

Dan satu pelajaran soal data: sebelum percaya perbandingan sebelum dan sesudah, lihat dulu grafik lengkapnya. Ini data satu orang, bukan saran medis.$body$,
  true,
  '2026-12-22T17:18:00.000Z',
  'https://doniwirawan.xyz/images/blog/cover-rhr.png',
  'id'
)
on conflict (slug) do nothing;

insert into public.posts (slug, title, excerpt, body, published, published_at, cover_url, lang)
values (
  'bulan-purnama-dan-tidur',
  'Benarkah Bulan Purnama Bikin Susah Tidur? Saya Cek 855 Malam',
  'Di sekitar purnama saya tidur 6 jam 44 menit, di malam lain 6 jam 45 menit. Apa kata data saya, dan apa kata penelitian.',
  $body$Banyak orang merasa susah tidur saat bulan purnama. Saya punya data 855 malam, jadi saya cek. **Di sekitar purnama saya tidur 6 jam 44 menit. Di malam lain, 6 jam 45 menit.**

Selisihnya satu menit.

## Delapan fase bulan, tidurnya sama

Saya hitung fase bulan untuk setiap malam, lalu saya bagi jadi delapan kelompok.

<figure>
  <img src="/images/blog/tidur-data/bulan-purnama.webp" alt="Grafik rata-rata lama tidur menurut fase bulan. Bulan baru 6 jam 43 menit, purnama 6 jam 41 menit. Semua fase berada di antara 6 jam 41 menit dan 6 jam 51 menit." width="1000" height="640" loading="lazy">
  <figcaption>Rata-rata lama tidur per malam menurut fase bulan, dari bulan baru ke purnama dan kembali lagi.</figcaption>
</figure>

Fase dengan tidur paling panjang dan paling pendek cuma terpaut 10 menit, dan urutannya tidak membentuk pola apa pun.

Untuk perbandingan utama, saya ambil malam dalam jarak tiga hari dari purnama:

<div class="plain-table">

| | Sekitar purnama | Malam lain |
| --- | ---: | ---: |
| Jumlah malam | 169 | 686 |
| Lama tidur | 6 jam 44 menit | 6 jam 45 menit |
| Deep sleep | 101 menit | 105 menit |
| Mulai tidur | 23.34 | 23.37 |

</div>

Deep sleep-nya lebih pendek empat menit. Dengan jumlah malam segini, selisih itu masih bisa kebetulan.

## Tapi mitosnya tidak sepenuhnya kosong

[Penelitian di Science Advances tahun 2021](https://www.science.org/doi/10.1126/sciadv.abe0465) menemukan pola yang nyata. Orang tidur paling telat dan paling pendek pada **3 sampai 5 hari sebelum purnama**, bukan tepat di malamnya. Efeknya lebih kuat di komunitas yang minim listrik, dan peneliti menduga penyebabnya cahaya bulan di awal malam.

Di data saya, kelompok fase sebelum purnama juga biasa saja: 6 jam 43 menit. Mungkin karena malam saya sudah terang oleh lampu dan layar, jadi cahaya bulan kalah saing.

## Kenapa kita merasa sebaliknya

Tebakan saya: kalau susah tidur di malam biasa, kita lupa. Kalau susah tidur dan di luar kebetulan purnama, kita ingat.

Itu gunanya mencatat. Yang benar-benar memengaruhi tidur saya ternyata jauh lebih membosankan: [jam berapa saya mulai tidur](/blog/telat-tidur-satu-jam), dan [apakah besoknya saya gowes subuh](/blog/tidur-stres-dan-gowes).$body$,
  true,
  '2026-12-22T17:20:00.000Z',
  'https://doniwirawan.xyz/images/blog/cover-bulan-purnama.png',
  'id'
)
on conflict (slug) do nothing;

insert into public.posts (slug, title, excerpt, body, published, published_at, cover_url, lang)
values (
  'kurang-tidur-dan-performa-gowes',
  'Kurang Tidur Bikin Gowes Lebih Pelan? Hasil dari 166 Gowes',
  'Kecepatan saya setelah tidur di bawah enam jam sama dengan setelah tujuh jam. Kenapa hasilnya beda dari penelitian, dan apa artinya.',
  $body$Apakah gowes setelah kurang tidur jadi lebih pelan? **Dari 166 gowes saya, tidak ada bedanya.** Setelah tidur di bawah enam jam, kecepatan saya sama dengan setelah tidur tujuh jam atau lebih. Selisihnya 0,05 km/jam.

Hasil ini perlu dibaca hati-hati, dan alasannya saya tulis di bawah.

## Cara membandingkannya

Kecepatan gowes dipengaruhi banyak hal, jadi saya samakan dulu kondisinya:

- hanya gowes minimal 20 km dengan tanjakan di bawah 8 meter per kilometer
- setiap gowes dibandingkan dengan gowes lain yang sepedanya sama, periodenya sama, dan waktunya sama-sama pagi atau sama-sama sore

Langkah kedua penting. Saya [makin cepat sepanjang tahun](/blog/setahun-gowes-makin-cepat), dan gowes subuh sering didahului tidur pendek. Tanpa disamakan, yang terukur malah hal lain.

<figure>
  <img src="/images/blog/tidur-data/tidur-kecepatan.webp" alt="Grafik kecepatan rata-rata menurut lama tidur semalam. Di bawah 5 jam: 22,6 km/jam. 5 sampai 6 jam: 23,6. 6 sampai 7 jam: 22,5. 7 sampai 8 jam: 22,7. 8 jam ke atas: 22,8." width="1000" height="640" loading="lazy">
  <figcaption>Kecepatan rata-rata menurut lama tidur malam sebelumnya, sebelum disamakan kondisinya.</figcaption>
</figure>

Setelah disamakan, semua kelompok berada dalam rentang 0,2 km/jam dari rata-ratanya. Deep sleep, REM, resting heart rate, dan skor stres juga tidak bisa menebak kecepatan saya hari itu. Korelasinya semua mendekati nol.

Rata-rata tidur tiga malam terakhir juga tidak berpengaruh.

## Bagaimana dengan heart rate?

Mungkin saya sama cepat, tapi badan bekerja lebih keras. Itu juga saya cek. Setelah tidur di bawah enam jam, heart rate saya lebih tinggi 0,9 bpm. Selisih sekecil itu, dari 33 lawan 40 gowes, belum bisa dibedakan dari kebetulan.

Ada satu petunjuk yang berbeda. Setelah tidur di bawah **lima** jam, heart rate saya sekitar 5 bpm lebih tinggi dari biasanya, dengan kecepatan yang hampir sama. Itu baru dari 8 gowes, jadi belum kuat. Tapi arahnya masuk akal: sama cepat, dengan ongkos yang lebih mahal.

## Penelitian bilang sebaliknya

[Sebuah meta-analisis dari 69 publikasi](https://pmc.ncbi.nlm.nih.gov/articles/PMC9584849/) menemukan bahwa kurang tidur menurunkan performa fisik rata-rata sekitar 7,6%. Untuk olahraga daya tahan, sekitar 5,6%.

Kenapa data saya berbeda? Ada beberapa kemungkinan:

- Penelitian mengukur orang yang berusaha semaksimal mungkin. Gowes saya tidak dilakukan sekuat tenaga seperti tes di laboratorium, jadi efeknya bisa tidak terlihat.
- Hari di mana badan terlalu lelah untuk berangkat tidak pernah masuk data gowes.
- Kecepatan di jalan juga dipengaruhi angin, lampu merah, dan teman. Efek kecil gampang tertutup.

## Jadi boleh begadang sebelum gowes?

Saya tidak akan menyimpulkan begitu. Yang data ini tunjukkan: untuk gowes santai, satu malam yang buruk tidak perlu jadi alasan batal. Tapi jam tangan dan cyclocomputer tidak mengukur kewaspadaan, dan di jalan raya itu yang paling penting.

Kalau Anda mengantuk, tidur saja. Gowesnya bisa besok.

Arah sebaliknya, yaitu pengaruh gowes ke tidur, jauh lebih jelas. Itu saya tulis di [855 Malam Tidur, Stres, dan Gowes](/blog/tidur-stres-dan-gowes).$body$,
  true,
  '2026-12-22T17:21:00.000Z',
  'https://doniwirawan.xyz/images/blog/cover-tidur-kecepatan.png',
  'id'
)
on conflict (slug) do nothing;

insert into public.posts (slug, title, excerpt, body, published, published_at, cover_url, lang)
values (
  'telat-tidur-satu-jam',
  'Telat Tidur Satu Jam, Hilang 36 Menit: Data dari 855 Malam',
  'Jam bangun saya cuma mundur 19 menit untuk setiap jam telat tidur. Sisanya hilang. Cara mencari batas jam tidur Anda sendiri.',
  $body$Setiap satu jam saya telat tidur, **saya kehilangan sekitar 36 menit tidur**. Bangunnya memang ikut mundur, tapi cuma sekitar 19 menit.

Itu rata-rata dari 855 malam yang dicatat jam tangan saya. Jadi begadang hampir tidak pernah saya bayar dengan bangun lebih siang.

## Hitungannya

<figure>
  <img src="/images/blog/tidur-data/telat-tidur.webp" alt="Grafik rata-rata lama tidur menurut jam mulai tidur. Sebelum 22.30: 7 jam 48 menit. 22.30 sampai 23.30: 7 jam 6 menit. 23.30 sampai 00.30: 6 jam 26 menit. 00.30 sampai 01.30: 6 jam 7 menit. Lewat 01.30: 4 jam 55 menit." width="1000" height="640" loading="lazy">
  <figcaption>Rata-rata lama tidur menurut jam mulai tidur.</figcaption>
</figure>

Selisih antara kelompok paling awal dan paling telat hampir tiga jam. Untuk tidur tujuh jam atau lebih, saya harus sudah tidur sebelum 23.30.

Kenyataannya, 35% malam saya baru mulai setelah tengah malam.

## Jam tidur saya juga berantakan

Titik tengah tidur saya, yaitu tengah-tengah antara mulai tidur dan bangun, rata-rata sekitar pukul 3 pagi. Dari malam ke malam ia bergeser sekitar satu jam. Jam mulai tidurnya sendiri bergeser sekitar 76 menit.

Pergeseran ini hampir tidak berubah dari 2024 sampai 2026.

Ada alasan untuk peduli soal ini. [Satu studi pada 60.977 orang di UK Biobank](https://pmc.ncbi.nlm.nih.gov/articles/PMC10782501/) menemukan bahwa keteraturan tidur memprediksi risiko kematian lebih kuat daripada lamanya tidur. Penelitiannya belum bulat, karena [analisis lain dari data yang sama](https://academic.oup.com/sleep/article/47/3/zsad312/7464079) tidak menemukan hubungan itu. Tapi jadwal yang teratur tidak ada ruginya.

## Kenapa bangunnya tidak ikut mundur

Saya cuma bisa menebak dari datanya. Jam bangun lebih banyak ditentukan oleh hal di luar saya: alarm, matahari, atau jadwal pagi. Jam tidur lebih banyak ditentukan oleh saya sendiri. Jadi kalau ada yang bisa diubah, itu jam tidurnya.

## Yang bisa Anda coba

1. Lihat data jam tangan Anda selama sebulan.
2. Catat jam mulai tidur dan lama tidurnya.
3. Cari jam terakhir di mana Anda masih dapat tujuh jam. Punya saya 23.30.
4. Jadikan itu batas, dan pasang alarm untuk tidur, bukan hanya untuk bangun.

Kalau besoknya saya gowes subuh, batasnya harus lebih awal lagi. Alasannya ada di [855 Malam Tidur, Stres, dan Gowes](/blog/tidur-stres-dan-gowes).$body$,
  true,
  '2026-12-22T17:22:00.000Z',
  'https://doniwirawan.xyz/images/blog/cover-telat-tidur.png',
  'id'
)
on conflict (slug) do nothing;

insert into public.posts (slug, title, excerpt, body, published, published_at, cover_url, lang)
values (
  'efisiensi-tidur-94-persen',
  'Efisiensi Tidur 94%, tapi Tetap Kurang Tidur',
  'Malam di bawah lima jam pun nilainya 91,6%. Kenapa skor efisiensi bisa menipu, dan cara menghitung jam naik tempat tidur.',
  $body$Efisiensi tidur saya 94%. Itu terdengar seperti nilai ujian yang bagus. Tapi di periode yang sama, **30% malam saya tidurnya di bawah enam jam**.

Efisiensi tidur adalah persentase waktu di tempat tidur yang benar-benar dipakai tidur. Skor ini bisa tinggi walaupun tidurnya kurang.

## Malam pendek pun nilainya bagus

<figure>
  <img src="/images/blog/tidur-data/efisiensi.webp" alt="Grafik efisiensi tidur menurut lama tidur. Di bawah 5 jam: 91,6%. 5 sampai 6 jam: 92,4%. 6 sampai 7 jam: 94,3%. 7 sampai 8 jam: 94,8%. 8 jam ke atas: 94,8%." width="1000" height="640" loading="lazy">
  <figcaption>Efisiensi tidur rata-rata menurut lama tidur. 855 malam.</figcaption>
</figure>

Tidur di bawah lima jam pun masih dapat 91,6%. Dari semua malam yang tidurnya di bawah enam jam, 79% punya efisiensi 90% atau lebih.

Hubungannya dengan lama tidur lemah, korelasinya cuma 0,19.

## Masalah saya bukan sering terbangun

Rata-rata saya terjaga 27 menit per malam, tersebar dalam sekitar tiga kali bangun. Angkanya hampir sama di malam pendek dan malam panjang.

Yang berbeda adalah waktu di tempat tidurnya:

<div class="plain-table">

| Lama tidur | Waktu di tempat tidur | Terjaga |
| --- | ---: | ---: |
| Di bawah 5 jam | 4 jam 37 menit | 26 menit |
| 5 sampai 6 jam | 6 jam 2 menit | 30 menit |
| 6 sampai 7 jam | 6 jam 56 menit | 25 menit |
| 7 sampai 8 jam | 7 jam 56 menit | 26 menit |
| 8 jam ke atas | 9 jam 3 menit | 27 menit |

</div>

Malam pendek saya pendek karena saya kurang lama di tempat tidur. Sesederhana itu.

## Hitungan yang lebih berguna

Dengan efisiensi 94%, untuk tidur tujuh jam saya perlu sekitar 7 jam 28 menit di tempat tidur. Dibulatkan jadi tujuh setengah jam.

Hanya 46% malam saya yang mencapai itu.

Kalau harus bangun pukul 06.00, berarti saya sudah harus di tempat tidur pukul 22.30. Anda bisa menghitung punya sendiri: bagi target tidur dengan efisiensi Anda, lalu hitung mundur dari jam bangun.

## Satu catatan soal alatnya

Jam tangan menebak tidur dari gerakan dan detak jantung, jadi berbaring diam sambil terjaga bisa terhitung tidur. [Pada pengujian Huawei Watch GT2 di klinik tidur](https://pmc.ncbi.nlm.nih.gov/articles/PMC12483222/), jam itu mengenali 95,9% waktu tidur dengan benar, tapi hanya 47,9% waktu terjaga.

Artinya efisiensi saya yang sebenarnya mungkin lebih rendah dari 94%.

Skor efisiensi tetap berguna kalau Anda lama di tempat tidur tapi sering terjaga. Kalau masalahnya seperti saya, lihat jam mulai tidurnya. Hitungannya ada di [Telat Tidur Satu Jam](/blog/telat-tidur-satu-jam).$body$,
  true,
  '2026-12-22T17:23:00.000Z',
  'https://doniwirawan.xyz/images/blog/cover-efisiensi.png',
  'id'
)
on conflict (slug) do nothing;

insert into public.posts (slug, title, excerpt, body, published, published_at, cover_url, lang)
values (
  'berapa-malam-data-tidur',
  'Berapa Malam Data Tidur yang Cukup untuk Dipercaya?',
  'Satu malam meleset satu jam, seminggu meleset 20 menit. Uji dari 855 malam data jam tangan, plus panduan kasar untuk membacanya.',
  $body$Satu malam data tidur hampir tidak bilang apa-apa. **Untuk tahu rata-rata tidur saya dengan selisih sekitar 15 menit, saya butuh kira-kira dua minggu**, dan itu pun baru benar separuh waktu.

Saya mengujinya dengan 855 malam data saya sendiri.

## Cara mengujinya

Rata-rata tidur saya dari semua malam adalah 6 jam 44 menit. Lalu saya pura-pura hanya punya satu malam, tiga malam, seminggu, dan seterusnya. Setiap potongan data saya bandingkan dengan rata-rata itu.

<figure>
  <img src="/images/blog/tidur-data/berapa-malam.webp" alt="Grafik selisih khas dari rata-rata sebenarnya. 1 malam: 62 menit. 3 malam: 33 menit. 7 malam: 20 menit. 14 malam: 15 menit. 30 malam: 11 menit. 90 malam: 8 menit." width="1000" height="640" loading="lazy">
  <figcaption>Seberapa jauh rata-rata dari sepotong data meleset dari rata-rata semua malam. Nilai tengah, dalam menit.</figcaption>
</figure>

Satu malam biasanya meleset satu jam. Seminggu meleset 20 menit. Setelah sebulan, tambahan data hanya memperbaikinya sedikit.

## Seminggu pun bisa menipu

Rata-rata tujuh hari terbaik saya 8 jam 3 menit. Yang terburuk 4 jam 24 menit. Itu orang yang sama dengan jam tangan yang sama.

Rata-rata dua minggu yang berurutan biasanya berbeda 28 menit. Jadi kalau minggu ini saya tidur 25 menit lebih lama dari minggu lalu, itu belum berarti kebiasaan baru saya berhasil.

## Panduan kasarnya

<div class="plain-table">

| Yang ingin diketahui | Data yang saya perlukan |
| --- | --- |
| Tadi malam tidurnya bagaimana | Satu malam, sekadar catatan |
| Rata-rata tidur saya | Minimal dua minggu, lebih baik sebulan |
| Apakah kebiasaan baru berhasil | Sebulan sebelum dan sebulan sesudah |
| Pola menurut hari | Beberapa bulan |

</div>

Baris terakhir butuh paling banyak, karena dalam sebulan cuma ada empat atau lima malam untuk setiap harinya. Pola [malam menuju Sabtu](/blog/malam-tidur-paling-pendek) saya baru terlihat jelas dari 123 Sabtu.

Angka ini bergantung pada seberapa berantakan tidurnya. Tidur saya naik turun sekitar 85 menit dari malam ke malam. Kalau tidur Anda lebih teratur, datanya cukup lebih sedikit.

## Kenapa ini penting

Aplikasi jam tangan memberi nilai setiap pagi, dan gampang sekali merasa bersalah karena satu angka jelek. Dari data saya, satu malam terlalu berisik untuk dinilai.

Lihat rata-rata bulanannya. Kalau itu naik, tidur Anda memang membaik.$body$,
  true,
  '2026-12-22T17:24:00.000Z',
  'https://doniwirawan.xyz/images/blog/cover-berapa-malam.png',
  'id'
)
on conflict (slug) do nothing;

insert into public.posts (slug, title, excerpt, body, published, published_at, cover_url, lang)
values (
  'malam-tidur-paling-pendek',
  'Malam Tidur Paling Pendek Saya Selalu yang Menuju Sabtu',
  'Senin sampai Jumat hampir tujuh jam, Sabtu cuma 5 jam 53 menit. Gowes subuh ikut salah, tapi polanya sudah ada sebelum saya rutin gowes.',
  $body$Di minggu saya ada satu malam yang selalu kalah: **malam menuju Sabtu**. Rata-rata saya cuma tidur 5 jam 53 menit, padahal di malam lain hampir selalu mendekati tujuh jam.

## Tujuh hari, satu yang jatuh

<figure>
  <img src="/images/blog/tidur-data/hari-tidur.webp" alt="Grafik rata-rata lama tidur menurut hari bangun. Senin 7 jam 1 menit, Selasa 6 jam 56 menit, Rabu 7 jam, Kamis 6 jam 52 menit, Jumat 6 jam 53 menit, Sabtu 5 jam 53 menit, Minggu 6 jam 37 menit." width="1000" height="640" loading="lazy">
  <figcaption>Rata-rata lama tidur menurut hari bangunnya. Sabtu berarti malam Jumat ke Sabtu. 855 malam.</figcaption>
</figure>

Dari semua Sabtu, 58% didahului tidur di bawah enam jam. Di hari Senin sampai Jumat angkanya 21 sampai 26%.

Biasanya orang kurang tidur di hari kerja lalu membalasnya di akhir pekan. Saya kebalikannya.

## Gowes subuh ikut salah, tapi bukan satu-satunya

Tebakan pertama tentu gowes. Sabtu yang dimulai dengan gowes subuh memang paling parah: 5 jam 9 menit, dari 32 malam.

Tapi Sabtu tanpa gowes subuh juga pendek, 6 jam 8 menit dari 91 malam. Dan sebelum saya punya kebiasaan gowes, dari Juni 2024 sampai Juli 2025, malam menuju Sabtu rata-ratanya 6 jam 9 menit.

Jadi polanya sudah ada lebih dulu. Gowes subuh cuma membuatnya lebih pendek lagi.

## Dua sebab yang terlihat di data

- **Mulai tidurnya lebih telat.** Malam menuju Sabtu rata-rata baru mulai sekitar tengah malam, kira-kira setengah jam lebih telat dari malam lain.
- **Bangunnya lebih awal.** Rata-rata pukul 6.20, sekitar setengah jam lebih awal dari hari Senin sampai Jumat.

Dipotong dari dua ujung, hilangnya jadi satu jam.

## Malam berikutnya

Malam Sabtu ke Minggu rata-ratanya 6 jam 37 menit. Kalau Sabtunya saya gowes, naik jadi 6 jam 59 menit, dan saya mulai tidur lebih awal. Tanpa gowes, 6 jam 25 menit.

Itu cocok dengan temuan lain di data saya: tidur saya paling panjang [setelah hari gowes](/blog/tidur-stres-dan-gowes).

## Cara mencari malam terlemah Anda

Rata-rata mingguan menyembunyikan ini. Rata-rata tidur saya 6 jam 44 menit, dan dari angka itu tidak kelihatan bahwa satu malam menanggung sebagian besar kekurangannya.

Coba kelompokkan data tidur Anda menurut hari. Kalau ada satu malam yang jatuh, memperbaiki satu malam jauh lebih gampang daripada memperbaiki semuanya. Untuk saya, itu berarti tidur lebih awal di hari Jumat.$body$,
  true,
  '2026-12-22T17:25:00.000Z',
  'https://doniwirawan.xyz/images/blog/cover-hari-tidur.png',
  'id'
)
on conflict (slug) do nothing;

-- Point the earlier sleep post at the fuller resting heart rate chart.
update public.posts set body = replace(body, 'Turunnya resting heart rate cocok dengan yang saya rasakan: badan lebih fit, dan lari ikut membaik.', 'Turunnya resting heart rate cocok dengan yang saya rasakan: badan lebih fit, dan lari ikut membaik. Hanya saja, sebagian penurunannya [sudah terjadi sebelum saya gowes](/blog/resting-heart-rate-dan-hrv).') where slug = 'tidur-stres-dan-gowes';
