# Document Data Mapping Structure: Typst Poster vs. CSV Data

This document acts as a mapping specification between the Typst poster layout (`peace-of-posters/main.typ`) and the raw survey results dataset (`peace-of-posters/source_data/survey_result.csv`). 

It defines how columns, options, and aggregations from the source data map to the text blocks and data tables in the final output.

---

## 1. Metadata & High-Level Statistics

### Total Respondents Count
* **Target in Typst (`main.typ`):** `"Survey ini diikuti oleh *42 responden*..."` (Line 26)
* **CSV Column Source:** Row count of `survey_result.csv` (excluding headers and empty rows).
* **Data Type:** `Integer` (Calculated)
* **Transformation/Formula:** `COUNT(Timestamp) WHERE Timestamp IS NOT NULL`

---

## 2. Block: "Profil Lembaga Responden"

### A. Jenjang Pendidikan Table
* **Visual Chart Integration:** [chart_jenjang.png](file:///home/abuhafi/Project/surveyReportPKN/peace-of-posters/source_data/chart_jenjang.png) (Horizontal bar chart of institution levels).
* **Target in Typst (`main.typ`):** Table at lines 28–38.
* **CSV Column Source:** `1. Jenjang Pendidikan Lembaga Anda` (Column index `1`)
* **Data Type:** `String (Comma-separated multi-select)`
* **Transformation/Formula:**
  1. Split each cell string by comma (`,`).
  2. Strip whitespace from elements.
  3. Aggregate frequencies of each unique category.
* **Category Mappings:**
  | Typst Display Key | Raw CSV Value Substring Match |
  | :--- | :--- |
  | `SD / MI atau sederajat` | `"SD / MI atau sederajat"` |
  | `SMA/ MA atau sederajat` | `"SMA/ MA atau sederajat"` |
  | `SMP/Mts atau sederajat` | `"SMP/Mts atau sederajat"` |
  | `PAUD/TK atau sederajat` | `"PAUD/TK atau sederajat"` |
  | `Perguruan Tinggi` | `"Perguruan Tinggi / Sekolah Tinggi atau sederajat"` |

### B. Wilayah Dominan Paragraph
* **Target in Typst (`main.typ`):** `"Wilayah dominan berasal dari *Jawa Barat (33)*, diikuti oleh Jabodetabek (5) dan Jateng & DIY (3)."` (Line 40)
* **CSV Column Source:** `3. Domisili / Wilayah Lembaga Anda Berada` (Column index `3`)
* **Data Type:** `String (Open text, standard values)`
* **Transformation/Formula:**
  1. Standardize text values (e.g., `"Jabar"`, `"jawa barat"` $\rightarrow$ `"Jawa Barat"`).
  2. Aggregate count of each standardized group.
  3. Format the top three values as a continuous narrative string.

---

## 3. Block: "Kesiapan & Implementasi"

### Average Kesiapan and Penerapan Table
* **Visual Chart Integration:** [chart_kesiapan_penerapan.png](file:///home/abuhafi/Project/surveyReportPKN/peace-of-posters/source_data/chart_kesiapan_penerapan.png) (Vertical comparison chart of readiness vs application averages).
* **Target in Typst (`main.typ`):** Table at lines 46–52.
* **CSV Column Source:**
  1. `Rata-rata Kesiapan Pimpinan` $\rightarrow$ `10. Kesiapan Pimpinan Lembaga Anda dalam Menerapkan PKN (Pendidikan Karakter Nabawiyah)` (Column index `20`)
  2. `Rata-rata Tingkat Penerapan` $\rightarrow$ `11. Sejauh mana PKN telah diterapkan di lembaga Anda?` (Column index `21`)
* **Data Type:** `Numeric / Likert scale (1-7)`
* **Transformation/Formula:**
  1. Clean the text values (e.g., extract the numerical digit if stored as `"5 (Sangat Memilih)"` $\rightarrow$ `5`).
  2. Calculate the arithmetic mean (`AVERAGE`) rounded to 2 decimal places.

---

## 4. Block: "Tantangan Utama Kurikulum"

### Tantangan List
* **Visual Chart Integration:** [chart_tantangan.png](file:///home/abuhafi/Project/surveyReportPKN/peace-of-posters/source_data/chart_tantangan.png) (Ranked consolidated chart, representing curriculum obstacles color-coded in teal).
* **Target in Typst (`main.typ`):** Ordered list at lines 57–64 (Renamed to "Tantangan Terbesar Penerapan PKN").
* **CSV Column Source:** `14. Tantangan Utama Kurikulum & Kesiswaan (DEEP DIVE)` (Column index `24`)
* **Data Type:** `String (Comma-separated multi-select)`
* **Transformation/Formula:**
  1. Calculate the percentage of respondents who selected each option over the total valid respondents ($N = 42$).
  2. Map standard option text to visual-friendly brief names.
* **Mapping Specifications:**
  * **"Hutang Pengasuhan (81%)"**
    * *Source Option:* `"Kebiasaan atau karakter awal siswa dari rumah yang sudah sulit (efek dari hutang pengasuhan)"`
  * **"Habit Guru (43%)"**
    * *Source Option:* `"Kesulitan mengubah kebiasaan guru dari pola \"menghukum\" menjadi \"menyadarkan\""`
  * **"Asesmen Bakat (33%)"**
    * *Source Option:* `"Keterbatasan alat ukur atau kemampuan guru dalam mengobservasi bakat siswa"`
  * **"Referensi (21%)"**
    * *Source Option:* `"Keterbatasan referensi modul ajar berbasis PKN"`

---

## 5. Block: "Komunikasi dengan Orang Tua"

### Komunikasi List
* **Visual Chart Integration:** [chart_tantangan.png](file:///home/abuhafi/Project/surveyReportPKN/peace-of-posters/source_data/chart_tantangan.png) (Represented under the parental/home-level obstacles, color-coded in coral. The block itself has been refactored in Typst to "Sinergi & Solusi Pola Asuh").
* **Target in Typst (`main.typ`):** Bulleted list at lines 68–75.
* **CSV Column Source:** `16. Tantangan Utama Komunikasi dengan Orang Tua (DEEP DIVE)` (Column index `26`)
* **Data Type:** `String (Comma-separated multi-select)`
* **Transformation/Formula:**
  1. Calculate the percentage of respondents selecting each option over total active respondents.
  2. Map long option text to concise labels.
* **Mapping Specifications:**
  * **"Ketidakselarasan Pola Asuh (64%)"**
    * *Source Option:* `"Ketidakselarasan antara pembiasaan di sekolah dengan pola asuh di rumah"`
  * **"Kehadiran Orang Tua (57%)"**
    * *Source Option:* `"Kurangnya waktu atau rendahnya tingkat kehadiran orang tua pada forum pertemuan/kelas parenting sekolah"`
  * **"Fokus Akademik (50%)"**
    * *Source Option:* `"Orang tua masih berfokus pada pencapaian nilai akademik/kognitif dibandingkan perkembangan karakter"`
  * **"Lepas Tanggung Jawab (43%)"**
    * *Source Option:* `"Sikap orang tua yang menyerahkan tanggung jawab pendidikan seutuhnya kepada pihak sekolah"`

---

## 6. Block: "Kebutuhan Dukungan Strategis"

### Kebutuhan Pelatihan & Program
* **Target in Typst (`main.typ`):** Categorized list at lines 77–89.
* **CSV Column Sources:**
  1. Sub-category **"Pelatihan & Konsolidasi"** $\rightarrow$ `17. Kebutuhan Pelatihan & Konsolidasi ` (Column index `27`)
  2. Sub-category **"Program Tematik Siswa"** $\rightarrow$ `18. Kebutuhan Program Tematik Siswa yang Ingin Dikembangkan Lebih Lanjut` (Column index `28`)
* **Data Type:** `String (Comma-separated multi-select)`
* **Transformation/Formula:**
  1. Count the occurrences of each choice.
  2. Rank the top selections to include in the visual presentation.
* **Mapping Specifications:**
  * **Pelatihan & Konsolidasi:**
    * `"Temu Diskusi antar Pimpinan Lembaga"` $\leftarrow$ `"Temu Diskusi pimpinan/manajemen antar lembaga"` (selected by 50.0%)
    * `"Coaching intensif untuk Guru Inti"` $\leftarrow$ `"Coaching intensif untuk kelompok guru inti"` (selected by 47.6%)
    * `"Bimtek penyusunan RPP/Modul PKN"` $\leftarrow$ `"Bimbingan teknis praktis penyusunan RPP/Modul PKN"` (selected by 42.9%)
  * **Program Tematik Siswa:**
    * `"Pembelajaran Alamiah"` $\leftarrow$ `"Pembelajaran Alamiah"` (selected by 64.3%)
    * `"Pembelajaran Kepedulian Lingkungan"` $\leftarrow$ `"Pembelajaran Kepedulian Lingkungan"` (selected by 64.3%)
    * `"Program Kemandirian (Ikhwan & Akhwat)"` $\leftarrow$ Combined filter of `"Kemandirian Ikhwan"` (38.1%) & `"Kemandirian Akhwat"` (31.0%).
