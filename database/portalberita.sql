-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Nov 21, 2025 at 02:43 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `portalberita`
--

-- --------------------------------------------------------

--
-- Table structure for table `article_news`
--

CREATE TABLE `article_news` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `content` longtext NOT NULL,
  `thumbnail` varchar(255) NOT NULL,
  `is_featured` enum('featured','not_featured') NOT NULL DEFAULT 'not_featured',
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `author_id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `article_news`
--

INSERT INTO `article_news` (`id`, `name`, `content`, `thumbnail`, `is_featured`, `category_id`, `author_id`, `slug`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'Little Nightmares', '<p>Embark on a new adventure in the unique world of Little Nightmares.</p><p>In Little Nightmares III, you follow the journey of Low &amp; Alone, as they search for a path that could lead them out of the Nowhere.</p><p>Trapped within the Spiral, a cluster of disturbing places, the two friends will have to work together to survive in a dangerous world full of delusions and escape the grasp of an even greater threat lurking in the shadows.&nbsp;<br>&nbsp;<br>For the first time in the franchise, face your childhood fears together with a friend using online co-op, or solo with an AI companion.</p>', '01K7JQH1A9V841V1RDB7WN9V6Y.png', 'featured', 1, 1, 'little-nightmares', NULL, '2025-10-14 17:25:04', '2025-10-14 17:25:04'),
(2, 'Genshin Impact', '<h2>Kumar sekarang ada di Genshin Impact?🤔</h2><p><figure data-trix-attachment=\"{&quot;contentType&quot;:&quot;image/png&quot;,&quot;filename&quot;:&quot;Genshin Impact Screenshot 2025.08.25 - 16.07.23.78.png&quot;,&quot;filesize&quot;:4542758,&quot;height&quot;:1080,&quot;href&quot;:&quot;http://127.0.0.1:8000/storage/B28sRnfcUIdJuDkZKIHwg4bo2sCiIQBfuLRMvRGg.png&quot;,&quot;url&quot;:&quot;http://127.0.0.1:8000/storage/B28sRnfcUIdJuDkZKIHwg4bo2sCiIQBfuLRMvRGg.png&quot;,&quot;width&quot;:1920}\" data-trix-content-type=\"image/png\" data-trix-attributes=\"{&quot;presentation&quot;:&quot;gallery&quot;}\" class=\"attachment attachment--preview attachment--png\"><a href=\"http://127.0.0.1:8000/storage/B28sRnfcUIdJuDkZKIHwg4bo2sCiIQBfuLRMvRGg.png\"><img src=\"http://127.0.0.1:8000/storage/B28sRnfcUIdJuDkZKIHwg4bo2sCiIQBfuLRMvRGg.png\" width=\"1920\" height=\"1080\"><figcaption class=\"attachment__caption\"><span class=\"attachment__name\">Genshin Impact Screenshot 2025.08.25 - 16.07.23.78.png</span> <span class=\"attachment__size\">4.33 MB</span></figcaption></a></figure>Setelah kekalahan pada Turnamen M series MLBB beberapa tahun lalu kumar kini pindah ke genshin impact lebih tepatnya di sumeru.</p><p>beberapa pakar menyebutkan bahwa kumar ingin rehat sejenak pada MLBB dan melanjutkan di Genshin Impact, tapi apakah benar begitu? banyak orang yang beranggapan bahwa ini adalah editan semata yang dibuat karena booming nya meme kumar pada waktu itu, akan tetapi tidak sedikit juga yang mengangagap ini benar adanya, nyatanya mereka yang menganggap ini benar adalah mereka yang sudah explorasi sumeru 100%.&nbsp;</p><p>Nah menurut kalian sendiri apakah ini benar atau editan? silahkan tulis di komen</p>', '01KA6D2QGEMMBG6WF7D7C4B6A6.jpg', 'featured', 1, 1, 'genshin-impact', NULL, '2025-11-16 05:18:42', '2025-11-16 05:18:42'),
(3, 'Pasar Kripto Hidup Lagi Usai Berdarah-darah, Tapi Jangan Senang Dulu!  Baca artikel CNBC Indonesia \"Pasar Kripto Hidup Lagi Usai Berdarah-darah, Tapi Jangan Senang Dulu!\"', '<p><figure data-trix-attachment=\"{&quot;contentType&quot;:&quot;image/jpeg&quot;,&quot;filename&quot;:&quot;bitcoin-btc-1752542971034_169.jpeg&quot;,&quot;filesize&quot;:104449,&quot;height&quot;:507,&quot;href&quot;:&quot;http://127.0.0.1:8000/storage/LUVJeVVfBmnweFKGE1ltHDgHg90PjqqcfyCdgDpX.jpg&quot;,&quot;url&quot;:&quot;http://127.0.0.1:8000/storage/LUVJeVVfBmnweFKGE1ltHDgHg90PjqqcfyCdgDpX.jpg&quot;,&quot;width&quot;:900}\" data-trix-content-type=\"image/jpeg\" data-trix-attributes=\"{&quot;presentation&quot;:&quot;gallery&quot;}\" class=\"attachment attachment--preview attachment--jpeg\"><a href=\"http://127.0.0.1:8000/storage/LUVJeVVfBmnweFKGE1ltHDgHg90PjqqcfyCdgDpX.jpg\"><img src=\"http://127.0.0.1:8000/storage/LUVJeVVfBmnweFKGE1ltHDgHg90PjqqcfyCdgDpX.jpg\" width=\"900\" height=\"507\"><figcaption class=\"attachment__caption\"><span class=\"attachment__name\">bitcoin-btc-1752542971034_169.jpeg</span> <span class=\"attachment__size\">102 KB</span></figcaption></a></figure>Setelah digempur aksi jual masif selama sepekan terakhir, pasar aset kripto akhirnya menemukan pijakan untuk rebound pada perdagangan Rabu (19/11/2025). Warna hijau kembali mendominasi papan perdagangan aset-aset berkapitalisasi pasar besar, memberikan sinyal \"relief rally\" jangka pendek bagi investor yang sempat panik.<br>Namun, euforia ini perlu disikapi dengan hati-hati. Data menunjukkan bahwa penguatan harian ini mayoritas bersifat teknikal (technical rebound) pasca-oversold. Jika dilihat dalam kerangka waktu mingguan (7 hari), tren bearish masih sangat dominan dengan kerugian rata-rata di atas 8-10% pada aset-aset utama.<br><br><br>Bitcoin Bertahan di $92.000, Ethereum &amp; BNB Mulai Bangkit<br><br>Bitcoin (BTC) berhasil menahan aksi jual lanjutan dan bertahan di level $92.366,46. Sang \'Raja Kripto\' mencatatkan penguatan harian moderat sebesar +1,03%. Kenaikan ini cukup untuk menenangkan pasar sejenak, meskipun belum cukup untuk menghapus kerugian mingguan yang masih sangat dalam di angka -10,57%.<br><br>Pemulihan lebih meyakinkan justru ditunjukkan oleh altcoin utama. Ethereum (ETH) memimpin di grup elit ini dengan kenaikan +3,19% ke level $3.102,35. Langkah ini diikuti oleh XRP (+2,99%) dan BNB (+2,60%).<br><br>Kompaknya penguatan aset-aset blue chip ini mengindikasikan adanya aksi buy the dip dari investor institusi yang memanfaatkan harga diskon pasca-koreksi tajam.<br><br>Solana &amp; Dogecoin \'Mengamuk\', BCH Masuk Gelanggang<br><br>Bintang panggung hari ini adalah aset-aset dengan volatilitas tinggi. Solana (SOL), yang sebelumnya menjadi salah satu aset paling terpukul, hari ini melesat paling kencang di antara 10 besar dengan kenaikan +6,52% ke harga $140,29. Sentimen risk-on harian ini juga merembet ke sektor memecoin, di mana Dogecoin (DOGE) ikut terbang +5,82% ke $0,1610.<br><br>Kejutan lain datang dari pendatang baru di daftar 10 besar, Bitcoin Cash (BCH). Aset \"tua\" ini tiba-tiba menyeruak naik +4,43% ke $507,69, menggeser posisi aset lain. Menariknya, BCH menjadi aset paling stabil secara mingguan, dengan kerugian nyaris nol (-0,05%), menunjukkan ketahanan fundamental yang unik di tengah badai pasar.<br><br>Rotasi Modal? Aset Defensif Justru Memerah<br><br>Di tengah pesta hijau ini, terjadi anomali menarik yang mengindikasikan adanya rotasi modal. TRON (TRX) dan Hyperliquid (HYPE), yang pada hari-hari sebelumnya cenderung defensif dan stabil saat pasar hancur, hari ini justru menjadi aset yang memerah.<br><br>TRX terkoreksi -0,81% dan HYPE turun -0,90%. Fenomena ini menunjukkan bahwa trader kemungkinan mencairkan keuntungan dari aset-aset defensif tersebut untuk mengejar beta tinggi (keuntungan cepat) di aset yang sedang rebound kencang seperti SOL dan DOGE.<br><br>Sementara itu, Cardano (ADA) meskipun naik +2,10%, masih memiliki \"PR\" paling besar karena kerugian mingguannya masih yang terparah di angka -15,47%.<br><br>Secara keseluruhan, pasar sedang mencoba pulih. Namun, selama Bitcoin belum mampu merebut kembali level psikologis $100.000, kenaikan ini masih rentan dianggap sebagai bull trap atau dead cat bounce.<br><br><br><br>-<br><br>Baca artikel CNBC Indonesia \"Pasar Kripto Hidup Lagi Usai Berdarah-darah, Tapi Jangan Senang Dulu!\" selengkapnya di sini: <a href=\"https://www.cnbcindonesia.com/research/20251119090623-128-686466/pasar-kripto-hidup-lagi-usai-berdarah-darah-tapi-jangan-senang-dulu\">https://www.cnbcindonesia.com/research/20251119090623-128-686466/pasar-kripto-hidup-lagi-usai-berdarah-darah-tapi-jangan-senang-dulu</a></p>', '01KAHGXAZZ7WRM6XE0D6QC5KN2.jpg', 'not_featured', 4, 4, 'pasar-kripto-hidup-lagi-usai-berdarah-darah-tapi-jangan-senang-dulu-baca-artikel-cnbc-indonesia-pasar-kripto-hidup-lagi-usai-berdarah-darah-tapi-jangan-senang-dulu', NULL, '2025-11-20 12:57:19', '2025-11-20 12:57:19'),
(4, 'Serangan Siber ATO Hantui Warga Internet, Ini Cara Cegahnya', '<p><figure data-trix-attachment=\"{&quot;contentType&quot;:&quot;image/png&quot;,&quot;filename&quot;:&quot;ilustrasi-serangan-siber-1762657830259.png&quot;,&quot;filesize&quot;:51644,&quot;height&quot;:452,&quot;href&quot;:&quot;http://127.0.0.1:8000/storage/sasJEPuvxX8pJoO6zlpJt77DPvo2aVj46l1kEO5n.jpg&quot;,&quot;url&quot;:&quot;http://127.0.0.1:8000/storage/sasJEPuvxX8pJoO6zlpJt77DPvo2aVj46l1kEO5n.jpg&quot;,&quot;width&quot;:700}\" data-trix-content-type=\"image/png\" data-trix-attributes=\"{&quot;presentation&quot;:&quot;gallery&quot;}\" class=\"attachment attachment--preview attachment--png\"><a href=\"http://127.0.0.1:8000/storage/sasJEPuvxX8pJoO6zlpJt77DPvo2aVj46l1kEO5n.jpg\"><img src=\"http://127.0.0.1:8000/storage/sasJEPuvxX8pJoO6zlpJt77DPvo2aVj46l1kEO5n.jpg\" width=\"700\" height=\"452\"><figcaption class=\"attachment__caption\"><span class=\"attachment__name\">ilustrasi-serangan-siber-1762657830259.png</span> <span class=\"attachment__size\">50.43 KB</span></figcaption></a></figure>Ancaman serangan siber masih kerap menghantui warga internet. Apalagi saat ini, perkembangan teknologi yang massif kerap diikuti dengan kemunculan berbagai modus penipuan di internet.<br>Ada beragam serangan siber yang bisa mengancam para warga, salah satunya account takeover (ATO). Untuk itu, warga internet perlu berhati-hati terhadap serangan siber ini sebab mampu menghadirkan kerugian finansial atau nonfinansial seperti rusaknya reputasi hingga penyalahgunaan identitas.<br><br>Guru Besar Teknik Elektro dan Teknologi Informasi, UGM, Prof. Lukito Edi Nugroho mengatakan modus serangan siber ATO ini biasanya membuat korban kehilangan kendali atas akun yang dimiliki.<br><br></p><p>\"ATO yakni peretasan yang mengambil alih akun sah (login, ubah sandi, transaksi). Target utamanya adalah pencurian kredensial. 88% serangan terhadap basic web app melibatkan kredensial curian. Menurut BSSN, pada tahun 2024, indikasi insiden terbanyak adalah data breach,\" kata Lukito kepada detikcom, Sabtu (8/11/2025).<br><br>Prof. Lukito menjelaskan ada sejumlah pintu masuk yang digunakan hacker untuk menjalankan serangan tersebut seperti phising hingga malware.</p>', '01KAHHS7B0VS75BDEQY2Y6NSYM.jpg', 'not_featured', 2, 5, 'serangan-siber-ato-hantui-warga-internet-ini-cara-cegahnya', NULL, '2025-11-20 13:12:32', '2025-11-20 13:12:32'),
(5, 'IHSG Dalam Tren Positif', '<p><figure data-trix-attachment=\"{&quot;contentType&quot;:&quot;image/jpeg&quot;,&quot;filename&quot;:&quot;market-1763601999-1763601999332_169.jpeg&quot;,&quot;filesize&quot;:64409,&quot;height&quot;:503,&quot;href&quot;:&quot;http://127.0.0.1:8000/storage/YwytdDSRp7IgoqFx0tmlyai0nkIa3RZqVLUBGayQ.jpg&quot;,&quot;url&quot;:&quot;http://127.0.0.1:8000/storage/YwytdDSRp7IgoqFx0tmlyai0nkIa3RZqVLUBGayQ.jpg&quot;,&quot;width&quot;:900}\" data-trix-content-type=\"image/jpeg\" data-trix-attributes=\"{&quot;presentation&quot;:&quot;gallery&quot;}\" class=\"attachment attachment--preview attachment--jpeg\"><a href=\"http://127.0.0.1:8000/storage/YwytdDSRp7IgoqFx0tmlyai0nkIa3RZqVLUBGayQ.jpg\"><img src=\"http://127.0.0.1:8000/storage/YwytdDSRp7IgoqFx0tmlyai0nkIa3RZqVLUBGayQ.jpg\" width=\"900\" height=\"503\"><figcaption class=\"attachment__caption\"><span class=\"attachment__name\">market-1763601999-1763601999332_169.jpeg</span> <span class=\"attachment__size\">62.9 KB</span></figcaption></a></figure>Indeks Harga Saham Gabungan (IHSG) ditutup menguat 0,53% ke level 8.406,58 pada perdagangan Rabu (19/11). <br>Saham BBCA (+0,89%), AMMN (+2,78%), dan BMRI (+1,25%) tercatat sebagai penggerak utama penguatan indeks. Sementara itu, TPIA (-4,00%), BRPT (-2,23%), dan GOTO (-1,64%) menjadi penekan indeks. <br><br>Investor asing mencatatkan net buy di pasar reguler sebesar Rp 812,92 miliar dan total net buy di seluruh pasar mencapai Rp 1,67 triliun. <br><br>Dari sisi sektoral, 8 dari 11 sektor ditutup menguat, dengan sektor energi memimpin kenaikan (+1,54%), sedangkan sektor teknologi melemah (-0,91%).<br><br>Di sisi korporasi, Polychem Indonesia (ADMG) memutuskan menghentikan operasional divisi polyester akibat kerugian yang berlangsung sepanjang 2020–2024. Penghentian ini tidak memerlukan persetujuan RUPS karena tidak berdampak pada keberlangsungan perusahaan. <br><br>Sementara itu, perusahaan keju global asal Prancis, Bel S.A, mengumumkan rencana mandatory tender offer atas saham Mulia Boga Raya (KEJU) hingga 229,85 juta lembar atau setara Rp 141,13 miliar dengan harga Rp 614 per saham. <br><br>Periode penawaran berlangsung dari 14 November hingga 13 Desember. Bel menegaskan bahwa aksi ini tidak terkait rencana penghapusan pencatatan (delisting) maupun perubahan status perusahaan menjadi tertutup. <br><br>Kepemilikan Bel atas saham KEJU sebelumnya berada di 22,50% melalui Pelican Company Ltd dan Ostrich Company Ltd per 8 Agustus.<br><br><br></p>', '01KAHJ3FNPH6RQ3WHGYVK8VFAD.jpg', 'not_featured', 4, 3, 'ihsg-dalam-tren-positif', NULL, '2025-11-20 13:18:09', '2025-11-20 13:18:09'),
(6, 'Demon Slayer: Infinity Castle pecahkan rekor di Indonesia!', '<h2><br></h2><h2><h1>Demon Slayer: Infinity Castle Lampaui 2,2 Juta Penonton di Indonesia, Kalahkan Film One Piece</h1></h2><p>Film anime <em>Demon Slayer: Kimetsu no Yaiba – Infinity Castle Chapter 1: Akaza Returns </em>atau <em>Demon Slayer: Infinity Castle</em> sukses besar di bioskop Indonesia.</p><p>Berdasarkan data Cinepoints per 24 Agustus 2025, film ini sudah ditonton 2.275.655 orang dalam waktu 10 hari sejak rilis pada 15 Agustus.</p><p>Angka itu membuat <em>Infinity Castle</em> melampaui rekor <em>One Piece Film: Red</em> yang sebelumnya mengumpulkan 1.360.042 penonton di Indonesia.</p><p>Antusiasme penonton Indonesia terlihat sejak hari pertama.</p><p>Pada 15 Agustus lalu, film ini langsung menarik 461.019 penonton ke bioskop, menjadikannya salah satu pembukaan terbesar film anime di tanah air.</p><p>Tak hanya di Indonesia, film ini juga mencatat hasil luar biasa di negara asalnya, Jepang.</p><p>Pada hari pertama penayangan 18 Juli 2025, <em>Infinity Castle</em> langsung meraup 1,64 miliar yen (sekitar Rp 180,94 miliar) dari penjualan<strong> </strong>1,15 juta tiket.</p><p>Sementara itu, jumlah tiket yang terjual menembus 9,1 juta dengan pendapatan mencapai 12,87 miliar yen (sekitar Rp 1,42 triliun) dalam 10 hari sejak penayangan.</p><p>Secara global, menurut <em>Box Office Mojo</em>, film ini sudah menghasilkan lebih dari 201 juta dolar Amerika atau sekitar Rp 3,2 triliun.</p><p>Sementara itu, dari Indonesia saja pendapatan film ini tercatat sekitar 3,6 juta dolar Amerika atau Rp 58 miliar.</p><h3><br></h3><h3><h2>Sinopsis <em>Demon Slayer: Infinity Castle</em></h2></h3><p><em>Demon Slayer: Kimetsu no Yaiba – Infinity Castle Chapter 1: Akaza Returns</em> bercerita tentang Tanjiro Kamado yang bergabung dengan Korps Pembasmi Iblis setelah adiknya, Nezuko, berubah menjadi iblis.</p><p>Tanjiro berjuang bersama Zenitsu dan Inosuke, sekaligus mendapat bimbingan dari para Hashira, pendekar terkuat di Korps.</p><p>Setelah menjalani Hashira Training, seluruh anggota Korps bersiap menghadapi perang besar melawan Muzan Kibutsuji, pemimpin para iblis.</p><p>Namun, situasi berubah drastis ketika Muzan menyerang markas Ubuyashiki dan menjebak para pembasmi iblis di <em>Infinity Castle</em>.</p><p>Markas penuh jebakan itu menjadi arena pertempuran hidup dan mati antara para Hashira, Tanjiro, dan iblis-iblis terkuat.</p><p>Kisahnya penuh ketegangan, aksi, sekaligus momen emosional yang membuat penonton ikut terbawa suasana.</p><p><br></p><h3><br></h3><h3><h2>Reaksi Penonton <em>Demon Slayer: Infinity Castle</em></h2></h3><p>Di Indonesia, sejumlah penonton datang ke bioskop dengan menyiapkan tisu.</p><p>Mereka sudah menduga film ini akan kembali menghadirkan adegan penuh air mata dengan kemungkinan gugurnya karakter penting.</p><p>Di media sosial, Akaza menjadi salah satu karakter yang paling ramai dibicarakan.</p><p>Sebagian besar penonton mengungkapkan rasa benci terhadap tindakannya, tetapi ada juga yang merasa iba melihat latar belakang hidupnya yang tragis.</p><p>Perpaduan emosi ini membuat <em>Infinity Castle</em> tak hanya jadi tontonan seru, tapi juga meninggalkan kesan mendalam di hati penggemar.</p><p><em>Sumber:</em></p><ul><li><em>Cinepoints (https://x.com/cinepoint_/status/1959647804416311445?t=8kAfMXz6dGWZ7zVaSWXcVw&amp;s=08)</em></li><li><em>Box Office Mojo (https://www.boxofficemojo.com/release/rl3520888833/weekend/?sort=date&amp;ref_=bo_rl__resort#table)</em></li></ul>', '01KAHJJCBTFYCTFYDX0612XVQ1.jpg', 'featured', 3, 2, 'demon-slayer-infinity-castle-pecahkan-rekor-di-indonesia', NULL, '2025-11-20 13:26:17', '2025-11-20 13:26:17');

-- --------------------------------------------------------

--
-- Table structure for table `authors`
--

CREATE TABLE `authors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `avatar` varchar(255) NOT NULL,
  `occupation` varchar(255) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `authors`
--

INSERT INTO `authors` (`id`, `name`, `slug`, `avatar`, `occupation`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'Shadow', 'shadow', 'authors/01KAGBZQY9MBX481NB65F15PVF.jpg', 'Leader', NULL, '2025-10-14 17:01:44', '2025-11-20 02:12:00'),
(2, 'Beta', 'beta', 'authors/01KAGBWBM4ZSHX5195MHHRNHC4.png', 'CO', NULL, '2025-11-20 01:59:16', '2025-11-20 02:10:09'),
(3, 'Alpha', 'alpha', 'authors/01KAGC26K2FKGBB99QP96TD016.png', 'CO', NULL, '2025-11-20 02:13:21', '2025-11-20 02:13:21'),
(4, 'Gamma', 'gamma', 'authors/01KAGCBYZX0QS823RRA910FSF0.png', 'Finance', NULL, '2025-11-20 02:18:41', '2025-11-20 02:18:41'),
(5, 'Eta', 'eta', 'authors/01KAHHGNT7Y5667Y5MBQRD9KRX.jpg', ' Researcher', NULL, '2025-11-20 13:07:52', '2025-11-20 13:07:52');

-- --------------------------------------------------------

--
-- Table structure for table `banner_advertisments`
--

CREATE TABLE `banner_advertisments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `link` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL,
  `thumbnail` varchar(255) NOT NULL,
  `is_active` enum('active','not_active') NOT NULL DEFAULT 'not_active',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banner_advertisments`
--

INSERT INTO `banner_advertisments` (`id`, `link`, `type`, `thumbnail`, `is_active`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'https://studio.youtube.com', 'square', '01K7JQ6JA3JB9HMPVKSTQ0D70V.png', 'active', NULL, '2025-10-14 17:19:21', '2025-10-14 17:19:21');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `icon` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `icon`, `slug`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'Gaming', '01KA47RE74G2V05FQ0ZH41N6R9.png', 'gaming', NULL, '2025-10-14 16:42:09', '2025-11-15 09:07:13'),
(2, 'Cyber', '01KA47YTBCQSMX72EBG1GT5YN5.png', 'cyber', NULL, '2025-10-14 16:47:04', '2025-11-15 09:10:42'),
(3, 'Anime', '01KA485MK4NQJ584Q6WP55HPBV.png', 'anime', NULL, '2025-11-15 09:14:26', '2025-11-15 09:14:26'),
(4, 'Economy', '01KA48JTNXDX0WDXK3V01J7KG1.png', 'economy', NULL, '2025-11-15 09:21:38', '2025-11-15 09:21:38');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_10_08_004522_create_categories_table', 2),
(5, '2025_10_08_004637_create_authors_table', 2),
(6, '2025_10_08_004725_create_article_news_table', 2),
(7, '2025_10_08_004756_create_banner_advertisments_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('zJOlk2RYPCkyJVl6EUqIDBa7EB79TcgiAFeWwgcn', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiZzd2UWFvVWhOQ0xLUU11VU9CeHY1T0tNckdWVno2eUJzVTRoc05nTCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9jYXRlZ29yeS9nYW1pbmciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjYwOiIkMnkkMTIkdnhVcFgudHdQakh3em1XLld1RGRPdXpHelJlanJSeEZjWEcwOElQQ25UcE96L2dHNDhnNkciO30=', 1763731333);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@gmail.com', NULL, '$2y$12$vxUpX.twPjHwzmW.WuDdOuzGzRejrRxFcXG08IPCnTpOz/gG48g6G', 'bgbNlZIIb24LLsSWY983oJsMLwZBUWVHY7OPT0NLaTE34c0y6rm63zvquWn9', '2025-09-30 22:11:44', '2025-09-30 22:11:44');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `article_news`
--
ALTER TABLE `article_news`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `article_news_slug_unique` (`slug`),
  ADD KEY `article_news_category_id_foreign` (`category_id`),
  ADD KEY `article_news_author_id_foreign` (`author_id`);

--
-- Indexes for table `authors`
--
ALTER TABLE `authors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `authors_slug_unique` (`slug`);

--
-- Indexes for table `banner_advertisments`
--
ALTER TABLE `banner_advertisments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `article_news`
--
ALTER TABLE `article_news`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `authors`
--
ALTER TABLE `authors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `banner_advertisments`
--
ALTER TABLE `banner_advertisments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `article_news`
--
ALTER TABLE `article_news`
  ADD CONSTRAINT `article_news_author_id_foreign` FOREIGN KEY (`author_id`) REFERENCES `authors` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `article_news_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
