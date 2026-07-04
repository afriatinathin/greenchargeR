hitung_kpi <- function(data, bulan) {
  data$tanggal <- as.Date(data$tanggal)

  data_bulan <- data |>
    dplyr::filter(format(tanggal, "%Y-%m") == bulan)

  hasil <- data.frame(
    bulan = bulan,
    jumlah_transaksi = nrow(data_bulan),
    total_energi_kwh = sum(data_bulan$energi_kwh, na.rm = TRUE),
    total_pendapatan = sum(data_bulan$pendapatan, na.rm = TRUE),
    rata_rata_energi_kwh = mean(data_bulan$energi_kwh, na.rm = TRUE),
    rata_rata_pendapatan = mean(data_bulan$pendapatan, na.rm = TRUE)
  )

  return(hasil)
}


hitung_pemanfaatan_stasiun <- function(data, data_stasiun, bulan) {
  data$tanggal <- as.Date(data$tanggal)

  data_bulan <- data |>
    dplyr::filter(format(tanggal, "%Y-%m") == bulan)

  jumlah_hari <- dplyr::n_distinct(data_bulan$tanggal)

  hasil <- data_bulan |>
    dplyr::group_by(id_stasiun) |>
    dplyr::summarise(
      jumlah_transaksi = dplyr::n(),
      total_energi_kwh = sum(energi_kwh, na.rm = TRUE),
      total_durasi_menit = sum(durasi_menit, na.rm = TRUE),
      total_pendapatan = sum(pendapatan, na.rm = TRUE),
      .groups = "drop"
    ) |>
    dplyr::left_join(data_stasiun, by = "id_stasiun") |>
    dplyr::mutate(
      waktu_tersedia_menit = jumlah_charger * jumlah_hari * 24 * 60,
      tingkat_pemanfaatan_persen = round(
        total_durasi_menit / waktu_tersedia_menit * 100, 2
      )
    )

  return(hasil)
}


prediksi_energi <- function(data, bulan) {
  data$tanggal <- as.Date(data$tanggal)

  data_bulan <- data |>
    dplyr::filter(format(tanggal, "%Y-%m") == bulan)

  energi_harian <- data_bulan |>
    dplyr::group_by(tanggal) |>
    dplyr::summarise(
      total_energi_kwh = sum(energi_kwh, na.rm = TRUE),
      .groups = "drop"
    )

  rata_rata_harian <- mean(energi_harian$total_energi_kwh, na.rm = TRUE)
  prediksi_bulan_berikutnya <- rata_rata_harian * 30

  hasil <- data.frame(
    bulan_dasar = bulan,
    rata_rata_energi_harian_kwh = round(rata_rata_harian, 2),
    prediksi_energi_bulan_berikutnya_kwh = round(prediksi_bulan_berikutnya, 2)
  )

  return(hasil)
}
