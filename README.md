# Tugas Rutin 3 - Kalkulator IP Semester

## Identitas
- Nama: Andly Sofian Hasugian
- NIM: 4243250044
- Kelas: PSIK24C

## Hasil Pengujian
![Tangkapan layar program](screenshot/Screenshot%202026-12-07%20185618.png)

## Uraian Singkat
Program ini memanfaatkan higher-order function pada proses pengolahan KHS. Di dalam fungsi `hitungIp`, operasi `fold` dipakai untuk mengakumulasi jumlah SKS sekaligus total hasil perkalian SKS dengan bobot nilai. Dari kedua akumulasi tersebut, nilai IP dapat dihitung secara ringkas.

Pada fungsi `cetakKhs`, perintah `where` menyaring mata kuliah yang mempunyai bobot kurang dari 2. Hasil penyaringan kemudian diproses dengan `map` untuk mengambil nama mata kuliah saja. Selain itu, proses pengurutan KHS dilakukan oleh `sort` melalui fungsi pembanding anonim sebagai parameter. Urutannya disusun berdasarkan bobot nilai tertinggi hingga terendah.

Untuk mencegah input yang tidak sesuai, `validasiSks` dan `validasiNilai` mengirimkan `FormatException` ketika SKS berada di luar rentang 1-6 atau nilai tidak termasuk A-E. Pengecekan tersebut ditangani pada alur `main` menggunakan `try/on FormatException`, sehingga input yang bermasalah dapat dilewati tanpa menghentikan program. Dengan pemisahan ini, fungsi validasi fokus pada pemeriksaan data, sementara penampilan pesan kepada pengguna dikelola terpusat.

## Penggunaan AI
Saya menggunakan Claude sebagai bahan pendukung untuk memahami alur penyelesaian tugas dan menyusun rancangan awal README. Setelah itu, tulisan disesuaikan sendiri. Seluruh proses menjalankan aplikasi, melakukan pengujian, membaca alur program, serta memahami implementasi kode dikerjakan secara mandiri.
