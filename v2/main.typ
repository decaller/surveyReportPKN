#import "@preview/peace-of-posters:0.6.0" as pop
#import "@preview/lilaq:0.6.0" as lq
#import "@preview/fletcher:0.5.8" as fletcher

#let profil-data = csv("source_data/agg_profil.csv").slice(1)
#let formal-pts = profil-data.filter(r => r.at(3) == "Formal")
#let formal-x = formal-pts.map(r => float(r.at(0)))
#let formal-y = formal-pts.map(r => float(r.at(1)))
#let formal-colors = formal-pts.map(r => rgb(r.at(4)))

#let likert-data = csv("source_data/agg_likert.csv").slice(1)
#let likert-lengths = likert-data.map(r => float(r.at(1)))
#let likert-positions = range(likert-data.len()).map(i => float(12 - i))
#let likert-colors = likert-data.map(r => rgb(r.at(4)))
#let likert-y-ticks = range(likert-data.len()).map(i => (float(12 - i), likert-data.at(i).at(0)))

#let likert-annotations = range(likert-data.len()).map(i => {
  let r = likert-data.at(i)
  let x-val = float(r.at(1))
  let y-val = float(12 - i)
  let label-text = r.at(1) + "% (" + r.at(2) + "/" + r.at(3) + ")"
  lq.place(x-val + 1, y-val, text(size: 18.5pt, fill: rgb(r.at(4)), weight: "bold", label-text), align: left + horizon)
})

#let nonformal-pts = profil-data.filter(r => r.at(3) == "Non-Formal")
#let nonformal-x = nonformal-pts.map(r => float(r.at(0)))
#let nonformal-y = nonformal-pts.map(r => float(r.at(1)))
#let nonformal-colors = nonformal-pts.map(r => rgb(r.at(4)))

#let get-jitter-x(i) = { calc.sin(i * 2.3 + 1.2) * 0.14 }
#let get-jitter-y(i) = { calc.cos(i * 1.9 + 0.4) * 0.14 }

#let formal-x-jit = range(formal-x.len()).map(i => formal-x.at(i) + get-jitter-x(i))
#let formal-y-jit = range(formal-y.len()).map(i => formal-y.at(i) + get-jitter-y(i))

#let nonformal-x-jit = range(nonformal-x.len()).map(i => nonformal-x.at(i) + get-jitter-x(i + 100))
#let nonformal-y-jit = range(nonformal-y.len()).map(i => nonformal-y.at(i) + get-jitter-y(i + 100))

#let tag(bg-color, label, value, desc: none) = {
  box(
    fill: bg-color.lighten(90%),
    stroke: 1.5pt + bg-color,
    radius: 8pt,
    inset: (x: 12pt, y: 8pt),
    outset: 0pt,
    [
      #box(
        fill: bg-color,
        radius: 6pt,
        inset: (x: 12pt, y: 8pt),
        text(fill: white, weight: "bold", size: 30pt)[#value]
      )
      #h(8pt)
      #text(weight: "bold", size: 32pt, fill: bg-color.darken(25%))[#label]
      #if desc != none [
        #h(6pt)
        #text(size: 28pt, style: "italic", fill: rgb("#444444"))[#desc]
      ]
    ]
  )
}

#let stag(bg-color, label) = {
  box(
    fill: bg-color.lighten(88%),
    stroke: 1pt + bg-color,
    radius: 5pt,
    inset: (x: 9pt, y: 5pt),
    text(weight: "bold", size: 24pt, fill: bg-color.darken(20%))[#label]
  )
}

#set page("a0", margin: 1cm)
#pop.set-poster-layout(pop.layout-a0)
#pop.set-theme(pop.uni-fr)
#pop.update-theme(
  heading-box-args: (stroke: none, fill: rgb("#1d154d"), inset: 0.6em, width: 100%),
  body-box-args: (stroke: none, inset: 0.6em, width: 100%),
)
#set text(size: 19.5pt)
#set list(spacing: 0.65em)
#let box-spacing = 0.55em
#set columns(gutter: box-spacing)
#set block(spacing: box-spacing)
#pop.update-poster-layout(spacing: box-spacing)

#pop.title-box(
  "Laporan Feedback Implementasi PKN pada Lembaga",
  authors: [Laporan ini disusun berdasarkan data survey Mei 2026. #link("https://karakternabawiyah.com")],
  institutes: none,
  keywords: none,
  logo: none,
)

#columns(2, [
  #pop.column-box(heading: "Profil Ekosistem Lembaga")[
    Karakteristik 42 lembaga responden dipetakan secara terintegrasi berdasarkan skala kapasitas (jumlah siswa vs pendidik), jenjang pendidikan (warna), dan jenis sekolah (lingkar formal/kotak non-formal):
    
    #v(0.2em)
    #align(center)[
      #lq.diagram(
        width: 100%,
        height: 15cm,
        xlim: (-0.5, 2.5),
        ylim: (-0.5, 4.5),
        xlabel: [Estimasi Jumlah Pendidik (Guru / Staf)],
        ylabel: [Estimasi Jumlah Siswa],
        xaxis: (ticks: ((0, "< 21"), (1, "21-50"), (2, "51-100"))),
        yaxis: (ticks: ((0, "< 21"), (1, "21-50"), (2, "51-100"), (3, "101-300"), (4, "> 300"))),
        grid: (stroke: 0.5pt + rgb("#e2e8f0")),
        lq.scatter(formal-x-jit, formal-y-jit, color: formal-colors, size: 12pt, mark: "o"),
        lq.scatter(nonformal-x-jit, nonformal-y-jit, color: nonformal-colors, size: 12pt, mark: "s"),
      )
    ]
    
    #v(0.2em)
    #align(center)[
      #block(
        fill: rgb("#ffffff"),
        stroke: 1pt + rgb("#e2e8f0"),
        inset: 10pt,
        radius: 6pt,
        width: 95%,
        [
          #set text(size: 27pt)
          #grid(
            columns: (1fr, 1fr, 1fr),
            gutter: 8pt,
            align: horizon + left,
            [#box(width: 21pt, height: 21pt, circle(radius: 10.5pt, fill: rgb("#1D3557"))) SD / MI sederajat],
            [#box(width: 21pt, height: 21pt, circle(radius: 10.5pt, fill: rgb("#457B9D"))) SMP / MTs sederajat],
            [#box(width: 21pt, height: 21pt, circle(radius: 10.5pt, fill: rgb("#E76F51"))) SMA / MA sederajat],
            [#box(width: 21pt, height: 21pt, circle(radius: 10.5pt, fill: rgb("#2A9D8F"))) PAUD / TK sederajat],
            [#box(width: 21pt, height: 21pt, circle(radius: 10.5pt, fill: rgb("#F4A261"))) Perguruan Tinggi],
            [#box(width: 21pt, height: 21pt, circle(radius: 10.5pt, fill: rgb("#8D99AE"))) Lainnya],
            grid.cell(colspan: 3, line(length: 100%, stroke: 0.5pt + rgb("#e2e8f0"))),
            grid.cell(colspan: 3, align(center, [
              #box(width: 21pt, height: 21pt, circle(radius: 10.5pt, fill: rgb("#1d154d"))) Lembaga Formal (Bulat)
              #h(3em)
              #box(width: 21pt, height: 21pt, rect(width: 21pt, height: 21pt, fill: rgb("#1d154d"))) Lembaga Non-Formal (Kotak)
            ]))
          )
        ]
      )
    ]
    #v(0.2em)

    Wilayah dominan berasal dari *Jawa Barat (33)*, diikuti oleh Jabodetabek (5) dan Jateng & DIY (3).
  ]

  #pop.column-box(heading: "Refleksi, Kesiapan & Penerapan")[
    Indeks relatif pemahaman paradigma, kemanfaatan yang dirasakan, serta kesiapan dan tingkat penerapan PKN oleh pimpinan di lapangan (skala diselaraskan ke persentase indeks relatif 0%-100%):
    
    #v(0.2em)
    #align(center)[
      #lq.diagram(
        width: 100%,
        height: 22cm,
        xlim: (0, 110),
        ylim: (-0.5, 12.5),
        xlabel: [Indeks Relatif Pemahaman, Manfaat & Kesiapan (0% - 100%)],
        xaxis: (ticks: ((0, "0%"), (20, "20%"), (40, "40%"), (60, "60%"), (80, "80%"), (100, "100%"))),
        yaxis: (ticks: likert-y-ticks, subticks: none),
        grid: (stroke: 0.5pt + rgb("#e2e8f0")),
        lq.hbar(likert-lengths, likert-positions, fill: likert-colors, width: 0.6),
        ..likert-annotations
      )
    ]
    
    #v(0.2em)
    #align(center)[
      #block(
        fill: rgb("#ffffff"),
        stroke: 1pt + rgb("#e2e8f0"),
        inset: 10pt,
        radius: 6pt,
        width: 95%,
        [
          #set text(size: 27pt)
          #grid(
            columns: (1fr, 1fr),
            gutter: 10pt,
            align: horizon + left,
            [#box(width: 21pt, height: 21pt, rect(width: 21pt, height: 21pt, fill: rgb("#457B9D"))) Manfaat yang Dirasakan (Q7, Skala 1-5)],
            [#box(width: 21pt, height: 21pt, rect(width: 21pt, height: 21pt, fill: rgb("#1D3557"))) Tujuan Pendidikan Islam (Q8 ke-1, Skala 1-5)],
            [#box(width: 21pt, height: 21pt, rect(width: 21pt, height: 21pt, fill: rgb("#2A9D8F"))) Paradigma Hakekat Anak (Q8 ke-2, Skala 1-5)],
            [#box(width: 21pt, height: 21pt, rect(width: 21pt, height: 21pt, fill: rgb("#F4A261"))) Tafsir & Observasi Bakat (Q9, Skala 1-5)],
            grid.cell(colspan: 2, align(center, [#box(width: 21pt, height: 21pt, rect(width: 21pt, height: 21pt, fill: rgb("#E76F51"))) Kesiapan & Penerapan Aksi (Q10-11, Skala 1-7)]))
          )
        ]
      )
    ]
    #v(0.2em)
  ]

  #pop.column-box(heading: "Suara Lapangan")[\
    Aspirasi dan harapan terbesar lembaga responden (write-in):\

    #v(0.3em)
    #grid(
      columns: (1fr, 1fr, 1fr),
      gutter: 10pt,
      block(
        fill: rgb("#f0f4ff"),
        stroke: 1.5pt + rgb("#1D3557"),
        radius: 10pt,
        inset: 10pt,
        width: 100%,
        [
          #text(fill: rgb("#1D3557"), size: 36pt, style: "italic")["Lahirnya generasi muda yang cerdas secara intelektual, serta matang secara spiritual dan emosional."]
        ]
      ),
      block(
        fill: rgb("#f0fbf8"),
        stroke: 1.5pt + rgb("#2A9D8F"),
        radius: 10pt,
        inset: 10pt,
        width: 100%,
        [
          #text(fill: rgb("#2A9D8F"), size: 36pt, style: "italic")["Terbentuknya ekosistem sekolah di mana adab dan sopan santun menjadi refleks alami anak-anak."]
        ]
      ),
      block(
        fill: rgb("#fff4f0"),
        stroke: 1.5pt + rgb("#E76F51"),
        radius: 10pt,
        inset: 10pt,
        width: 100%,
        [
          #text(fill: rgb("#E76F51"), size: 36pt, style: "italic")["Sinergi erat antara orang tua dan sekolah untuk mengembalikan pendidikan pada fitrah asalnya."]
        ]
      ),
    )

    #v(0.15em)
    #align(left)[
      #tag(rgb("#1D3557"), "Generasi Berkarakter",    "💡 ×8",  desc: none) #h(8pt)
      #tag(rgb("#2A9D8F"), "Ekosistem Adab",          "🌿 ×9",  desc: none) #h(8pt)
      #tag(rgb("#E76F51"), "Sinergi Sekolah-Rumah",   "🤝 ×6",  desc: none) #h(8pt)
      #tag(rgb("#457B9D"), "Fitrah & Bakat",          "⭐ ×3",  desc: none) #h(8pt)
      #tag(rgb("#F4A261"), "Keteladanan Orang Tua",   "🏠 ×7",  desc: none) #h(8pt)
      #tag(rgb("#8D99AE"), "Pendidikan Holistik",     "📚 ×1",  desc: none) #h(8pt)
      #tag(rgb("#2A9D8F"), "Spiritualitas & Adab",    "🕌 ×7",  desc: none)
    ]
    #v(0.2em)
  ]

  #colbreak()

  #pop.column-box(heading: "Tantangan Terbesar Penerapan PKN")[
    Analisis hambatan utama dalam implementasi kurikulum di sekolah (hijau/teal), sinergi pengasuhan di rumah (coral), serta aspirasi mandiri/write-in (slate):
    
    #v(0.3em)
    #block(
      width: 100%,
      stroke: 1.5pt + rgb("#e2e8f0"),
      inset: 15pt,
      radius: 8pt,
      fill: rgb("#f8fafc"),
      [
        #set text(size: 32pt)
        #grid(
          columns: (1fr,),
          gutter: 1.2em,
          [
            #text(weight: "bold", fill: rgb("#E76F51"), size: 40pt)[I. Pola Asuh & Orang Tua (Rumah)]
            #v(0.4em)
            #align(left)[
              #tag(rgb("#E76F51"), "Hutang Pengasuhan", "81.0%", desc: "[Karakter awal siswa di rumah]") #h(8pt)
              #tag(rgb("#E76F51"), "Ketidakselarasan Pola Asuh", "64.3%", desc: "[Sinergi rumah & sekolah]") #h(8pt)
              #tag(rgb("#E76F51"), "Kehadiran Orang Tua", "57.1%", desc: "[Partisipasi kelas parenting]") #h(8pt)
              #tag(rgb("#E76F51"), "Fokus Akademik", "50.0%", desc: "[Orang tua fokus nilai kognitif]") #h(8pt)
              #tag(rgb("#E76F51"), "Lepas Tanggung Jawab", "42.9%", desc: "[Pasrah pendidikan ke sekolah]")
            ]
          ],
          line(length: 100%, stroke: 0.5pt + rgb("#cbd5e1")),
          [
            #text(weight: "bold", fill: rgb("#2A9D8F"), size: 40pt)[II. Teknis & Metodologi (Guru & Sekolah)]
            #v(0.4em)
            #align(left)[
              #tag(rgb("#2A9D8F"), "Habit Guru", "42.9%", desc: "[Pola menghukum vs menyadarkan]") #h(8pt)
              #tag(rgb("#2A9D8F"), "Asesmen Bakat", "33.3%", desc: "[Keterbatasan observasi bakat]") #h(8pt)
              #tag(rgb("#2A9D8F"), "Referensi Modul", "21.4%", desc: "[Keterbatasan modul ajar PKN]")
            ]
          ],
          line(length: 100%, stroke: 0.5pt + rgb("#cbd5e1")),
          [
            #text(weight: "bold", fill: rgb("#457B9D"), size: 40pt)[III. Aspirasi Mandiri & Kebutuhan Khusus (Write-in)]
            #v(0.4em)
            #align(left)[
              #tag(rgb("#457B9D"), "Bakat & Projek", "Write-in", desc: "[Panduan projek sesuai bakat anak]") #h(8pt)
              #tag(rgb("#457B9D"), "Kebijakan Yayasan", "Write-in", desc: "[Musyawarah & konsolidasi internal]")
            ]
          ]
        )
      ]
    )
  ]

  #pop.column-box(heading: "Rekomendasi Strategis")[
    Empat prioritas aksi untuk memperkuat ekosistem implementasi PKN:

    #v(0.3em)
    #grid(
      columns: (1fr,),
      gutter: 16pt,
      block(
        fill: rgb("#1D3557").lighten(92%),
        stroke: 2pt + rgb("#1D3557"),
        radius: 10pt, inset: 20pt, width: 100%,
        [
          #text(size: 44pt, weight: "bold", fill: rgb("#1D3557"))[🎓 Intensifikasi Coaching]
          #v(0.25em)
          #text(size: 30pt, fill: rgb("#1D3557").darken(10%))[Penguatan kapasitas pendidik melalui pelatihan intensif dan komunitas belajar antar lembaga PKN.]
          #v(0.3em)
          #set list(spacing: 0.4em)
          #text(size: 30pt, fill: rgb("#1D3557").darken(15%))[
            - Coaching metodologi *"Bahasa Hati"* untuk guru inti
            - Temu diskusi berkala & *studi banding* antar pimpinan lembaga
            - *Peer learning* komunitas guru PKN lintas wilayah
          ]
          #v(0.25em)
          #stag(rgb("#1D3557"), "Bahasa Hati") #h(6pt)
          #stag(rgb("#1D3557"), "Guru Inti") #h(6pt)
          #stag(rgb("#1D3557"), "Peer Learning") #h(6pt)
          #stag(rgb("#1D3557"), "Temu Diskusi") #h(6pt)
          #stag(rgb("#1D3557"), "Kompetensi Pendidik")
        ]
      ),
      block(
        fill: rgb("#2A9D8F").lighten(92%),
        stroke: 2pt + rgb("#2A9D8F"),
        radius: 10pt, inset: 20pt, width: 100%,
        [
          #text(size: 44pt, weight: "bold", fill: rgb("#2A9D8F"))[📚 Referensi & Modul]
          #v(0.25em)
          #text(size: 30pt, fill: rgb("#2A9D8F").darken(10%))[Penyediaan sumber belajar terstruktur yang memudahkan guru menerapkan PKN secara konsisten di seluruh lembaga.]
          #v(0.3em)
          #set list(spacing: 0.4em)
          #text(size: 30pt, fill: rgb("#2A9D8F").darken(15%))[
            - *Modul ajar PKN* berbasis fitrah & adab untuk jenjang SD–SMA
            - *RPP* dan instrumen observasi bakat yang praktis
            - Konten digital edukatif *(YouTube, platform online)* antar lembaga
          ]
          #v(0.25em)
          #stag(rgb("#2A9D8F"), "Modul PKN") #h(6pt)
          #stag(rgb("#2A9D8F"), "RPP Fitrah") #h(6pt)
          #stag(rgb("#2A9D8F"), "Instrumen Bakat") #h(6pt)
          #stag(rgb("#2A9D8F"), "Digital Learning") #h(6pt)
          #stag(rgb("#2A9D8F"), "Referensi Ajar")
        ]
      ),
      block(
        fill: rgb("#E76F51").lighten(92%),
        stroke: 2pt + rgb("#E76F51"),
        radius: 10pt, inset: 20pt, width: 100%,
        [
          #text(size: 44pt, weight: "bold", fill: rgb("#E76F51"))[🏠 Program Parenting]
          #v(0.25em)
          #text(size: 30pt, fill: rgb("#E76F51").darken(10%))[Menyelaraskan pola asuh di rumah dengan nilai PKN melalui keterlibatan aktif dan terstruktur bersama orang tua.]
          #v(0.3em)
          #set list(spacing: 0.4em)
          #text(size: 30pt, fill: rgb("#E76F51").darken(15%))[
            - *Kelas parenting* dengan jadwal fleksibel & materi berbasis fitrah
            - Kesepakatan bersama *pengelolaan gadget & disiplin* di rumah
            - Reorientasi dari fokus *akademik kognitif* ke fitrah karakter anak
          ]
          #v(0.25em)
          #stag(rgb("#E76F51"), "Kelas Parenting") #h(6pt)
          #stag(rgb("#E76F51"), "Gadget & Disiplin") #h(6pt)
          #stag(rgb("#E76F51"), "Fitrah Karakter") #h(6pt)
          #stag(rgb("#E76F51"), "Sinergi Ortu") #h(6pt)
          #stag(rgb("#E76F51"), "Reorientasi Fokus")
        ]
      ),
      block(
        fill: rgb("#F4A261").lighten(92%),
        stroke: 2pt + rgb("#F4A261"),
        radius: 10pt, inset: 20pt, width: 100%,
        [
          #text(size: 44pt, weight: "bold", fill: rgb("#F4A261").darken(15%))[🌱 Program Siswa]
          #v(0.25em)
          #text(size: 30pt, fill: rgb("#F4A261").darken(25%))[Memperkuat ekosistem pembelajaran melalui program tematik berbasis bakat sebagai laboratorium PKN yang nyata bagi siswa.]
          #v(0.3em)
          #set list(spacing: 0.4em)
          #text(size: 30pt, fill: rgb("#F4A261").darken(30%))[
            - Pembelajaran *alamiah & kepedulian lingkungan* sebagai medium karakter
            - Program *kemandirian berbasis bakat* (ikhwan & akhwat)
            - *Projek bakat siswa* sebagai laboratorium PKN nyata di lapangan
          ]
          #v(0.25em)
          #stag(rgb("#F4A261").darken(10%), "Pembelajaran Alamiah") #h(6pt)
          #stag(rgb("#F4A261").darken(10%), "Kemandirian") #h(6pt)
          #stag(rgb("#F4A261").darken(10%), "Projek Bakat") #h(6pt)
          #stag(rgb("#F4A261").darken(10%), "Laboratorium PKN") #h(6pt)
          #stag(rgb("#F4A261").darken(10%), "Lingkungan Hidup")
        ]
      ),
    )
    #v(0.2em)
  ]


])

