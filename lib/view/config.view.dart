import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/config.controller.dart';

class ConfigView extends StatelessWidget {
  ConfigView({super.key});
  final controller = Get.find<ConfigController>();

  textfiledArea(String hint,String label){
    return Container(
      width: Get.size.width/2,
      margin: EdgeInsets.all(4),
      child: TextField(
        onTapUpOutside: (point){
          Get.focusScope!.unfocus();
        },
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
          hintText: hint
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
       backgroundColor: const Color(0xFF1E1E1E),
      title: const Text('Connect to Server'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: controller.hostController,
            keyboardType: TextInputType.numberWithOptions(signed: true,decimal: true),
            decoration: InputDecoration(
              labelText: 'Server Host',
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
          ),
          // const SizedBox(height: 16),
          // TextField(
          //   // controller: _portController,
          //   decoration: InputDecoration(
          //     labelText: 'Port',
          //     border: OutlineInputBorder(
          //         borderRadius: BorderRadius.circular(8)),
          //   ),
          //   keyboardType: TextInputType.number,
          // ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            controller.setServer();
            Navigator.of(context).pop();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2196F3),
            foregroundColor: Colors.white
          ),
          child: const Text('Connect'),
        ),
      ],
    );
  }
}
