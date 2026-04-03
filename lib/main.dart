import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';

void main() => runApp(TaretUygulamasi());

class TaretUygulamasi extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(title: Text("Taret Kontrol Paneli"), backgroundColor: Colors.red),
        body: Center(child: AtesButonu()),
      ),
    );
  }
}

class AtesButonu extends StatelessWidget {
  void atesEmriGonder() async {
    String pcIP = "172.20.10.3";
    int port = 5005;

    try {
      RawDatagramSocket.bind(InternetAddress.anyIPv4, 0).then((socket) {
        socket.send(Uint8List.fromList("FIRE".codeUnits), InternetAddress(pcIP), port);
        print("Ates paketi gonderildi!");
        socket.close();
      });
    } catch (e) {
      print("Hata: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: atesEmriGonder,
      child: Container(
        width: 250,
        height: 250,
        decoration: BoxDecoration(
          color: Colors.red,
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Colors.redAccent, blurRadius: 30)],
        ),
        child: Center(
          child: Text("ATES ET", style: TextStyle(color: Colors.white, fontSize: 35, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}