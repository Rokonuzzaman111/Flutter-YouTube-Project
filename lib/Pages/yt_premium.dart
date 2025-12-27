import 'package:flutter/material.dart';

class GetPremium extends StatefulWidget {
  const GetPremium({super.key});

  @override
  State<GetPremium> createState() => _GetPremiumState();
}

class _GetPremiumState extends State<GetPremium> {


  //Elevated button
   ButtonStyle get buttonStyle => ElevatedButton.styleFrom(
      backgroundColor: const Color.fromARGB(255, 47, 44, 212),
      foregroundColor: const Color.fromARGB(255, 255, 255, 255),
      fixedSize: Size(200, 50),
    
      textStyle: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.bold,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10))
      ),
    );




       

       // outerline button

    ButtonStyle get buttonStyle1 => OutlinedButton.styleFrom(
      backgroundColor: const Color.fromARGB(169, 77, 76, 158),
      foregroundColor: const Color.fromARGB(255, 255, 255, 255),
      fixedSize: Size(170, 50),
    
      textStyle: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.bold,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(40))
      ),
    );


  

  //premium

  String? activeButton;





  @override
  Widget build(BuildContext context) {
    


    return Scaffold(


     

       body: Column(
        
                    children: [
                      SizedBox(height: 20,),
                      
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text("Get Premium",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20
                            ),
                            
                            ),
                          ),

                          SizedBox(width: 260,),
                          IconButton(onPressed: (){
                            setState(() {
                              Navigator.pop(context);
                            });

                          }, icon: Icon(Icons.clear, size: 23, color: Colors.white,)
                          )
                        ],
                      ),
                      Divider(color: Colors.white, thickness: 0.5,),

                      SizedBox(height: 20,),

                       Center(
                    
                         child: Text("Try Premium free for 1 ",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 35
                              ),
                              
                              ),
                              
                       ),
                       SizedBox(height: 5,),
                       Center(
                    
                         child: Text("month ",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 35
                              ),
                              
                              ),
                              
                       ),

                       SizedBox(height: 25,),
                    InkWell(
                      onTap: () {
                       setState(() {
                           if(activeButton == 'active1'){
                            activeButton = null;
                        
                           }
                           else { 
                            activeButton = 'active1';
                            }
                            
                          });
                      },
                      
                      child: Container(
                        height: 110,
                        width: 400,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                        gradient: LinearGradient(
                    colors: activeButton == 'active1'
                     ? [
                        const Color.fromARGB(255, 68, 39, 255),
                        const Color.fromARGB(255, 94, 22, 165),
                       ]


                     : [
                          const Color.fromARGB(255, 28, 27, 27),
                          Colors.grey
                       ],
      ),

                          border: BoxBorder.all(color: Colors.blue, width: 1.5 )
                          
                        ),


                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 35, top: 20),
                              child: Text("Individual ",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18
                                ),
                                
                                ),
                            ),
                              SizedBox(height: 3,),

                              Padding(
                                padding: const EdgeInsets.only(left: 35),
                                child: Text("1-month trial for BDT 0 . Then BDT 239.00/month ",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13
                                ),
                                
                                ),
                              ),

                            
                          ],
                        ),
                       ),
                      ), 

                      SizedBox(height: 16,),

                      InkWell(
                      onTap: () {
                        setState(() {
                          if(activeButton=='active2'){
                            activeButton=null;

                          }
                          else{
                            activeButton='active2';
                          }
                          
                          
                        });
                      },
                      
                      child: Container(
                        height: 110,
                        width: 400,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          gradient: LinearGradient(
                            colors: activeButton == 'active2'

                            ? [
                               const Color.fromARGB(255, 68, 39, 255),
                               Color.fromARGB(255, 94, 22, 165),
 
                            ]
                          : [
                               const Color.fromARGB(255, 28, 27, 27),
                               Colors.grey
                            ],
                          
                          
                          
                          
                          
                          ),
                          border: BoxBorder.all(color: const Color.fromARGB(255, 229, 151, 250), width: 1.5 )
                          
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 35, top: 20),
                              child: Text("Family ",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18
                                ),
                                
                                ),
                            ),
                              SizedBox(height: 3,),

                              Padding(
                                padding: const EdgeInsets.only(left: 35),
                                child: Text("1-month trial for BDT 0 . Then BDT 239.00/month ",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13
                                ),
                                
                                ),
                              ),

                            
                          ],
                        ),
                       ),
                      ), 

                      SizedBox(height: 16,),


                       InkWell(
                      onTap: () {
                        setState(() {
                          if(activeButton=='active3'){
                            activeButton=null;

                          }
                          else{
                            activeButton='active3'; 
                       }
                          
                          
                        });
                      },
                      
                      child: Container(
                        height: 110,
                        width: 400,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          gradient: LinearGradient(
                            colors: activeButton=='active3'

                            ?[
                              const Color.fromARGB(255, 68, 39, 255),
                               Color.fromARGB(255, 94, 22, 165),

                            ]
                          
                          :[
                            
                               const Color.fromARGB(255, 28, 27, 27),
                               Colors.grey
                            

                          ]
                          
                          
                          
                          ),
                          border: BoxBorder.all(color: const Color.fromARGB(255, 119, 240, 249), width: 1.5 )
                          
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 35, top: 20),
                              child: Text("Student ",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18
                                ),
                                
                                ),
                            ),
                              SizedBox(height: 3,),

                              Padding(
                                padding: const EdgeInsets.only(left: 35),
                                child: Text("1-month trial for BDT 0 . Then BDT 239.00/month ",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13
                                ),
                                
                                ),
                              ),

                            
                          ],
                        ),
                       ),
                      ), 


                      SizedBox(height: 260,),


                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [

                           OutlinedButton(
                            style: buttonStyle1,
                            onPressed: (){
                              setState(() {
                                Navigator.pop(context);
                              });

                          }, 
                          child: Text("Cancle")
                          ),

                          SizedBox(width: 8,),





                          ElevatedButton(
                            style: buttonStyle,
                            onPressed: (){
                              showModalBottomSheet(
                                context: context, 
                                builder: (BuildContext context){
                                  return  Container(
                                      height:  MediaQuery.of(context).size.height * 0.27,
                                      decoration: BoxDecoration(
                                        color: const Color.fromARGB(255, 24, 23, 23),
                                        borderRadius: BorderRadiusDirectional.only(topStart: Radius.circular(25), topEnd: Radius.circular(25))
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(height: 8,),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 16),
                                            child: Text("Google Play",style: TextStyle(color: Colors.white, fontSize: 17),),
                                          ),
                                          SizedBox(height: 5,),
                                         Divider(thickness: 0.5, color: Colors.grey,),

                                         SizedBox(height: 12,),
                                         Padding(
                                            padding: const EdgeInsets.only(left: 17),
                                            child: Text("Add payment method to your Google Account",
                                            style: TextStyle(
                                              color: Colors.white, 
                                              fontSize: 19,
                                              fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),




                                           SizedBox(height: 8,),
                                         Padding(
                                            padding: const EdgeInsets.only(left: 17),
                                            child: Text("rokonshaon@gmsil.com",
                                            style: TextStyle(
                                              color: Colors.grey, 
                                              fontSize: 13.8,
                                              
                                              ),
                                            ),
                                          ),





                                          
                                           SizedBox(height: 20,),
                                         Padding(
                                            padding: const EdgeInsets.only(left: 17),
                                            child: Text("Add a payment method to your Google Account to start your free Trial. You wont't be changed if you cancle before Jan 25, 2026",
                                            style: TextStyle(
                                              color: Colors.grey, 
                                              fontSize: 13.8,

                                              
                                              ),
                                              softWrap: true,
                                            ),
                                          ),
                                          SizedBox(height: 23,),

                                          InkWell(
                                            child: Padding(
                                              padding: const EdgeInsets.only(left: 11),
                                              child: Container(
                                                height: 45,
                                                width: MediaQuery.of(context).size.width*0.94,
                                                decoration: BoxDecoration(
                                                  color: const Color.fromARGB(255, 51, 49, 49),
                                                  border: Border.all(color: Colors.grey),
                                                  borderRadius: BorderRadius.circular(6)
                                                ),
                                                child: Row(
                                                  children: [
                                                    SizedBox(width: 16,),
                                                  Image.asset(
                                                    "assets/Images/contactless.png",
                                                    height: 25,
                                                    width: 25,
                                                  
                                                  ),
                                                    SizedBox(width: 20,),
                                                    Text("Add credit or debit card", style: TextStyle(color: Colors.white, fontSize: 15,),)
                                              
                                                  ],
                                                ),
                                              ),
                                            ),
                                            

                                          )





                                        ],

                                      ),

                                    );
                                  
                                }
                              
                              );
                              
                            }, 
                          child:Text(
                                  " Try 1 month ",
                                  style: TextStyle(
                                    
                          
                                      color: const Color.fromARGB(255, 255, 255, 255),
                                      fontSize: 16, 
                                      fontWeight: FontWeight.bold,
                                    ),
                                ) 
                          ),

                      
                        ],
                      )




                    ],
                  ) ,
      
























      backgroundColor: Colors.black,

    );
  }
}