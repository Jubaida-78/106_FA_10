import 'package:flutter/material.dart';
class Signup_Page extends StatefulWidget {
  const Signup_Page({super.key});

  @override
  State<Signup_Page> createState() => _Signup_PageState();
}

class _Signup_PageState extends State<Signup_Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset('assets/images/bg.jpg',fit: BoxFit.fill,),),
          Positioned(
            left: 20,top: 50,
            child: IconButton(onPressed: ()=>Navigator.pop(context),
              icon: Icon(Icons.arrow_back_ios_new,color: Colors.white,),),
          ),
          Column(
            children: [
              Expanded(flex: 1, child: SizedBox(),),
              Expanded(
                flex: 5,
                  child: Container(
                    padding: EdgeInsets.all(10),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(topRight: Radius.circular(30),topLeft: Radius.circular(30)),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: 40),
                        Text('Get Started',style: TextStyle(color: Colors.deepPurple,fontWeight: FontWeight.bold,fontSize: 24),),
                        SizedBox(height: 20),
                        TextField(
                          decoration: InputDecoration(
                            labelText: 'Email',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),),
                          ),
                        ),
                        SizedBox(height:10 ),
                        TextField(
                          decoration: InputDecoration(
                            labelText: 'Password',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.black)),
                          ),
                        ),
                        SizedBox(height: 10,),
                        TextField(
                          decoration: InputDecoration(
                            labelText: 'Confirm Password',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),),
                          ),
                        ),
                        SizedBox(height: 30,),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size(200, 50),
                            foregroundColor: Colors.white,
                            backgroundColor: Colors.deepPurple,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            )
                          ),
                            onPressed: (){}, child: Text('Sign Up'),),
                        SizedBox(height: 10,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Already have an account?'),
                            TextButton(onPressed: ()=>Navigator.pop(context),
                                child: Text('Sign In',style: TextStyle(color: Colors.deepPurple),)),
                          ],
                        )
                      ],
                    ),

              ))
            ],
          )
        ],
      ),
    );
  }
}
