import 'package:flutter/material.dart';

class MyAbout extends StatelessWidget {
  const MyAbout({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        
                backgroundColor: Color(0xFFE6E1DD),
         appBar: AppBar(
          toolbarHeight: 80,
          title: Text("A B O U T   U S",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 23),),
         ),
         body:SingleChildScrollView(
           child: Column(
             children:[ Container(
               
                decoration:const BoxDecoration(
                   gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                                               Color(0xFFE6E1DD),
           
               // Color.fromARGB(255, 28, 163, 41),    // Ending color
                Color.fromARGB(255, 200, 234, 203), // Starting color
           
              ],
                   ),
                   ),
           
           child:const Padding(
             padding: const EdgeInsets.only(top: 20),
             child:   Column(
             
               children: [
             
                  CircleAvatar( // Circular avatar
             
                        backgroundImage: AssetImage('assets/Images/mittu.jpeg'), // Provide your avatar image
             
                      radius: 60,),
             
                                SizedBox(height: 16), 
                                Center(child: Text("About PawFect care",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),)),
                                SizedBox(height: 10,),
                                Padding(
                                  padding: EdgeInsets.only(left:10.0),
                                  child: Text("   At Pawfect Care, we understand that your furry friends are more than just pets;they are beloved members of your family. Our mission is to provide dog parents with the resources and support they need to ensure the health and happiness of their dogs. ",style: TextStyle(fontSize: 16),),
                                ),
             SizedBox(height: 10,),
                 Padding(
                   padding: const EdgeInsets.only(right:28.0),
                   child: Text("Our Story",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 23),),
                 ),
                 SizedBox(height: 10,),
             Padding(
               padding: EdgeInsets.only(left:10.0,right: 10),
               child: Text("     Pawfect Care was founded out of a deep love for dogs and a desire to make a positive impact on their lives.Our journey began with Mittu, a beloved companion who brought immeasurable joy to our lives. Tragically,we lost Mittu due to health issues that could have been prevented with proper care and information.\nIn Mittu's memory, we set out to create Pawfect Care, a platform dedicated to helping dog parents make informed decisions about their pet's well-being. Our goal is to provide a community where dog lovers can connect, share experiences, and access valuable resources.",style: TextStyle(fontSize: 16),),
             ),
           SizedBox(height: 10,),
                Text("Key Features",style: TextStyle(fontWeight: FontWeight.bold,fontSize:23 ),),
                SizedBox(height: 10,),
                Padding(
                  padding: EdgeInsets.only(left:10.0,right: 10),
                  child: Text("🐾 Personalized Dog Profiles: Create a unique profile for your dog, complete with their name and photo.Cherish the memories of your furry friend forever.",style: TextStyle(fontSize: 16),),
                ),
                                SizedBox(height: 10,),

                Padding(
                  padding: EdgeInsets.only(left:10.0,right: 10),
                  child: Text("🤖 Ask PawBot: Have questions about your dog's health, behavior, or care? Our friendly PawBot chatbot is here to provide answers and guidance 24/7.",style: TextStyle(fontSize: 16),),
                ),
                                SizedBox(height: 10,),

                Padding(
                  padding: EdgeInsets.only(left:10.0,right: 10),
                  child: Text("📸 Share & Connect: Share photos of your dog and their adventures. Connect with other dog parents,offer support, and celebrate each other's furry companions. ",style: TextStyle(fontSize: 16),),
                ),
                               SizedBox(height: 10,),

                Padding(
                  padding: EdgeInsets.only(left:10.0,right: 10),
                  child: Text("💬 Community Interaction:, Engage with a vibrant community of dog lovers. Discuss health tips,training techniques, and heartwarming stories.",style: TextStyle(fontSize: 16),),
                ),
                                SizedBox(height: 10,),

                Padding(
                  padding: EdgeInsets.only(left:10.0,right: 10),
                  child: Text("⚕️ Health Insights: Stay informed about essential vaccinations and health check-ups to keep your dog in top shape. Learn from the experiences of fellow users.",style: TextStyle(fontSize: 16),),
                ),
           
           

                Text(" Our Promise",style: TextStyle(fontWeight: FontWeight.bold,fontSize:23 ),),
                SizedBox(height: 10,),
                Padding(
                  padding: EdgeInsets.only(left:10.0,right: 10),
                  child: Text("At Pawfect Care, we are committed to promoting responsible dog parenting and fostering a supportive community. Our aim is to ensure that no dog parent feels alone on their journey. Together, we can provide the love, care, and protection that our loyal companions deserve.Join us in honoring the memory of Mittu and all the dogs that have touched our hearts.Let's make Pawfect Care a loving and informative space for every dog parent.",style: TextStyle(fontSize: 16),),
                ),



Text("Contact Us",style: TextStyle(fontWeight: FontWeight.bold,fontSize:23 ),),
SizedBox(height:10),
Padding(
  padding: EdgeInsets.only(left:10.0,right: 10.0),
  child:   Text("If you have any questions, encounter issues while using our app,or just want to say hello, please feel free to reach out to us at poojapadmakumar03@gmail.com. We value your feedback and are here to assist you.",style: TextStyle(fontSize: 16),),
),
SizedBox(height: 20,),
Padding(
  padding: EdgeInsets.only(left:80.0,right: 40),
  child:   Text("Thank you for being a part of the Pawfect Care community.",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Color.fromARGB(255, 75, 107, 51)),),
)   ,      
        
    SizedBox(height: 40,)       
           
           
           
               ],
             
             ),
           ),
           
             ),
             ]
           ),
         ) ,
      ),
    );
  }
}