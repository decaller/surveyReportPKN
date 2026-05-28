import csv
import matplotlib.pyplot as plt
import numpy as np

# Set standard styles
plt.rcParams['font.family'] = 'sans-serif'
plt.rcParams['font.sans-serif'] = ['DejaVu Sans', 'Arial', 'Helvetica']
plt.rcParams['text.color'] = '#2b2b2b'
plt.rcParams['axes.labelcolor'] = '#2b2b2b'
plt.rcParams['xtick.color'] = '#2b2b2b'
plt.rcParams['ytick.color'] = '#2b2b2b'

csv_path = "/home/abuhafi/Project/surveyReportPKN/v2/source_data/survey_result.csv"

# Colors
c_slate = '#457B9D'      # Manfaat
c_navy = '#1D3557'       # Tujuan
c_teal = '#2A9D8F'       # Paradigma Anak
c_sand = '#F4A261'       # Tafsir Bakat
c_coral = '#E76F51'      # Kesiapan & Penerapan

# Load data and calculate means dynamically from CSV to ensure perfect accuracy
with open(csv_path, mode='r', encoding='utf-8') as f:
    reader = csv.reader(f)
    headers = next(reader)
    rows = [r for r in reader if r and not all(x == '' for x in r)]

def get_mean(col_idx, max_val):
    scores = []
    for r in rows:
        if col_idx < len(r) and r[col_idx].strip():
            # Extract first word which should be the numeric digit
            val_str = r[col_idx].strip().split(' ')[0]
            try:
                scores.append(int(val_str))
            except ValueError:
                pass
    if not scores:
        return 0.0
    mean_score = sum(scores) / len(scores)
    # Normalize to 0-100% relative index: (score - 1) / (max_val - 1) * 100
    normalized = ((mean_score - 1) / (max_val - 1)) * 100
    return normalized, mean_score

# Q7 (1-5 scale)
idx_manfaat_lembaga, raw_ml = get_mean(8, 5)
idx_manfaat_keluarga, raw_mk = get_mean(9, 5)

# First Q8 (1-5 scale)
idx_tujuan_sholih_muslih, raw_tsm = get_mean(10, 5)
idx_tujuan_kriteria_sholih, raw_tks = get_mean(11, 5)
idx_tujuan_bakat_muslih, raw_tbm = get_mean(12, 5)

# Second Q8 (1-5 scale)
idx_fitrah_anak, raw_fa = get_mean(13, 5)
idx_iman_belajar_bakat, raw_ibb = get_mean(14, 5)
idx_iman_first, raw_if = get_mean(15, 5)

# Q9 (1-5 scale)
idx_bakat_menonjol, raw_bm = get_mean(16, 5)
idx_fokus_kelebihan, raw_fk = get_mean(17, 5)
idx_bakat_mandiri, raw_bma = get_mean(18, 5)

# Q10 & Q11 (1-7 scale)
idx_kesiapan_pimpinan, raw_kp = get_mean(20, 7)
idx_tingkat_penerapan, raw_tp = get_mean(21, 7)

# Define dimensions to plot
dimensions = [
    # Manfaat
    ("Solusi Masalah Lembaga", idx_manfaat_lembaga, raw_ml, c_slate, 5),
    ("Solusi Masalah Keluarga", idx_manfaat_keluarga, raw_mk, c_slate, 5),
    
    # Tujuan
    ("Tujuan Sholih & Muslih", idx_tujuan_sholih_muslih, raw_tsm, c_navy, 5),
    ("Kriteria Pribadi Sholih", idx_tujuan_kriteria_sholih, raw_tks, c_navy, 5),
    ("Bakat & Peran Muslih", idx_tujuan_bakat_muslih, raw_tbm, c_navy, 5),
    
    # Paradigma
    ("Meyakini Fitrah Anak", idx_fitrah_anak, raw_fa, c_teal, 5),
    ("Pertumbuhan Iman & Bakat", idx_iman_belajar_bakat, raw_ibb, c_teal, 5),
    ("Iman Sebelum Karakter", idx_iman_first, raw_if, c_teal, 5),
    
    # Tafsir Bakat
    ("Bakat Sifat Menonjol", idx_bakat_menonjol, raw_bm, c_sand, 5),
    ("Fokus Pada Kelebihan", idx_fokus_kelebihan, raw_fk, c_sand, 5),
    ("Identifikasi Bakat Mandiri", idx_bakat_mandiri, raw_bma, c_sand, 5),
    
    # Kesiapan & Penerapan
    ("Kesiapan Pimpinan", idx_kesiapan_pimpinan, raw_kp, c_coral, 7),
    ("Tingkat Penerapan PKN", idx_tingkat_penerapan, raw_tp, c_coral, 7)
]

# Unpack
labels = [d[0] for d in dimensions]
indices = [d[1] for d in dimensions]
raw_scores = [d[2] for d in dimensions]
colors = [d[3] for d in dimensions]
scales = [d[4] for d in dimensions]

y_pos = np.arange(len(dimensions))

# Create beautiful plot
fig, ax = plt.subplots(figsize=(11, 6.2), dpi=300)
fig.patch.set_alpha(0.0)
ax.patch.set_alpha(0.0)

bars = ax.barh(y_pos, indices, color=colors, height=0.6, edgecolor='none')

# Customise Y-axis
ax.set_yticks(y_pos)
ax.set_yticklabels(labels, fontsize=11, fontweight='bold', color='#1a1a1a')
ax.invert_yaxis()  # Top-to-bottom

# Customise X-axis
ax.set_xlim(0, 110)
ax.set_xticks(np.arange(0, 101, 20))
ax.set_xticklabels([f'{x}%' for x in np.arange(0, 101, 20)], fontsize=11, fontweight='bold')
ax.set_xlabel("Indeks Relatif Pemahaman, Manfaat & Kesiapan (0% - 100%)", fontsize=12, fontweight='bold', labelpad=10)

# Add gridlines
ax.xaxis.grid(True, linestyle='--', alpha=0.3, color='#888')

# Remove spines
for spine in ['top', 'right', 'bottom', 'left']:
    ax.spines[spine].set_visible(False)

# Add value annotations (Index % and Raw Score)
for bar, raw_score, scale in zip(bars, raw_scores, scales):
    width = bar.get_width()
    color = bar.get_facecolor()
    # Format e.g., "81.3% (5.88/7)"
    label_text = f'{width:.1f}% ({raw_score:.2f}/{scale})'
    ax.text(width + 1.0, bar.get_y() + bar.get_height()/2,
            label_text,
            ha='left', va='center', fontsize=10, fontweight='bold', color=color)

# Add legend
from matplotlib.patches import Patch
legend_elements = [
    Patch(facecolor=c_slate, edgecolor='none', label='Manfaat yang Dirasakan (Q7, Skala 1-5)'),
    Patch(facecolor=c_navy, edgecolor='none', label='Tujuan Pendidikan Islam (Q8 kesatu, Skala 1-5)'),
    Patch(facecolor=c_teal, edgecolor='none', label='Paradigma Hakekat Anak (Q8 kedua, Skala 1-5)'),
    Patch(facecolor=c_sand, edgecolor='none', label='Tafsir & Observasi Bakat (Q9, Skala 1-5)'),
    Patch(facecolor=c_coral, edgecolor='none', label='Kesiapan & Penerapan Aksi (Q10-11, Skala 1-7)')
]
ax.legend(handles=legend_elements, loc='upper center', bbox_to_anchor=(0.5, -0.15), ncol=2, framealpha=0.9, facecolor='#ffffff', edgecolor='#e2e8f0', fontsize=9)

plt.tight_layout()
output_path = "/home/abuhafi/Project/surveyReportPKN/v2/source_data/chart_refleksi_manfaat.png"
plt.savefig(output_path, bbox_inches='tight', transparent=True)
plt.close()

print(f"Beautiful combined Likert & Implementation Index Chart successfully saved to {output_path}!")
