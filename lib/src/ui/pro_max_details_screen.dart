import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_libserialport/flutter_libserialport.dart';
import '../constants/enums.dart';
import '../constants/pro_max_commands.dart';
import '../constants/pro_max_protocol.dart';
import '../constants/treadmill_values.dart';

class ProMaxDetailsScreen extends StatefulWidget {
  final SerialPort portName;
  const ProMaxDetailsScreen({
    required this.portName,
    Key? key,
  }) : super(key: key);

  @override
  State<ProMaxDetailsScreen> createState() => _PortDetailsScreenState();
}

class _PortDetailsScreenState extends State<ProMaxDetailsScreen> {
  String? response;
  late final SerialPort port;
  StreamSubscription<Uint8List>? subscription;

  @override
  void initState() {
    super.initState();

    port = widget.portName;

    AppLifecycleListener(
      onInactive: () => port.close(),
      onResume: () => port.openReadWrite(),
    );

    _initializePort();
  }

  @override
  void dispose() {
    port.close();
    port.dispose();
    subscription?.cancel();
    subscription = null;
    super.dispose();
  }

  void _initializePort() {
    if (port.isOpen) return;

    port.openReadWrite();

    port.config = SerialPortConfig()
      ..baudRate = 9600
      ..bits = 8
      ..stopBits = 1
      ..parity = SerialPortParity.none
      ..setFlowControl(SerialPortFlowControl.none);

    _listenToPort();
  }

  void _listenToPort() {
    SerialPortReader reader = SerialPortReader(port);

    subscription = reader.stream.listen((data) {
      setState(() {
        response = data.map((b) => b.toRadixString(16).padLeft(2, '0')).join(' ');
      });
    });
  }

  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Center(
        child: Column(
          children: [
            const SizedBox(height: 10),
            Text(
              '${widget.portName.name} Control Panel',
              style: const TextStyle(
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _initializePort,
                  child: const Text('Initialize Port'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: _start,
                  child: const Text('START'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: _stop,
                  child: const Text('STOP'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: () => _reservedCommand(TreadmillCommands.verifyError),
                  child: const Text('Verify Error'),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => RM6T6Protocol.sendCommand(
                      value: 1, commandType: WriteCommandType.speed
                  ),
                  child: const Text('Speed 01'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: () => RM6T6Protocol.sendCommand(
                      value: 2, commandType: WriteCommandType.speed
                  ),
                  child: const Text('Speed 02'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: () => RM6T6Protocol.sendCommand(
                      value: 3, commandType: WriteCommandType.speed
                  ),
                  child: const Text('Speed 03'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: () => RM6T6Protocol.sendCommand(
                      value: 4, commandType: WriteCommandType.speed
                  ),
                  child: const Text('Speed 04'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: () => RM6T6Protocol.sendCommand(
                      value: 5, commandType: WriteCommandType.speed
                  ),
                  child: const Text('Speed 05'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: () => RM6T6Protocol.sendCommand(
                    value: 6, commandType: WriteCommandType.speed
                  ),
                  child: const Text('Speed 06'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: () => RM6T6Protocol.sendCommand(
                    value: 7, commandType: WriteCommandType.speed
                  ),
                  child: const Text('Speed 07'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: () => RM6T6Protocol.sendCommand(
                    value: 8, commandType: WriteCommandType.speed
                  ),
                  child: const Text('Speed 08'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: () => RM6T6Protocol.sendCommand(
                    value: 9, commandType: WriteCommandType.speed
                  ),
                  child: const Text('Speed 09'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: () => RM6T6Protocol.sendCommand(
                    value: 10, commandType: WriteCommandType.speed
                  ),
                  child: const Text('Speed 10'),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => RM6T6Protocol.sendCommand(
                    value: 1, commandType: WriteCommandType.inclination
                  ),
                  child: const Text('Inclination 01'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: () => RM6T6Protocol.sendCommand(
                    value: 2, commandType: WriteCommandType.inclination
                  ),
                  child: const Text('Inclination 02'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: () => RM6T6Protocol.sendCommand(
                    value: 3, commandType: WriteCommandType.inclination
                  ),
                  child: const Text('Inclination 03'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: () => RM6T6Protocol.sendCommand(
                    value: 4, commandType: WriteCommandType.inclination
                  ),
                  child: const Text('Inclination 04'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: () => RM6T6Protocol.sendCommand(
                      value: 5, commandType: WriteCommandType.inclination
                  ),
                  child: const Text('Inclination 05'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: () => RM6T6Protocol.sendCommand(
                      value: 6, commandType: WriteCommandType.inclination
                  ),
                  child: const Text('Inclination 06'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: () => RM6T6Protocol.sendCommand(
                      value: 7, commandType: WriteCommandType.inclination
                  ),
                  child: const Text('Inclination 07'),
                ),
                const SizedBox(width: 30),
                ElevatedButton(
                  onPressed: () => RM6T6Protocol.sendCommand(
                      value: 8, commandType: WriteCommandType.inclination
                  ),
                  child: const Text('Inclination 08'),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    const Text(
                      'LAST COMMAND:',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    ValueListenableBuilder<String>(
                      valueListenable: TreadmillValues.instance.lastCommandSent,
                      builder: (context, lastCommand, _) => Text(
                        lastCommand,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    const Text(
                      'LAST RESPONSE:',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    Text(
                      '$response',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Divider(),
          ],
        ),
      ),
    );
  }

  // envia o START e, se a esteira estiver parada, já envia a velocidade 01
  Future<void> _start() async {
    final bool isStopped = TreadmillValues.instance.speed.value == 0;
    await _reservedCommand(TreadmillCommands.initialize);
    if (isStopped) {
      // pequena pausa para o inversor processar o START antes do próximo comando
      await Future.delayed(const Duration(milliseconds: 200));
      await RM6T6Protocol.sendCommand(
          value: 1, commandType: WriteCommandType.speed);
    }
  }

  // envia o STOP e zera a velocidade exibida
  Future<void> _stop() async {
    await _reservedCommand(TreadmillCommands.stop0x00);
    TreadmillValues.instance.setSpeed(0);
  }

  Future<void> _reservedCommand(command) async {
    // garante que a porta esteja aberta caso tenha sido fechada (ex.: app inativo)
    _initializePort();
    port.write(Uint8List.fromList(command));
    TreadmillValues.instance.setLastCommandSent(
        command.map((b) => b.toRadixString(16).padLeft(2, '0')).join(' '));
  }
}
