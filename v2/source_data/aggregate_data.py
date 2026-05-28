import csv

csv_path = "/home/abuhafi/Project/surveyReportPKN/v2/source_data/survey_result.csv"

# Mappings
range_map = {
    '<21': 0,
    '21-50': 1,
    '51-100': 2,
    '101-300': 3,
    '>300': 4
}

# Colors
c_slate = '#457B9D'      # Manfaat
c_navy = '#1D3557'       # Tujuan
c_teal = '#2A9D8F'       # Paradigma Anak
c_sand = '#F4A261'       # Tafsir Bakat
c_coral = '#E76F51'      # Kesiapan & Penerapan

# Colors for Q1
c_jp = {
    'SD / MI': c_navy,
    'SMP / MTs': c_slate,
    'SMA / MA': c_coral,
    'PAUD / TK': c_teal,
    'Perguruan Tinggi': c_sand,
    'Lainnya': '#8D99AE'
}

with open(csv_path, mode='r', encoding='utf-8') as f:
    reader = csv.reader(f)
    headers = next(reader)
    rows = [r for r in reader if r and not all(x == '' for x in r)]

# 1. PROFILE AGGREGATION (Bubble Plot data)
agg_profil = []
for row in rows:
    if len(row) <= 6:
        continue
    jenjang_str = row[1]
    main_jenjang = "Lainnya"
    if "SD / MI" in jenjang_str or "SD/MI" in jenjang_str:
        main_jenjang = "SD / MI"
    elif "SMA/ MA" in jenjang_str or "SMA/MA" in jenjang_str:
        main_jenjang = "SMA / MA"
    elif "SMP/Mts" in jenjang_str or "SMP/MTs" in jenjang_str:
        main_jenjang = "SMP / MTs"
    elif "PAUD/TK" in jenjang_str:
        main_jenjang = "PAUD / TK"
    elif "Perguruan Tinggi" in jenjang_str:
        main_jenjang = "Perguruan Tinggi"
        
    jenis = row[2].strip()
    if not jenis:
        jenis = "Formal"
        
    siswa_val = row[5].replace(" ", "").strip()
    pendidik_val = row[6].replace(" ", "").strip()
    
    if siswa_val in range_map and pendidik_val in range_map:
        agg_profil.append([
            range_map[pendidik_val], # X
            range_map[siswa_val],    # Y
            main_jenjang,
            jenis,
            c_jp[main_jenjang]
        ])

# Write Profil Aggregated
with open("/home/abuhafi/Project/surveyReportPKN/v2/source_data/agg_profil.csv", mode='w', newline='', encoding='utf-8') as f:
    writer = csv.writer(f)
    writer.writerow(["x", "y", "jenjang", "jenis", "color"])
    writer.writerows(agg_profil)

# 2. LIKERT AGGREGATION
def get_mean(col_idx, max_val):
    scores = []
    for r in rows:
        if col_idx < len(r) and r[col_idx].strip():
            val_str = r[col_idx].strip().split(' ')[0]
            try:
                scores.append(int(val_str))
            except ValueError:
                pass
    if not scores:
        return 0.0
    mean_score = sum(scores) / len(scores)
    normalized = ((mean_score - 1) / (max_val - 1)) * 100
    return normalized, mean_score

dimensions = [
    ("Solusi Masalah Lembaga", 8, 5, c_slate, "Manfaat yang Dirasakan"),
    ("Solusi Masalah Keluarga", 9, 5, c_slate, "Manfaat yang Dirasakan"),
    ("Tujuan Sholih & Muslih", 10, 5, c_navy, "Tujuan Pendidikan Islam"),
    ("Kriteria Pribadi Sholih", 11, 5, c_navy, "Tujuan Pendidikan Islam"),
    ("Bakat & Peran Muslih", 12, 5, c_navy, "Tujuan Pendidikan Islam"),
    ("Meyakini Fitrah Anak", 13, 5, c_teal, "Paradigma Hakekat Anak"),
    ("Pertumbuhan Iman & Bakat", 14, 5, c_teal, "Paradigma Hakekat Anak"),
    ("Iman Sebelum Karakter", 15, 5, c_teal, "Paradigma Hakekat Anak"),
    ("Bakat Sifat Menonjol", 16, 5, c_sand, "Tafsir & Observasi Bakat"),
    ("Fokus Pada Kelebihan", 17, 5, c_sand, "Tafsir & Observasi Bakat"),
    ("Identifikasi Bakat Mandiri", 18, 5, c_sand, "Tafsir & Observasi Bakat"),
    ("Kesiapan Pimpinan", 20, 7, c_coral, "Kesiapan & Penerapan Aksi"),
    ("Tingkat Penerapan PKN", 21, 7, c_coral, "Kesiapan & Penerapan Aksi")
]

agg_likert = []
for label, col, scale, color, group in dimensions:
    norm, raw = get_mean(col, scale)
    agg_likert.append([label, f"{norm:.2f}", f"{raw:.2f}", scale, color, group])

with open("/home/abuhafi/Project/surveyReportPKN/v2/source_data/agg_likert.csv", mode='w', newline='', encoding='utf-8') as f:
    writer = csv.writer(f)
    writer.writerow(["label", "index", "raw_score", "scale", "color", "group"])
    writer.writerows(agg_likert)

print("Aggregated data generated successfully!")
