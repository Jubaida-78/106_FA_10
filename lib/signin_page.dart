import 'package:flutter/material.dart';
import 'package:practice_exercises_10/signup_page.dart';
class Signin_page extends StatefulWidget {
  const Signin_page({super.key});

  @override
  State<Signin_page> createState() => _Signin_pageState();
}

class _Signin_pageState extends State<Signin_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset('assets/images/bg.jpg',fit: BoxFit.fill,)),
          Positioned(
            top: 50,left: 10,
              child: IconButton(
                  onPressed: (){
                    Navigator.pop(context);},
                  icon: Icon(Icons.arrow_back_ios_new,color: Colors.white,))
          ),
          Column(
            children: [
              Expanded(
                flex: 1,
                  child:SizedBox(height: 10),),
              Expanded(
                flex: 4,
                  child:Container(
                    padding: EdgeInsets.all(10),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30),),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: 50),
                        Text('Welcome',style: TextStyle(color: Colors.deepPurple,fontSize: 24,fontWeight: FontWeight.bold),),
                        SizedBox(height: 30),
                        TextField(
                          decoration: InputDecoration(labelText: 'Email',
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Colors.black)),),
                        ),
                        SizedBox(height: 20),
                        TextField(
                          decoration: InputDecoration(labelText: 'Password',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.black)),),
                        ),
                        SizedBox(height: 30),
                        ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepPurple,
                              foregroundColor: Colors.white,
                              minimumSize: Size(200, 50),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: (){
                              Navigator.push(context,MaterialPageRoute(builder: (context)=>Signin_page()),);
                            }, child: Text('Sign In')),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Don't have an account?"),
                            TextButton(onPressed: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>Signup_Page()),);
                            }, child: Text('Sign Up',style: TextStyle(color: Colors.deepPurple),),),
                          ],
                        )
                      ],
                    ),
                  )
              ),
            ],
          )
        ],
      ),
    );
  }
}

