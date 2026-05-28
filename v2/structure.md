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
## 3. Block: "Refleksi, Kesiapan & Penerapan"

### Standardized Relative Index (0% - 100%)
* **Visual Chart Integration:** [chart_refleksi_manfaat.png](file:///home/abuhafi/Project/surveyReportPKN/peace-of-posters/source_data/chart_refleksi_manfaat.png) (Mathematically normalized grouped horizontal bar chart).
* **Target in Typst (`main.typ`):** Section "Refleksi, Kesiapan & Penerapan".
* **CSV Column Sources:**
  1. `7. Manfaat yang Anda Rasakan` (Lembaga [Col 8, Likert 1-5], Keluarga [Col 9, Likert 1-5])
  2. `8. Refleksi Pemahaman Anda Mengenai Tujuan Pendidikan Islam` (Sholih & Muslih [Col 10, Likert 1-5], Standar Sholih [Col 11, Likert 1-5], Bakat & Muslih [Col 12, Likert 1-5])
  3. `8. Refleksi Pemahaman Anda Mengenai Paradigma Hakekat & Karakter Anak` (Fitrah [Col 13, Likert 1-5], Pertumbuhan [Col 14, Likert 1-5], Iman First [Col 15, Likert 1-5])
  4. `9. Refleksi Pemahaman Anda Mengenai Tafsir Bakat` (Sifat Menonjol [Col 16, Likert 1-5], Fokus Kelebihan [Col 17, Likert 1-5], Bakat Mandiri [Col 18, Likert 1-5])
  5. `10. Kesiapan Pimpinan Lembaga Anda dalam Menerapkan PKN` [Col 20, Likert 1-7]
  6. `11. Sejauh mana PKN telah diterapkan di lembaga Anda?` [Col 21, Likert 1-7]
* **Data Type:** `Numeric / Mixed Likert scales (1-5 and 1-7)`
* **Transformation/Formula:**
  1. Extract numerical scores from text strings.
  2. Normalize scores into a standardized **0% to 100% relative index** to resolve scale mismatch:
     - For 1–5 scale: $Index = \frac{Score - 1}{4} \times 100\%$
     - For 1–7 scale: $Index = \frac{Score - 1}{6} \times 100\%$
  3. Calculate the arithmetic mean (`AVERAGE`) of the relative index and plot them grouped by color-coded categories.

---
---

## 4. Block: "Tantangan Terbesar Penerapan PKN"

### Thematic Tag Cloud (Visual Clustering)
* **Visual Chart Integration:** Refactored into a custom thematic tag cloud dashboard with three categories: Pola Asuh & Orang Tua (Coral `#E76F51`), Teknis & Guru (Teal `#2A9D8F`), and Aspirasi Mandiri Write-ins (Slate `#457B9D`).
* **Target in Typst (`main.typ`):** Typst layout container containing categorized inline tag boxes using natural text flow wrapping.
* **CSV Column Source:** `14. Tantangan Utama Kurikulum & Kesiswaan (DEEP DIVE)` (Column index `24`) and `16. Tantangan Utama Komunikasi dengan Orang Tua (DEEP DIVE)` (Column index `26`), plus custom write-in answers.
* **Data Type:** `String (Comma-separated multi-select)`
* **Transformation/Formula:**
  1. Calculate the percentage of respondents who selected each option over the total valid respondents ($N = 42$).
  2. Map standard option text to visual-friendly brief names and render them as lightweight capsule tags.
* **Mapping Specifications:**
  * **Pola Asuh & Rumah (Orang Tua):**
    * *Hutang Pengasuhan (81.0%):* `"Kebiasaan atau karakter awal siswa dari rumah yang sudah sulit (efek dari hutang pengasuhan)"`
    * *Ketidakselarasan Pola Asuh (64.3%):* `"Ketidakselarasan antara pembiasaan di sekolah dengan pola asuh di rumah"`
    * *Kehadiran Orang Tua (57.1%):* `"Kurangnya waktu atau rendahnya tingkat kehadiran orang tua pada forum pertemuan/kelas parenting sekolah"`
    * *Fokus Akademik (50.0%):* `"Orang tua masih berfokus pada pencapaian nilai akademik/kognitif dibandingkan perkembangan karakter"`
    * *Lepas Tanggung Jawab (42.9%):* `"Sikap orang tua yang menyerahkan tanggung jawab pendidikan seutuhnya kepada pihak sekolah"`
  * **Teknis & Metodologi (Guru & Kurikulum):**
    * *Habit Guru (42.9%):* `"Kesulitan mengubah kebiasaan guru dari pola \"menghukum\" menjadi \"menyadarkan\""`
    * *Asesmen Bakat (33.3%):* `"Keterbatasan alat ukur atau kemampuan guru dalam mengobservasi bakat siswa"`
    * *Referensi Modul (21.4%):* `"Keterbatasan referensi modul ajar berbasis PKN"`
  * **Aspirasi Mandiri (Write-in):**
    * *Bakat & Projek (Write-in):* Custom write-in: *"Panduan projek sesuai bakat anak"*
    * *Kebijakan Yayasan (Write-in):* Custom write-in: *"Musyawarah & konsolidasi internal"*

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

---

## 7. Strategic Proposal: Combined Institutional Profile Dashboard (Questions 1–5)

To maximize data density and visual impact in future editions, we propose combining **Questions 1 through 5** into a single, cohesive **"Lembaga Profile Infographic"** rather than presenting disconnected separate tables or horizontal bars.

Below are three recommended visualization architectures to achieve this:

### Option A: The "Institutional Ecosystem" Multi-Dimensional Bubble Plot
A single bubble chart plotting schools along capacity metrics, combining Q1 (Jenjang), Q2 (Jenis), Q3 (Domisili), and Q5 (Siswa & Pendidik):
* **X-Axis:** Estimasi Jumlah Pendidik (Q5)
* **Y-Axis:** Estimasi Jumlah Siswa (Q5)
* **Bubble Size:** Volume of respondents representing that segment.
* **Bubble Color:** Jenjang Pendidikan (Q1) - e.g. PAUD is Teal, SD/MI is Blue, SMA is Coral.
* **Marker Shape/Hatch:** Solid borders for **Formal** (Q2) and dotted/dashed borders for **Non-Formal** (Q2).
* **Strategic Value:** Displays at a glance the capacity ratio (student-teacher density) categorized by school level and formal/non-formal status in one premium visual dashboard.

### Option B: Hierarchical Treemap Matrix
A nested hierarchical grid showing the breakdown of responding segments, combining Q1 (Jenjang), Q2 (Jenis), and Q3 (Domisili):
* **Primary Nested Level:** Jenjang Pendidikan (Q1) (takes up area proportional to total count, e.g. SD/MI takes ~78% of total area).
* **Secondary Nested Level:** Jenis Sekolah (Q2) (divides each Jenjang area into Formal vs. Non-Formal tiles).
* **Leaf Nodes:** Labeled by dominant Domisili regions (Q3) (e.g., showing "Jabar" as the largest sub-tile).
* **Strategic Value:** Provides a clean, modern, and space-efficient rectangular segment distribution that fits perfectly in a single column-box.

### Option C: The Demographics Flow (Sankey Diagram)
A flow chart showing how respondent characteristics map to institutions, combining Q1 (Jenjang), Q2 (Jenis), Q3 (Domisili), and Q4 (Jabatan):
* **Node Stream 1:** Domisili (Q3) (Jabar, Jabodetabek, Jateng).
* **Node Stream 2:** Jenis Sekolah (Q2) (Formal, Non-Formal).
* **Node Stream 3:** Jenjang Pendidikan (Q1) (SD/MI, SMA/MA, etc.).
* **Node Stream 4:** Jabatan Responden (Q4) (Guru, Kepsek, Mudir).
* **Strategic Value:** Extremely premium flow graphic representing the demographic relationship between the respondent's administrative role and their school's regional profile.

