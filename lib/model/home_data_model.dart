class HomeData {
  Header? header;
  ContinueWatching? continueWatching;
  YogaCategories? yogaCategories;
  PopularVideos? popularVideos;

  HomeData({
    this.header,
    this.continueWatching,
    this.yogaCategories,
    this.popularVideos,
  });

  HomeData.fromJson(Map<String, dynamic> json) {
    header = json['header'] != null ? Header.fromJson(json['header']) : null;
    continueWatching = json['continueWatching'] != null
        ? ContinueWatching.fromJson(json['continueWatching'])
        : null;
    yogaCategories = json['yogaCategories'] != null
        ? YogaCategories.fromJson(json['yogaCategories'])
        : null;
    popularVideos = json['popularVideos'] != null
        ? PopularVideos.fromJson(json['popularVideos'])
        : null;
  }
}

class Header {
  String? greeting;
  int? notificationCount;
  String? searchPlaceholder;
  bool? shareEnabled;

  Header({
    this.greeting,
    this.notificationCount,
    this.searchPlaceholder,
    this.shareEnabled,
  });

  Header.fromJson(Map<String, dynamic> json) {
    greeting = json['greeting'];
    notificationCount = json['notificationCount'];
    searchPlaceholder = json['searchPlaceholder'];
    shareEnabled = json['shareEnabled'];
  }
}

class ContinueWatching {
  WatchItem? current;
  WatchItem? next;
  String? viewAllLink;

  ContinueWatching({this.current, this.next, this.viewAllLink});

  ContinueWatching.fromJson(Map<String, dynamic> json) {
    current = json['current'] != null
        ? WatchItem.fromJson(json['current'])
        : null;
    next = json['next'] != null ? WatchItem.fromJson(json['next']) : null;
    viewAllLink = json['viewAllLink'];
  }
}

class WatchItem {
  String? id;
  String? title;
  List<String>? tags;
  String? imageUrl;

  WatchItem({this.id, this.title, this.tags, this.imageUrl});

  WatchItem.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    // Safely convert JSON array to List<String>
    if (json['tags'] != null) {
      tags = List<String>.from(json['tags']);
    }
    imageUrl = json['imageUrl'];
  }
}

class YogaCategories {
  List<CategoryItem>? list;
  String? viewAllLink;

  YogaCategories({this.list, this.viewAllLink});

  YogaCategories.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <CategoryItem>[];
      json['list'].forEach((v) {
        list!.add(CategoryItem.fromJson(v));
      });
    }
    viewAllLink = json['viewAllLink'];
  }
}

class CategoryItem {
  String? id;
  String? name;
  int? workouts;
  String? iconUrl;

  CategoryItem({this.id, this.name, this.workouts, this.iconUrl});

  CategoryItem.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    workouts = json['workouts'];
    iconUrl = json['iconUrl'];
  }
}

class PopularVideos {
  List<PopularVideoItem>? list;
  String? seeAllLink;

  PopularVideos({this.list, this.seeAllLink});

  PopularVideos.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <PopularVideoItem>[];
      json['list'].forEach((v) {
        list!.add(PopularVideoItem.fromJson(v));
      });
    }
    seeAllLink = json['seeAllLink'];
  }
}

class PopularVideoItem {
  String? id;
  String? title;
  VideoStats? stats;
  String? details;
  String? thumbnailUrl;

  PopularVideoItem({
    this.id,
    this.title,
    this.stats,
    this.details,
    this.thumbnailUrl,
  });

  PopularVideoItem.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    stats = json['stats'] != null ? VideoStats.fromJson(json['stats']) : null;
    details = json['details'];
    thumbnailUrl = json['thumbnailUrl'];
  }
}

class VideoStats {
  int? kcal;
  int? durationMin;

  VideoStats({this.kcal, this.durationMin});

  VideoStats.fromJson(Map<String, dynamic> json) {
    kcal = json['kcal'];
    durationMin = json['durationMin'];
  }
}
