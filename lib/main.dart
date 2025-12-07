import 'dart:async';

import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';

void main() {
  runApp(const WifiStatusApp());
}

class WifiStatusApp extends StatefulWidget {
  const WifiStatusApp({super.key});

  @override
  State<WifiStatusApp> createState() => _WifiStatusAppState();
}

class _WifiStatusAppState extends State<WifiStatusApp> {
  final Connectivity _connectivity = Connectivity();
  final NetworkInfo _networkInfo = NetworkInfo();

  String _status = "Desconectado";
  String? _lastSsidRaw;      // lo que devuelve el sistema
  String? _lastSsidClean;    // sin comillas

  StreamSubscription<List<ConnectivityResult>>? _sub;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    // 1) Pedir permisos de ubicación
    final perm = await Permission.locationWhenInUse.request();

    if (!perm.isGranted) {
      setState(() {
        _status = "Sin permiso de ubicación";
        _lastSsidRaw = null;
        _lastSsidClean = null;
      });
      return;
    }

    // 2) Escuchar cambios de conexión
    _sub = _connectivity.onConnectivityChanged.listen(
      (List<ConnectivityResult> results) {
        _updateStatusFromResults(results);
      },
    );

    // 3) Estado inicial
    final results = await _connectivity.checkConnectivity();
    await _updateStatusFromResults(results);
  }

  Future<void> _updateStatusFromResults(
      List<ConnectivityResult> results) async {
    if (!mounted) return;

    if (results.contains(ConnectivityResult.wifi)) {
      String? ssid = await _networkInfo.getWifiName();

      _lastSsidRaw = ssid; // para ver qué llega realmente

      if (ssid != null) {
        ssid = ssid.replaceAll('"', '');
      }
      _lastSsidClean = ssid;

      if (ssid == "WIFI-RAUL") {
        setState(() {
          _status = "Conectado a WIFI-RAUL";
        });
      } else {
        setState(() {
          _status = "Conectado a otra red WiFi";
        });
      }
    } else {
      setState(() {
        _status = "Desconectado";
        _lastSsidRaw = null;
        _lastSsidClean = null;
      });
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  // ===== Helpers visuales =====
  Color _statusColor() {
    switch (_status) {
      case "Conectado a WIFI-RAUL":
        return Colors.greenAccent;
      case "Conectado a otra red WiFi":
        return Colors.orangeAccent;
      case "Sin permiso de ubicación":
        return Colors.blueGrey;
      default:
        return Colors.redAccent;
    }
  }

  IconData _statusIcon() {
    switch (_status) {
      case "Conectado a WIFI-RAUL":
        return Icons.wifi;
      case "Conectado a otra red WiFi":
        return Icons.wifi_2_bar;
      case "Sin permiso de ubicación":
        return Icons.lock;
      default:
        return Icons.wifi_off;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _statusColor();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF020617),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Estado WiFi"),
          backgroundColor: const Color(0xFF020617),
          elevation: 0,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Monitoreo de conexión",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 24),

                // Tarjeta principal
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: LinearGradient(
                      colors: [
                        color.withOpacity(0.18),
                        color.withOpacity(0.42),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    border: Border.all(
                      color: color.withOpacity(0.8),
                      width: 1.6,
                    ),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 20,
                        spreadRadius: 1,
                        offset: const Offset(0, 10),
                        color: color.withOpacity(0.4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _statusIcon(),
                        size: 64,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _status,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Línea con el SSID
                      Column(
                        children: [
                          Text(
                            'SSID crudo: ${_lastSsidRaw ?? "<null>"}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.white54,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'SSID normalizado: ${_lastSsidClean ?? "<sin datos>"}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.white54,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                TextButton.icon(
                  onPressed: () async {
                    // re-chequear permisos + estado
                    await _start();
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text("Volver a comprobar"),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Prueba: conéctate / desconéctate de WIFI-RAUL\n"
                  "y mira cómo cambia el estado.\n"
                  "(Asegúrate de tener la Ubicación activada)",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: Colors.white54),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
