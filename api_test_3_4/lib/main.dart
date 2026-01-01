import 'package:flutter/material.dart';
import 'api_helper.dart'; // Thay đổi 'your_project_name' thành tên thư mục của dự án của bạn
import 'product.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(home: ProductListScreen(),);
  }
}

class ProductListScreen extends StatefulWidget {
  @override
  _ProductListScreenState createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  late Future<List<Product>> _productsFuture;

  @override
  void initState() {
    super.initState();
    _productsFuture = APIHelper().getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product List'),
      ),
      body: FutureBuilder<List<Product>>(
        future: _productsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          } else {
            List<Product> products = snapshot.data!;
            return ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(products[index].title),
                  subtitle: Text('Price: \$${products[index].price.toStringAsFixed(2)}'),
                  onTap: () {
                    // Điều hướng đến màn hình chi tiết sản phẩm khi nhấn vào sản phẩm
                    // Ví dụ: Navigator.pushNamed(context, '/product_detail', arguments: products[index]);
                  },
                );
              },
            );
          }
        },
      ),
    );
  }
}