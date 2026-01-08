<?php
/**
 * File: server_umkm_app/dashboard/summary.php
 * 
 * Endpoint untuk mengambil ringkasan dashboard (Modal & Laba)
 * 
 * Method: GET
 * Response: JSON
 * 
 * Expected Database Tables:
 * - modal (columns: id, jumlah, tanggal, keterangan)
 * - penjualan (columns: id, total, laba, tanggal)
 */

header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET');

// Include database connection
require_once '../koneksi.php';

try {
  // ===== QUERY UNTUK MODAL USAHA =====
  // Menghitung total modal yang telah diinvestasikan
  $modal_query = "SELECT COALESCE(SUM(jumlah), 0) as total_modal FROM modal";
  $modal_result = mysqli_query($koneksi, $modal_query);

  if (!$modal_result) {
    throw new Exception("Query modal gagal: " . mysqli_error($koneksi));
  }

  $modal_data = mysqli_fetch_assoc($modal_result);
  $total_modal = $modal_data['total_modal'] ?? 0;

  // ===== QUERY UNTUK LABA USAHA =====
  // Menghitung total laba dari semua penjualan
  $laba_query = "SELECT COALESCE(SUM(laba), 0) as total_laba FROM penjualan";
  $laba_result = mysqli_query($koneksi, $laba_query);

  if (!$laba_result) {
    throw new Exception("Query laba gagal: " . mysqli_error($koneksi));
  }

  $laba_data = mysqli_fetch_assoc($laba_result);
  $total_laba = $laba_data['total_laba'] ?? 0;

  // ===== RETURN RESPONSE SUCCESS =====
  http_response_code(200);
  echo json_encode([
    'success' => true,
    'data' => [
      'modal' => (string) $total_modal,
      'laba' => (string) $total_laba
    ],
    'message' => 'Data dashboard berhasil diambil'
  ]);

} catch (Exception $e) {
  // ===== RETURN RESPONSE ERROR =====
  http_response_code(500);
  echo json_encode([
    'success' => false,
    'data' => [
      'modal' => '0',
      'laba' => '0'
    ],
    'message' => 'Error: ' . $e->getMessage()
  ]);

} finally {
  if (isset($koneksi)) {
    mysqli_close($koneksi);
  }
}
?>