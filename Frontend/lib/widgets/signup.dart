import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:your_property/notifier/signup_notifier.dart';
import 'package:your_property/screens/in_screen/login_screen.dart';

class SignupSection extends ConsumerStatefulWidget {
  const SignupSection({super.key});

  @override
  ConsumerState<SignupSection> createState() => _SignupSectionState();
}

class _SignupSectionState extends ConsumerState<SignupSection> {
  TextEditingController emailCtrl = TextEditingController(text: '');
  TextEditingController passCtrl = TextEditingController(text: '');
  TextEditingController nameCtrl = TextEditingController(text: '');
  TextEditingController passConfirmCtrl = TextEditingController(text: '');

  @override
  Widget build(BuildContext context) {
    final newUser = ref.watch(signupNotifierProvider);
    return  Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(margin:  const EdgeInsets.only(bottom: 20),child: const Center(child: Text('           welcome \n please signup to start',style: TextStyle(color: Colors.white,fontSize: 27,fontWeight: FontWeight.bold),))),
        Container(
          margin: const EdgeInsets.symmetric(vertical: 5,horizontal: 35),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Container( padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(15),bottomLeft: Radius.circular(15)),
                  ),
                  child: const Icon(CupertinoIcons.pen,color: Colors.white,size: 40,),
                ),
              ),
               Expanded(flex: 4,
                child: TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    filled: true,
                    hintText: 'Name',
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
                child: Container( padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(15),bottomLeft: Radius.circular(15)),
                  ),
                  child: const Icon(CupertinoIcons.person_alt,color: Colors.white,size: 40,),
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
                  padding: const EdgeInsets.all(14),
                  decoration: const BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(15),bottomLeft: Radius.circular(15)),
                  ),
                  child: const Icon(CupertinoIcons.lock_fill,color: Colors.white,size:35,),
                ),
              ),
               Expanded(flex: 4,
                child: TextField(
                  controller: passCtrl,
                  obscureText: true,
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
        Container(
          margin: const EdgeInsets.symmetric(vertical: 10,horizontal: 40),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: const BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(15),bottomLeft: Radius.circular(15)),
                  ),
                  child: const Icon(CupertinoIcons.lock_fill,color: Colors.white,size:35,),
                ),
              ),
              Expanded(flex: 4,
                child: TextField(
                  controller: passConfirmCtrl,
                  obscureText: true,
                  decoration: const InputDecoration(
                    filled: true,
                    hintText: 'Password Confirmation',
                    border:  OutlineInputBorder(borderRadius: BorderRadius.only(topRight: Radius.circular(15),bottomRight: Radius.circular(15))),
                    fillColor: Colors.white,
                  ),),
              )
            ],
          ),
        ),
        if(newUser.error != null) Text('${newUser.error}',
          style: const TextStyle(
            color: Colors.red,
            fontSize: 18,
            fontWeight: FontWeight.bold,),),
        newUser.isLoading ? const CircularProgressIndicator()
            : InkWell(
          onTap:() async {
            ref.read(signupNotifierProvider.notifier).signup(
                name: nameCtrl.text,
                email: emailCtrl.text,
                password: passCtrl.text,
                passwordConfirmation: passConfirmCtrl.text,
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
            return const LoginScreen();
          },));},
          child: Container(margin:  const EdgeInsets.only(top: 30),child: const Text('already have an account ',style: TextStyle(fontSize: 17,color: Color(
              0xFF1B297E)),)),
        )

      ],
    );
  }
}
