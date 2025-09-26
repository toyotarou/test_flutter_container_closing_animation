import 'package:flutter/material.dart';
import 'parts/demo_content.dart';
import 'parts/expandable_box.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CollapsedSize & ExpandedSize')),
      body: const SafeArea(
        child: SizedBox.expand(
          child: Stack(
            children: <Widget>[
              Positioned(
                top: 16,
                left: 16,
                child: ExpandableBox(
                  alignment: Alignment.topLeft,
                  collapsedSize: Size(48, 64),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple,
                    borderRadius: BorderRadius.all(Radius.circular(16)),
                  ),
                  collapsedChild: Icon(Icons.menu, color: Colors.white),
                  expandedChild: DemoContent(title: 'Left Top'),
                ),
              ),

              Positioned(
                top: 16,
                right: 16,
                child: ExpandableBox(
                  alignment: Alignment.topRight,
                  collapsedSize: Size(56, 56),
                  expandedSize: Size(240, 160),
                  decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.all(Radius.circular(14))),
                  collapsedChild: Icon(Icons.widgets, color: Colors.white),
                  expandedChild: DemoContent(title: 'Right Top'),
                ),
              ),

              Positioned(
                top: 160,

                left: 0,
                right: 0,
                child: ExpandableBox(
                  alignment: Alignment.topCenter,
                  keepFullWidth: true,

                  collapsedSize: Size(0, 56),
                  expandedSize: Size(0, 220),

                  decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.all(Radius.circular(16))),
                  collapsedChild: Icon(Icons.expand, color: Colors.white),
                  expandedChild: DemoContent(title: 'Bottom FullWidth'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
