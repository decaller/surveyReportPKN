import matplotlib.pyplot as plt
import numpy as np

# Set premium style defaults
plt.rcParams['font.family'] = 'sans-serif'
plt.rcParams['font.sans-serif'] = ['DejaVu Sans', 'Arial', 'Helvetica']
plt.rcParams['text.color'] = '#2b2b2b'
plt.rcParams['axes.labelcolor'] = '#2b2b2b'
plt.rcParams['xtick.color'] = '#2b2b2b'
plt.rcParams['ytick.color'] = '#2b2b2b'

# Color Palette
c_navy = '#1D3557'       # Primary Dark Navy
c_teal = '#2A9D8F'       # Secondary Prophetic Teal
c_coral = '#E76F51'      # Highlight Coral/Orange
c_slate = '#457B9D'      # Muted Slate Blue
c_sand = '#F4A261'       # Warm Sandy Gold
c_gray = '#8D99AE'       # Muted Gray

# ----------------- CHART 1: Jenjang Lembaga (Horizontal Bars) -----------------
def generate_chart_jenjang():
    # Data derived from raw CSV
    categories = [
        'SD / MI sederajat', 
        'SMA / MA sederajat', 
        'SMP / MTs sederajat', 
        'PAUD / TK sederajat', 
        'Perguruan Tinggi'
    ]
    counts = [33, 7, 5, 3, 3]
    
    # Sort descending
    y_pos = np.arange(len(categories))
    
    fig, ax = plt.subplots(figsize=(8, 4.5), dpi=300)
    fig.patch.set_alpha(0.0) # Transparent background
    ax.patch.set_alpha(0.0)
    
    bars = ax.barh(y_pos, counts, color=c_navy, height=0.6, edgecolor='none')
    
    # Customise axes
    ax.set_yticks(y_pos)
    ax.set_yticklabels(categories, fontsize=12, fontweight='bold', color='#1a1a1a')
    ax.invert_yaxis()  # top-down order
    
    # Hide spines
    for spine in ['top', 'right', 'left', 'bottom']:
        ax.spines[spine].set_visible(False)
        
    ax.get_xaxis().set_visible(False) # Hide X-axis completely
    
    # Add values at the end of each bar
    for bar in bars:
        width = bar.get_width()
        ax.text(width + 0.8, bar.get_y() + bar.get_height()/2, 
                f'{int(width)} Lembaga', 
                ha='left', va='center', fontsize=12, fontweight='bold', color=c_navy)
                
    plt.tight_layout()
    plt.savefig('/home/abuhafi/Project/surveyReportPKN/peace-of-posters/source_data/chart_jenjang.png', 
                bbox_inches='tight', transparent=True)
    plt.close()

# ----------------- CHART 2: Kesiapan vs Penerapan (Grouped Comparison) -----------------
def generate_chart_kesiapan_penerapan():
    labels = ['Kesiapan Pimpinan', 'Tingkat Penerapan']
    means = [5.66, 5.88]
    
    fig, ax = plt.subplots(figsize=(6, 5.5), dpi=300)
    fig.patch.set_alpha(0.0)
    ax.patch.set_alpha(0.0)
    
    colors = [c_navy, c_teal]
    x_pos = np.arange(len(labels))
    
    bars = ax.bar(x_pos, means, color=colors, width=0.5, edgecolor='none', zorder=3)
    
    # Customise grid
    ax.yaxis.grid(True, linestyle='--', alpha=0.5, color='#ccc', zorder=0)
    
    ax.set_xticks(x_pos)
    ax.set_xticklabels(labels, fontsize=13, fontweight='bold', color='#1a1a1a')
    ax.set_ylim(0, 7.5) # Scale goes up to 7
    ax.set_yticks(range(1, 8))
    ax.tick_params(axis='y', labelsize=11)
    
    # Hide spines
    for spine in ['top', 'right', 'left', 'bottom']:
        ax.spines[spine].set_visible(False)
        
    # Annotate values on top of bars
    for bar in bars:
        height = bar.get_height()
        ax.text(bar.get_x() + bar.get_width()/2, height + 0.15,
                f'{height:.2f} / 7.0',
                ha='center', va='bottom', fontsize=14, fontweight='bold', color=bar.get_facecolor())
                
    plt.tight_layout()
    plt.savefig('/home/abuhafi/Project/surveyReportPKN/peace-of-posters/source_data/chart_kesiapan_penerapan.png', 
                bbox_inches='tight', transparent=True)
    plt.close()

# ----------------- CHART 3: Top Tantangan Terbesar (Ranked Horizontal) -----------------
def generate_chart_tantangan():
    # Combined ranked list of challenges from Kurikulum (K) and Orang Tua (O)
    challenges = [
        'Hutang Pengasuhan (O)\n[Karakter awal siswa di rumah]',
        'Ketidakselarasan Pola Asuh (O)\n[Sinergi rumah & sekolah]',
        'Kehadiran Orang Tua (O)\n[Partisipasi kelas parenting]',
        'Fokus Akademik (O)\n[Orang tua fokus nilai kognitif]',
        'Habit Guru (K)\n[Pola menghukum vs menyadarkan]',
        'Lepas Tanggung Jawab (O)\n[Pendidikan diserahkan ke sekolah]',
        'Asesmen Bakat (K)\n[Keterbatasan mengobservasi bakat]',
        'Referensi Modul (K)\n[Keterbatasan modul ajar PKN]'
    ]
    percentages = [81.0, 64.3, 57.1, 50.0, 42.9, 42.9, 33.3, 21.4]
    
    # Color-code by category: Orang Tua is coral/orange, Kurikulum is slate-blue/teal
    colors = [c_coral, c_coral, c_coral, c_coral, c_teal, c_coral, c_teal, c_teal]
    
    y_pos = np.arange(len(challenges))
    
    fig, ax = plt.subplots(figsize=(10, 6.5), dpi=300)
    fig.patch.set_alpha(0.0)
    ax.patch.set_alpha(0.0)
    
    bars = ax.barh(y_pos, percentages, color=colors, height=0.6, edgecolor='none')
    
    ax.set_yticks(y_pos)
    ax.set_yticklabels(challenges, fontsize=11, fontweight='bold', color='#1a1a1a')
    ax.invert_yaxis()
    
    # Hide spines
    for spine in ['top', 'right', 'left', 'bottom']:
        ax.spines[spine].set_visible(False)
        
    ax.get_xaxis().set_visible(False)
    
    # Add values
    for bar in bars:
        width = bar.get_width()
        color = bar.get_facecolor()
        ax.text(width + 1.5, bar.get_y() + bar.get_height()/2, 
                f'{width:.1f}%', 
                ha='left', va='center', fontsize=11, fontweight='bold', color=color)
                
    # Add a custom legend inside the transparent plot
    from matplotlib.patches import Patch
    legend_elements = [
        Patch(facecolor=c_coral, edgecolor='none', label='Tantangan Pola Asuh & Orang Tua'),
        Patch(facecolor=c_teal, edgecolor='none', label='Tantangan Teknis & Guru Sekolah')
    ]
    ax.legend(handles=legend_elements, loc='lower right', framealpha=0.8, fontsize=10, facecolor='#ffffff', edgecolor='#e2e8f0')
    
    plt.tight_layout()
    plt.savefig('/home/abuhafi/Project/surveyReportPKN/peace-of-posters/source_data/chart_tantangan.png', 
                bbox_inches='tight', transparent=True)
    plt.close()

if __name__ == '__main__':
    print("Generating chart 1: Jenjang...")
    generate_chart_jenjang()
    print("Generating chart 2: Kesiapan vs Penerapan...")
    generate_chart_kesiapan_penerapan()
    print("Generating chart 3: Tantangan...")
    generate_chart_tantangan()
    print("All charts successfully generated!")
