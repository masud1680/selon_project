import 'package:flutter/material.dart';

class ServiceList extends StatefulWidget {
  const ServiceList({super.key});

  @override
  State<ServiceList> createState() => _ServiceListState();
}

class _ServiceListState extends State<ServiceList> {
  dynamic json1 = [
    {"service": "Haircut", "icon": "assets/service_img/icon_hair.png"},
    {"service": "Facial", "icon": "assets/service_img/icon_facial.png"},
    {"service": "Nails", "icon": "assets/service_img/icon_nails.png"},
    {"service": "Eye", "icon": "assets/service_img/icon_facial.png"},
    {"service": "Mouth", "icon": "assets/service_img/icon_hair.png"},
    {"service": "Haircut", "icon": "assets/service_img/icon_hair.png"},
    {"service": "Facial", "icon": "assets/service_img/icon_facial.png"},
    {"service": "Nails", "icon": "assets/service_img/icon_nails.png"},
    {"service": "Eye", "icon": "assets/service_img/icon_facial.png"},
    {"service": "Mouth", "icon": "assets/service_img/icon_hair.png"},
  ];

  dynamic json2 = [
    {
      "image": "assets/hair_img/image_hair.png",
      "product_name": "Woman Blunt Cut",
      "price": 50,
      "discount_price": 20,
      "working_time": "2",
      "description": "A blunt cut bob is a shorter hairstyle that's c..."
    },
    {
      "image": "assets/hair_img/image_hair01.png",
      "product_name": "Bob/ Lob Cut",
      "price": 55,
      "discount_price": 20,
      "working_time": "1.5",
      "description": "lob haircut is a women's hairstyle that is cut som..."
    },
    {
      "image": "assets/hair_img/image_hair02.png",
      "product_name": "Medium Length Layer Cut",
      "price": 80,
      "discount_price": 0,
      "working_time": "1",
      "description": "Layered hair is a hairstyle that gives the illusion of..."
    },
    {
      "image": "assets/hair_img/image_hair03.png",
      "product_name": "V-Shaped Cut",
      "price": 90,
      "discount_price": 5,
      "working_time": "2.5",
      "description": "There are a lot of variations between v-sh..."
    },
    {
      "image": "assets/hair_img/image_hair.png",
      "product_name": "Woman Blunt Cut",
      "price": 50,
      "discount_price": 20,
      "working_time": "2",
      "description": "A blunt cut bob is a shorter hairstyle that's c..."
    },
    {
      "image": "assets/hair_img/image_hair01.png",
      "product_name": "Bob/ Lob Cut",
      "price": 55,
      "discount_price": 20,
      "working_time": "1.5",
      "description": "lob haircut is a women's hairstyle that is cut som..."
    },
    {
      "image": "assets/hair_img/image_hair02.png",
      "product_name": "Medium Length Layer Cut",
      "price": 80,
      "discount_price": 0,
      "working_time": "1",
      "description": "Layered hair is a hairstyle that gives the illusion of..."
    },
    {
      "image": "assets/hair_img/image_hair03.png",
      "product_name": "V-Shaped Cut",
      "price": 90,
      "discount_price": 5,
      "working_time": "2.5",
      "description": "There are a lot of variations between v-sh..."
    },
    {
      "image": "assets/hair_img/image_hair.png",
      "product_name": "Woman Blunt Cut",
      "price": 50,
      "discount_price": 20,
      "working_time": "2",
      "description": "A blunt cut bob is a shorter hairstyle that's c..."
    },
    {
      "image": "assets/hair_img/image_hair01.png",
      "product_name": "Bob/ Lob Cut",
      "price": 55,
      "discount_price": 20,
      "working_time": "1.5",
      "description": "lob haircut is a women's hairstyle that is cut som..."
    },
    {
      "image": "assets/hair_img/image_hair02.png",
      "product_name": "Medium Length Layer Cut",
      "price": 80,
      "discount_price": 0,
      "working_time": "1",
      "description": "Layered hair is a hairstyle that gives the illusion of..."
    },
    {
      "image": "assets/hair_img/image_hair03.png",
      "product_name": "V-Shaped Cut",
      "price": 90,
      "discount_price": 5,
      "working_time": "2.5",
      "description": "There are a lot of variations between v-sh..."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Icon(Icons.arrow_back_ios, color: Color(0xFF146272)),
        ),

        centerTitle: true,
        title: Text(
          "Service Menu",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),

        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1.0),
          child: Container(color: Color(0xFFE5E5E5), height: 2.0),
        ),
      ),

      body: Column(
        children: [
          // all service mini cards
          Padding(
            padding: const EdgeInsets.only(left: 10, top: 10, bottom: 10),
            child: SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 5),
                    child: InkWell(
                      onTap: () {

                        print("${json1[index]["service"]}");
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: index == 0
                              ? Colors.transparent
                              : Color(0xFFE0F5FA),
                          border: Border.all(color: Color(0xFF146272), width: 1),
                          borderRadius: BorderRadius.circular(40),
                        ),
                        width: 100,
                        height: 20,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,

                          children: [
                            Image(
                              image: AssetImage("${json1[index]["icon"]}"),
                              height: 20,
                              width: 20,
                            ),
                            Text(
                              "${json1[index]["service"]}",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF146272),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              itemCount: 10,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xFFD7E0DA),
                          blurRadius: 2,
                          spreadRadius: 1,
                        ),
                      ]
                    ),
                    height: 114,
                    width: 343,
                    child: Row(
                      spacing: 10,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                "${json2[index]["image"]}",
                              ),
                              fit: BoxFit.fill,
                            ),
                          ),
                          height: 114,
                          width: 114,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 5,
                            children: [

                              // product name, price, time, discount
                              Row(
                                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                spacing: 5,
                                children: [
                                  // product name, price, time
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,

                                    children: [
                                      // product name
                                      Text(
                                        "${json2[index]["product_name"]}",
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      // product price, time
                                      Row(
                                        spacing: 5,
                                        children: [
                                          Text(
                                            "\$${json2[index]["price"]}",
                                            style: TextStyle(
                                              color: Color(0xFF146272),
                                              fontSize: 19,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          CircleAvatar(
                                            backgroundColor: Color(0xFF9E9E9E),
                                            radius: 4.0,
                                          ),
                                          Text(
                                            "${json2[index]["working_time"]} hours",
                                            style: TextStyle(
                                              color: Color(0xFF50555C),
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  // product discount
                                  json2[index]["discount_price"] != 0 ? Container(
                                    decoration: BoxDecoration(
                                      color: Color(0xFFFFF9E5),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    height: 26,
                                    width: 75,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      spacing: 4,
                                      children: [
                                        //icon
                                        Image(
                                          image: AssetImage(
                                            "assets/icon_discount.png",
                                          ),
                                          height: 16,
                                          width: 16,
                                        ),
                                        // Discount name
                                        Text(
                                          "-${json2[index]["discount_price"]}%",
                                          style: TextStyle(
                                            color: Color(0xFFF99B2B),
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ): SizedBox(),
                                ],
                              ),
                              Row(

                                mainAxisAlignment: MainAxisAlignment.spaceBetween,// not working
                                spacing: 25,
                                children: [
                                  SizedBox(
                                    width: 149,
                                    height: 32,
                                    child: Text(
                                      "${json2[index]["description"]}",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 10,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                        print("Some thing...");
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: index == 0 ? Colors.transparent : Color(0xFF116774),
                                        border:Border.all(
                                          width: 2,
                                          color:  index == 0 ? Colors.red : Color(0xFF116774),
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                      width: 32,
                                      height: 32,
                                      child: Center(
                                        child: index == 0 ? Icon(
                                          Icons.remove,
                                          color: Colors.red,
                                        ) : Icon(
                                          Icons.add,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // bottomNavigationBar: BottomNavigationBar(
      //
      //     items: [
      //       BottomNavigationBarItem(
      //         // total service, price, discount
      //           icon: Column(
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             children: [
      //             Row(
      //               spacing: 5,
      //               children: [
      //                 Text(
      //                   "Total",
      //                   style: TextStyle(
      //                       fontSize: 16,
      //                       fontWeight: FontWeight.w700,
      //                       color: Colors.black
      //                   ),
      //                 ),
      //                 Text(
      //                   "(1 Service)",
      //                   style: TextStyle(
      //                       fontSize: 15,
      //                       fontWeight: FontWeight.w400,
      //                       color: Colors.black
      //                   ),
      //                 ),
      //               ],
      //             ),
      //               Row(
      //                 spacing: 5,
      //                 children: [
      //                   Text(
      //                     "\$40",
      //                     style: TextStyle(
      //                         fontSize: 15,
      //                         fontWeight: FontWeight.w700,
      //                         color: Color(0xFF146272),
      //                     ),
      //                   ),
      //                   Text(
      //                     "\$10",
      //                     style: TextStyle(
      //                       fontSize: 15,
      //                       fontWeight: FontWeight.w400,
      //                       color: Colors.black,
      //                     ),
      //                   ),
      //                 ],
      //               )
      //
      //             ],
      //           ),
      //         label: ""
      //       ),
      //       BottomNavigationBarItem(
      //           icon: Container(
      //
      //             decoration: BoxDecoration(
      //               color: Colors.transparent,
      //               border: Border.all(width: 2, color: Color(0xFF146272)),
      //               shape: BoxShape.circle,
      //             ),
      //             height: 52,
      //             width: 51,
      //             child: Image(
      //                 image: AssetImage("assets/icon_message.png"),
      //               width: 55,
      //               height: 55, // size bare na kno ?
      //
      //             ),
      //           ),
      //         label: ""
      //       ),
      //       BottomNavigationBarItem(
      //
      //           icon: Container(
      //
      //             decoration: BoxDecoration(
      //               color: Color(0xFF146272),
      //               borderRadius: BorderRadius.circular(20)
      //             ),
      //
      //             child:  Padding(
      //               padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      //               child: Text(
      //                 "Book Now",
      //                 style: TextStyle(
      //                   fontSize: 15,
      //                   fontWeight: FontWeight.w600,
      //                   color: Colors.white,
      //                 ),
      //               ),
      //             ),
      //           ),
      //           label: ""
      //       )
      //     ]
      // )
      bottomNavigationBar: BottomAppBar(
        color: Colors.transparent,
        child: Row(
          spacing: 25,
          children: [
            // total service, price, discount
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 5,
                  children: [
                    Text(
                      "Total",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      "(1 Service)",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                Row(
                  spacing: 5,
                  children: [
                    Text(
                      "\$40",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF146272),
                      ),
                    ),
                    Text(
                      "\$10",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Row(
              spacing: 5,
              children: [
                InkWell(
                  onTap: () {
                    print("support");
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      border: Border.all(width: 2, color: Color(0xFF146272)),
                      shape: BoxShape.circle,
                    ),
                    height: 52,
                    width: 51,
                    child: Image(
                      image: AssetImage("assets/icon_message.png"),
                      width: 55,
                      height: 55, // size bare na kno ?
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
print("book now");
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xFF146272),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 8,
                      ),
                      child: Text(
                        "Book Now",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
