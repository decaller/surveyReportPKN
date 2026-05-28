#import "@preview/peace-of-posters:0.6.0" as pop

#set page("a0", margin: 1cm)
#pop.set-poster-layout(pop.layout-a0)
#pop.set-theme(pop.uni-fr)
#pop.update-theme(
  heading-box-args: (stroke: none),
  body-box-args: (stroke: none),
)
#set text(size: pop.layout-a0.at("body-size"))
#let box-spacing = 1.2em
#set columns(gutter: box-spacing)
#set block(spacing: box-spacing)
#pop.update-poster-layout(spacing: box-spacing)

#pop.title-box(
  "Laporan Feedback Implementasi PKN pada Lembaga",
  authors: "Tim Riset PKN",
  institutes: "Pendidikan Karakter Nabawiyah (PKN)",
  keywords: "PKN, Pendidikan Karakter, Nabawiyah, Survey, Implementasi",
  logo: circle(image("peace-dove.png"), fill: white, inset: -10pt),
)

#columns(2, [
  #pop.column-box(heading: "Profil Lembaga Responden")[
    Survey ini diikuti oleh *42 responden* dari berbagai jenjang pendidikan dan wilayah.
    
    #align(center, image("source_data/chart_jenjang.png", width: 85%))

    Wilayah dominan berasal dari *Jawa Barat (33)*, diikuti oleh Jabodetabek (5) dan Jateng & DIY (3).
  ]

  #pop.column-box(heading: "Kesiapan & Implementasi")[
    Evaluasi kesiapan pimpinan dan tingkat penerapan PKN di lembaga (skala 1-7).
    
    #align(center, image("source_data/chart_kesiapan_penerapan.png", width: 70%))
    
    Tingkat penerapan yang sedikit lebih tinggi dari kesiapan menunjukkan adanya upaya kuat dari tim pelaksana di lapangan untuk membudayakan paradigma PKN.
  ]

  #pop.column-box(heading: "Sinergi & Solusi Pola Asuh")[
    Menyelaraskan pemahaman antara sekolah dan rumah menjadi kunci sukses utama:
    
    - *Penyelarasan Gadget & Disiplin*: Membangun kesepakatan pembatasan gadget di rumah agar selaras dengan pembiasaan adab di sekolah.
    - *Revitalisasi Kelas Parenting*: Menghadirkan forum parenting interaktif dengan jadwal fleksibel untuk meningkatkan kehadiran orang tua.
    - *Reorientasi Fokus Kognitif*: Membantu orang tua berfokus pada perkembangan fitrah dan keunikan bakat anak daripada sekadar nilai akademik kognitif.
    - *Kemitraan Pendidikan*: Menyadarkan orang tua bahwa sekolah adalah mitra pengasuhan, bukan tempat penitipan/lepas tanggung jawab.
  ]

  #colbreak()

  #pop.column-box(heading: "Tantangan Terbesar Penerapan PKN")[
    Analisis hambatan utama dalam implementasi kurikulum di sekolah (hijau/teal) dan sinergi pengasuhan di rumah (coral):
    
    #align(center, image("source_data/chart_tantangan.png", width: 90%))
  ]

  #pop.column-box(heading: "Kebutuhan Dukungan Strategis")[
    Berdasarkan aspirasi responden, kebutuhan prioritas adalah:
    
    *Pelatihan & Konsolidasi:*
    - Temu Diskusi antar Pimpinan Lembaga.
    - Coaching intensif untuk Guru Inti.
    - Bimtek penyusunan RPP/Modul PKN.

    *Program Tematik Siswa:*
    - Pembelajaran Kepedulian Lingkungan.
    - Program Kemandirian (Ikhwan & Akhwat).
    - Pembelajaran Alamiah.
  ]

  #pop.column-box(heading: "Kesimpulan")[
    Implementasi PKN di lembaga secara umum berjalan dengan optimisme tinggi (skala > 5.5). Namun, tantangan terbesar terletak pada *ekosistem pendidikan yang belum selaras* antara sekolah dan rumah (hutang pengasuhan & pola asuh gadget). 
    
    Dibutuhkan penguatan pada aspek *Parenting* dan *Pemberdayaan Guru* dalam hal metodologi "Bahasa Hati" serta penyusunan instrumen observasi bakat yang lebih praktis.
  ]

  #pop.column-box()[
    #image("peace-dove.png", width: 30%)
    #v(1em)
    *Pendidikan Karakter Nabawiyah* \
    Mengembalikan Fitrah, Menumbuhkan Bakat.
  ]
])

#pop.bottom-box()[
  Laporan ini disusun berdasarkan data survey Mei 2026.
  Informasi lebih lanjut: #link("https://pendidikankarakter.com")
]
