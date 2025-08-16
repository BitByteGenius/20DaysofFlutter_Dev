import 'package:flutter/material.dart';
import 'package:flutter_application_21/utils/routes.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  //const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String name = "";
  bool changedButton = false;

  final _formKey = GlobalKey<FormState>();

  Future<void> moveToHome(BuildContext context)async{
    if (_formKey.currentState!.validate()){
    setState(() {
                            changedButton = true; 
                          });
                          await Future.delayed(Duration(seconds: 1));
                          await Navigator.pushNamed(context, MyRoutes.homeRoute);
                          setState(() {
                            changedButton = false; 
                          });
  
  }
 }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Image.asset(
                "assets/images/login_image.png",
                fit: BoxFit.cover,
                height: 300,
              ),
              SizedBox(height: 20),
              Text(
                "Welcome $name",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 16.0,
                  horizontal: 32.0,
                ),
                child: Column(
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        hintText: "Enter Username",
                        labelText: "Username",
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Username cannot be empty";
                        }
                        return null;
                      },
                      onChanged: (value) {
                        name = value;
                        setState(() {});
                      },
                    ),
                    TextFormField(
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "Enter Password",
                        labelText: "Password",
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Password cannot be empty";
                        } else if (value.length < 6) {
                          return "Password must be at least 6 characters";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 40),
          
                    Material(
                     borderRadius: BorderRadius.circular(changedButton?50 :8),
                      color: Colors.deepPurple,
                      child: InkWell(
                        onTap: () => moveToHome(context),
                        child: AnimatedContainer(
                          duration: Duration(seconds: 1),
                          width: changedButton?50 : 150,
                          height: 50,
                          alignment: Alignment.center,
                          child: changedButton
                           ?Icon(
                            Icons.done,
                            color: Color.fromARGB(255, 253, 253, 253),
                            )
                           : Text(
                            "Login",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          //decoration: BoxDecoration(
                            //color: Colors.deepPurple,
                            //shape: changedButton? BoxShape.circle : BoxShape.rectangle,
                          ),
                        ),
                      ),
                    
          
                    //ElevatedButton(
                    //  style: TextButton.styleFrom(minimumSize: Size(150, 40)),
                    //  onPressed: () {
                    //    Navigator.pushNamed(context, MyRoutes.homeRoute);
                    //  },
                    //  child: Text("Login"),
                    //),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
