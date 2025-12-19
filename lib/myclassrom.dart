import 'package:flutter/material.dart';

class MyClassrom extends StatelessWidget {
  const MyClassrom({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }
}

Widget myBody() {
  return SafeArea(
    child: ListView(children: List.generate(10, (index) => item())),
  );
}

Widget item() {
  return Container(
    height: 100,
    margin: EdgeInsets.only(left: 20, right: 20, top: 0, bottom: 10),
    padding: EdgeInsets.all(10),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.black),
      borderRadius: BorderRadius.all(Radius.circular(10)),
      image: const DecorationImage(
        image: AssetImage('assets/images/Honors.jpg'),fit: BoxFit.cover
      ),

      color: Colors.amberAccent,
    ),

    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text("Lap trinh flutter"), Text("Tin1234")],
            ),
            Text("58 học viên"),
          ],
        ),
        IconButton(onPressed: () => {}, icon: Icon(Icons.more_horiz)),
      ],
    ),
  );
}
