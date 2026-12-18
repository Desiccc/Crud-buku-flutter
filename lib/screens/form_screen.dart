import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/buku.dart';

class FormScreen extends StatefulWidget {
  final Buku? buku;
  const FormScreen({super.key, this.buku});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _judul;
  late final TextEditingController _penulis;
  late final TextEditingController _penerbit;
  late final TextEditingController _tahun;
  late final TextEditingController _stok;

  bool get _edit => widget.buku != null;

  @override
  void initState() {
    super.initState();
    final b = widget.buku;
    _judul = TextEditingController(text: b?.judul ?? '');
    _penulis = TextEditingController(text: b?.penulis ?? '');
    _penerbit = TextEditingController(text: b?.penerbit ?? '');
    _tahun = TextEditingController(text: b?.tahun.toString() ?? '');
    _stok = TextEditingController(text: b?.stok.toString() ?? '');
  }

  @override
  void dispose() {
    _judul.dispose();
    _penulis.dispose();
    _penerbit.dispose();
    _tahun.dispose();
    _stok.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;
    final buku = Buku(
      id: widget.buku?.id,
      judul: _judul.text.trim(),
      penulis: _penulis.text.trim(),
      penerbit: _penerbit.text.trim(),
      tahun: int.parse(_tahun.text),
      stok: int.parse(_stok.text),
    );
    if (_edit) {
      await DatabaseHelper.instance.ubah(buku);
    } else {
      await DatabaseHelper.instance.tambah(buku);
    }
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  String? _wajib(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null;

  String? _angka(String? v) {
    if (v == null || v.trim().isEmpty) return 'Wajib diisi';
    if (int.tryParse(v) == null) return 'Harus berupa angka';
    return null;
  }

  Widget _field(String label, TextEditingController c,
      {String? Function(String?)? validator, bool number = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: c,
        keyboardType: number ? TextInputType.number : TextInputType.text,
        validator: validator ?? _wajib,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_edit ? 'Ubah Buku' : 'Tambah Buku')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _field('Judul Buku', _judul),
            _field('Penulis', _penulis),
            _field('Penerbit', _penerbit),
            _field('Tahun Terbit', _tahun, validator: _angka, number: true),
            _field('Stok', _stok, validator: _angka, number: true),
            FilledButton.icon(
              onPressed: _simpan,
              icon: const Icon(Icons.save),
              label: Text(_edit ? 'Perbarui' : 'Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
