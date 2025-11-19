// ---------------------------
// Flutter & Dart Core
// ---------------------------
export 'dart:async';
export 'dart:math';
export 'package:flutter/material.dart';
export 'package:flutter/services.dart';

// ---------------------------
// Third-party Packages
// ---------------------------
export 'package:get/get.dart';
export 'package:font_awesome_flutter/font_awesome_flutter.dart';
export 'package:shared_preferences/shared_preferences.dart';
export 'package:hive/hive.dart';
export 'package:hive_flutter/hive_flutter.dart';
export 'package:uuid/uuid.dart';
export 'package:email_validator/email_validator.dart';
export 'package:permission_handler/permission_handler.dart';
export 'package:flutter_local_notifications/flutter_local_notifications.dart';

// ---------------------------
// Firebase
// ---------------------------
export 'package:firebase_core/firebase_core.dart';
export 'package:firebase_auth/firebase_auth.dart';
export 'package:cloud_firestore/cloud_firestore.dart';
export 'package:todo_app/firebase_options.dart';

// ---------------------------
// App Services / Utils / Repositories
// ---------------------------
export '../services/firebase_service.dart';
export '../services/notification_service.dart';
export '../services/splash_services.dart';
export '../repositories/todo_repository.dart';
export '../utils/utils.dart';
export '../utils/responsive.dart';
export '../db/todo_db.dart';

// ---------------------------
// Controllers
// ---------------------------
export '../../../controllers/todo_controller.dart';
export 'package:todo_app/controllers/signup_controller.dart';
export 'package:todo_app/controllers/signin_controller.dart';

// ---------------------------
// Models
// ---------------------------
export '../models/todo_model.dart';

// ---------------------------
// Shared Resources
// ---------------------------
export '../../../res/constants.dart';

// ---------------------------
// Pages
// ---------------------------
export 'package:todo_app/pages/home/todo_list_page.dart';
export 'package:todo_app/pages/todo/todo_detail_page.dart';
export 'package:todo_app/pages/todo/todo_form_sheet.dart';
export 'package:todo_app/pages/sign_in/signin_page.dart';
export 'package:todo_app/pages/sign%20up/signup_page.dart';
export 'package:todo_app/pages/splash_page.dart';

// ---------------------------
// Components (Home)
// ---------------------------
export 'package:todo_app/pages/home/components/back_decoration.dart';
export 'package:todo_app/pages/home/components/floating_action.dart';
export 'package:todo_app/pages/home/components/task_page_holder.dart';
export 'package:todo_app/pages/home/components/task_list.dart';
export 'package:todo_app/pages/home/components/task_page_view.dart';
export 'package:todo_app/pages/home/components/task_detail_container.dart';
export 'package:todo_app/pages/home/components/task_detail_col.dart';

// ---------------------------
// Components (Todo Form)
// ---------------------------
export 'package:todo_app/pages/todo/components/text_input.dart';
export 'package:todo_app/pages/todo/components/description_input.dart';
export 'package:todo_app/pages/todo/components/lable_input.dart';
export 'package:todo_app/pages/todo/components/task_button.dart';

// ---------------------------
// Components (Sign In)
// ---------------------------
export 'package:todo_app/pages/sign_in/components/back_button.dart';
export 'package:todo_app/pages/sign_in/components/signin_body.dart';
export 'package:todo_app/pages/sign_in/components/signin_bar.dart';
export 'package:todo_app/pages/sign_in/components/signin_input_form.dart';

// ---------------------------
// Components (Sign Up)
// ---------------------------
export 'package:todo_app/pages/sign%20up/components/signup_body.dart';
export 'package:todo_app/pages/sign%20up/components/text_field.dart';
export 'package:todo_app/pages/sign%20up/components/appbar.dart';
export 'package:todo_app/pages/sign%20up/components/button.dart';
export 'package:todo_app/pages/sign%20up/components/input_form.dart';
export 'package:todo_app/pages/sign%20up/components/textfield_sufiix.dart';
