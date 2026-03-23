class OperatorRuntimeState {
  const OperatorRuntimeState({
    required this.isConnected,
    required this.latencyMs,
    this.lastPacket,
    this.lastUpdatedAt,
  });

  final bool isConnected;
  final int latencyMs;
  final String? lastPacket;
  final DateTime? lastUpdatedAt;

  factory OperatorRuntimeState.initial() {
    return const OperatorRuntimeState(
      isConnected: true,
      latencyMs: 0,
    );
  }

  OperatorRuntimeState copyWith({
    bool? isConnected,
    int? latencyMs,
    String? lastPacket,
    DateTime? lastUpdatedAt,
  }) {
    return OperatorRuntimeState(
      isConnected: isConnected ?? this.isConnected,
      latencyMs: latencyMs ?? this.latencyMs,
      lastPacket: lastPacket ?? this.lastPacket,
      lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
    );
  }
}
