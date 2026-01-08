# management_umkm_app

A new Flutter project.


==============================================
 TABEL TRANSAKSI
==============================================
CREATE TABLE transaksi (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tanggal DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(15,2) NOT NULL,
    laba DECIMAL(15,2) NOT NULL
) ENGINE=InnoDB;



==============================================
 TABEL DETAIL TRANSAKSI
==============================================
CREATE TABLE detail_transaksi (
    id INT AUTO_INCREMENT PRIMARY KEY,
    transaksi_id INT NOT NULL,
    barang_id INT NOT NULL,
    jumlah INT NOT NULL,
    harga DECIMAL(15,2) NOT NULL,
    subtotal DECIMAL(15,2) NOT NULL,
    laba DECIMAL(15,2) NOT NULL,

    CONSTRAINT fk_transaksi
        FOREIGN KEY (transaksi_id)
        REFERENCES transaksi(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_barang
        FOREIGN KEY (barang_id)
        REFERENCES barang(id)
        ON DELETE RESTRICT
) ENGINE=InnoDB;
