import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class CustomDrawer extends StatelessWidget {
  
  Future<void> _uploadImage(XFile image) async {
    // Đọc ảnh thành các bytes
    Uint8List imageBytes = await image.readAsBytes();
    // Chuyển đổi ảnh thành định dạng base64
    String base64Image = base64Encode(imageBytes);
    
    // Gọi API để upload ảnh
    try {
      var response = await http.post(
        Uri.parse('https://example.com/upload_image'), // Thay đổi URL của API upload ảnh
        body: {'image': base64Image},
      );

      if (response.statusCode == 200) {
        // Upload thành công
        // Xử lý response từ server (nếu cần)
      } else {
        // Upload thất bại
        // Xử lý lỗi (nếu cần)
      }
    } catch (error) {
      // Xử lý lỗi khi gọi API
      print('Error uploading image: $error');
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            height: 200, // Đặt chiều cao của DrawerHeader
            child: DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center, // Can giữa theo chiều dọc
                crossAxisAlignment: CrossAxisAlignment.center, // Can giữa theo chiều ngang
                children: [
                  GestureDetector(
                    onTap: () async {
                      final ImagePicker _picker = ImagePicker();
                      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
                      if (image != null) {
                        await _uploadImage(image);
                      }
                    },
                    child: CircleAvatar(
                      radius: 40,
                      backgroundImage: AssetImage('profile.png'),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Tên Người Dùng',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Thông tin cá nhân chi tiết'),
            onTap: () {
              // Xử lý khi bấm vào nút Thông tin cá nhân chi tiết
            },
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Settings'),
            onTap: () {
              // Xử lý khi bấm vào nút Settings
            },
          ),
          Spacer(),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Text(
                'Version 1.0.0',
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
