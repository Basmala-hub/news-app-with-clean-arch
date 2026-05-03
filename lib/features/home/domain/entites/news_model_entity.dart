class NewsEntity {
 const NewsEntity({this.status="status", this.totalResults=0, this.articles=const[]});
 final String status;
 final int totalResults;
 final List<ArticlesEntity> articles;

}

class ArticlesEntity {
 const ArticlesEntity(
      {this.source= const SourceEntity(),
      this.author="author",
      this.title="title",
      this.description="description",
      this.url="url",
      this.urlToImage="urlToImage",
      this.publishedAt="publishedAt",
      this.content="content"});
  final SourceEntity source;
 final String author;
  final String title;final 
 String description;
  final String url;
  final String urlToImage;
  final String publishedAt;
  final String content;


}

class SourceEntity {
const  SourceEntity({this.id="1", this.name="basmala"});
  final String id;
  final String name;

}