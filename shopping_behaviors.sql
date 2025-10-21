select * from shopping_behavior

--Tampilkan 5 pelanggan pertama beserta Customer ID, Gender, Item Purchased, dan Purchase Amount (USD).
select top 5 
	Customer_ID,
	Gender,
	Item_Purchased,
	Purchase_Amount_USD
from shopping_behavior
--Business Problem	: Kurangnya pemahaman awal tentang struktur data dan tipe informasi yang tersedia
--1	Male	Blouse	53
--2	Male	Sweater	64
--3	Male	Jeans	73
--4	Male	Sandals	90
--5	Male	Blouse	49
--Business Impact	: Tim data bisa memahami scope dataset dan mulai eksplorasi data pelanggan secara akurat

--Hitung jumlah total pembelian (Purchase Amount (USD)) dari seluruh pelanggan.
select 
	sum(Purchase_Amount_USD) as Total_Pembelian
from shopping_behavior
--Business Problem	: Perusahaan belum tahu seberapa besar total pendapatan dari dataset transaksi
--233081
--Business Impact	: Memberi gambaran dasar omzet perusahaan dalam periode tertentu

--Hitung rata-rata rating ulasan (Review Rating).
select 
	round(avg(Review_Rating), 2) as rata_rata_ulasan
from shopping_behavior
--Business Problem	: Tidak tahu seberapa puas pelanggan terhadap produk
--33,92
--Business Impact	: Menjadi dasar untuk menilai kepuasan pelanggan secara umum

--Tampilkan semua kategori produk unik yang ada.
select distinct 
	Item_Purchased,
	Category
from shopping_behavior
--Business Problem	: Tidak tahu seberapa beragam produk yang dijual
--Jeans		Clothing		
--Sandals	Footwear
--T-shirt	Clothing
--Scarf		Accessories
--Gloves	Accessories
--Business Impact	: Memahami variasi produk dan membantu pengelompokan analisis lebih lanjut

--Hitung total pembelian per kategori (Category) dan urutkan dari yang tertinggi.
select 
	Category,
	count(Item_Purchased) as Total_pembelian
from shopping_behavior
group by Category
order by Total_pembelian desc
--Business Problem	: Tidak tahu kategori mana yang paling menghasilkan pendapatan
--Clothing		1737
--Accessories	1240
--Footwear		599
--Outerwear		324
--Business Impact	: Dapat menentukan fokus produk utama & strategi stok/inventori

--Hitung rata-rata pengeluaran per gender.
select 
	Gender,
	avg(Purchase_Amount_USD) as Rata_Rata_Pengeluaran_USD
from shopping_behavior
group by Gender
--Business Problem	: Tidak tahu segmen gender mana yang lebih berpotensi
--Male		59
--Female	60
--Business Impact	: Dapat menargetkan promosi sesuai gender dengan potensi spending lebih tinggi

--Tampilkan jumlah pelanggan yang memiliki Subscription Status = 'Yes' dan No.
select 
	Subscription_Status,
	count(*) as Jumlah_Pelanggan
from shopping_behavior
group by Subscription_Status
--Business Problem	: Tidak tahu tingkat adopsi program langganan
--Yes	1053
--No	2847
--Business Impact	: Bisa mengevaluasi efektivitas program subscription & strategi retensi pelanggan

--Hitung rata-rata Purchase Amount berdasarkan Season (musim).
select 
	Season,
	avg(Purchase_Amount_USD) as Rata_Rata_Pembelian_USD
from shopping_behavior
group by Season
order by Rata_Rata_Pembelian_USD desc
--Business Problem	: Tidak tahu kapan penjualan sedang naik/turun
--Fall		61
--Winter	60
--Summer	58
--Spring	58
--Business Impact	: Bisa merencanakan kampanye promosi musiman yang lebih tepat waktu

--Tampilkan pelanggan yang pernah membeli dengan Discount Applied = 'Yes' tetapi Promo Code Used = 'No'.
select 
	Customer_ID,
	Discount_Applied,
	Promo_Code_Used
from shopping_behavior
where Discount_Applied = 'Yes' and Promo_Code_Used = 'No'
--Business Problem	: Kurang efisiennya strategi promosi
--Tidak ada pelanggan yang memenuhi kriteria
--Business Impact	: Dapat memperbaiki cara pemberian promo agar efektif dan tidak merugikan margin

--Tampilkan pelanggan dengan Purchase Amount (USD) > 60 dan Review Rating ≥ 4.
select 
	Customer_ID
from shopping_behavior
where Purchase_Amount_USD > 90 and Review_Rating > 40
--Business Problem	: Tidak tahu siapa pelanggan paling puas dan bernilai tinggi
--29
--35
--43
--55
--67
--Business Impact	: Bisa fokus menjaga pelanggan loyal bernilai tinggi (VIP customer strategy)

--Hitung jumlah pelanggan per lokasi dan tampilkan 5 lokasi dengan pembelian terbanyak.
select top 5
	Location,
	count(distinct Customer_ID) as Jumlah_Pelanggan
from shopping_behavior
group by Location
order by Jumlah_Pelanggan desc
--Business Problem	: Tidak tahu wilayah dengan performa terbaik
--Montana		96
--California	95
--Idaho			93
--Illinois		92
--Alabama		89
--Business Impact	: Dapat memperluas promosi atau stok ke lokasi dengan potensi tinggi

--Tampilkan metode pembayaran paling populer berdasarkan jumlah transaksi.
select 
	Payment_Method,
	count(*) as jumlah_transaksi
from shopping_behavior
group by Payment_Method
order by jumlah_transaksi desc
--Business Problem	: Kurang tahu preferensi pelanggan dalam pembayaran
--PayPal		677
--Credit Card	671
--Cash			670
--Debit Card	636
--Venmo			634
--Bank Transfer	612
--Business Impact	: Bisa mengoptimalkan opsi pembayaran yang paling disukai pelanggan

--Hitung rata-rata Previous Purchases untuk pelanggan dengan Subscription Status = 'Yes' vs No.
select 
	Subscription_Status,
	avg(Previous_Purchases) as Rata_Rata_Pembelian_Sebelumnya
from shopping_behavior
group by Subscription_Status
--Business Problem	: Tidak tahu dampak langganan terhadap pengeluaran
--Yes	26
--No	25
--Business Impact	: Menentukan apakah program langganan efektif meningkatkan revenue per customer

--Temukan kategori dengan rata-rata rating tertinggi.
select top 1
	Category,
	round(avg(Review_Rating),2) as Rata_Rata_Rating
from shopping_behavior
group by Category
--Business Problem	: Tidak tahu produk mana yang paling memuaskan pelanggan
--Clothing	33,61
--Business Impact	: Membantu menentukan produk unggulan dan arah pengembangan produk baru

--Tampilkan kategori produk yang paling sering dibeli di setiap musim (Season).
with kategori_season as (
select 
	Season,
	Category,
	count(*) as Total_Pembelian,
	rank() over(partition by Season order by count(*) desc) as rank_per_season
from shopping_behavior
group by Season, Category
)
select Season, Category, Total_Pembelian
from kategori_season
where rank_per_season = 1;
--Business Problem	: Tidak tahu produk apa yang paling relevan di tiap musim
--Fall		Clothing	427
--Spring	Clothing	454
--Summer	Clothing	408
--Winter	Clothing	448
--Business Impact	: Dapat merencanakan stok & kampanye iklan musiman yang lebih efisien

--Buat ranking pelanggan berdasarkan total Purchase Amount (USD) tertinggi.
select 
	Customer_ID,
	sum(Purchase_Amount_USD) as Jumlah_Pembelian_USD,
	rank() over( order by sum(Purchase_Amount_USD)desc) as rank_Pembelian
from shopping_behavior
group by Customer_ID
order by Jumlah_Pembelian_USD desc
--Business Problem	: Tidak tahu siapa pelanggan paling bernilai (high-value customers)
--1457	100		1
--770	100		1
--43	100		1
--1480	100		1
--616	100		1
--Business Impact	: Memungkinkan penerapan strategi loyalitas & reward untuk top customers

--Hitung persentase pelanggan yang menggunakan promo code dari seluruh pelanggan.
select 
    Promo_Code_Used,
    count(distinct Customer_ID) as Jumlah_Pelanggan,
    format(
        count(distinct Customer_ID) * 100.0 / 
        (select count(distinct Customer_ID) from shopping_behavior),
    'N2')+ '%' as Persentase
from shopping_behavior
group by Promo_Code_Used;
--Business Problem	: Tidak tahu efektivitas penggunaan promo code
--No	2223	57.00%
--Yes	1677	43.00%
--Business Impact	: Menilai apakah strategi promosi digital efektif dalam menarik transaksi

--Hitung total pendapatan tahunan jika setiap Season dianggap mewakili satu kuartal (Spring = Q1, Summer = Q2, Fall = Q3, Winter = Q4).
select 
	case 
		when Season = 'Spring' then 'Q1'
		when Season = 'Summer' then 'Q2'
		when Season = 'Fall' then 'Q3'
		when Season = 'Winter' then 'Q4'
	end as Kuartal,
	sum(Purchase_Amount_USD) as jumlah_pembelian_USD
from shopping_behavior
group by
	case 
		when Season = 'Spring' then 'Q1'
		when Season = 'Summer' then 'Q2'
		when Season = 'Fall' then 'Q3'
		when Season = 'Winter' then 'Q4'
	end
order by 
	case 
		when Season = 'Spring' then 'Q1'
		when Season = 'Summer' then 'Q2'
		when Season = 'Fall' then 'Q3'
		when Season = 'Winter' then 'Q4'
	end
--Business Problem	: Tidak ada analisis pendapatan per periode
--Q1	58679
--Q2	55777
--Q3	60018
--Q4	58607
--Business Impact	: Menyediakan insight tren penjualan sepanjang tahun untuk perencanaan keuangan & target revenue berikutnya

--Hitung rata-rata Purchase Amount (USD) berdasarkan kelompok umur pelanggan (misalnya <25, 25–40, 41–60, >60).
select distinct age from shopping_behavior
order by age desc

select * from shopping_behavior

select 
	case
		when Age < 25 then '<25'
		when Age between 25 and 40 then '25-40'
		when Age between 41 and 60 then '41-60'
		when Age > 60 then '>60'
	end as Umur_Customer,
	avg(Purchase_Amount_USD) as Jumlah_Pmebelian_USD
from shopping_behavior
group by 
	case
		when Age < 25 then '<25'
		when Age between 25 and 40 then '25-40'
		when Age between 41 and 60 then '41-60'
		when Age > 60 then '>60'
	end
order by Jumlah_Pmebelian_USD desc
--Business Problem	: Analisis Umur dan Pola Belanja
--<25	60
--41-60	59
--25-40	59
-->60	59
--Business Impact	: Mengetahui kelompok umur mana yang paling banyak membelanjakan uangnya — untuk menentukan target pasar utama.

--Tampilkan metode pembayaran paling populer untuk setiap kelompok umur.
with kel_umur as (
	select
		Customer_ID,
		Payment_Method,
		case
			when Age < 25 then '<25'
			when Age between 25 and 40 then '25-40'
			when Age between 41 and 60 then '41-60'
			when Age > 60 then '>60'
		end as Umur_Customer
from shopping_behavior
),
payment as (
	select 
		Umur_Customer,
		Payment_Method,
		count(*) as total_used,
		rank() over(partition by Umur_Customer order by count(*) desc) as umur
	from kel_umur
	group by Umur_Customer, Payment_Method
)
select 
	Umur_Customer,
	Payment_Method,
	Total_Used
from payment
where umur = 1
order by Umur_Customer
--Business Problem	: Hubungan Umur dengan Metode Pembayaran
--<25	Cash		93
-->60	Credit Card	139
--25-40	PayPal		212
--41-60	PayPal		280
--Business Impact	: Mengetahui preferensi metode pembayaran berdasarkan usia pelanggan.

