import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:money_expense_app/custom_drawer.dart';
import 'package:money_expense_app/income.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String accountBalance = '';
  List<String> transactions = [];
  bool isLoading = true; // Biến để xác định xem có đang tải dữ liệu hay không

  @override
  void initState() {
    super.initState();
    _loadDataFromAPI();
  }

  // Hàm để load dữ liệu từ API
  Future<void> _loadDataFromAPI() async {
    // Gọi API để lấy dữ liệu tài khoản
    print('đến đây');
    await  fetchAccountInfo(); // Đây là ví dụ, bạn cần thay thế bằng hàm thực tế của bạn
    // Gọi API để lấy danh sách giao dịch
    await fetchTransactions();
  }

  Future<void> fetchAccountInfo() async {
    final Uri apiUrl = Uri.parse('https://example.com/api/account');
    
    try {
      final response = await http.get(apiUrl);
      if (response.statusCode == 200) {
        final dynamic data = json.decode(response.body);
        setState(() {
          accountBalance = data['balance'].toString();
        });
      } else {
        throw Exception('Failed to load account balance');
      }
    } catch (error) {
      print('Error: $error');
      setState(() {
        accountBalance = '1000\$'; // Sử dụng dữ liệu giả định nếu không tải được dữ liệu từ API
      });
    } finally {
      // Đánh dấu là đã kết thúc tải dữ liệu
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> fetchTransactions() async {
    final Uri apiUrl = Uri.parse('https://example.com/api/transactions');
    
    try {
      final response = await http.get(apiUrl);
      if (response.statusCode == 200) {
        final dynamic data = json.decode(response.body);
        final List<String> transactionsList = [];
        for (var transaction in data) {
          transactionsList.add(transaction['name']);
        }
        setState(() {
          transactions = transactionsList;
        });
      } else {
        throw Exception('Failed to load transactions');
      }
    } catch (error) {
      print('Error: $error');
      setState(() {
        transactions = List.generate(10, (index) => 'Transaction ${index + 1}');
      });
    } finally {
      // Đánh dấu là đã kết thúc tải dữ liệu
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Page'),
      ),
      drawer: CustomDrawer(),
      body: Stack(
        children: [
          // Màn hình chính
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 20),
              Text(
                'Tổng số tiền trong tài khoản:',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20),
              ),
              Text(
                accountBalance,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // Điều hướng sang trang thu nhập (income)
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => IncomeScreen(updateData: _loadDataFromAPI),
                        ),
                      );
                    },
                    child: Text('Income'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Điều hướng sang trang thanh toán (pay)
                    },
                    child: Text('Pay'),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text(
                '10 Transaction gần nhất:',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: transactions.length, // Số lượng transaction
                  itemBuilder: (context, index) {
                    // Widget hiển thị một transaction
                    return ListTile(
                      title: Text(transactions[index]),
                      subtitle: Text('10\$'), // Thông tin về số tiền
                      trailing: Icon(Icons.arrow_forward),
                      onTap: () {
                        // Xử lý khi người dùng chọn một transaction
                      },
                    );
                  },
                ),
              ),
            ],
          ),
          // Màn hình mờ có loading indicator
          Visibility(
            visible: isLoading, // Hiển thị màn hình loading chỉ khi đang tải dữ liệu
            child: Container(
              color: Colors.black.withOpacity(0.8), // Màu mờ
              child: Center(
                child: CircularProgressIndicator(), // Indicator loading
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.blue, // Màu chọn cho bottom bar button
        unselectedItemColor: Colors.grey, // Màu không chọn
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Report',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: 'Income',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.payment),
            label: 'Pay',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
        onTap: (index) {
          // Xử lý khi người dùng chọn một bottom bar button
        },
      ),
    );
  }
}