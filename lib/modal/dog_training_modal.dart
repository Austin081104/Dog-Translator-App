class DogTraining {
  String? id;
  String? title;
  String? postImage;
  String? description;

  DogTraining({this.id, this.title, this.postImage, this.description});

  DogTraining.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    postImage = json['post_image'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['post_image'] = postImage;
    data['description'] = description;
    return data;
  }

  static List<DogTraining> ofdata(List data) {
    return data.map((e) => DogTraining.fromJson(e)).toList();
  }
}
