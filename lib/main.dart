import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const JortorShopApp());
}

class JortorShopApp extends StatelessWidget {
  const JortorShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Oopsie Daisy',
      theme: ThemeData(
        fontFamily: 'Madiosa',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const JortorShopPage(title: 'Oopsie Daisy'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class JortorShopPage extends StatefulWidget {
  const JortorShopPage({super.key, required this.title});

  final String title;

  @override
  State<JortorShopPage> createState() => _JortorShopPageState();
}

class _JortorShopPageState extends State<JortorShopPage> {
  final _priceController = TextEditingController();
  final _amountController = TextEditingController();
  final _moneyController = TextEditingController();

  double _total = 0;
  double _change = 0;

  @override
  void dispose() {
    _priceController.dispose();
    _amountController.dispose();
    _moneyController.dispose();
    super.dispose();
  }

  Widget _numberField({
    required TextEditingController controller,
    required String label,
  }) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          labelText: label,
        ),
      ),
    );
  }

  void _calculateTotal() {
    final price = double.tryParse(_priceController.text);
    final amount = double.tryParse(_amountController.text);

    if (price == null || amount == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter price and amount')),
      );
      return;
    }

    setState(() {
      _total = price * amount;
      _change = 0;
    });
  }

  void _calculateChange() {
    final money = double.tryParse(_moneyController.text);

    if (money == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter received money')),
      );
      return;
    }

    if (money < _total) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('money is not enough')));
      return;
    }

    setState(() {
      _change = money - _total;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF80D8C8),
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 18, 8, 14),
            child: Text(
              'Oppsie Daisy',
              style: TextStyle(
                fontSize: 36,
                color: Colors.blue.shade900,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          _numberField(controller: _priceController, label: 'price per item'),
          _numberField(controller: _amountController, label: 'amount of items'),
          Padding(
            padding: const EdgeInsets.all(8),
            child: ElevatedButton(
              onPressed: _calculateTotal,
              child: const Text('Calculate Total'),
            ),
          ),
          Text('total : ${_total.toStringAsFixed(0)} Baht'),
          _numberField(controller: _moneyController, label: 'get money'),
          Padding(
            padding: const EdgeInsets.all(8),
            child: ElevatedButton(
              onPressed: _calculateChange,
              child: const Text('Calculate Change'),
            ),
          ),
          Text('Change : ${_change.toStringAsFixed(0)} Baht'),
        ],
      ),
    );
  }
}
