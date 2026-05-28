import csv
import statistics

csv_path = "/home/abuhafi/Project/surveyReportPKN/v2/source_data/survey_result.csv"

# Let's map indices of columns from the CSV
# Column 8: 7. Manfaat yang Anda Rasakan [Merasa terbantu menyelesaikan masalah lembaga]
# Column 9: 7. Manfaat yang Anda Rasakan [Merasa terbantu menyelesaikan masalah keluarga/pribadi]
# Column 10: 8. Refleksi Pemahaman Anda Mengenai Tujuan Pendidikan Islam [Memahami hakekat tujuan untuk mengantarkan ananda Sholih & Muslih.]
# Column 11: 8. Refleksi Pemahaman Anda Mengenai Tujuan Pendidikan Islam [Memahami standar/kriteria pribadi Sholih.]
# Column 12: 8. Refleksi Pemahaman Anda Mengenai Tujuan Pendidikan Islam [Memahami kaitan bakat dengan peran Muslih.]
# Column 13: 8. Refleksi Pemahaman Anda Mengenai Paradigma Hakekat & Karakter Anak [Meyakini fitrah seorang anak, bukan kertas kosong.]
# Column 14: 8. Refleksi Pemahaman Anda Mengenai Paradigma Hakekat & Karakter Anak [Karakter Iman, Belajar, Bakat tumbuh sesuai perkembangan.]
# Column 15: 8. Refleksi Pemahaman Anda Mengenai Paradigma Hakekat & Karakter Anak [Fokus penumbuhan iman sebelum karakter lain.]
# Column 16: 9. Refleksi Pemahaman Anda Mengenai Tafsir Bakat [Memahami bakat adalah sifat menonjol.]
# Column 17: 9. Refleksi Pemahaman Anda Mengenai Tafsir Bakat [Pendidikan fokus pada kelebihan ananda.]
# Column 18: 9. Refleksi Pemahaman Anda Mengenai Tafsir Bakat [Mampu mengidentifikasi bakat diri sendiri.]

with open(csv_path, mode='r', encoding='utf-8') as f:
    reader = csv.reader(f)
    headers = next(reader)
    rows = list(reader)

cols = [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18]

# Clean headers
headers_clean = [headers[i].strip().replace('\n', ' ') for i in cols]

data = {h: [] for h in headers_clean}

def extract_numeric(val_str):
    # Extracts the number from strings like "5 (Sangat Terbantu)" or "4"
    val_str = val_str.strip()
    if not val_str:
        return None
    # split by space
    first = val_str.split(' ')[0]
    try:
        return int(first)
    except ValueError:
        return None

for row in rows:
    if not row or all(x == '' for x in row):
        continue
    for i, col_idx in enumerate(cols):
        if col_idx < len(row):
            val = extract_numeric(row[col_idx])
            if val is not None:
                data[headers_clean[i]].append(val)

print("--- Calculated Averages ---")
for h in headers_clean:
    scores = data[h]
    if scores:
        mean_val = sum(scores) / len(scores)
        print(f"{h}: Mean = {mean_val:.2f}, count = {len(scores)}")
