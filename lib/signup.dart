import 'package:flutter/material.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.asset("assets/images/shape8.png", 
          width:double.infinity,
          height:130,),
          SizedBox(
            height: 10,
          ),
          Container(
            child: Text("Welcome back !", style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black
            ),),
          ),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.only(right:60),
            child: Container(
              height:50,
              width: 280,
              child: TextFormField(
                decoration: InputDecoration(
                  hintText: "Username",
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(0)
                  )
                ),
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.only(right:60),
            child: Container(
             height: 50,
             width: 280,
             child: TextFormField(
              decoration: InputDecoration(
                hintText: "Password",
                prefixIcon:Icon(Icons.lock),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(0),
                )
              ),
             ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.only(right:60),
            child: Container(
             height: 50,
             width: 280,
             child: TextFormField(
              decoration: InputDecoration(
                hintText: "Email",
                prefixIcon:Icon(Icons.mail),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(0),
                )
              ),
             ),
            ),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.only(right:60),
            child: Container(
             height: 50,
             width: 280,
             child: TextFormField(
              decoration: InputDecoration(
                hintText: "Phone",
                prefixIcon:Icon(Icons.phone),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(0),
                )
              ),
             ),
            ),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.only(right: 60),
            child: Container(
              height: 50,
              width: 280,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(0),
                color: Colors.amber
              ),
              child: Center(
                child: Text("Create", style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold
                ),),
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
         Padding(
           padding: const EdgeInsets.only(left:480),
           child: Row(
            children: [
              Text("Already have an account?", style: TextStyle(
                fontSize:15,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),),
              SizedBox(width:5,),
              Text("Login", style: TextStyle(
                fontSize:15,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),),
            ],
           ),
         ),
        SizedBox(
          height: 10,
        ),
           Padding(
             padding: const EdgeInsets.only(right:160),
             child: Container(
              width: 300,
              height:72,
              child: Image.asset("assets/images/shape9.png"),
             ),
           ),
         
        ],
      ),
    );
  }
}