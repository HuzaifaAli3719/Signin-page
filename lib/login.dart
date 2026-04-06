import 'package:flutter/material.dart';
import 'package:projectone/signup.dart';

class Login extends StatefulWidget {
  Login({Key? key}) : super(key: key); // fixed super.key issue

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool ispasswordhidden = true;
  bool ischecked = false;
  

  @override
  Widget build(BuildContext context) {
    Icon iconToshow;

  if(ispasswordhidden){
    iconToshow = Icon(Icons.visibility_off);
  }
  else{
    iconToshow =Icon(Icons.visibility);
  }
    return Scaffold(
      body: Column(
        children: [
          Image.asset("assets/images/shape7.png",
          height:150,
          width: double.infinity,),
          Container(
            child: Text("Welcome Back !",style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize:20,
              color: Colors.black
            ),),
          ),
          SizedBox(
            height: 30,
          ),
          Container(
            height: 50,
            width:280,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
            ),
            child: TextFormField(
              decoration: InputDecoration(
                hintText: "Enter your email",
                prefixIcon: Icon(Icons.mail),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(0),
                )
              ),
            ),
          ),
          SizedBox(
            height: 15,
          ),
           Container(
            height: 50,
            width:280,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(0),
            ),
            child: TextFormField(
              obscureText: ispasswordhidden,
              decoration: InputDecoration(
                hintText: "Password",
                suffixIcon: IconButton(onPressed:() {
                  setState(() {
                    if(ispasswordhidden){
                      ispasswordhidden = false;
                    }else{    
                      ispasswordhidden = true;
                    }
                  });
                }, icon:iconToshow),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(0   ),
                )
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left:495),
            child: Container(
              child: Row(
                children: [
                  Checkbox(value: ischecked , 
                  activeColor: Colors.amber,
                  side: BorderSide(
                    color:Colors.amber,
                    width: 2,
                  ),
                  onChanged:(bool? tapstate) {
                    setState(() {
                     ischecked = tapstate!; 
                    });
                  },),
                  Text("Remember Me", style: TextStyle(
                    color: Colors.amber,
                    fontSize: 20,
                    fontWeight: FontWeight.bold
                  ),)
                ],
              ),
            ),
          ),
          Container(
            width:270,
            height:45,
            decoration: BoxDecoration(
             borderRadius: BorderRadius.circular(15),
             color: Colors.amber
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: Text("Login", style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black
                ),),
              ),
            ),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.only(left:520),
            child: Row(
              children: [
                Text("Do you have an account?", style: TextStyle(
                  fontSize:15,
                  color: Colors.black
                ),),
                GestureDetector(
                  onTap:() {
                    Navigator.push(context, MaterialPageRoute(
                      builder:(context)=> Signup()));
                  },
                  child: Text("Sign Up", style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black
                  ),),
                ),
              ],
            ),
          ),
          Container(
            width: 300,
            height:145,
            child: Image.asset("assets/images/shape6.png"),
          ),
        ],
      ),
    );
  }
}