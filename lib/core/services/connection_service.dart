import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectionService {
  static final ConnectionService _instance = ConnectionService._internal();
  factory ConnectionService() => _instance;
  ConnectionService._internal();

  final Connectivity _connectivity = Connectivity();
  final StreamController<bool> _connectionChangeController =
      StreamController<bool>.broadcast();

  Stream<bool> get connectionChange => _connectionChangeController.stream;

  void initialize() {
    _connectivity.onConnectivityChanged.listen(_connectionChange);
    checkConnection();
  }

  void _connectionChange(List<ConnectivityResult> result) {
    checkConnection();
  }

  Future<bool> checkConnection() async {
    bool previousConnection = hasConnection;
    var connectivityResult = await _connectivity.checkConnectivity();
    bool connection = false;

    // Check if any result indicates a connection (not none)
    if (!connectivityResult.contains(ConnectivityResult.none)) {
      connection = true;
    }

    if (previousConnection != connection) {
      hasConnection = connection;
      _connectionChangeController.add(connection);
    }
    return connection;
  }

  bool hasConnection = true;

  void dispose() {
    _connectionChangeController.close();
  }
}
