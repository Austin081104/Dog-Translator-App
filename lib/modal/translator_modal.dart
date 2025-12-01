class TranslatorModal {
  String? id;
  String? postName;
  String? postAudio;

  TranslatorModal({this.id, this.postName, this.postAudio});

  TranslatorModal.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    postName = json['post_name'];
    postAudio = json['post_audio'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['post_name'] = postName;
    data['post_audio'] = postAudio;
    return data;
  }

  static List<TranslatorModal> ofdata(List data) {
    return data.map((e) => TranslatorModal.fromJson(e)).toList();
  }
}
