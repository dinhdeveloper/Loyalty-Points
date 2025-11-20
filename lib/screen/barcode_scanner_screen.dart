import 'package:accumulate_points/shareds/button_action.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:barcode_widget/barcode_widget.dart' as barcode_widget;
import 'package:permission_handler/permission_handler.dart';

import '../assets/assets.dart';
import '../assets/colors.dart';

class BarcodeScannerScreen extends StatefulWidget {
  const BarcodeScannerScreen({super.key});

  @override
  State<BarcodeScannerScreen> createState() => _BarcodeScannerScreenState();
}

class _BarcodeScannerScreenState extends State<BarcodeScannerScreen> {
  MobileScannerController cameraController = MobileScannerController();
  String? scannedBarcode ="1234567890";
  bool _isLoading = true;
  bool _hasPermission = false;
  PermissionStatus _permissionStatus = PermissionStatus.denied;

  @override
  void initState() {
    super.initState();
    _checkCameraPermission();
  }

  Future<void> _checkCameraPermission() async {
    setState(() {
      _isLoading = true;
    });

    // Kiểm tra trạng thái permission
    final status = await Permission.camera.status;

    setState(() {
      _permissionStatus = status;
      _hasPermission = status.isGranted;
      _isLoading = false;
    });

    debugPrint('Camera permission status: $status');
  }

  Future<void> _requestCameraPermission() async {
    setState(() {
      _isLoading = true;
    });

    final status = await Permission.camera.request();

    setState(() {
      _permissionStatus = status;
      _hasPermission = status.isGranted;
      _isLoading = false;
    });

    if (status.isPermanentlyDenied) {
      // Permission bị từ chối vĩnh viễn, cần mở app settings
      _showPermissionPermanentlyDeniedDialog();
    }
  }

  void _showPermissionPermanentlyDeniedDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Quyền truy cập camera bị từ chối'),
        content: Text(
          'Ứng dụng cần quyền truy cập camera để quét mã vạch. '
              'Vui lòng cấp quyền trong phần Cài đặt.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Hủy'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: Text('Mở cài đặt'),
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionDeniedUI() {
    return Center(
      child: CommonGlass(
        width: MediaQuery.of(context).size.width - 100,
        height: 300,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.camera_alt_outlined,
                size: 50,
                color: Colors.white,
              ),
              SizedBox(height: 16),
              Text(
                'Cần quyền truy cập Camera',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12),
              Text(
                'Ứng dụng cần truy cập camera để quét mã vạch và QR code',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              if (_permissionStatus.isPermanentlyDenied)
                Column(
                  children: [
                    ElevatedButton(
                      onPressed: () => openAppSettings(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        minimumSize: Size(200, 50),
                      ),
                      child: Text('Mở Cài đặt'),
                    ),
                    SizedBox(height: 10),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        'Quay lại',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ),
                  ],
                )
              else
                Column(
                  children: [
                    ElevatedButton(
                      onPressed: _requestCameraPermission,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        minimumSize: Size(200, 50),
                      ),
                      child: Text('Cấp quyền Camera'),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 70),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              'BarCode',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.colorText, fontFamily: Assets.SfProMedium),
            ),
          ),
          const SizedBox(height: 20),

          Center(
            child: CommonGlass(
              width: MediaQuery.of(context).size.width - 100,
              height: 100,
              child: _buildBarcodeWidget(),
            ),
          ),

          const SizedBox(height: 40),

          _buildScanner(),

          const SizedBox(height: 40),

          Text("Quét Barcode để tích điểm thành viên nhé.",textAlign: TextAlign.center,style: TextStyle(
            color: AppColors.colorText, fontFamily: Assets.SfProRegular
          )),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildBarcodeWidget() {
    if (scannedBarcode == null) return SizedBox.shrink();

    // Nếu dữ liệu là numeric thì hiển thị code128, nếu không thì hiển thị text
    final isNumeric = RegExp(r'^\d+$').hasMatch(scannedBarcode!);

    return barcode_widget.BarcodeWidget(
      barcode: isNumeric
          ? barcode_widget.Barcode.code128()
          : barcode_widget.Barcode.qrCode(), // QR code
      data: scannedBarcode!,
      width: 200,
      height: 80,
      color: AppColors.colorText,
      textPadding: 7,
      style: TextStyle(color: AppColors.colorText, fontFamily: Assets.SfProRegular),
    );
  }


  Widget _buildScanner() {
    if (_isLoading) {
      return Center(
        child: CommonGlass(
          width: 200,
          height: 200,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: AppColors.colorText),
              SizedBox(height: 16),
              Text(
                'Đang kiểm tra quyền...',
                style: TextStyle(color: AppColors.colorText),
              ),
            ],
          ),
        ),
      );
    }

    if (!_hasPermission) {
      return _buildPermissionDeniedUI();
    }

    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(5),
        child: Container(
          width: 290,
          height: 290,
          color: Colors.black,
          child: Stack(
            children: [
              MobileScanner(
                controller: cameraController,
                fit: BoxFit.cover,
                onDetect: (capture) {
                  final List<Barcode> barcodes = capture.barcodes;
                  if (barcodes.isNotEmpty) {
                    final String barcode = barcodes.first.displayValue ?? '';
                    if (barcode.isNotEmpty && scannedBarcode != barcode) {
                      setState(() {
                        scannedBarcode = barcode;
                      });
                    }
                  }
                },
              ),
              _buildScannerOverlay(), // overlay 4 góc
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }


  Widget _buildScannerOverlay() {
    return Positioned.fill(
      child: IgnorePointer(
        child: CustomPaint(
          painter: ScannerOverlayPainter(),
        ),
      ),
    );
  }

}
class ScannerOverlayPainter extends CustomPainter {
  final double cornerOffset; // khoảng cách ra khỏi mép
  final double cornerLength; // chiều dài góc thẳng trước khi bo
  final double cornerRadius; // bán kính bo tròn

  ScannerOverlayPainter({
    this.cornerOffset = 30,
    this.cornerLength = 30,
    this.cornerRadius = 4,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    double o = cornerOffset;
    double l = cornerLength;
    double r = cornerRadius;

    // Hàm vẽ 1 góc bo tròn kiểu "L nhỏ + cung"
    void drawCorner(double x, double y, bool top, bool left) {
      Path path = Path();

      if (top && left) {
        path.moveTo(x + r, y); // đoạn ngang
        path.lineTo(x + l, y);
        path.moveTo(x, y + r); // đoạn dọc
        path.lineTo(x, y + l);
        // cung bo
        path.moveTo(x + r, y);
        path.arcToPoint(Offset(x, y + r), radius: Radius.circular(r), clockwise: false);
      } else if (top && !left) {
        path.moveTo(x - r, y);
        path.lineTo(x - l, y);
        path.moveTo(x, y + r);
        path.lineTo(x, y + l);
        path.moveTo(x - r, y);
        path.arcToPoint(Offset(x, y + r), radius: Radius.circular(r), clockwise: true);
      } else if (!top && left) {
        path.moveTo(x + r, y);
        path.lineTo(x + l, y);
        path.moveTo(x, y - r);
        path.lineTo(x, y - l);
        path.moveTo(x + r, y);
        path.arcToPoint(Offset(x, y - r), radius: Radius.circular(r), clockwise: true);
      } else if (!top && !left) {
        path.moveTo(x - r, y);
        path.lineTo(x - l, y);
        path.moveTo(x, y - r);
        path.lineTo(x, y - l);
        path.moveTo(x - r, y);
        path.arcToPoint(Offset(x, y - r), radius: Radius.circular(r), clockwise: false);
      }

      canvas.drawPath(path, paint);
    }

    // Vẽ 4 góc
    drawCorner(o, o, true, true);
    drawCorner(size.width - o, o, true, false);
    drawCorner(o, size.height - o, false, true);
    drawCorner(size.width - o, size.height - o, false, false);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

