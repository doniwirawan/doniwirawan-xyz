-- Investment strategy post. Percentages only, no amounts.

insert into public.posts (slug, title, excerpt, body, published, published_at, cover_url, lang)
values (
  'strategi-investasi-saya',
  'Strategi Investasi Saya, Dibaca dari Portofolionya Sendiri',
  'Sembilan aset, dua negara, dan satu ETF yang datang terlambat. Ini yang terlihat waktu saya membaca portofolio saya sendiri, dalam persentase.',
  $body$Kalau ditanya strategi investasi saya apa, jawaban paling jujur ada di isi portofolionya. Saya mencatat semuanya di dashboard yang saya buat sendiri, dan yang terlihat di sana adalah ini: **sekitar 62% di bursa Amerika, 38% di Indonesia, dan sepertiganya cuma di dua bank**.

Semua angka di sini dalam persen, tanpa nominal. Ini catatan pribadi, bukan saran investasi.

## Isinya

<div class="plain-table">

| Aset | Porsi | Naik/turun harga |
| --- | ---: | ---: |
| BBCA | 19% | -11% |
| NVDA | 15% | +2% |
| BBRI | 14% | -19% |
| ORCL | 12% | -23% |
| AMD | 10% | +165% |
| VTI | 10% | -4% |
| AOS | 9% | -5% |
| BABA | 7% | -34% |
| KLBF | 5% | -20% |

</div>

Naik/turunnya dihitung dalam mata uang asli tiap aset, dibanding harga beli rata-rata saya. Transaksinya sampai 22 September 2026, harganya dari akhir Desember 2026. Dividen tidak dihitung.

## Yang saya beli: perusahaan yang saya kenal

Polanya sederhana: saya memilih nama yang sudah saya kenal. BBCA dan BBRI adalah bank yang ada di mana-mana di Indonesia. NVDA, AMD, dan ORCL ada di industri yang dekat dengan pekerjaan saya membuat web.

Kenal perusahaannya membuat saya lebih tenang memegang sahamnya. Tapi kenal tidak sama dengan tahu harganya murah atau mahal.

Hasilnya dua kelompok besar. BBCA dan BBRI jadi 33% portofolio. NVDA, ORCL, dan AMD jadi 37%. Tujuh dari sepuluh rupiah saya ada di lima perusahaan dari dua industri. Sembilan aset kelihatannya beragam, padahal belum tentu.

## Satu saham menutupi banyak yang lain

Dari sembilan aset, cuma dua yang harganya di atas harga beli saya: AMD dan NVDA. AMD cuma 3,5% dari modal saya, tapi sekarang jadi 10% dari nilai portofolio.

Kalau dijumlahkan dalam rupiah, portofolio saya masih turun sekitar 2%. Saya tidak bisa menyebut AMD sebagai bukti kemampuan memilih saham, karena ORCL dan BABA dipilih oleh orang yang sama.

## Dolar ikut bekerja

VTI dan AOS sebenarnya turun dalam dolar, tapi sedikit untung dalam rupiah karena dolarnya menguat. Tanggal beli saham-saham lama saya hanya perkiraan, jadi besarnya efek kurs ini juga perkiraan.

Karena itu saya memisahkan dua hal ini di dashboard: berapa yang datang dari harga aset, dan berapa dari kurs. Tanpa dipisah, rupiah yang melemah bisa terasa seperti pilihan saham yang bagus.

## Perubahannya di bulan September

September 2026 saya membeli VTI, ETF yang isinya hampir seluruh pasar saham Amerika. Itu ETF pertama di portofolio ini, dan langsung jadi pembelian terbesar yang tanggalnya tercatat.

Alasannya ada di tabel tadi. Memilih saham satu per satu sejauh ini belum membuat saya untung, dan VTI membuat saya tidak perlu menebak perusahaan mana yang menang. Saya mau meneruskannya: kalau ada uang baru untuk investasi, ETF dulu.

Di bulan yang sama saya juga menambah sedikit AMD, setelah menjual sebagian kecil NVDA di akhir Agustus.

## Aturan saya mulai sekarang

Dashboard saya mencatat transaksi, bukan rencana. Jadi rencananya saya tulis di sini:

- **Hanya uang yang tidak dipakai dalam lima tahun.** Dana darurat dan kebutuhan dekat tidak masuk ke saham.
- **Uang baru ke ETF dulu.** Targetnya ETF jadi setengah portofolio. Sekarang baru 10%, jadi ini akan lama.
- **Satu saham maksimal 20%.** BBCA sudah 19%, jadi saya tidak menambahnya.
- **Jual kalau alasan membelinya sudah hilang,** atau kalau satu saham tumbuh jauh melewati batas tadi. Harga turun saja bukan alasan.
- **ORCL dan BABA saya diamkan.** Tidak ditambah cuma supaya harga rata-ratanya turun.

## Yang saya pelajari dari mencatatnya

Sebelum melihat porsinya, sembilan aset terasa seperti sudah tersebar. Setelah dihitung, ternyata sebagian besar bergantung pada bank di Indonesia dan teknologi Amerika.

Kalau Anda punya beberapa saham, coba hitung satu angka saja: berapa persen yang ada di dua industri terbesar Anda. Punya saya 70%.$body$,
  true,
  '2026-12-26T06:00:00.000Z',
  'https://doniwirawan.xyz/images/blog/cover-strategi-investasi.png',
  'id'
)
on conflict (slug) do nothing;
