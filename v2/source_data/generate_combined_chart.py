import csv
import random
import matplotlib.pyplot as plt
import numpy as np

# Set standard styles
plt.rcParams['font.family'] = 'sans-serif'
plt.rcParams['font.sans-serif'] = ['DejaVu Sans', 'Arial', 'Helvetica']

csv_path = "/home/abuhafi/Project/surveyReportPKN/v2/source_data/survey_result.csv"

# Color Palette
c_navy = '#1D3557'       # SD/MI
c_teal = '#2A9D8F'       # PAUD/TK
c_coral = '#E76F51'      # SMA/MA
c_slate = '#457B9D'      # SMP/MTs
c_sand = '#F4A261'       # PT
c_gray = '#8D99AE'       # Other/Default

# Mappings
range_map = {
    '<21': 0,
    '21-50': 1,
    '51-100': 2,
    '101-300': 3,
    '>300': 4
}
range_labels = ['< 21', '21 - 50', '51 - 100', '101 - 300', '> 300']

# Read raw data
valid_points = []

with open(csv_path, mode='r', encoding='utf-8') as f:
    reader = csv.reader(f)
    headers = next(reader)
    rows = list(reader)

for row in rows:
    if not row or all(x == '' for x in row):
        continue
    if len(row) <= 6:
        continue
        
    # Q1: Jenjang
    jenjang_str = row[1]
    # Classify main Jenjang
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
        
    # Q2: Jenis
    jenis = row[2].strip()
    if not jenis:
        jenis = "Formal" # Default
        
    # Q5: Student & Teacher ranges
    siswa_val = row[5].replace(" ", "").strip()
    pendidik_val = row[6].replace(" ", "").strip()
    
    if siswa_val in range_map and pendidik_val in range_map:
        siswa_idx = range_map[siswa_val]
        pendidik_idx = range_map[pendidik_val]
        valid_points.append({
            'siswa': siswa_idx,
            'pendidik': pendidik_idx,
            'jenjang': main_jenjang,
            'jenis': jenis
        })

print(f"Parsed {len(valid_points)} valid school profiles.")

# Set up plot
fig, ax = plt.subplots(figsize=(10, 6.5), dpi=300)
fig.patch.set_alpha(0.0)
ax.patch.set_alpha(0.0)

# Add minor jitter to coordinate values to prevent overlap and create organic clusters
random.seed(42)  # For reproducible jitter

# Plot points by category for legend grouping
jenjang_details = {
    'SD / MI': {'color': c_navy, 'label': 'SD / MI sederajat'},
    'SMP / MTs': {'color': c_slate, 'label': 'SMP / MTs sederajat'},
    'SMA / MA': {'color': c_coral, 'label': 'SMA / MA sederajat'},
    'PAUD / TK': {'color': c_teal, 'label': 'PAUD / TK sederajat'},
    'Perguruan Tinggi': {'color': c_sand, 'label': 'Perguruan Tinggi'},
    'Lainnya': {'color': c_gray, 'label': 'Lainnya'}
}

# Group points by (jenjang, jenis) to plot them together
grouped_points = {}
for pt in valid_points:
    key = (pt['jenjang'], pt['jenis'])
    if key not in grouped_points:
        grouped_points[key] = []
    grouped_points[key].append(pt)

# Plotting
plotted_labels = set()
for (jenjang, jenis), pts in grouped_points.items():
    x_vals = []
    y_vals = []
    for p in pts:
        # Jitter: center + normal noise
        x_jitter = p['pendidik'] + random.uniform(-0.15, 0.15)
        y_jitter = p['siswa'] + random.uniform(-0.15, 0.15)
        x_vals.append(x_jitter)
        y_vals.append(y_jitter)
        
    color = jenjang_details[jenjang]['color']
    marker = 'o' if jenis == 'Formal' else 's'
    
    # Create descriptive label only once for the legend
    legend_label = ""
    label_key = f"{jenjang} - {jenis}"
    if label_key not in plotted_labels:
        legend_label = f"{jenjang_details[jenjang]['label']} ({jenis})"
        plotted_labels.add(label_key)
        
    ax.scatter(x_vals, y_vals, color=color, marker=marker, s=180, alpha=0.85, 
               edgecolors='white', linewidths=1.2, label=legend_label)

# Customise axes
ax.set_xlabel("Estimasi Jumlah Pendidik (Guru / Staf)", fontsize=12, fontweight='bold', labelpad=10)
ax.set_ylabel("Estimasi Jumlah Siswa", fontsize=12, fontweight='bold', labelpad=10)

ax.set_xticks(range(len(range_labels)))
ax.set_xticklabels(range_labels, fontsize=11, fontweight='bold')

ax.set_yticks(range(len(range_labels)))
ax.set_yticklabels(range_labels, fontsize=11, fontweight='bold')

# Enable subtle gridlines
ax.grid(True, which='both', linestyle='--', alpha=0.3, color='#888')

# Remove top and right spines
for spine in ['top', 'right']:
    ax.spines[spine].set_visible(False)
ax.spines['left'].set_color('#555')
ax.spines['bottom'].set_color('#555')

# Add legend outside or structured inside
ax.legend(loc='upper left', bbox_to_anchor=(1.02, 1.0), borderaxespad=0., 
          framealpha=0.9, facecolor='#ffffff', edgecolor='#e2e8f0', fontsize=9.5)

plt.tight_layout()
output_path = "/home/abuhafi/Project/surveyReportPKN/v2/source_data/chart_profil_combined.png"
plt.savefig(output_path, bbox_inches='tight', transparent=True)
plt.close()

print(f"Beautiful combined bubble chart successfully saved to {output_path}!")
