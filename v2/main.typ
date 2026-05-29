#import "@preview/peace-of-posters:0.6.0" as pop
#import "@preview/lilaq:0.6.0" as lq
#import "@preview/fletcher:0.5.8" as fletcher

// --- DATA PROCESSING ---
#let profil-data = csv("source_data/agg_profil.csv").slice(1)
#let formal-pts = profil-data.filter(r => r.at(3) == "Formal")
#let formal-x = formal-pts.map(r => float(r.at(1)))
#let formal-y = formal-pts.map(r => float(r.at(0)))
#let formal-colors = formal-pts.map(r => rgb(r.at(4)))

// --- GROUPED DATA ---
#let likert-grouped = (
  (label: "Manfaat Lembaga",  val: 70.27, clr: rgb("#457B9D")),
  (label: "Manfaat Keluarga", val: 65.62, clr: rgb("#457B9D")),
  (label: "Tujuan Pend. Islam", val: 68.39, clr: rgb("#1D3557")),
  (label: "Paradigma Fitrah", val: 81.68, clr: rgb("#2A9D8F")),
  (label: "Tafsir & Obs. Bakat", val: 71.46, clr: rgb("#F4A261")),
  (label: "Kesiapan Pimpinan",  val: 77.64, clr: rgb("#E76F51")),
  (label: "Penerapan Aksi",    val: 81.30, clr: rgb("#E76F51")),
)

#let likert-lengths = likert-grouped.map(r => r.val)
#let likert-positions = range(likert-grouped.len()).map(i => float(6 - i))
#let likert-colors = likert-grouped.map(r => r.clr)
#let likert-y-ticks = range(likert-grouped.len()).map(i => (float(6 - i), likert-grouped.at(i).label))

#let likert-annotations = range(likert-grouped.len()).map(i => {
  let r = likert-grouped.at(i)
  let x-val = r.val
  let y-val = float(6 - i)
  let label-text = str(calc.round(x-val, digits: 1)) + "%"
  lq.place(x-val + 1, y-val, text(size: 9pt, fill: r.clr, weight: "bold", label-text), align: left + horizon)
})

#let nonformal-pts = profil-data.filter(r => r.at(3) == "Non-Formal")
#let nonformal-x = nonformal-pts.map(r => float(r.at(1)))
#let nonformal-y = nonformal-pts.map(r => float(r.at(0)))
#let nonformal-colors = nonformal-pts.map(r => rgb(r.at(4)))

#let get-jitter-x(i) = { calc.sin(i * 2.3 + 1.2) * 0.12 }
#let get-jitter-y(i) = { calc.cos(i * 1.9 + 0.4) * 0.12 }

#let formal-x-jit = range(formal-x.len()).map(i => formal-x.at(i) + get-jitter-x(i))
#let formal-y-jit = range(formal-y.len()).map(i => formal-y.at(i) + get-jitter-y(i))

#let nonformal-x-jit = range(nonformal-x.len()).map(i => nonformal-x.at(i) + get-jitter-x(i + 100))
#let nonformal-y-jit = range(nonformal-y.len()).map(i => nonformal-y.at(i) + get-jitter-y(i + 100))

// --- DESIGN TOKENS ---
#let color-navy = rgb("#1D3557")
#let color-teal = rgb("#2A9D8F")
#let color-coral = rgb("#E76F51")
#let color-slate = rgb("#457B9D")
#let color-bg = rgb("#f8fafc")
#let color-white = rgb("#ffffff")
#let color-gray-light = rgb("#e2e8f0")
#let color-text-dark = rgb("#111827")
#let color-text-muted = rgb("#4b5563")

// --- STYLING FUNCTIONS ---
#let tag(bg-color, label, value, desc: none) = {
  box(
    fill: bg-color.lighten(95%),
    stroke: 0.5pt + bg-color.lighten(50%),
    radius: 3pt,
    inset: (x: 4pt, y: 3pt),
    grid(
      columns: (auto, auto, auto),
      gutter: 3pt,
      align: horizon,
      box(
        fill: bg-color,
        radius: 2pt,
        inset: (x: 3pt, y: 2pt),
        text(fill: white, weight: "bold", size: 7pt)[#value]
      ),
      text(weight: "bold", size: 8pt, fill: bg-color.darken(20%))[#label],
      if desc != none {
        text(size: 6.5pt, style: "italic", fill: color-text-muted)[#desc]
      }
    )
  )
}

#let stag(bg-color, label, value: none) = {
  box(
    fill: bg-color.lighten(92%),
    stroke: 0.2pt + bg-color,
    radius: 2pt,
    inset: (x: 4pt, y: 2.5pt),
    grid(
      columns: (auto, auto),
      gutter: 3pt,
      align: horizon,
      text(weight: "bold", size: 8pt, fill: bg-color.darken(15%))[#label],
      if value != none {
        text(size: 7.5pt, weight: "regular", fill: color-text-muted)[#value]
      }
    )
  )
}

#let section-card(heading, body, fill: color-white) = {
  block(
    fill: fill,
    width: 100%,
    radius: 6pt,
    stroke: 0.5pt + color-gray-light,
    clip: true,
    [
      #block(
        fill: color-navy,
        width: 100%,
        inset: (x: 10pt, y: 5pt),
        text(fill: color-white, weight: "bold", size: 11pt, tracking: 0.02em)[#upper(heading)]
      )
      #block(
        inset: (x: 10pt, y: 7pt),
        width: 100%,
        body
      )
    ]
  )
}

// --- GLOBAL SETTINGS (A4) ---
#set page("a4", margin: 0.5cm, fill: color-bg)
#pop.set-poster-layout(pop.layout-a4)
#pop.set-theme(pop.uni-fr)
#set text(size: 8.5pt, fill: color-text-dark)
#set list(spacing: 0.5em, marker: text(fill: color-teal)[•])
#let box-spacing = 0.6em
#set columns(gutter: box-spacing)
#set block(spacing: box-spacing)

// --- TITLE BAR ---
#let metric-card(val, label, clr) = {
  block(
    fill: color-white,
    stroke: 1pt + clr,
    radius: 4pt,
    inset: (x: 4pt, y: 3pt),
    width: 100%,
    align(center, [
      #text(size: 15pt, weight: "bold", fill: clr)[#val]
      #v(-10pt)
      #text(size: 7.5pt, weight: "semibold", fill: color-text-muted)[#upper(label)]
    ])
  )
}

#block(
  fill: color-navy,
  width: 100%,
  radius: 6pt,
  inset: (x: 15pt, y: 10pt),
  [
    #grid(
      columns: (1fr, auto),
      align: horizon,
      [
        #text(fill: color-white, size: 24pt, weight: "bold")[PKN Survey Report 2026]
        #v(-15pt)
        #text(fill: color-teal.lighten(60%), size: 12pt, weight: "medium")[Implementasi Pendidikan Karakter Nabawiyah | #link("https://karakternabawiyah.com")[#text(fill: color-white.lighten(20%))[karakternabawiyah.com]]]
      ],
      [
        #circle(
          align(center + horizon, text(size: 32pt)[🌳]),
          fill: color-white,
          radius: 25pt
        ) #h(40pt)
      ]

    )
  ]
)

#v(box-spacing)

#columns(2, [
  // --- COLUMN 1 ---
  
  // --- KEY METRICS ---
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: box-spacing,
    metric-card("42", "Lembaga", color-navy),
    metric-card("78%", "Jenjang SD", color-slate),
    metric-card("Jabar", "Domisili", color-navy),
  )

  #section-card("Ekosistem Lembaga", [
    Kapasitas lembaga (Siswa vs Pendidik) and jenjang:
    
    #v(0.3em)
    #lq.diagram(
      width: 100%,
      height: 4.5cm,
      xlim: (-0.5, 4.5),
      ylim: (-0.5, 2.5),
      xlabel: [Jumlah Siswa],
      ylabel: [Pendidik],
      xaxis: (ticks: ((0, "< 21"), (1, "21-50"), (2, "51-100"), (3, "101-300"), (4, "> 300"))),
      yaxis: (ticks: ((0, "< 21"), (1, "21-50"), (2, "51-100"))),
      grid: (stroke: 0.2pt + color-gray-light),
      lq.scatter(formal-x-jit, formal-y-jit, color: formal-colors, size: 4.5pt, mark: "o"),
      lq.scatter(nonformal-x-jit, nonformal-y-jit, color: nonformal-colors, size: 4.5pt, mark: "s"),
    )
    
    #v(0.5em)
    #grid(
      columns: (1fr, 1fr, 1fr),
      gutter: 4pt,
      [#box(width: 8pt, height: 8pt, circle(radius: 4pt, fill: rgb("#1D3557"))) SD/MI],
      [#box(width: 8pt, height: 8pt, circle(radius: 4pt, fill: rgb("#457B9D"))) SMP/MTs],
      [#box(width: 8pt, height: 8pt, circle(radius: 4pt, fill: rgb("#E76F51"))) SMA/MA],
      [#box(width: 8pt, height: 8pt, circle(radius: 4pt, fill: rgb("#2A9D8F"))) PAUD/TK],
      [#box(width: 8pt, height: 8pt, circle(radius: 4pt, fill: rgb("#F4A261"))) PT],
      [#box(width: 8pt, height: 8pt, circle(radius: 4pt, fill: rgb("#8D99AE"))) Lainnya],
    )
  ])

  #section-card("Refleksi Paradigma", [
    Indeks relatif pemahaman (0-100%):

    #v(0.3em)
    #lq.diagram(
      width: 100%,
      height: 5.8cm,
      xlim: (0, 110),
      ylim: (-0.5, 6.5),
      xaxis: (ticks: ((0, "0"), (50, "50"), (100, "100"))),
      yaxis: (ticks: likert-y-ticks, subticks: none),
      grid: (stroke: 0.2pt + color-gray-light),
      lq.hbar(likert-lengths, likert-positions, fill: likert-colors, width: 0.7),
      ..likert-annotations
    )


      ])


  #section-card("Suara Lapangan", [
    #set text(size: 9pt, style: "italic")
    #grid(columns: (1fr,), gutter: 0.6em,
      [#text(fill: color-teal)["Ekosistem adab menjadi refleks alami anak-anak."]],
      [#text(fill: color-teal)["Nabawiyah mengajarkan keindahan proses, bukan sekadar terlihat hebat."]],
      [#text(fill: color-coral)["Sinergi erat orang tua & sekolah sesuai fitrah."]],
      [#text(fill: color-coral)["Anak bukan 'proyek ambisi ortu', tapi amanah yang harus dipahami."]],
      [#text(fill: color-navy)["Generasi cerdas intelektual, matang spiritual & emosional."]],
      [#text(fill: color-navy)["Menumbuhkan pribadi berakhlak, profesional, & berintegritas sesuai fitrah."]],
    )
    #v(0.8em)
    #block([
      #stag(color-navy, "Gen. Karakter 💡", value: "×8") #h(4pt)
      #stag(color-teal, "Adab & Fitrah 🌿", value: "×9") #h(4pt)
      #stag(color-coral, "Sinergi Ortu 🤝", value: "×6") #h(4pt)
      #stag(color-slate, "Fitrah & Bakat ⭐", value: "×3") #h(4pt)
      #stag(rgb("#F4A261"), "Keteladanan 🏠", value: "×7") #h(4pt)
      #stag(rgb("#8D99AE"), "Holistik 📚", value: "×1") #h(4pt)
      #stag(color-teal, "Spiritualitas 🕌", value: "×7")
    ])
  ])


  #colbreak()

  // --- COLUMN 2 ---
  #section-card("Tantangan Utama", [
    #block(width: 100%, [
      #set text(size: 7.5pt)
      #grid(
        columns: (1fr, 1fr),
        gutter: 8pt,
        // --- COL 1: RUMAH ---
        stack(spacing: 6pt,
          text(weight: "bold", fill: color-coral, size: 9pt)[I. Sinergi Rumah]
,
          tag(color-coral, "Hutang Pengasuhan", "81%"),
          tag(color-coral, "Pola Asuh Gadget", "64%"),
          tag(color-coral, "Partisipasi Ortu", "57%"),
          tag(color-coral, "Fokus Akademik", "50%"),
          tag(color-coral, "Lepas Tanggung Jawab", "43%"),
        ),
        // --- COL 2: SEKOLAH & LAINNYA ---
        stack(spacing: 6pt,
          text(weight: "bold", fill: color-teal, size: 9pt)[II. Metodologi]
,
          tag(color-teal, "Habit Menghukum", "43%"),
          tag(color-teal, "Asesmen Bakat", "33%"),
          tag(color-teal, "Modul PKN", "21%"),
          v(4pt),
          text(weight: "bold", fill: color-slate, size: 9pt)[III. Aspirasi]
,
          tag(color-slate, "Projek Bakat", "NEW"),
          tag(color-slate, "Konsolidasi", "NEW"),
        )
      )
    ])
  ])

  #section-card("Rekomendasi Strategis", [

    #grid(
      columns: (1fr,),
      gutter: 0.8em,
      block(
        fill: color-navy.lighten(97%),
        stroke: (left: 4pt + color-navy),
        inset: (x: 8pt, y: 6pt),
        [
          #text(size: 10.5pt, weight: "bold", fill: color-navy)[🎓 Intensifikasi Coaching]
          #v(2pt)
          #text(size: 8pt)[Penguatan kapasitas pendidik melalui pelatihan intensif "Bahasa Hati" and komunitas belajar guru inti.]
          #set list(spacing: 0.8em)
          #set par(leading: 0.4em)
          - Coaching metodologi *"Bahasa Hati"* untuk guru inti agar mampu membimbing tanpa emosional berlebih.
          - Temu diskusi berkala & *studi banding* antar pimpinan untuk penyelarasan standar implementasi.
          - Pembentukan *komunitas belajar* lintas wilayah.
          #v(4pt)
          #stag(color-navy, "Bahasa Hati") #h(3pt) #stag(color-navy, "Guru Inti") #h(3pt) #stag(color-navy, "Peer Learning") #h(3pt) #stag(color-navy, "Temu Diskusi")
        ]
      ),
      block(
        fill: color-teal.lighten(97%),
        stroke: (left: 4pt + color-teal),
        inset: (x: 8pt, y: 6pt),
        [
          #text(size: 10.5pt, weight: "bold", fill: color-teal)[📚 Referensi & Modul]
          #v(2pt)
          #text(size: 8pt)[Penyediaan sumber belajar terstruktur untuk panduan guru.]
          #set list(spacing: 0.8em)
          #set par(leading: 0.4em)
          - Penyusunan *Modul ajar PKN* berbasis fitrah (SD–SMA) sebagai panduan aktivitas harian yang konkret.
          - *Bimbingan teknis praktis* (Bimtek) penyusunan RPP and instrumen observasi bakat untuk memudahkan guru.
          - Konten edukasi digital sebagai referensi ajar mandiri.
          #v(4pt)
          #stag(color-teal, "Modul Fitrah") #h(3pt) #stag(color-teal, "Bimtek RPP") #h(3pt) #stag(color-teal, "Instrumen") #h(3pt) #stag(color-teal, "Digital Learning")
        ]
      ),
      block(
        fill: color-coral.lighten(97%),
        stroke: (left: 4pt + color-coral),
        inset: (x: 8pt, y: 6pt),
        [
          #text(size: 10.5pt, weight: "bold", fill: color-coral)[🏠 Program Parenting]
          #v(2pt)
          #text(size: 8pt)[Penyelarasan pola asuh rumah dengan nilai PKN.]
          #set list(spacing: 0.8em)
          #set par(leading: 0.4em)
          - *Kelas parenting* dengan jadwal fleksibel untuk menyamakan persepsi adab and fitrah.
          - Edukasi berkelanjutan melalui *Rapor Observasi Karakter*.
          - Kesepakatan bersama terkait *pengelolaan gadget* and disiplin positif di rumah agar tidak kontradiktif.
          
          #v(4pt)
          #stag(color-coral, "Jadwal Fleksibel") #h(3pt) #stag(color-coral, "Gadget & Disiplin") #h(3pt) #stag(color-coral, "Sinergi Rumah")
        ]
      ),
      block(
        fill: rgb("#F4A261").lighten(97%),
        stroke: (left: 4pt + rgb("#F4A261")),
        inset: (x: 8pt, y: 6pt),
        [
          #text(size: 10.5pt, weight: "bold", fill: rgb("#F4A261").darken(15%))[🌱 Program Siswa]
          #v(2pt)
          #text(size: 8pt)[Medium karakter melalui program tematik.]
          #set list(spacing: 0.8em)
          #set par(leading: 0.4em)
          - Pembelajaran *alamiah & lingkungan* sebagai medium penguatan iman and tanggung jawab nyata.
          - Program *kemandirian berbasis bakat* (ikhwan/akhwat) untuk mengasah keterampilan hidup fungsional.
          - Penanaman pemahaman *hal Pra-Nikah* untuk jenjang lanjut.
          #v(4pt)
          #stag(rgb("#F4A261").darken(10%), "Projek Bakat") #h(3pt) #stag(rgb("#F4A261").darken(10%), "Kemandirian") #h(3pt) #stag(rgb("#F4A261").darken(10%), "Pra-Nikah") #h(3pt) #stag(rgb("#F4A261").darken(10%), "Alamiah")
        ]
      ),
    )
  ])
])

#v(1fr)
#align(center, [
  #text(size: 8pt, fill: color-text-muted)[*Pendidikan Karakter Nabawiyah* | Setiap anak terlahir beriman, pembelajar, berbakat dan tumbuh | #link("https://karakternabawiyah.com")]
])
