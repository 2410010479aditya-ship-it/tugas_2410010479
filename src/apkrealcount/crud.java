package apkrealcount;

import java.sql.Connection;
import java.sql.Driver;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import javax.swing.JOptionPane;

public class crud {

    private Connection koneksi;
    private String user = "root";
    private String pass = "";
    private String database = "jdbc:mysql://localhost/aplikasi_real_count";

    public crud() {
        try {
            Driver driverku = new com.mysql.jdbc.Driver();
            DriverManager.registerDriver(driverku);
            this.koneksi = DriverManager.getConnection(this.database, this.user, this.pass);
            System.out.println("Database berhasil dihubungkan");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, e.getMessage());
        }
    }

    // Cek duplikasi Primary Key bertipe String (pilihan_id varchar(20))
    public boolean duplikatKey(String tabel, String primaryKey, String isi) {
        boolean hasil = false;
        try {
            Statement sts = this.koneksi.createStatement();
            ResultSet rs = sts.executeQuery("SELECT * FROM " + tabel + " WHERE " + primaryKey + " = '" + isi + "'");
            hasil = rs.next();
            rs.close();
            sts.close();
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, e.getMessage());
        }
        return hasil;
    }

    // 1. SIMPAN DATA (PreparedStatement + Validasi Duplikat)
    public void simpanPilihan(String id, String noUrut, String namaPilihan, String jumlahSuara) {
        try {
            if (duplikatKey("pilihan", "pilihan_id", id)) {
                JOptionPane.showMessageDialog(null, "ID Pilihan sudah terdaftar!");
            } else {
                String sqlSimpan = "INSERT INTO pilihan (pilihan_id, no_urut, nama_pilihan, jumlah_suara) VALUES (?, ?, ?, ?)";
                PreparedStatement perintah = this.koneksi.prepareStatement(sqlSimpan);
                perintah.setString(1, id);
                perintah.setString(2, noUrut);
                perintah.setString(3, namaPilihan);
                perintah.setString(4, jumlahSuara);
                perintah.executeUpdate();
                perintah.close();
                JOptionPane.showMessageDialog(null, "Data berhasil disimpan");
            }
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, e.getMessage());
        }
    }

    // Alias jika pemanggilan dari form menggunakan nama simpanPilihanPreparedStatement
    public void simpanPilihanPreparedStatement(String id, String noUrut, String namaPilihan, String jumlahSuara) {
        simpanPilihan(id, noUrut, namaPilihan, jumlahSuara);
    }

    // Simpan menggunakan Statement
    public void simpanPilihanStatement(String id, String noUrut, String namaPilihan, String jumlahSuara) {
        try {
            if (duplikatKey("pilihan", "pilihan_id", id)) {
                JOptionPane.showMessageDialog(null, "ID Pilihan sudah terdaftar!");
            } else {
                String SQL = "INSERT INTO pilihan (pilihan_id, no_urut, nama_pilihan, jumlah_suara) VALUES('"
                        + id + "','" + noUrut + "','" + namaPilihan + "','" + jumlahSuara + "')";
                Statement perintah = this.koneksi.createStatement();

                perintah.executeUpdate(SQL);
                perintah.close();
                JOptionPane.showMessageDialog(null, "Data berhasil disimpan");
            }
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, e.getMessage());
        }
    }

    // 2. UBAH DATA (PreparedStatement)
    public void ubahPilihan(String id, String noUrut, String namaPilihan, String jumlahSuara) {
        try {
            String sqlUbah = "UPDATE pilihan SET no_urut=?, nama_pilihan=?, jumlah_suara=? WHERE pilihan_id=?";
            PreparedStatement perintah = this.koneksi.prepareStatement(sqlUbah);
            perintah.setString(1, noUrut);
            perintah.setString(2, namaPilihan);
            perintah.setString(3, jumlahSuara);
            perintah.setString(4, id);
            perintah.executeUpdate();
            perintah.close();
            JOptionPane.showMessageDialog(null, "Data berhasil diubah");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, e.getMessage());
        }
    }

    // 3. HAPUS DATA (PreparedStatement)
    public void deletePilihan(String id) {
        try {
            String sqlHapus = "DELETE FROM pilihan WHERE pilihan_id=?";
            PreparedStatement perintah = this.koneksi.prepareStatement(sqlHapus);
            perintah.setString(1, id);
            perintah.executeUpdate();
            perintah.close();
            JOptionPane.showMessageDialog(null, "Data berhasil dihapus");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, e.getMessage());
        }
    }

    // 4. TAMPIL DATA KE CONSOLE (ResultSet)
    public void tampilPilihan() {
        try {
            Statement stmt = this.koneksi.createStatement();
            ResultSet hasil = stmt.executeQuery("SELECT * FROM pilihan");
            while (hasil.next()) {
                String id = hasil.getString("pilihan_id");
                String noUrut = hasil.getString("no_urut");
                String nama = hasil.getString("nama_pilihan");
                String suara = hasil.getString("jumlah_suara");
                System.out.println(id + " | " + noUrut + " | " + nama + " | " + suara);
            }
            hasil.close();
            stmt.close();
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, e.getMessage());
        }
    }
}