import 'package:flutter/material.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/infrastructure/router/i_router.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

class HomeButtonData {
  HomeButtonData(
      this.id, this.name, this.color, this.icon, this.route, this.isDisabled);
  final int id;
  final String name;
  final Color color;
  final IconData icon;
  final String route;
  final bool isDisabled;

  static List<HomeButtonData> get getDatas {
    return [
      HomeButtonData(
        1,
        "Listes de\ncourses".hardcoded,
        AppColors.shopping,
        Icons.shopping_cart_outlined,
        AppRoute.shopping.name,
        false,
      ),
      HomeButtonData(
        2,
        "Mes\ncalendriers".hardcoded,
        AppColors.calendar,
        Icons.calendar_month_outlined,
        AppRoute.calendar.name,
        true,
      ),
      HomeButtonData(
        3,
        "Mes\ntâches",
        AppColors.task,
        Icons.task_alt_outlined,
        AppRoute.task.name,
        true,
      ),
      HomeButtonData(
        4,
        "Mes\nrecettes",
        AppColors.recipe,
        Icons.local_dining_outlined,
        AppRoute.recipe.name,
        true,
      ),
      HomeButtonData(
        5,
        "Mon\nbudget",
        AppColors.budget,
        Icons.euro_outlined,
        AppRoute.budget.name,
        true,
      ),
      HomeButtonData(
        6,
        "Dates\nd'anniversaire",
        AppColors.birthday,
        Icons.cake_outlined,
        AppRoute.birthday.name,
        true,
      ),
      HomeButtonData(
        7,
        "Mes\ncontacts",
        AppColors.contact,
        Icons.contact_page_outlined,
        AppRoute.contact.name,
        true,
      ),
      HomeButtonData(
        8,
        "Mes\nHomFriends",
        AppColors.friends,
        Icons.group_outlined,
        AppRoute.friends.name,
        true,
      ),
    ];
  }

  static List<HomeButtonData> getOrderedData(List<int> order) {
    final list = getDatas;
    list.sort((a, b) => order.indexOf(a.id).compareTo(order.indexOf(b.id)));
    return list;
  }
}
