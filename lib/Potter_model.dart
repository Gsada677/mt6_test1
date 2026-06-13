import 'dart:math';

class PotterModel {
 final String fullName;
 final String nickName;
 final String hogwartsHouse;
 final String interpretedBy;
 final String image;
 final String birthdate;
 final int index;
 final List<List<String>>children;

  PotterModel({required this.fullName,
    required this.nickName,
    required this.hogwartsHouse,
    required this.interpretedBy,
    required this.image, required this.birthdate,
    required this.index, required this.children});
  factory PotterModel.fromJson(Map<String,dynamic>json){
    return PotterModel(fullName: json['fullName'], nickName: json['nickName'],
        hogwartsHouse: json['hogwartsHouse'], interpretedBy: json['interpretedBy'],
        image: json['image']as String, birthdate: json['birthdate'],
        index: json['index']as int, children:
        (json['children']as List).map((e)=>List<String>.from(e)).toList(),
    );
  }
}
