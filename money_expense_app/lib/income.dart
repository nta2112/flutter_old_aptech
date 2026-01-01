import 'package:flutter/material.dart';
import 'api_service.dart';

class IncomeScreen extends StatefulWidget {
  final Function updateData; // Hàm callback để cập nhật dữ liệu từ API

  IncomeScreen({required this.updateData});

  @override
  _IncomeScreenState createState() => _IncomeScreenState();
}

class _IncomeScreenState extends State<IncomeScreen> {
  final TextEditingController _amountController = TextEditingController();
  String? _selectedSource;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Màn hình thu nhập'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextField(
                controller: _amountController,
                decoration: InputDecoration(labelText: 'Số tiền thu nhập'),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 20),
              DropdownButton<String>(
                value: _selectedSource,
                hint: Text('Chọn nguồn thu'),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedSource = newValue;
                  });
                },
                items: <String>['Lương', 'Thưởng', 'Bán hàng', 'Khác']
                    .map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  _saveIncomeData();
                },
                child: Text('Lưu'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _saveIncomeData() async {
    final double amount = double.tryParse(_amountController.text) ?? 0;

    if (amount <= 0 || _selectedSource == null) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Lỗi'),
            content: Text('Vui lòng nhập đầy đủ thông tin'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('OK'),
              ),
            ],
          );
        },
      );
      return;
    }

    try {
      await ApiService.updateIncomeData(amount, _selectedSource!);
      widget.updateData(); // Gọi hàm callback để cập nhật dữ liệu từ API
      Navigator.pop(context); // Quay lại màn hình chính sau khi lưu dữ liệu thành công
    } catch (e) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Lỗi'),
            content: Text('Đã có lỗi xảy ra. Vui lòng thử lại sau.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('OK'),
              ),
            ],
          );
        },
      );
    }
  }
}
