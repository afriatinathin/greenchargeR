\name{prediksi_energi}
\alias{prediksi_energi}
\title{Memprediksi Kebutuhan Energi Bulan Berikutnya}
\description{
Fungsi ini digunakan untuk memprediksi kebutuhan energi bulan berikutnya berdasarkan rata-rata konsumsi energi harian.
}
\usage{
prediksi_energi(data, bulan)
}
\arguments{
\item{data}{Data frame transaksi pengisian daya.}
\item{bulan}{Periode bulan laporan dalam format "YYYY-MM".}
}
\value{
Data frame berisi rata-rata energi harian dan prediksi kebutuhan energi bulan berikutnya.
}
\examples{
prediksi_energi(transaksi, "2026-01")
}
