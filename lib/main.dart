import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        backgroundColor: Colors.blueAccent,
      ),
      body: const MyColumn(),
      );
  }
}

class BackGround1 extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Center(
      child: Container(
      width: 300,
      height: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.blue,
      ),),
    );
  }
}

class BackGround2 extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(
      padding: EdgeInsets.fromLTRB(120,100,100,100),
      child: Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(75),
        color: Colors.greenAccent,
      ),),
    );
  }
}

class MyStack extends StatelessWidget
{
  const MyStack({super.key});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Stack(
      children: [BackGround1(),BackGround2()],

    );
  }
}

class MyColumn extends StatelessWidget
{
  const MyColumn({super.key});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Column(
      children: [MyRow(),MyRow(),MyStack()],
    );
  }
}

class MyRow extends StatelessWidget
{
  const MyRow({super.key});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly, // .end dịch bên phải  .center căn giữa
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        MyContainer( content: "Content 1"),
      MyContainer( content: "Content 2"),
        MyContainer( content: "Content 2")],

    );

  }
}



class MyContainer extends StatelessWidget
{
  final String content;
  const MyContainer({this.content = "" , super.key});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(
      padding: const EdgeInsets.all(10),// .fromLTRB(10,10,8,8)
        child : Container(
        height: 100,
      width: 100,
      alignment: Alignment.center,
      child: Text(this.content),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.deepPurpleAccent, width:3),
            borderRadius: BorderRadius.circular(20),)
      )
    );
  }

}