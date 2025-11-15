import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculatrice',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const Calculator(),
    );
  }
}

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String _display = '0';
  String _previousValue = '';
  String _operation = '';
  bool _waitingForOperand = false;

  void _inputNumber(String number) {
    setState(() {
      if (_waitingForOperand) {
        _display = number;
        _waitingForOperand = false;
      } else {
        _display = _display == '0' ? number : _display + number;
      }
    });
  }

  void _inputOperation(String nextOperation) {
    double inputValue = double.parse(_display);

    if (_previousValue.isEmpty) {
      _previousValue = _display;
    } else if (_operation.isNotEmpty) {
      double previousValue = double.parse(_previousValue);
      double result = _calculate(previousValue, inputValue, _operation);

      setState(() {
        _display = result.toString();
        _previousValue = _display;
      });
    }

    setState(() {
      _waitingForOperand = true;
      _operation = nextOperation;
    });
  }

  double _calculate(
    double firstOperand,
    double secondOperand,
    String operation,
  ) {
    switch (operation) {
      case '+':
        return firstOperand + secondOperand;
      case '-':
        return firstOperand - secondOperand;
      case '×':
        return firstOperand * secondOperand;
      case '÷':
        return secondOperand != 0 ? firstOperand / secondOperand : 0;
      default:
        return secondOperand;
    }
  }

  void _performCalculation() {
    if (_operation.isNotEmpty && _previousValue.isNotEmpty) {
      double inputValue = double.parse(_display);
      double previousValue = double.parse(_previousValue);
      double result = _calculate(previousValue, inputValue, _operation);

      setState(() {
        _display = result.toString();
        _previousValue = '';
        _operation = '';
        _waitingForOperand = true;
      });
    }
  }

  void _clear() {
    setState(() {
      _display = '0';
      _previousValue = '';
      _operation = '';
      _waitingForOperand = false;
    });
  }

  void _clearEntry() {
    setState(() {
      _display = '0';
    });
  }

  void _inputDecimal() {
    if (_waitingForOperand) {
      _display = '0.';
      _waitingForOperand = false;
    } else if (!_display.contains('.')) {
      _display = _display + '.';
    }
    setState(() {});
  }

  Widget _buildButton(
    String text, {
    Color? color,
    Color? textColor,
    VoidCallback? onPressed,
  }) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(4),
        child: Material(
          color: color ?? Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(12),
            splashColor: Colors.white.withOpacity(0.3),
            highlightColor: Colors.white.withOpacity(0.1),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: textColor ?? Colors.black,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          'Calculatrice',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Écran d'affichage
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _display,
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w300,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
            ),
          ),
          // Boutons
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  // Première ligne: C, CE, ÷
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton(
                          'C',
                          color: Colors.grey[600],
                          textColor: Colors.white,
                          onPressed: _clear,
                        ),
                        _buildButton(
                          'CE',
                          color: Colors.grey[600],
                          textColor: Colors.white,
                          onPressed: _clearEntry,
                        ),
                        _buildButton(
                          '÷',
                          color: Colors.orange,
                          textColor: Colors.white,
                          onPressed: () => _inputOperation('÷'),
                        ),
                      ],
                    ),
                  ),
                  // Deuxième ligne: 7, 8, 9, ×
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('7', onPressed: () => _inputNumber('7')),
                        _buildButton('8', onPressed: () => _inputNumber('8')),
                        _buildButton('9', onPressed: () => _inputNumber('9')),
                        _buildButton(
                          '×',
                          color: Colors.orange,
                          textColor: Colors.white,
                          onPressed: () => _inputOperation('×'),
                        ),
                      ],
                    ),
                  ),
                  // Troisième ligne: 4, 5, 6, -
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('4', onPressed: () => _inputNumber('4')),
                        _buildButton('5', onPressed: () => _inputNumber('5')),
                        _buildButton('6', onPressed: () => _inputNumber('6')),
                        _buildButton(
                          '-',
                          color: Colors.orange,
                          textColor: Colors.white,
                          onPressed: () => _inputOperation('-'),
                        ),
                      ],
                    ),
                  ),
                  // Quatrième ligne: 1, 2, 3, +
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('1', onPressed: () => _inputNumber('1')),
                        _buildButton('2', onPressed: () => _inputNumber('2')),
                        _buildButton('3', onPressed: () => _inputNumber('3')),
                        _buildButton(
                          '+',
                          color: Colors.orange,
                          textColor: Colors.white,
                          onPressed: () => _inputOperation('+'),
                        ),
                      ],
                    ),
                  ),
                  // Cinquième ligne: 0, ., =
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Container(
                            margin: const EdgeInsets.all(4),
                            child: Material(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(12),
                              child: InkWell(
                                onTap: () => _inputNumber('0'),
                                borderRadius: BorderRadius.circular(12),
                                splashColor: Colors.white.withOpacity(0.3),
                                highlightColor: Colors.white.withOpacity(0.1),
                                child: Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Center(
                                    child: Text(
                                      '0',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        _buildButton('.', onPressed: _inputDecimal),
                        _buildButton(
                          '=',
                          color: Colors.orange,
                          textColor: Colors.white,
                          onPressed: _performCalculation,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
