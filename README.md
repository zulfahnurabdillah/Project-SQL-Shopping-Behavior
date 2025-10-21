# 🧠 Customer Behavior & Revenue Analysis (SQL Case Study)

## 📋 Deskripsi Proyek
Proyek ini merupakan studi kasus analisis data pelanggan menggunakan **SQL Server**, dengan fokus pada perilaku belanja, demografi, dan efektivitas promosi.  
Dataset yang digunakan berisi data perilaku belanja pelanggan dari berbagai lokasi dan musim pembelian.

Tujuan utama proyek ini adalah:
- Menganalisis **segmentasi pelanggan** berdasarkan umur dan perilaku belanja.
- Mengukur **pendapatan musiman (Quarterly Revenue)**.
- Mengetahui **efektivitas promo code** terhadap total pengeluaran.
- Mengidentifikasi **kelompok pelanggan bernilai tinggi (High Value Customers)**.

---

## 🗂️ Dataset
**Nama file:** `shopping_behavior_updated.csv`

**Kolom penting:**
| Kolom | Deskripsi |
|-------|------------|
| `Customer ID` | ID unik pelanggan |
| `Age` | Umur pelanggan |
| `Gender` | Jenis kelamin |
| `Location` | Lokasi pelanggan |
| `Season` | Musim pembelian (Spring, Summer, Fall, Winter) |
| `Category` | Kategori produk |
| `Payment Method` | Metode pembayaran yang digunakan |
| `Purchase Amount (USD)` | Jumlah pembelian dalam USD |
| `Promo Code Used` | Apakah pelanggan menggunakan kode promo (Yes/No) |
| `Discount Applied` | Apakah diskon diterapkan (Yes/No) |
| `Subscription Status` | Status langganan pelanggan |
| `Review Rating` | Rating yang diberikan pelanggan |
| `Frequency of Purchases` | Frekuensi belanja pelanggan |
| `Previous Purchases` | Jumlah pembelian sebelumnya |

---

## ⚙️ Tools & Teknologi
- **SQL Server** – untuk query dan analisis data.
- **CTE (Common Table Expression)** dan **Window Function** – untuk analisis lanjutan.
- **CASE WHEN** – untuk segmentasi kategori (umur, kuartal, dsb).
---

## 🔍 Analisis Utama

### 1️⃣ Segmentasi Pelanggan Berdasarkan Umur & Nilai Belanja
```sql
SELECT
    CASE
        WHEN Age < 25 THEN '<25'
        WHEN Age BETWEEN 25 AND 40 THEN '25-40'
        WHEN Age BETWEEN 41 AND 60 THEN '41-60'
        ELSE '>60'
    END AS Age_Group,
    ROUND(SUM([Purchase Amount (USD)]), 2) AS Total_Spending,
    ROUND(AVG([Purchase Amount (USD)]), 2) AS Avg_Spending
FROM shopping_behavior
GROUP BY
    CASE
        WHEN Age < 25 THEN '<25'
        WHEN Age BETWEEN 25 AND 40 THEN '25-40'
        WHEN Age BETWEEN 41 AND 60 THEN '41-60'
        ELSE '>60'
    END
ORDER BY Total_Spending DESC;
