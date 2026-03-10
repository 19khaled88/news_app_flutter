import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_app/controller/add_video_controller.dart';

class AddVideoPage extends GetView<AddVideoController> {
  const AddVideoPage({super.key});

  
  @override
  Widget build(BuildContext context) {

    return Scaffold(
    appBar: AppBar(title: Text('AddVideoPage')),

    body: SafeArea(
      child: Text('AddVideoController'))
    );
  }
}