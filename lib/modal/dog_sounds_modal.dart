class DogSounds {
  String? id;
  String? postName;
  String? postImage;
  String? postAudio;

  DogSounds({this.id, this.postName, this.postImage, this.postAudio});

  DogSounds.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    postName = json['post_name'];
    postImage = json['post_image'];
    postAudio = json['post_audio'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['post_name'] = postName;
    data['post_image'] = postImage;
    data['post_audio'] = postAudio;
    return data;
  }

  static List<DogSounds> ofdata(List data) {
    return data.map((e) => DogSounds.fromJson(e)).toList();
  }
}
