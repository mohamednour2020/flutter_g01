import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_g01/presentation/cubits/popular_cubit/popular_cubit.dart';
import 'package:flutter_g01/presentation/widgets/home_widget.dart';
import 'package:carousel_slider/carousel_slider.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.userName});

  final String userName;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  @override
  void initState() {
    BlocProvider.of<PopularCubit>(context).getPopularPeople();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Stack(
              children: [
                Image.asset("assets/icons/profile.png", height: 25, width: 25),
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    height: 10,
                    width: 10,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10),
          Icon(Icons.settings, color: Colors.black),
        ],
        leading: Icon(Icons.menu, color: Colors.black),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: BlocBuilder<PopularCubit, PopularState>(
        builder: (context, state) {
          return state is PopularError
              ? Center(child: Text(state.message))
              : state is PopularLoading
              ? Center(child: CircularProgressIndicator())
              : state is PopularSuccess
              ? Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        "Good Morning ${widget.userName}",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Expanded(
                        child: ListView.separated(
                          itemBuilder: (context, index) {
                            return HomeWidget(
                              name: state.response[index].name ?? "-",
                              description:
                                  state.response[index].knownForDepartment ??
                                  "-",
                              price: state.response[index].originalName ?? "-",
                              color: Colors.blueAccent,
                            );
                          },
                          separatorBuilder: (context, index) {
                            return SizedBox(height: 16);
                          },
                          itemCount: state.response.length,
                        ),
                      ),
                    ],
                  ),
                )
              : SizedBox();
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
