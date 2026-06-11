import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      primaryColor: Colors.indigo,
      hintColor: Colors.indigoAccent,
      fontFamily: 'sans-serif',
    ),
    home: LandingPage(),
  ));
}

// --- MODEL DATA PRODUK ---
class Produk {
  final String nama;
  final String deskripsi;
  final int harga;
  final IconData ikon;
  final Color warna;

  Produk({
    required this.nama,
    required this.deskripsi,
    required this.harga,
    required this.ikon,
    required this.warna,
  });
}

// --- 1. HALAMAN LANDING (TAMPILAN AWAL) ---
class LandingPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.indigo.shade900, Colors.indigo.shade500],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
              ),
              child: Icon(Icons.school, size: 80, color: Colors.indigo.shade900),
            ),
            SizedBox(height: 30),
            Text(
              "AKADEMIK STORE",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 2),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
              child: Text(
                "Solusi perlengkapan kuliah terbaik untuk masa depan gemilang.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.white70),
              ),
            ),
            SizedBox(height: 50),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.indigo.shade900,
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: StadiumBorder(),
                elevation: 5,
              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => KatalogPage()));
              },
              child: Text("MULAI BELANJA", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}

// --- 2. HALAMAN KATALOG (LIHAT BARANG) ---
class KatalogPage extends StatefulWidget {
  @override
  _KatalogPageState createState() => _KatalogPageState();
}

class _KatalogPageState extends State<KatalogPage> {
  final List<Produk> daftarProduk = [
    Produk(nama: "Buku Catatan A5", deskripsi: "100 lembar, Hardcover", harga: 25000, ikon: Icons.book, warna: Colors.orange),
    Produk(nama: "Paket Pen Gel", deskripsi: "Isi 3 warna (Hitam, Biru, Merah)", harga: 15000, ikon: Icons.edit, warna: Colors.blue),
    Produk(nama: "Stabilo Aesthetic", deskripsi: "Warna Pastel, Isi 6 pcs", harga: 45000, ikon: Icons.format_color_fill, warna: Colors.pink),
    Produk(nama: "Kalkulator Sains", deskripsi: "Lengkap dengan fungsi Log & Sin", harga: 25000, ikon: Icons.calculate, warna: Colors.teal),
    Produk(nama: "Sticky Notes", deskripsi: "Warna-warni, 500 lembar", harga: 12000, ikon: Icons.note, warna: Colors.yellow.shade700),
    Produk(nama: "Tas Laptop", deskripsi: "Anti air, muat ukuran 14 inch", harga: 150000, ikon: Icons.laptop, warna: Colors.grey),
  ];

  List<Produk> keranjang = [];

  void tambahKeKeranjang(Produk p) {
    setState(() {
      keranjang.add(p);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${p.nama} dimasukkan ke keranjang"),
        duration: Duration(seconds: 1),
        backgroundColor: Colors.indigo,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Akademik Store"),
        backgroundColor: Colors.indigo.shade900,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => CheckoutPage(keranjang: keranjang)));
                },
              ),
              if (keranjang.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: CircleAvatar(
                    radius: 8,
                    backgroundColor: Colors.red,
                    child: Text(keranjang.length.toString(), style: TextStyle(fontSize: 10, color: Colors.white)),
                  ),
                )
            ],
          )
        ],
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(15),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
        ),
        itemCount: daftarProduk.length,
        itemBuilder: (context, index) {
          final produk = daftarProduk[index];
          return Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(produk.ikon, size: 60, color: produk.warna),
                SizedBox(height: 10),
                Text(produk.nama, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(produk.deskripsi, textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.grey)),
                SizedBox(height: 10),
                Text("Rp ${produk.harga}", style: TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, shape: StadiumBorder()),
                  onPressed: () => tambahKeKeranjang(produk),
                  child: Text("Beli", style: TextStyle(color: Colors.white)),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}

// --- 3. HALAMAN CHECKOUT (PEMBELIAN) ---
class CheckoutPage extends StatefulWidget {
  final List<Produk> keranjang;
  CheckoutPage({required this.keranjang});

  @override
  _CheckoutPageState createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  bool isLoading = false;

  void prosesPembayaran() {
    setState(() => isLoading = true);

    // Simulasi loading 2 detik seolah-olah sedang bayar
    Future.delayed(Duration(seconds: 2), () {
      setState(() => isLoading = false);
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Column(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 80),
              SizedBox(height: 10),
              Text("Pembayaran Sukses"),
            ],
          ),
          content: Text("Terima kasih sudah belanja di Akademik Store!", textAlign: TextAlign.center),
          actions: [
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.pop(context); // Tutup dialog
                  Navigator.pop(context); // Kembali ke katalog
                },
                child: Text("KEMBALI KE TOKO", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            )
          ],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    int total = widget.keranjang.fold(0, (sum, item) => sum + item.harga);

    return Scaffold(
      appBar: AppBar(title: Text("Ringkasan Belanja"), backgroundColor: Colors.indigo.shade900),
      body: widget.keranjang.isEmpty
          ? Center(child: Text("Keranjang kosong"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: widget.keranjang.length,
                    itemBuilder: (context, i) => ListTile(
                      leading: Icon(widget.keranjang[i].ikon, color: widget.keranjang[i].warna),
                      title: Text(widget.keranjang[i].nama),
                      trailing: Text("Rp ${widget.keranjang[i].harga}"),
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Total Pembayaran:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text("Rp $total", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.indigo)),
                        ],
                      ),
                      SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.green, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                          onPressed: isLoading ? null : prosesPembayaran,
                          child: isLoading
                              ? CircularProgressIndicator(color: Colors.white)
                              : Text("BAYAR SEKARANG", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
    );
  }
}
