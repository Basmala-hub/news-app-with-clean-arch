import 'package:news_app/features/home/domain/entites/news_model_entity.dart';

class NewsModelDto {
  String? status;
  int? totalResults;
  List<ArticlesDto>? articles;

  NewsModelDto({this.status, this.totalResults, this.articles});

  NewsModelDto.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    totalResults = json['totalResults'];
    if (json['articles'] != null) {
      articles = <ArticlesDto>[];
      json['articles'].forEach((v) {
        articles!.add(ArticlesDto.fromJson(v));
      });
    }
  }
  NewsEntity toEntity() => NewsEntity(
    articles: articles?.map((toElement) => toElement.toEntity()).toList() ?? [],
    totalResults: totalResults ?? 0,
    status: status ?? "",
  );
}

class ArticlesDto {
  SourceDto? source;
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  String? publishedAt;
  String? content;

  ArticlesDto({
    this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  ArticlesDto.fromJson(Map<String, dynamic> json) {
    source = json['source'] != null ? SourceDto.fromJson(json['source']) : null;
    author = json['author'];
    title = json['title'];
    description = json['description'];
    url = json['url'];
    urlToImage = json['urlToImage'];
    publishedAt = json['publishedAt'];
    content = json['content'];
  }
  ArticlesEntity toEntity() {
    return ArticlesEntity(
      author: author ?? "",
      content: content ?? "",
      description: description ?? "",
      publishedAt: publishedAt ?? "",
      title: title ?? "",
      url: url ?? "",
      urlToImage: urlToImage ?? "",
    );
  }
}

class SourceDto {
  String? id;
  String? name;

  SourceDto({this.id, this.name});

  SourceDto.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['name'] = name;
    return data;
  }
}
