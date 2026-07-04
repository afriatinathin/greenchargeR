\name{hitung_kpi}
\alias{hitung_kpi}
\title{Menghitung KPI Bulanan}
\description{
Fungsi ini digunakan untuk menghitung indikator kinerja utama bulanan PT Green Charge Indonesia.
}
\usage{
hitung_kpi(data, bulan)
}
\arguments{
\item{data}{Data frame transaksi pengisian daya.}
\item{bulan}{Periode bulan laporan dalam format "YYYY-MM".}
}
\value{
Data frame berisi jumlah transaksi, total energi, total pendapatan, rata-rata energi, dan rata-rata pendapatan.
}
\examples{
hitung_kpi(transaksi, "2026-01")
}
