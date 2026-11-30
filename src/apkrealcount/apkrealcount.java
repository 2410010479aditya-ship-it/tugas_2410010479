package apkrealcount;

public class apkrealcount {

    public static void main(String[] args) {
        crud obj = new crud();

        // Uji Simpan Data
        obj.simpanPilihan("P06", "6", "Paslon Nomor 6", "510");

        // Uji Ubah Data
        obj.ubahPilihan("P06", "6", "Paslon Nomor 6 (Revisi)", "550");

        // Uji Tampil Data (ResultSet)
        obj.tampilPilihan();

        // Uji Hapus Data
        // obj.deletePilihan("P06");
    }
}