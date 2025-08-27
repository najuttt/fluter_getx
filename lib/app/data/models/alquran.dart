class AlquranModel {
    String? arti;
    String? asma;
    int? ayat;
    String? nama;
    String? type;
    String? urut;
    String? audio;
    String? nomor;
    String? rukuk;
    String? keterangan;

    AlquranModel({
        this.arti,
        this.asma,
        this.ayat,
        this.nama,
        this.type,
        this.urut,
        this.audio,
        this.nomor,
        this.rukuk,
        this.keterangan,
    });

    factory AlquranModel.fromJson(Map<String, dynamic> json) => AlquranModel(
        arti: json["arti"],
        asma: json["asma"],
        ayat: json["ayat"],
        nama: json["nama"],
        type: json["type"],
        urut: json["urut"],
        audio: json["audio"],
        nomor: json["nomor"],
        rukuk: json["rukuk"],
        keterangan: json["keterangan"],
    );

}
