import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:your_property/notifier/auth_notifier.dart';

import '../screens/in_screen/signup_screen.dart';

class LoginSection extends ConsumerStatefulWidget {
  const LoginSection({super.key});

  @override
  ConsumerState<LoginSection> createState() => _LoginSectionState();
}

class _LoginSectionState extends ConsumerState<LoginSection> {
    TextEditingController emailCtrl = TextEditingController();
    TextEditingController passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authNotifierProvider);

    return  Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('LOGIN',style: TextStyle(color: Colors.white,fontSize: 27,fontWeight: FontWeight.bold),),
        Container(
          margin: const EdgeInsets.symmetric(vertical: 10,horizontal: 40),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Container( padding: const EdgeInsets.all(13),
                  decoration: const BoxDecoration(
                    border: Border(top: BorderSide(color: Colors.black,width: 0.7),left: BorderSide(color: Colors.black,width: 0.7),bottom: BorderSide(color: Colors.black,width: 0.7)),
                    color: Colors.blue,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(15),bottomLeft: Radius.circular(15)),
                  ),
                  child: const Icon(CupertinoIcons.person_alt,color: Colors.white,size: 35,),
                ),
              ),
               Expanded(flex: 4,
                child: TextField(
                  controller: emailCtrl,
                  decoration: const InputDecoration(
                filled: true,
                hintText: 'Email',
                border:  OutlineInputBorder(borderRadius: BorderRadius.only(topRight: Radius.circular(15),bottomRight: Radius.circular(15))),
                fillColor: Colors.white,
                ),),
              )
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(vertical: 10,horizontal: 40),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(13),
                  decoration: const BoxDecoration(
                    border: Border(top: BorderSide(color: Colors.black,width: 0.7),left: BorderSide(color: Colors.black,width: 0.7),bottom: BorderSide(color: Colors.black,width: 0.7)),
                    color: Colors.blue,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(15),bottomLeft: Radius.circular(15)),
                  ),
                  child: const Icon(CupertinoIcons.lock_fill,color: Colors.white,size:35,),
                ),
              ),
               Expanded(flex: 4,
                child: TextField(
                  controller: passCtrl,
                  decoration: const InputDecoration(
                  filled: true,
                  hintText: 'Password',
                  border:  OutlineInputBorder(borderRadius: BorderRadius.only(topRight: Radius.circular(15),bottomRight: Radius.circular(15))),
                  fillColor: Colors.white,
                ),),
              )
            ],
          ),
        ),
        if(user.error != null) Container(margin: const EdgeInsets.only(bottom: 10),
          child: const Text('wrong username or password',
            style: TextStyle(
                color: Colors.red,
                fontSize: 18,
                fontWeight: FontWeight.bold,),),
        ),
        user.isLoading ? const CircularProgressIndicator()
            : InkWell(onTap:() async {
            ref.read(authNotifierProvider.notifier).login(
                email: emailCtrl.text,
                password: passCtrl.text,
                context: context);
          },
                 child: Container(
                   decoration: const BoxDecoration(
                       color: Colors.blue,
                       borderRadius: BorderRadius.all(Radius.circular(20))
                   ),
                   margin: const EdgeInsets.only(top: 10),
                   width: 110,
                   height: 60,
                   child: const Center(child: Text('Submit',style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),)),
          ),
        ),
        InkWell(
          onTap: (){Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
            return const SignupScreen();
          },));},
          child: Container(margin:  const EdgeInsets.only(top: 30),child: const Text('create a new account ',style: TextStyle(fontSize: 17,color: Color(
              0xFF1B297E)),)),
        )

      ],
    );
  }
}
