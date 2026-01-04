import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

class NetworkService extends ChangeNotifier {
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  
  List<ConnectivityResult> _connectionStatus = [ConnectivityResult.none];
  bool _isOnline = false;

  bool get isOnline => _isOnline;
  List<ConnectivityResult> get connectionStatus => _connectionStatus;

  NetworkService() {
    _initConnectivity();
    _connectivitySubscription = 
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }

  Future<void> _initConnectivity() async {
    try {
      final result = await _connectivity.checkConnectivity();
      _updateConnectionStatus(result);
    } catch (e) {
      debugPrint('Couldn\'t check connectivity status: $e');
    }
  }

  void _updateConnectionStatus(List<ConnectivityResult> result) {
    _connectionStatus = result;
    
    // Check if device is truly offline
    _isOnline = !result.contains(ConnectivityResult.none) ||
        result.contains(ConnectivityResult.mobile) ||
        result.contains(ConnectivityResult.wifi) ||
        result.contains(ConnectivityResult.ethernet) ||
        result.contains(ConnectivityResult.vpn) ||
        result.contains(ConnectivityResult.bluetooth) ||
        result.contains(ConnectivityResult.other);
    
    notifyListeners();
  }

  Future<bool> checkConnectivity() async {
    final result = await _connectivity.checkConnectivity();
    _updateConnectionStatus(result);
    return _isOnline;
  }

  String getNetworkStatusMessage() {
    if (!_isOnline) {
      return '✅ Device is offline - You can start the quiz';
    }

    List<String> activeConnections = [];
    
    if (_connectionStatus.contains(ConnectivityResult.mobile)) {
      activeConnections.add('Mobile Data');
    }
    if (_connectionStatus.contains(ConnectivityResult.wifi)) {
      activeConnections.add('Wi-Fi');
    }
    if (_connectionStatus.contains(ConnectivityResult.ethernet)) {
      activeConnections.add('Ethernet');
    }
    if (_connectionStatus.contains(ConnectivityResult.vpn)) {
      activeConnections.add('VPN');
    }
    if (_connectionStatus.contains(ConnectivityResult.bluetooth)) {
      activeConnections.add('Bluetooth');
    }

    if (activeConnections.isEmpty) {
      activeConnections.add('Internet');
    }

    return '❌ Please turn off ${activeConnections.join(', ')} to continue the quiz.';
  }

  List<String> getActiveConnections() {
    List<String> active = [];
    
    if (_connectionStatus.contains(ConnectivityResult.mobile)) {
      active.add('Mobile Data');
    }
    if (_connectionStatus.contains(ConnectivityResult.wifi)) {
      active.add('Wi-Fi');
    }
    if (_connectionStatus.contains(ConnectivityResult.ethernet)) {
      active.add('Ethernet/Hotspot');
    }
    if (_connectionStatus.contains(ConnectivityResult.vpn)) {
      active.add('VPN');
    }

    return active;
  }

  @override
  void dispose() {
    _connectivitySubscription?.cancel();
    super.dispose();
  }
}
