import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        //ENHANCEMENT 1 - LABACT#6*****
        PostCard(
          userName: 'Dave D. Diver',
          postContent: 'Ohhhhhh',
          numOfLikes: 192,
          date: 'January 25, 2026',
          feedImg:
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQaKE68RjDEiiRXEfb6k0iBLk_AYEHRtG7oKg&s',
          profileImageUrl:
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSNtN5v3VkTIwmFdLfDP3__S0NEu-1x4ynh4A&s',
        ),
        PostCard(
          userName: 'Bancho D. Goat',
          postContent: 'Fayahh',
          numOfLikes: 671,
          date: 'January 25, 2026',
          feedImg:
              'https://thenerdstash.com/wp-content/uploads/2023/07/Dave-the-Diver-Review.jpg',
          profileImageUrl:
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQWq8gYyPsqDDRzulIBc26IEKanPvwA016thg&s',
        ),
        //ENHANCEMENT 2 - LABACT#6*****
        Padding(
          padding: EdgeInsets.only(left: 15.w, top: 10.h, bottom: 5.h),
          child: Text(
            'Advertisement Promotion',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
          ),
        ),
        CarouselSlider(
          options: CarouselOptions(
            enableInfiniteScroll: false,
            height: 350.h,
            padEnds: false,
          ),
          items: daveCarouselItems(),
        ),

        //ENHANCEMENT 1 - LABACT#6*****
        PostCard(
          userName: 'Mr. Penguin',
          postContent: 'Im the Goat',
          numOfLikes: 7583,
          date: 'January 25, 2026',
          feedImg:
              'https://www.bollywoodshaadis.com/img/article-202612321151076510000.webp',
          profileImageUrl:
              'https://imagesvs.oneindia.com/img/2026/01/penguin-viral-video-1769232930.jpg',
        ),
        PostCard(
          userName: 'Mr. Penguin',
          postContent: 'Going to the Mountain',
          numOfLikes: 777,
          date: 'January 25, 2026',
          profileImageUrl:
              'https://imagesvs.oneindia.com/img/2026/01/penguin-viral-video-1769232930.jpg',
        ),
        //ENHANCEMENT 2 - LABACT#6*****
        Padding(
          padding: EdgeInsets.only(left: 15.w, top: 10.h, bottom: 5.h),
          child: Text(
            'Advertisement Promotion',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
          ),
        ),
        CarouselSlider(
          options: CarouselOptions(
            enableInfiniteScroll: false,
            height: 350.h,
            padEnds: false,
          ),
          items: penguinCarouselItems(),
        ),

        //ENHANCEMENT 1 - LABACT#6*****
        PostCard(
          userName: 'Red lily Spider',
          postContent: 'Death Flower',
          numOfLikes: 1482,
          date: 'January 25, 2026',
          feedImg:
              'https://cdn.mos.cms.futurecdn.net/TUAFeQ2nv9txmWW5GSjeGg-1920-80.jpg',
          profileImageUrl:
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcShtCbutpkRiGd5tN7sKz5V8bw-7k3G5NNfBg&s',
        ),
        PostCard(
          userName: 'Marigold',
          postContent: 'Like a Sunset',
          numOfLikes: 921,
          date: 'January 25, 2026',
          profileImageUrl:
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRFtMkgdScVSd0i7CO9ULTfCEZPpyMFNSKKGg&s',
        ),
        //ENHANCEMENT 2 - LABACT#6*****
        Padding(
          padding: EdgeInsets.only(left: 15.w, top: 10.h, bottom: 5.h),
          child: Text(
            'Advertisement Promotion',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
          ),
        ),
        CarouselSlider(
          options: CarouselOptions(
            enableInfiniteScroll: false,
            height: 350.h,
            padEnds: false,
          ),
          items: flowerCarouselItems(),
        ),

        SizedBox(height: 20.h),
      ],
    );
  }

  //ENHANCEMENT 2 - LABACT#6*****
  List<Widget> daveCarouselItems() {
    return [
      PostCard(
        userName: 'Dave D. Diver',
        feedImg:
            'https://static.wikia.nocookie.net/dave-the-diver/images/a/a5/Dtd_epilogue_momo.jpg/revision/latest/smart/width/250/height/250?cb=20230927031133',
        profileImageUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRE-LQDGduLJvfob0c5sGLyWglzeFZnzp0eOtqjjIMh&s',
        postContent: 'Kamusta',
        date: 'January 25, 2026',
        adsMarket: 'Meow Meow',
      ),
      PostCard(
        userName: 'Bancho D. Goat',
        feedImg: 'https://i.ytimg.com/vi/3JhV90_2Z4s/maxresdefault.jpg',
        profileImageUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQWq8gYyPsqDDRzulIBc26IEKanPvwA016thg&s',
        postContent: 'Kamusta',
        date: 'January 25, 2026',
        adsMarket: 'Oooos Oooos Oooos!',
      ),
      PostCard(
        userName: 'Cobra',
        feedImg:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRqZkkMv6zzNHfe42ytumXOx4P-VAHDdcqORg&s',
        profileImageUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTW8hgrkbUPCs9p2WZXhs-c5OvktcEdNUkDtg&s',
        postContent: 'Okay??',
        date: 'January 25, 2026',
        adsMarket: 'Gold',
      ),
      PostCard(
        userName: 'Dave D. Diver',
        feedImg:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQVrByqAaDv8HeFJnaGQx7nzSQz1l8YawErgA&s',
        profileImageUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRE-LQDGduLJvfob0c5sGLyWglzeFZnzp0eOtqjjIMh&s',
        postContent: 'To the Jungle!',
        date: 'January 25, 2026',
        adsMarket: 'Jungle Update',
      ),
      PostCard(
        userName: 'Dave D. Diver',
        feedImg:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTDODu3yPVnFqLImr0_D4YjFWXqwPb6BGj-aQ&s',
        profileImageUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRE-LQDGduLJvfob0c5sGLyWglzeFZnzp0eOtqjjIMh&s',
        postContent: 'Whole Gang',
        date: 'January 25, 2026',
        adsMarket: 'Dave Man',
      ),
    ];
  }

  //ENHANCEMENT 2 - LABACT#6*****
  List<Widget> penguinCarouselItems() {
    return [
      PostCard(
        userName: 'Mr. Penguin',
        feedImg:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQegZjEJdaJTiDYhg4Ry0ZyGGXVdI6T49yGsw&s',
        profileImageUrl:
            'https://imagesvs.oneindia.com/img/2026/01/penguin-viral-video-1769232930.jpg',
        postContent: 'Nature no more',
        date: 'January 25, 2026',
        adsMarket: 'Goated Penguin',
      ),
      PostCard(
        userName: 'Mr. Penguin',
        feedImg:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR4PYOppVuKSMiWiDgC8KX1AiZ-suyhYYTQfw&s',
        profileImageUrl:
            'https://imagesvs.oneindia.com/img/2026/01/penguin-viral-video-1769232930.jpg',
        postContent: 'Nature no more',
        date: 'January 25, 2026',
        adsMarket: 'Goated Penguin',
      ),
      PostCard(
        userName: 'Mr. Penguin',
        feedImg:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQNJc_JoX23-Lcf7JYiQUlpfA8OXIsbtXW5lQ&s',
        profileImageUrl:
            'https://imagesvs.oneindia.com/img/2026/01/penguin-viral-video-1769232930.jpg',
        postContent: 'Nature no more',
        date: 'January 25, 2026',
        adsMarket: 'Goated Penguin',
      ),
      PostCard(
        userName: 'Mr. Penguin',
        feedImg:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSlc_QhLW6Nz8hnQuV1ULPkwNWB8Q9MjtVDtg&s',
        profileImageUrl:
            'https://imagesvs.oneindia.com/img/2026/01/penguin-viral-video-1769232930.jpg',
        postContent: 'Nature no more',
        date: 'January 25, 2026',
        adsMarket: 'Goated Penguin',
      ),
      PostCard(
        userName: 'Mr. Penguin',
        feedImg:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ5pg4V39FZ9mN5PPYDLjs0y-1LW_MT4DIIRA&s',
        profileImageUrl:
            'https://imagesvs.oneindia.com/img/2026/01/penguin-viral-video-1769232930.jpg',
        postContent: 'Nature no more',
        date: 'January 25, 2026',
        adsMarket: 'Goated Penguin',
      ),
    ];
  }

  //ENHANCEMENT 2 - LABACT#6*****
  List<Widget> flowerCarouselItems() {
    return [
      PostCard(
        userName: 'Red Spider Lily',
        feedImg:
            'https://www.epicgardening.com/wp-content/uploads/2019/11/How-to-grow-red-spider-lily.jpeg',
        profileImageUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcShtCbutpkRiGd5tN7sKz5V8bw-7k3G5NNfBg&s',
        postContent: 'Death Flower',
        date: 'January 25, 2026',
        adsMarket: 'Red Flower',
      ),
      PostCard(
        userName: 'Agaphantus',
        feedImg:
            'https://www.planetnatural.com/wp-content/uploads/2024/04/Lily-of-the-Nile.jpg',
        profileImageUrl:
            'https://cdn.britannica.com/68/188768-050-2D39331A/lily-African-Nile.jpg',
        postContent: 'Lily of the Nile',
        date: 'January 25, 2026',
        adsMarket: 'Blue Flower',
      ),
      PostCard(
        userName: 'Lilac',
        feedImg:
            'https://cdn.shopify.com/s/files/1/0720/4569/1176/files/Wallaces_Garden_Center_Bettendorf_Iowa-blossoming-lilac-tree-branch.jpg?v=1746462275',
        profileImageUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRqNoOPDKLc7LHOexX7qStB9oJ1-cQZVFdZqw&s',
        postContent: 'Fragrance Flower',
        date: 'January 25, 2026',
        adsMarket: 'Purple Flower',
      ),
      PostCard(
        userName: 'Marigold',
        feedImg:
            'https://www.gardendesign.com/pictures/images/675x529Max/site_3/marigold-flowers-orange-pixabay_12708.jpg',
        profileImageUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRFtMkgdScVSd0i7CO9ULTfCEZPpyMFNSKKGg&s',
        postContent: 'Sunset Flower',
        date: 'January 25, 2026',
        adsMarket: 'Orange Flower',
      ),
      PostCard(
        userName: 'Cornflower',
        feedImg:
            'https://www.marthastewart.com/thmb/zTplmv6Sr6psEoasMP3ol4DK9zY=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/GettyImages-168280484-c3f287fde2a543f5a22587bf3429bb9b.jpg',
        profileImageUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRSZfmLGd1LqPA7c0gL_5s92QQtrk09VK2BRA&s',
        postContent: 'Sea Flower',
        date: 'January 25, 2026',
        adsMarket: 'Blue Flower',
      ),
    ];
  }
}
