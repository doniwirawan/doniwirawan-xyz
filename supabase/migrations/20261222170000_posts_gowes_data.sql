-- Six posts from the same 2026 Strava data as "Kilas Balik Gowes 2026",
-- with the nine double-recorded rides removed. One adds sleep and stress averages from a Huawei Health export.

insert into public.posts (slug, title, excerpt, body, published, published_at, cover_url, lang)
values (
  'aktivitas-strava-dobel',
  'Aktivitas Strava Dobel: Saya Kelebihan 375 km Tanpa Sadar',
  'Sembilan gowes saya tercatat dua kali di Strava. Cara menemukannya, kenapa bisa terjadi, dan seberapa jauh ia merusak statistik setahun.',
  $body$Minggu ini saya menemukan **9 gowes yang tercatat dua kali** di Strava saya. Akibatnya total 2026 saya kelebihan 375 km, 2.759 meter tanjakan, dan 17 jam. Saya baru sadar setelah angkanya terlanjur saya terbitkan di blog ini.

Kalau Anda merekam dengan lebih dari satu alat, akun Anda mungkin punya masalah yang sama.

## Bagaimana ketahuannya

Data Strava bilang saya gowes 175,5 km pada 31 Oktober: 107,4 km ke Batur, lalu 68,1 km ke Guwang. Padahal hari itu saya cuma gowes sekali.

Begitu jamnya dibandingkan, langsung jelas.

<figure>
  <img src="/images/blog/gowes-data/aktivitas-dobel.webp" alt="Garis waktu 31 Oktober. Rekaman pertama, 107,4 km, dari 05.30 sampai 12.44. Rekaman kedua, 68,1 km, dari 07.59 sampai 12.44, seluruhnya berada di dalam rekaman pertama." width="1000" height="640" loading="lazy">
  <figcaption>Dua rekaman, satu gowes. Rekaman kedua seluruhnya ada di dalam rekaman pertama.</figcaption>
</figure>

Setelah itu saya cek semua gowes tahun ini. Delapan pasangan lain muncul, enam di antaranya di bulan Januari.

## Dampaknya ke statistik

<div class="plain-table">

| | Dengan dobel | Sebenarnya |
| --- | ---: | ---: |
| Jarak 2026 | 7.219 km | 6.844 km |
| Tanjakan | 49.952 m | 47.193 m |
| Gowes | 186 | 177 |
| Bulan terjauh | Januari, 826 km | Maret, 676 km |
| Eddington number | 48 | 47 |

</div>

Yang paling parah bukan totalnya. Januari sempat terlihat sebagai bulan terbaik saya, padahal 253 km di antaranya hitungan ganda.

## Kenapa bisa dobel

Di semua pasangan itu, satu rekaman datang dari cyclocomputer iGPSPORT saya, dan satu lagi dari file lain. Jarak keduanya tidak pernah sama persis, misalnya 49,0 km dan 47,6 km, dan di tujuh pasangan mulainya cuma selisih belasan detik sampai satu setengah menit. Dua pasangan lainnya, ke Kintamani dan ke Batur, adalah file gabungan yang rekaman keduanya baru mulai di tengah jalan.

Strava tidak menggabungkan rekaman seperti itu. [Staf Strava menjelaskan di forum resminya](https://communityhub.strava.com/t5/strava-features-chat/how-to-stop-rides-being-duplicated/m-p/21530) bahwa belum ada fitur untuk menggabungkan beberapa rekaman dari aktivitas yang sama. Sarannya: hapus salah satu, atau ubah privasinya supaya tidak muncul dua kali di leaderboard.

## Cara mengeceknya

1. Buka daftar aktivitas Anda di Strava versi web.
2. Cari tanggal yang punya dua aktivitas dengan olahraga yang sama.
3. Bandingkan jam mulai dan jam selesainya. Kalau waktunya bertumpuk, itu satu gowes. Anda tidak mungkin naik dua sepeda sekaligus.
4. Jangan cuma mencari jarak yang sama. Pasangan 107 km dan 68 km saya tidak akan ketahuan dengan cara itu.
5. Lihat nama alat perekam di halaman aktivitasnya untuk memutuskan mana yang disimpan.

Sebelum menghapus, cek dulu mana yang punya foto, kudos, komentar, atau data heart rate yang ingin Anda simpan.

Supaya tidak terulang, pilih satu alat saja yang otomatis mengunggah ke Strava.

## Punya saya sendiri?

Saya biarkan. Jadi total di profil Strava saya lebih besar daripada yang saya tulis di [Kilas Balik Gowes 2026](/blog/kilas-balik-gowes-2026), dan sekarang Anda tahu alasannya.$body$,
  true,
  '2026-12-22T16:20:00.000Z',
  'https://doniwirawan.xyz/images/blog/cover-aktivitas-dobel.png',
  'id'
)
on conflict (slug) do nothing;

insert into public.posts (slug, title, excerpt, body, published, published_at, cover_url, lang)
values (
  'setahun-gowes-makin-cepat',
  'Setahun Gowes, Apakah Saya Makin Cepat? Ini Datanya',
  'Sepeda yang sama, rute yang mirip, 110 gowes. Kecepatan rata-rata saya naik dari 21,7 ke 24,1 km/jam, dengan heart rate yang tetap di sekitar 140.',
  $body$Ya, tapi pelan-pelan. Dengan sepeda yang sama dan rute yang relatif datar, **kecepatan rata-rata saya naik dari 21,7 km/jam di akhir 2025 menjadi 24,1 km/jam di akhir 2026**. Naiknya 2,4 km/jam, atau sekitar 11%.

Gowes pertama saya di Strava tercatat Agustus 2025, jadi ini kira-kira gambaran tahun pertama seorang pemula.

## Cara saya menghitungnya

Membandingkan semua gowes begitu saja akan menyesatkan, karena satu tanjakan ke Kintamani bisa menjatuhkan rata-rata sebulan. Jadi saya saring dulu:

- hanya sepeda road saya, Camp SR3D
- minimal 20 km
- tanjakan di bawah 8 meter per kilometer
- gowes luar ruangan saja

Sisanya 110 gowes, dari Oktober 2025 sampai Desember 2026.

<figure>
  <img src="/images/blog/gowes-data/makin-cepat.webp" alt="Grafik kecepatan rata-rata per tiga bulan dengan sepeda road: 21,7 km/jam di akhir 2025, lalu 22,0, 23,4, 24,0, dan 24,1 km/jam di akhir 2026." width="1000" height="640" loading="lazy">
  <figcaption>Kecepatan rata-rata per tiga bulan. Sumbunya mulai dari 20 km/jam supaya perubahannya kelihatan.</figcaption>
</figure>

## Lonjakannya di bulan April sampai Juni

Enam bulan pertama hampir tidak ada perubahan. Kenaikan terbesar baru muncul di April sampai Juni 2026, sebanyak 1,4 km/jam. Setelah itu melandai lagi.

Sebelum lonjakan itu, saya sedang di tengah streak 16 minggu tanpa minggu kosong, dari pertengahan Januari sampai awal Mei. Saya tidak bisa membuktikan itu penyebabnya, tapi urutannya masuk akal.

## Apakah saya cuma mengayuh lebih keras?

Ini yang ingin saya tahu, dan jawabannya ada di heart rate. Datanya baru ada sejak akhir Maret 2026.

<div class="plain-table">

| Periode 2026 | Gowes | Kecepatan | Heart rate |
| --- | ---: | ---: | ---: |
| April sampai Juni | 15 | 23,4 km/jam | 140 bpm |
| Juli sampai September | 23 | 24,0 km/jam | 140 bpm |
| Oktober sampai Desember | 17 | 24,1 km/jam | 139 bpm |

</div>

Heart rate-nya tetap di sekitar 140, sementara kecepatannya naik 0,7 km/jam. Kecil, tapi arahnya benar: usaha yang sama menghasilkan sedikit lebih banyak.

## Di tanjakan juga kelihatan

17 Februari, gowes pertama saya di atas 1.000 meter, ke Besakih: 92,8 km, tanjakan 1.282 m, rata-rata 19,2 km/jam. Waktu itu saya sempat mau menyerah karena panas.

31 Oktober, ke Batur dengan sepeda yang sama: 107,4 km, tanjakan 1.640 m, rata-rata 20,7 km/jam. Lebih jauh, lebih tinggi, dan lebih cepat.

## Kalau mau mengecek data Anda sendiri

Ambil gowes yang benar-benar mirip: sepeda sama, jarak dan tanjakan mirip. Lalu bandingkan per tiga bulan. Satu gowes cepat bisa jadi cuma karena angin. Rata-rata belasan gowes lebih sulit dibohongi.

Dan jangan panik kalau enam bulan pertama terasa datar. Punya saya juga begitu. Soal menjaga ritmenya, saya tulis di [Konsistensi Bersepeda](/blog/konsistensi-bersepeda-heatmap-streak).$body$,
  true,
  '2026-12-22T16:30:00.000Z',
  'https://doniwirawan.xyz/images/blog/cover-makin-cepat.png',
  'id'
)
on conflict (slug) do nothing;

insert into public.posts (slug, title, excerpt, body, published, published_at, cover_url, lang)
values (
  'moving-time-vs-elapsed-time-strava',
  'Moving Time vs Elapsed Time: 137 Jam Saya Habis untuk Berhenti',
  'Saya keluar bersepeda 446 jam tahun ini, tapi hanya 309 jam yang bergerak. Beda dua waktu di Strava, dan kapan memakai yang mana.',
  $body$Tahun ini saya keluar bersepeda selama 446 jam, tapi yang benar-benar bergerak cuma 309 jam. **Sisanya, 137 jam, saya berhenti.** Itu 31% dari total waktu, atau hampir enam hari penuh berdiri di samping sepeda.

Angka ini kelihatan karena Strava mencatat dua waktu yang berbeda.

## Moving time dan elapsed time

**Elapsed time** adalah waktu dari Anda menekan mulai sampai selesai, termasuk lampu merah, jajan, dan foto. **Moving time** hanya menghitung waktu saat sepeda bergerak.

Kecepatan rata-rata di Strava memakai moving time. Di data saya, bedanya besar:

<div class="plain-table">

| Dihitung dengan | Total waktu | Kecepatan rata-rata |
| --- | ---: | ---: |
| Moving time | 309 jam | 22,0 km/jam |
| Elapsed time | 446 jam | 15,3 km/jam |

</div>

Kalau teman bertanya jam berapa Anda sampai, angka yang kedua yang berguna.

## Makin jauh, makin lama berhentinya

<figure>
  <img src="/images/blog/gowes-data/moving-vs-elapsed.webp" alt="Grafik median waktu berhenti menurut jarak. 20 sampai 40 km: 33 menit. 40 sampai 60 km: 43 menit. 60 sampai 80 km: 69 menit. Di atas 80 km: 140 menit." width="1000" height="640" loading="lazy">
  <figcaption>Median waktu berhenti per gowes, menurut jaraknya.</figcaption>
</figure>

Median semua gowes saya 37 menit berhenti. Ada 42 gowes yang berhentinya lebih dari satu jam, dan hanya 12 yang di bawah lima menit.

Untuk gowes di atas 80 km, mediannya **2 jam 20 menit**. Ini lima yang paling lama:

<div class="plain-table">

| Tanggal | Jarak | Bergerak | Berhenti |
| --- | ---: | ---: | ---: |
| 5 Desember | 100,6 km | 5 jam 4 menit | 3 jam 52 menit |
| 23 Mei, Kintamani | 93,8 km | 5 jam | 3 jam 20 menit |
| 3 Oktober, Kintamani | 100,5 km | 5 jam 36 menit | 2 jam 57 menit |
| 12 Desember | 89,0 km | 3 jam 41 menit | 2 jam 38 menit |
| 2 Maret | 35,7 km | 1 jam 30 menit | 2 jam 29 menit |

</div>

Yang terakhir paling lucu: gowes 35,7 km, dan berhentinya lebih lama daripada gowesnya.

Saya tidak ngopi, jadi ini bukan soal kafe. Tempat berhenti saya paling Indomaret.

## Mana yang harus Anda pakai?

- Untuk menilai latihan, pakai moving time. Itu waktu kaki Anda bekerja.
- Untuk merencanakan perjalanan, pakai elapsed time. Dari data saya, gowes 100 km butuh sekitar lima jam bergerak ditambah dua sampai empat jam berhenti.
- Untuk membandingkan dua gowes, lihat keduanya. Kecepatan yang sama dengan istirahat jauh lebih pendek adalah gowes yang lebih berat.

Strava menampilkan keduanya di halaman detail aktivitas. Angka lain yang layak dilihat ada di [Cara Membaca Data Strava](/blog/cara-membaca-data-strava), dan rangkuman setahunnya di [Kilas Balik Gowes 2026](/blog/kilas-balik-gowes-2026).$body$,
  true,
  '2026-12-22T16:40:00.000Z',
  'https://doniwirawan.xyz/images/blog/cover-moving-vs-elapsed.png',
  'id'
)
on conflict (slug) do nothing;

insert into public.posts (slug, title, excerpt, body, published, published_at, cover_url, lang)
values (
  'gowes-pagi-atau-sore',
  'Gowes Pagi atau Sore? Jawaban dari 174 Gowes Saya',
  'Sore lebih sering, pagi lebih jauh, dan kecepatannya hampir sama. Data setahun gowes di Bali, dipisah menurut jam berangkat.',
  $body$Tahun ini saya gowes sore lebih sering, tapi gowes pagi lebih jauh. **Sore 95 kali dengan rata-rata 31,8 km, pagi 79 kali dengan rata-rata 48 km.** Soal kecepatan, di rute yang relatif datar keduanya hampir sama persis.

Data ini dari 174 gowes luar ruangan saya, 1 Januari sampai 22 Desember 2026.

## Saya tidak pernah mulai jam 10 pagi sampai jam 3 sore

<figure>
  <img src="/images/blog/gowes-data/pagi-atau-sore.webp" alt="Grafik jam mulai gowes. Jam 5 pagi 37 kali, jam 6 33 kali, jam 7 6 kali, jam 8 2 kali, jam 9 1 kali, lalu kosong sampai jam 15 1 kali, jam 16 20 kali, jam 17 59 kali, jam 18 14 kali, jam 21 1 kali." width="1000" height="640" loading="lazy">
  <figcaption>Jumlah gowes menurut jam mulai, waktu Bali.</figcaption>
</figure>

Polanya cuma dua: berangkat jam 5 atau 6 pagi, atau jam 5 sore. Jam 17 saja menyumbang 59 gowes, sepertiga dari semuanya.

## Hari kerja sore, akhir pekan pagi

<div class="plain-table">

| | Pagi | Sore |
| --- | ---: | ---: |
| Senin sampai Jumat | 38 kali | 81 kali |
| Sabtu dan Minggu | 41 kali | 14 kali |
| Total jarak | 3.792 km | 3.021 km |
| Rata-rata sekali jalan | 48,0 km | 31,8 km |

</div>

Sabtu dan Minggu saya libur, jadi gowes panjang jatuhnya di sana, dan berangkatnya pagi. Kedelapan gowes saya yang lebih dari 80 km semuanya mulai antara jam 5 dan jam 6 pagi. Begitu juga semua gowes dengan tanjakan di atas 1.000 meter.

Alasannya praktis. Gowes 100 km saya, kalau berhentinya ikut dihitung, bisa makan waktu tujuh sampai sembilan jam. Kalau berangkat jam 5 sore, pulangnya lewat tengah malam.

## Lebih cepat pagi atau sore?

Kalau semua gowes dihitung, sore terlihat lebih cepat: 22,7 km/jam lawan 21,5 km/jam. Itu karena gowes pagi saya lebih banyak tanjakannya.

Jadi saya bandingkan yang setara saja, yaitu gowes 25 sampai 60 km dengan tanjakan di bawah 8 meter per kilometer:

<div class="plain-table">

| | Pagi | Sore |
| --- | ---: | ---: |
| Gowes | 46 kali | 83 kali |
| Kecepatan rata-rata | 22,8 km/jam | 22,9 km/jam |
| Heart rate rata-rata | 135 bpm | 140 bpm |

</div>

Kecepatannya sama, tapi heart rate pagi lebih rendah sekitar 5 sampai 6 detak per menit. Heart rate hanya tercatat di 30 gowes pagi dan 60 gowes sore, dan saya tidak tahu pasti penyebabnya. Suhu, capek setelah seharian beraktivitas, atau rutenya yang sedikit lebih menanjak di sore hari semuanya mungkin berpengaruh.

## Yang bisa Anda ambil

Pilih jam yang paling mungkin Anda jalani terus. Buat saya itu sore di hari kerja dan pagi di akhir pekan, dan pola itu cukup untuk [6.844 km setahun](/blog/kilas-balik-gowes-2026).

Kalau Anda membandingkan performa pagi dan sore, jangan lihat rata-rata semua gowes. Samakan dulu jarak dan tanjakannya. Cara membaca angka lainnya ada di [Cara Membaca Data Strava](/blog/cara-membaca-data-strava).$body$,
  true,
  '2026-12-22T16:50:00.000Z',
  'https://doniwirawan.xyz/images/blog/cover-pagi-atau-sore.png',
  'id'
)
on conflict (slug) do nothing;

insert into public.posts (slug, title, excerpt, body, published, published_at, cover_url, lang)
values (
  'road-vs-gravel-data-strava',
  'Sepeda Road atau Gravel? Data dari 171 Gowes dengan Keduanya',
  'Road saya lebih cepat 1,2 km/jam di atas kertas. Setelah periodenya disamakan, selisihnya di jalan datar tinggal 0,3 km/jam. Di tanjakan ceritanya beda.',
  $body$Dari 171 gowes luar ruangan yang saya catat dengan dua sepeda tahun ini, **sepeda road saya rata-rata 22,6 km/jam dan sepeda gravel 21,4 km/jam**. Selisihnya 1,2 km/jam. Tapi sebagian besar selisih itu ternyata soal kapan saya memakainya.

Sepeda road-nya Camp SR3D. Sepeda gravel-nya Mosso 735 GVL dengan ban 40C, yang [saya rakit sendiri](/blog/building-my-dream-gravel-bike).

## Perbandingan kasarnya

<div class="plain-table">

| | Road | Gravel |
| --- | ---: | ---: |
| Gowes | 96 | 75 |
| Jarak | 3.757 km | 2.953 km |
| Rata-rata sekali jalan | 39,1 km | 39,4 km |
| Kecepatan rata-rata | 22,6 km/jam | 21,4 km/jam |

</div>

Jarak sekali jalannya hampir sama, jadi dua sepeda ini saya pakai untuk gowes yang mirip. Sesi indoor trainer tidak saya hitung di sini.

## Lalu saya pecah per tiga bulan

Sepeda gravel baru saya pakai mulai 26 Februari. Sepanjang Maret, semua gowes saya pakai sepeda itu. Waktu itu saya memang masih lebih pelan, dengan sepeda apa pun. Jadi angka rata-rata setahun tadi kurang adil untuk si gravel.

Supaya setara, grafik ini hanya memakai gowes minimal 20 km dengan tanjakan di bawah 8 meter per kilometer.

<figure>
  <img src="/images/blog/gowes-data/road-vs-gravel.webp" alt="Grafik kecepatan rata-rata per tiga bulan. Road: 22,0 lalu 23,4 lalu 24,0 lalu 24,1 km/jam. Gravel: 21,2 lalu 21,6 lalu 23,7 lalu 25,8 km/jam." width="1000" height="640" loading="lazy">
  <figcaption>Gravel di Oktober sampai Desember cuma empat gowes, jadi titik terakhirnya jangan dianggap serius.</figcaption>
</figure>

Di bulan April sampai Juni, road masih unggul 1,8 km/jam. Di Juli sampai September selisihnya tinggal **0,3 km/jam**, dari 23 gowes road dan 19 gowes gravel.

## Di tanjakan, road lebih cepat

Ada enam gowes dengan tanjakan lebih dari 1.000 meter tahun ini, dan kebetulan terbagi rata: tiga pakai road, tiga pakai gravel. Total jarak dan tanjakannya juga hampir sama.

<div class="plain-table">

| | Road | Gravel |
| --- | ---: | ---: |
| Tiga gowes nanjak, total jarak | 300,8 km | 296,6 km |
| Total tanjakan | 4.331 m | 4.326 m |
| Kecepatan rata-rata | 19,9 km/jam | 18,5 km/jam |

</div>

Di sini road lebih cepat 1,4 km/jam. Untuk 100 km, bedanya sekitar 24 menit.

Padahal waktu ke Kintamani tanggal 3 Oktober saya sengaja memilih gravel karena sepedanya lebih ringan. Ban 40C-nya memang butuh lebih banyak watt. Saya tetap tidak menyesal.

## Jadi pilih yang mana?

Kalau jalurnya aspal dan Anda mengejar waktu di tanjakan panjang, data saya condong ke road. Untuk gowes harian 30 sampai 50 km di jalan yang relatif datar, selisihnya kecil sekali.

Ini data satu orang, dengan dua sepeda tertentu, tanpa kontrol angin atau lalu lintas. Kalau Anda punya dua sepeda, coba bandingkan data Anda sendiri. Pastikan periodenya sama, supaya yang Anda ukur benar-benar sepedanya.

Angka setahun penuhnya ada di [Kilas Balik Gowes 2026](/blog/kilas-balik-gowes-2026).$body$,
  true,
  '2026-12-22T17:00:00.000Z',
  'https://doniwirawan.xyz/images/blog/cover-road-vs-gravel.png',
  'id'
)
on conflict (slug) do nothing;

insert into public.posts (slug, title, excerpt, body, published, published_at, cover_url, lang)
values (
  'tidur-stres-dan-gowes',
  '855 Malam Tidur, Stres, dan Gowes: Yang Saya Pelajari dari Data Sendiri',
  'Gowes membuat tidur saya lebih panjang malam sesudahnya, tapi gowes subuh memotongnya malam sebelumnya. Plus kenapa skor stres di jam tangan hampir tidak bergerak.',
  $body$Pelajaran terbesar dari data saya: **gowes membuat tidur saya lebih panjang malam sesudahnya, tapi gowes subuh memotong tidur saya malam sebelumnya**. Selisih keduanya lebih dari satu setengah jam.

Saya membaca ini dari 855 malam tidur yang dicatat jam tangan Huawei saya, dari Juni 2024 sampai pertengahan Desember 2026. Data itu saya gabungkan dengan data gowes dari Strava di [Ascent](https://ascent-analytics.doniwirawan.xyz), dashboard yang saya buat sendiri. Di bawah ini cuma rata-ratanya.

## Tidur saya biasa saja, dan sering kurang

Rata-rata saya tidur **6 jam 44 menit**. Dari 2024 sampai 2026 angkanya hampir tidak berubah. Tapi 30% malam saya di bawah enam jam.

Anjuran [American Academy of Sleep Medicine dan Sleep Research Society](https://pmc.ncbi.nlm.nih.gov/articles/PMC4434546/) untuk orang dewasa adalah tujuh jam atau lebih. Saya mencapainya di 47% malam. Kurang dari setengah.

## Gowes subuh dibayar dengan tidur

Untuk 2026, saya bagi malam menjadi tiga kelompok yang tidak tumpang tindih: malam sebelum gowes subuh, malam sesudah gowes, dan malam biasa. Gowes subuh di sini artinya mulai sebelum jam 7 pagi.

<figure>
  <img src="/images/blog/gowes-data/tidur-gowes.webp" alt="Grafik rata-rata tidur 2026. Malam sebelum gowes subuh 5 jam 44 menit, malam biasa 6 jam 40 menit, malam sesudah gowes 7 jam 18 menit." width="1000" height="640" loading="lazy">
  <figcaption>Rata-rata tidur per malam, 1 Januari sampai 17 Desember 2026.</figcaption>
</figure>

<div class="plain-table">

| | Sebelum gowes subuh | Biasa | Sesudah gowes |
| --- | ---: | ---: | ---: |
| Jumlah malam | 65 | 132 | 136 |
| Rata-rata tidur | 5 jam 44 menit | 6 jam 40 menit | 7 jam 18 menit |
| Malam di bawah 6 jam | 62% | 33% | 18% |
| Mulai tidur | 23.16 | 23.48 | 23.05 |
| Bangun | 05.20 | 06.57 | 06.50 |

</div>

Masalahnya ada di jam tidurnya. Sebelum gowes subuh saya bangun satu setengah jam lebih awal, tapi tidurnya cuma setengah jam lebih awal. Sisanya hilang. Deep sleep saya ikut turun sekitar 22 menit.

Karena [gowes pagi saya kebanyakan di akhir pekan](/blog/gowes-pagi-atau-sore), korbannya terlihat jelas di malam Sabtu. Rata-rata tidurnya cuma 5 jam 53 menit, paling pendek dalam seminggu, padahal Sabtu saya libur.

## Sesudah gowes, saya tidur lebih awal

Malam sesudah gowes, saya tidur 38 menit lebih lama daripada malam biasa. Setelah gowes 60 km atau lebih, tambahannya sekitar satu jam, walaupun itu baru dari 19 malam.

Jam bangunnya hampir sama. Yang berubah adalah jam tidurnya: saya sudah tidur sekitar pukul 23.05, bukan hampir tengah malam.

Gowes sore juga tidak merusak tidur saya. Rata-ratanya 7 jam 19 menit, dari 80 malam.

## Jam tidur menentukan hampir semuanya

Ini dari semua 855 malam:

<div class="plain-table">

| Mulai tidur | Jumlah malam | Rata-rata tidur |
| --- | ---: | ---: |
| Sebelum 22.30 | 148 | 7 jam 48 menit |
| 22.30 sampai 23.30 | 283 | 7 jam 6 menit |
| 23.30 sampai 00.30 | 236 | 6 jam 26 menit |
| 00.30 sampai 01.30 | 133 | 6 jam 7 menit |
| Lewat 01.30 | 55 | 4 jam 55 menit |

</div>

Saya hampir tidak pernah membayar tidur malam yang telat dengan bangun siang. Kalau telat tidur, ya hilang.

## Stres: angkanya hampir tidak bergerak

Dugaan yang wajar: hari gowes lebih santai, dan tidur pendek menaikkan stres. Di data saya hampir tidak ada polanya.

<div class="plain-table">

| | Skor stres rata-rata |
| --- | ---: |
| Hari gowes 2026 | 39,5 |
| Hari tanpa gowes 2026 | 38,6 |
| Setelah tidur di bawah 6 jam | 38,9 |
| Setelah tidur 7 jam atau lebih | 37,8 |

</div>

Selisihnya sekitar satu poin. Skor ini dihitung jam tangan dari sinyal tubuh, bukan dari isi kepala saya. Jadi saya tidak akan bilang gowes tidak mengurangi stres. Yang bisa saya bilang, jam tangan saya tidak menangkapnya.

## Yang membaik sejak rutin gowes

Saya mulai gowes Agustus 2025 supaya hidup lebih sehat. Saya bandingkan setahun sebelumnya dengan masa sesudahnya:

- Resting heart rate turun dari 58,3 menjadi 56,3 bpm.
- Lama tidur tidak naik: 6 jam 50 menit sebelumnya, 6 jam 43 menit sesudahnya. Secara statistik itu sama saja.
- REM turun sekitar 10 menit per malam.

Turunnya resting heart rate cocok dengan yang saya rasakan: badan lebih fit, dan lari ikut membaik. Tapi tidur saya belum ikut membaik. Itu bagian yang masih harus saya kerjakan.

## Yang saya pelajari

1. Kalau besok gowes subuh, malam ini harus tidur sebelum pukul 22.30. Mengandalkan alarm saja jelas tidak cukup.
2. Gowes sore di hari kerja aman untuk tidur saya.
3. Untuk tidur lebih lama, yang perlu saya ubah jam mulai tidurnya.
4. Skor stres di jam tangan tidak saya jadikan patokan harian.

## Batas data ini

Ini data satu orang. Jam tangan memperkirakan tahap tidur dari gerakan dan detak jantung, jadi angka deep sleep dan REM sebaiknya dibaca sebagai tren. Data stres dan resting heart rate juga tidak ada setiap hari.

Hubungan juga belum tentu sebab. Bisa jadi saya gowes justru di hari-hari yang memang lebih longgar. Dan ini catatan pribadi, bukan saran medis.

Angka gowesnya sendiri ada di [Kilas Balik Gowes 2026](/blog/kilas-balik-gowes-2026).$body$,
  true,
  '2026-12-22T17:10:00.000Z',
  'https://doniwirawan.xyz/images/blog/cover-tidur-gowes.png',
  'id'
)
on conflict (slug) do nothing;
