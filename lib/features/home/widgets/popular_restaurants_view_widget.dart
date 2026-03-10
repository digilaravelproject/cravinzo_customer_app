import 'package:stackfood_multivendor/common/widgets/custom_distance_cliper_widget.dart';
import 'package:stackfood_multivendor/common/widgets/custom_favourite_widget.dart';
import 'package:stackfood_multivendor/common/widgets/custom_ink_well_widget.dart';
import 'package:stackfood_multivendor/features/home/widgets/arrow_icon_button_widget.dart';
import 'package:stackfood_multivendor/features/home/widgets/icon_with_text_row_widget.dart';
import 'package:stackfood_multivendor/features/language/controllers/localization_controller.dart';
import 'package:stackfood_multivendor/features/restaurant/controllers/restaurant_controller.dart';
import 'package:stackfood_multivendor/common/models/restaurant_model.dart';
import 'package:stackfood_multivendor/features/favourite/controllers/favourite_controller.dart';
import 'package:stackfood_multivendor/helper/responsive_helper.dart';
import 'package:stackfood_multivendor/helper/route_helper.dart';
import 'package:stackfood_multivendor/util/dimensions.dart';
import 'package:stackfood_multivendor/util/images.dart';
import 'package:stackfood_multivendor/util/styles.dart';
import 'package:stackfood_multivendor/common/widgets/custom_image_widget.dart';
import 'package:stackfood_multivendor/features/restaurant/screens/restaurant_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class PopularRestaurantsViewWidget extends StatelessWidget {
  final bool isRecentlyViewed;
  const PopularRestaurantsViewWidget({super.key, this.isRecentlyViewed = false});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RestaurantController>(builder: (restController) {
      List<Restaurant>? restaurantList = isRecentlyViewed ? restController.recentlyViewedRestaurantList : restController.popularRestaurantList;

      if(restaurantList != null && restaurantList.isEmpty) {
        return const SizedBox();
      }

        return Padding(
          padding: EdgeInsets.symmetric(vertical: ResponsiveHelper.isMobile(context) ? Dimensions.paddingSizeDefault : Dimensions.paddingSizeLarge),
          child: SizedBox(
            width: Dimensions.webMaxWidth,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                ResponsiveHelper.isDesktop(context) ? Padding(
                  padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeLarge),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text(isRecentlyViewed ? 'recently_viewed_restaurants'.tr : 'popular_restaurants'.tr,
                      style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge, fontWeight: FontWeight.w600),
                    ),

                    ArrowIconButtonWidget(onTap: () {
                      Get.toNamed(RouteHelper.getAllRestaurantRoute(isRecentlyViewed ? 'recently_viewed' : 'popular'));
                    }),
                  ]),
                ) : Padding(
                  padding: const EdgeInsets.only(left: Dimensions.paddingSizeDefault, right: Dimensions.paddingSizeDefault, bottom: Dimensions.paddingSizeLarge),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text(isRecentlyViewed ? 'recently_viewed_restaurants'.tr : 'popular_restaurants'.tr,
                      style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge, fontWeight: FontWeight.w600),
                    ),
                    ArrowIconButtonWidget(onTap: () {
                      Get.toNamed(RouteHelper.getAllRestaurantRoute(isRecentlyViewed ? 'recently_viewed' : 'popular'));
                    }),
                  ]),
                ),


               restaurantList != null ? SizedBox(
                   height: 310,
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisExtent: 240,
                      mainAxisSpacing: Dimensions.paddingSizeDefault,
                      crossAxisSpacing: Dimensions.paddingSizeDefault,
                    ),
                    itemCount: restaurantList.length,
                    padding: EdgeInsets.only(right: ResponsiveHelper.isMobile(context) ? Dimensions.paddingSizeDefault : 0),
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      bool isAvailable = restaurantList[index].open == 1 && restaurantList[index].active!;
                      return Padding(
                        padding: EdgeInsets.only(left: (ResponsiveHelper.isDesktop(context) && index == 0 && Get.find<LocalizationController>().isLtr) ? 0 : Dimensions.paddingSizeDefault),
                        child: Container(
                          width: ResponsiveHelper.isDesktop(context) ? 253 : MediaQuery.of(context).size.width * 0.6,
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                            boxShadow: [
                              BoxShadow(
                                color: Theme.of(context).shadowColor.withValues(alpha: 0.5),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: CustomInkWellWidget(
                            onTap: () => Get.toNamed(
                              RouteHelper.getRestaurantRoute(restaurantList[index].id, slug: restaurantList[index].slug ?? ''),
                              arguments: RestaurantScreen(restaurant: restaurantList[index]),
                            ),
                            radius: Dimensions.radiusDefault,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // ── IMAGE 80% ──────────────────────────────────────
                                Expanded(
                                  flex: 80,
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      ClipRRect(
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(Dimensions.radiusDefault),
                                          topRight: Radius.circular(Dimensions.radiusDefault),
                                        ),
                                        child: CustomImageWidget(
                                          image: '${restaurantList[index].coverPhotoFullUrl}',
                                          fit: BoxFit.cover,
                                          isRestaurant: true,
                                        ),
                                      ),

                                      // Dark overlay when closed
                                      if (!isAvailable)
                                        Positioned.fill(
                                          child: ClipRRect(
                                            borderRadius: const BorderRadius.only(
                                              topLeft: Radius.circular(Dimensions.radiusDefault),
                                              topRight: Radius.circular(Dimensions.radiusDefault),
                                            ),
                                            child: Container(color: Colors.black.withValues(alpha: 0.3)),
                                          ),
                                        ),

                                      // Closed badge
                                      if (!isAvailable)
                                        Positioned(
                                          top: 20, left: 0, right: 0,
                                          child: Center(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: Theme.of(context).colorScheme.error.withValues(alpha: 0.7),
                                                borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
                                              ),
                                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                              child: Row(mainAxisSize: MainAxisSize.min, children: [
                                                Icon(Icons.access_time, size: 12, color: Theme.of(context).cardColor),
                                                const SizedBox(width: 4),
                                                Text('closed_now'.tr, style: robotoMedium.copyWith(color: Theme.of(context).cardColor, fontSize: Dimensions.fontSizeSmall)),
                                              ]),
                                            ),
                                          ),
                                        ),

                                      // Favourite button
                                      Positioned(
                                        top: Dimensions.paddingSizeExtraSmall,
                                        right: Dimensions.paddingSizeExtraSmall,
                                        child: GetBuilder<FavouriteController>(builder: (favouriteController) {
                                          bool isWished = favouriteController.wishRestIdList.contains(restaurantList[index].id);
                                          return CustomFavouriteWidget(
                                            isWished: isWished,
                                            isRestaurant: true,
                                            restaurant: restaurantList[index],
                                          );
                                        }),
                                      ),
                                    ],
                                  ),
                                ),

                                // ── CONTENT fixed height ───────────────────────────
                                SizedBox(
                                  height: 60,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                                    child: Row(
                                      children: [
                                        // Restaurant logo
                                        Container(
                                          height: 38, width: 38,
                                          decoration: BoxDecoration(
                                            color: Theme.of(context).cardColor,
                                            border: Border.all(color: Theme.of(context).disabledColor.withValues(alpha: 0.2), width: 1.5),
                                            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                          ),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                            child: CustomImageWidget(
                                              image: '${restaurantList[index].logoFullUrl}',
                                              fit: BoxFit.cover, height: 38, width: 38,
                                              isRestaurant: true,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: Dimensions.paddingSizeSmall),

                                        // Name + delivery time
                                        Expanded(
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                restaurantList[index].name!,
                                                overflow: TextOverflow.ellipsis,
                                                maxLines: 1,
                                                style: robotoBold.copyWith(fontSize: Dimensions.fontSizeSmall),
                                              ),
                                              Row(children: [
                                                Icon(Icons.access_time_outlined, size: 9, color: Theme.of(context).hintColor),
                                                const SizedBox(width: 2),
                                                Flexible(child: Text(
                                                  '${restaurantList[index].deliveryTime}',
                                                  overflow: TextOverflow.ellipsis,
                                                  style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall - 1, color: Theme.of(context).hintColor),
                                                )),
                                              ]),
                                            ],
                                          ),
                                        ),

                                        // Distance
                                        Text(
                                          '${restController.getRestaurantDistance(
                                            LatLng(double.parse(restaurantList[index].latitude!), double.parse(restaurantList[index].longitude!)),
                                          ).toStringAsFixed(1)} ${'km'.tr}',
                                          style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).primaryColor),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ) : const PopularRestaurantShimmer()
              ],
            ),

          ),
        );
      }
    );
  }
}


class PopularRestaurantShimmer extends StatelessWidget {
  const PopularRestaurantShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisExtent: 230,
          mainAxisSpacing: Dimensions.paddingSizeDefault,
          crossAxisSpacing: Dimensions.paddingSizeDefault,
        ),
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.only(left: ResponsiveHelper.isMobile(context) ? Dimensions.paddingSizeDefault : 0, right: ResponsiveHelper.isMobile(context) ? Dimensions.paddingSizeDefault : 0),
        itemCount: 10,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(left: index == 0 ? 0 : Dimensions.paddingSizeDefault),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
              border: Border.all(color: Theme.of(context).shadowColor),
            ),
            child: Column(
              children: [
                Expanded(
                  flex: 80,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(Dimensions.radiusDefault),
                      topRight: Radius.circular(Dimensions.radiusDefault),
                    ),
                    child: Shimmer(
                      child: Container(color: Theme.of(context).shadowColor),
                    ),
                  ),
                ),
                Expanded(
                  flex: 20,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                    child: Row(children: [
                      Shimmer(child: Container(height: 30, width: 30, color: Theme.of(context).shadowColor)),
                      const SizedBox(width: 8),
                      Expanded(child: Shimmer(child: Container(height: 12, color: Theme.of(context).shadowColor))),
                    ]),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

