import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('tr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Surpass'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navTraining.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get navTraining;

  /// No description provided for @navInsights.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get navInsights;

  /// No description provided for @navSocial.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get navSocial;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @resetPasswordDesc.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address and we\'ll send you a link to reset your password.'**
  String get resetPasswordDesc;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get emailHint;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'SEND RESET LINK'**
  String get sendResetLink;

  /// No description provided for @passwordResetSent.
  ///
  /// In en, this message translates to:
  /// **'Password reset link sent to your email'**
  String get passwordResetSent;

  /// No description provided for @continueBtn.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueBtn;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'CREATE ACCOUNT'**
  String get createAccount;

  /// No description provided for @devLogin.
  ///
  /// In en, this message translates to:
  /// **'Dev Login (Pass)'**
  String get devLogin;

  /// No description provided for @surpassTitle.
  ///
  /// In en, this message translates to:
  /// **'Surpass'**
  String get surpassTitle;

  /// No description provided for @surpassSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Surpass Your Limits'**
  String get surpassSubtitle;

  /// No description provided for @surpassTagline.
  ///
  /// In en, this message translates to:
  /// **'Your AI Coach Awaits'**
  String get surpassTagline;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordHint;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @usernameHint.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get usernameHint;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPasswordHint;

  /// No description provided for @orContinueWith.
  ///
  /// In en, this message translates to:
  /// **'Or continue with'**
  String get orContinueWith;

  /// No description provided for @google.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get google;

  /// No description provided for @apple.
  ///
  /// In en, this message translates to:
  /// **'Apple'**
  String get apple;

  /// No description provided for @performanceText.
  ///
  /// In en, this message translates to:
  /// **'Performance Excellence Since 2026'**
  String get performanceText;

  /// No description provided for @createYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Your Account'**
  String get createYourAccount;

  /// No description provided for @startJourney.
  ///
  /// In en, this message translates to:
  /// **'Start your fitness journey today'**
  String get startJourney;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember Me'**
  String get rememberMe;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back, Yagiz 👋'**
  String get welcomeBack;

  /// No description provided for @aiCoachInsights.
  ///
  /// In en, this message translates to:
  /// **'AI Coach Insights'**
  String get aiCoachInsights;

  /// No description provided for @todayIs.
  ///
  /// In en, this message translates to:
  /// **'Today is '**
  String get todayIs;

  /// No description provided for @pushDay.
  ///
  /// In en, this message translates to:
  /// **'Push Day'**
  String get pushDay;

  /// No description provided for @targetProtein.
  ///
  /// In en, this message translates to:
  /// **'. Target: 180g Protein.\nYou\'re '**
  String get targetProtein;

  /// No description provided for @kcalAway.
  ///
  /// In en, this message translates to:
  /// **' kcal'**
  String get kcalAway;

  /// No description provided for @awayFromTarget.
  ///
  /// In en, this message translates to:
  /// **' away from your target.'**
  String get awayFromTarget;

  /// No description provided for @macroProgress.
  ///
  /// In en, this message translates to:
  /// **'MACRO PROGRESS'**
  String get macroProgress;

  /// No description provided for @protein.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get protein;

  /// No description provided for @carbs.
  ///
  /// In en, this message translates to:
  /// **'Carbs'**
  String get carbs;

  /// No description provided for @fat.
  ///
  /// In en, this message translates to:
  /// **'Fat'**
  String get fat;

  /// No description provided for @fats.
  ///
  /// In en, this message translates to:
  /// **'Fats'**
  String get fats;

  /// No description provided for @featuredSession.
  ///
  /// In en, this message translates to:
  /// **'FEATURED SESSION'**
  String get featuredSession;

  /// No description provided for @todaysFocus.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Focus:\nUpper Body Strength'**
  String get todaysFocus;

  /// No description provided for @mins.
  ///
  /// In en, this message translates to:
  /// **' mins'**
  String get mins;

  /// No description provided for @muscleUpProgression.
  ///
  /// In en, this message translates to:
  /// **'Muscle-Up Progression'**
  String get muscleUpProgression;

  /// No description provided for @startWorkout.
  ///
  /// In en, this message translates to:
  /// **'Start Workout'**
  String get startWorkout;

  /// No description provided for @restingHR.
  ///
  /// In en, this message translates to:
  /// **'Resting HR'**
  String get restingHR;

  /// No description provided for @bpm.
  ///
  /// In en, this message translates to:
  /// **'BPM'**
  String get bpm;

  /// No description provided for @sleepScore.
  ///
  /// In en, this message translates to:
  /// **'Sleep Score'**
  String get sleepScore;

  /// No description provided for @outOf100.
  ///
  /// In en, this message translates to:
  /// **'/100'**
  String get outOf100;

  /// No description provided for @hydration.
  ///
  /// In en, this message translates to:
  /// **'Hydration'**
  String get hydration;

  /// No description provided for @activity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activity;

  /// No description provided for @steps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get steps;

  /// No description provided for @dayStreak.
  ///
  /// In en, this message translates to:
  /// **'{count} Day Streak'**
  String dayStreak(int count);

  /// No description provided for @calorieRingLabel.
  ///
  /// In en, this message translates to:
  /// **'/ {goal} kcal'**
  String calorieRingLabel(int goal);

  /// No description provided for @todaysPlan.
  ///
  /// In en, this message translates to:
  /// **'TODAY\'S PLAN'**
  String get todaysPlan;

  /// No description provided for @upcoming.
  ///
  /// In en, this message translates to:
  /// **'UPCOMING'**
  String get upcoming;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'COMPLETED'**
  String get completed;

  /// No description provided for @weeklyAnalytics.
  ///
  /// In en, this message translates to:
  /// **'WEEKLY ANALYTICS'**
  String get weeklyAnalytics;

  /// No description provided for @mon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get mon;

  /// No description provided for @tue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get tue;

  /// No description provided for @wed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get wed;

  /// No description provided for @thu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get thu;

  /// No description provided for @fri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get fri;

  /// No description provided for @sat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get sat;

  /// No description provided for @sun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get sun;

  /// No description provided for @calories.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get calories;

  /// No description provided for @kcal.
  ///
  /// In en, this message translates to:
  /// **'kcal'**
  String get kcal;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @min.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get min;

  /// No description provided for @sessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get sessions;

  /// No description provided for @noActiveWorkout.
  ///
  /// In en, this message translates to:
  /// **'No active workout'**
  String get noActiveWorkout;

  /// No description provided for @restTimer.
  ///
  /// In en, this message translates to:
  /// **'REST TIMER'**
  String get restTimer;

  /// No description provided for @skipRest.
  ///
  /// In en, this message translates to:
  /// **'Skip Rest'**
  String get skipRest;

  /// No description provided for @aiInsightDips.
  ///
  /// In en, this message translates to:
  /// **'Keep your elbows close to your body during dips for maximum tricep engagement.'**
  String get aiInsightDips;

  /// No description provided for @set.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get set;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// No description provided for @reps.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get reps;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @kg.
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get kg;

  /// No description provided for @logSetRest.
  ///
  /// In en, this message translates to:
  /// **'Log Set & Start Rest'**
  String get logSetRest;

  /// No description provided for @exercises.
  ///
  /// In en, this message translates to:
  /// **'EXERCISES'**
  String get exercises;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @createWorkout.
  ///
  /// In en, this message translates to:
  /// **'Create Workout'**
  String get createWorkout;

  /// No description provided for @workoutNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Workout name is required'**
  String get workoutNameRequired;

  /// No description provided for @workoutNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Leg Day, Upper Body'**
  String get workoutNameHint;

  /// No description provided for @exerciseNameHint.
  ///
  /// In en, this message translates to:
  /// **'Exercise name'**
  String get exerciseNameHint;

  /// No description provided for @setsHint.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get setsHint;

  /// No description provided for @repsHint.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get repsHint;

  /// No description provided for @distance.
  ///
  /// In en, this message translates to:
  /// **'Distance (m)'**
  String get distance;

  /// No description provided for @weightHint.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get weightHint;

  /// No description provided for @saveWorkout.
  ///
  /// In en, this message translates to:
  /// **'Save Workout'**
  String get saveWorkout;

  /// No description provided for @custom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// No description provided for @weightDips.
  ///
  /// In en, this message translates to:
  /// **'Weighted Dips'**
  String get weightDips;

  /// No description provided for @chest.
  ///
  /// In en, this message translates to:
  /// **'Chest'**
  String get chest;

  /// No description provided for @triceps.
  ///
  /// In en, this message translates to:
  /// **'Triceps'**
  String get triceps;

  /// No description provided for @shoulders.
  ///
  /// In en, this message translates to:
  /// **'Shoulders'**
  String get shoulders;

  /// No description provided for @dipsDesc.
  ///
  /// In en, this message translates to:
  /// **'A compound upper body exercise targeting the chest, triceps, and front deltoids. Lean forward slightly for more chest emphasis.'**
  String get dipsDesc;

  /// No description provided for @noDescription.
  ///
  /// In en, this message translates to:
  /// **'No description available for this exercise.'**
  String get noDescription;

  /// No description provided for @setsTitle.
  ///
  /// In en, this message translates to:
  /// **'SETS'**
  String get setsTitle;

  /// No description provided for @aiFormTips.
  ///
  /// In en, this message translates to:
  /// **'AI FORM TIPS'**
  String get aiFormTips;

  /// No description provided for @dipsTips.
  ///
  /// In en, this message translates to:
  /// **'1. Keep your core braced throughout the movement.\n2. Lean forward slightly to target the chest more.\n3. Lower until your elbows are at 90 degrees.\n4. Push through your palms, not your fingers.'**
  String get dipsTips;

  /// No description provided for @genericExerciseTips.
  ///
  /// In en, this message translates to:
  /// **'Focus on controlled movement and proper form. Breathe out during the exertion phase. Rest between sets as needed.'**
  String get genericExerciseTips;

  /// No description provided for @surpassLabel.
  ///
  /// In en, this message translates to:
  /// **'SURPASS'**
  String get surpassLabel;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @kcalRemaining.
  ///
  /// In en, this message translates to:
  /// **'kcal remaining'**
  String get kcalRemaining;

  /// No description provided for @meals.
  ///
  /// In en, this message translates to:
  /// **'MEALS'**
  String get meals;

  /// No description provided for @scanMealAI.
  ///
  /// In en, this message translates to:
  /// **'Scan Meal with AI'**
  String get scanMealAI;

  /// No description provided for @scanMealDesc.
  ///
  /// In en, this message translates to:
  /// **'Take a photo and let AI analyze macros'**
  String get scanMealDesc;

  /// No description provided for @waterIntake.
  ///
  /// In en, this message translates to:
  /// **'Water Intake'**
  String get waterIntake;

  /// No description provided for @plus250ml.
  ///
  /// In en, this message translates to:
  /// **'+250ml'**
  String get plus250ml;

  /// No description provided for @plus500ml.
  ///
  /// In en, this message translates to:
  /// **'+500ml'**
  String get plus500ml;

  /// No description provided for @grilledChickenRice.
  ///
  /// In en, this message translates to:
  /// **'Grilled Chicken with Rice'**
  String get grilledChickenRice;

  /// No description provided for @grilledChickenBreast.
  ///
  /// In en, this message translates to:
  /// **'Grilled Chicken Breast'**
  String get grilledChickenBreast;

  /// No description provided for @brownRice.
  ///
  /// In en, this message translates to:
  /// **'Brown Rice'**
  String get brownRice;

  /// No description provided for @mixedVegetables.
  ///
  /// In en, this message translates to:
  /// **'Mixed Vegetables'**
  String get mixedVegetables;

  /// No description provided for @oliveOil.
  ///
  /// In en, this message translates to:
  /// **'Olive Oil'**
  String get oliveOil;

  /// No description provided for @logMealJournal.
  ///
  /// In en, this message translates to:
  /// **'Log Meal to Today\'s Journal'**
  String get logMealJournal;

  /// No description provided for @mealLogged.
  ///
  /// In en, this message translates to:
  /// **'Meal logged successfully!'**
  String get mealLogged;

  /// No description provided for @ingredients.
  ///
  /// In en, this message translates to:
  /// **'INGREDIENTS'**
  String get ingredients;

  /// No description provided for @g.
  ///
  /// In en, this message translates to:
  /// **'g'**
  String get g;

  /// No description provided for @cameraPreview.
  ///
  /// In en, this message translates to:
  /// **'Camera Preview'**
  String get cameraPreview;

  /// No description provided for @aiFoodScanner.
  ///
  /// In en, this message translates to:
  /// **'AI FOOD SCANNER'**
  String get aiFoodScanner;

  /// No description provided for @analyzingMeal.
  ///
  /// In en, this message translates to:
  /// **'Analyzing meal macros...'**
  String get analyzingMeal;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @flash.
  ///
  /// In en, this message translates to:
  /// **'Flash'**
  String get flash;

  /// No description provided for @chatHistory.
  ///
  /// In en, this message translates to:
  /// **'CHAT HISTORY'**
  String get chatHistory;

  /// No description provided for @newChat.
  ///
  /// In en, this message translates to:
  /// **'New Chat'**
  String get newChat;

  /// No description provided for @noConversations.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get noConversations;

  /// No description provided for @deleteConversation.
  ///
  /// In en, this message translates to:
  /// **'Delete conversation?'**
  String get deleteConversation;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @clearChatConfirm.
  ///
  /// In en, this message translates to:
  /// **'Clear chat?'**
  String get clearChatConfirm;

  /// No description provided for @clearChatDesc.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to clear this chat history?'**
  String get clearChatDesc;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @clearCurrentChat.
  ///
  /// In en, this message translates to:
  /// **'Clear current chat'**
  String get clearCurrentChat;

  /// No description provided for @aiCoach.
  ///
  /// In en, this message translates to:
  /// **'AI COACH'**
  String get aiCoach;

  /// No description provided for @processing.
  ///
  /// In en, this message translates to:
  /// **'Processing...'**
  String get processing;

  /// No description provided for @activeAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Active Analysis Mode'**
  String get activeAnalysis;

  /// No description provided for @thinking.
  ///
  /// In en, this message translates to:
  /// **'Thinking...'**
  String get thinking;

  /// No description provided for @askCoach.
  ///
  /// In en, this message translates to:
  /// **'Ask your AI coach...'**
  String get askCoach;

  /// No description provided for @photoAttached.
  ///
  /// In en, this message translates to:
  /// **'Photo attached'**
  String get photoAttached;

  /// No description provided for @aiAnalyzeImage.
  ///
  /// In en, this message translates to:
  /// **'AI will analyze this image'**
  String get aiAnalyzeImage;

  /// No description provided for @whatsInPhoto.
  ///
  /// In en, this message translates to:
  /// **'What\'s in this photo?'**
  String get whatsInPhoto;

  /// No description provided for @errorRateLimit.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please wait a moment and try again.'**
  String get errorRateLimit;

  /// No description provided for @errorProcessing.
  ///
  /// In en, this message translates to:
  /// **'Sorry, I couldn\'t process that request. Please try again.'**
  String get errorProcessing;

  /// No description provided for @errorWorkoutGen.
  ///
  /// In en, this message translates to:
  /// **'Sorry, I couldn\'t generate a workout plan. Please try again.'**
  String get errorWorkoutGen;

  /// No description provided for @errorSignIn.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to chat with AI Coach.'**
  String get errorSignIn;

  /// No description provided for @errorAiCoach.
  ///
  /// In en, this message translates to:
  /// **'AI Coach encountered an error. Please try again.'**
  String get errorAiCoach;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @exercisesCount.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get exercisesCount;

  /// No description provided for @noRecentWorkouts.
  ///
  /// In en, this message translates to:
  /// **'No recent workouts logged.'**
  String get noRecentWorkouts;

  /// No description provided for @noMealsToday.
  ///
  /// In en, this message translates to:
  /// **'No meals logged today.'**
  String get noMealsToday;

  /// No description provided for @insightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get insightsTitle;

  /// No description provided for @caloriesBurned.
  ///
  /// In en, this message translates to:
  /// **'Calories Burned'**
  String get caloriesBurned;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'this week'**
  String get thisWeek;

  /// No description provided for @activeTime.
  ///
  /// In en, this message translates to:
  /// **'Active Time'**
  String get activeTime;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'total'**
  String get total;

  /// No description provided for @caloriesBurnedTitle.
  ///
  /// In en, this message translates to:
  /// **'CALORIES BURNED'**
  String get caloriesBurnedTitle;

  /// No description provided for @noDataWeek.
  ///
  /// In en, this message translates to:
  /// **'No data logged yet for this week'**
  String get noDataWeek;

  /// No description provided for @completeWorkoutSee.
  ///
  /// In en, this message translates to:
  /// **'Complete a workout to see your activity here'**
  String get completeWorkoutSee;

  /// No description provided for @heartRate.
  ///
  /// In en, this message translates to:
  /// **'Heart Rate'**
  String get heartRate;

  /// No description provided for @bpmAvg.
  ///
  /// In en, this message translates to:
  /// **'BPM avg'**
  String get bpmAvg;

  /// No description provided for @sleepQuality.
  ///
  /// In en, this message translates to:
  /// **'Sleep Quality'**
  String get sleepQuality;

  /// No description provided for @bodyAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Body Analytics'**
  String get bodyAnalytics;

  /// No description provided for @viewWeightProgress.
  ///
  /// In en, this message translates to:
  /// **'View weight progress, body composition & more'**
  String get viewWeightProgress;

  /// No description provided for @currentWeight.
  ///
  /// In en, this message translates to:
  /// **'Current Weight'**
  String get currentWeight;

  /// No description provided for @noWeightData.
  ///
  /// In en, this message translates to:
  /// **'No weight data logged yet'**
  String get noWeightData;

  /// No description provided for @jan.
  ///
  /// In en, this message translates to:
  /// **'Jan'**
  String get jan;

  /// No description provided for @feb.
  ///
  /// In en, this message translates to:
  /// **'Feb'**
  String get feb;

  /// No description provided for @mar.
  ///
  /// In en, this message translates to:
  /// **'Mar'**
  String get mar;

  /// No description provided for @apr.
  ///
  /// In en, this message translates to:
  /// **'Apr'**
  String get apr;

  /// No description provided for @may.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get may;

  /// No description provided for @jun.
  ///
  /// In en, this message translates to:
  /// **'Jun'**
  String get jun;

  /// No description provided for @bodyFat.
  ///
  /// In en, this message translates to:
  /// **'Body Fat'**
  String get bodyFat;

  /// No description provided for @muscleMass.
  ///
  /// In en, this message translates to:
  /// **'Muscle Mass'**
  String get muscleMass;

  /// No description provided for @waist.
  ///
  /// In en, this message translates to:
  /// **'Waist'**
  String get waist;

  /// No description provided for @visualProgress.
  ///
  /// In en, this message translates to:
  /// **'VISUAL PROGRESS'**
  String get visualProgress;

  /// No description provided for @day1.
  ///
  /// In en, this message translates to:
  /// **'Day 1'**
  String get day1;

  /// No description provided for @day30.
  ///
  /// In en, this message translates to:
  /// **'Day 30'**
  String get day30;

  /// No description provided for @community.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get community;

  /// No description provided for @feed.
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get feed;

  /// No description provided for @challenges.
  ///
  /// In en, this message translates to:
  /// **'Challenges'**
  String get challenges;

  /// No description provided for @leaderboard.
  ///
  /// In en, this message translates to:
  /// **'Leaderboard'**
  String get leaderboard;

  /// No description provided for @noPosts.
  ///
  /// In en, this message translates to:
  /// **'No posts yet'**
  String get noPosts;

  /// No description provided for @startWorkoutShare.
  ///
  /// In en, this message translates to:
  /// **'Start a workout to share your progress!'**
  String get startWorkoutShare;

  /// No description provided for @weeklyChallenge.
  ///
  /// In en, this message translates to:
  /// **'WEEKLY CHALLENGE'**
  String get weeklyChallenge;

  /// No description provided for @dipsChallenge.
  ///
  /// In en, this message translates to:
  /// **'500 Dips Weekly Challenge'**
  String get dipsChallenge;

  /// No description provided for @dipsProgress.
  ///
  /// In en, this message translates to:
  /// **'0 / 500 completed'**
  String get dipsProgress;

  /// No description provided for @joinChallenge.
  ///
  /// In en, this message translates to:
  /// **'Join Challenge'**
  String get joinChallenge;

  /// No description provided for @noActiveChallenges.
  ///
  /// In en, this message translates to:
  /// **'No active challenges'**
  String get noActiveChallenges;

  /// No description provided for @joinChallengeDesc.
  ///
  /// In en, this message translates to:
  /// **'Join a challenge to compete with the community!'**
  String get joinChallengeDesc;

  /// No description provided for @noLeaderboard.
  ///
  /// In en, this message translates to:
  /// **'No leaderboard data'**
  String get noLeaderboard;

  /// No description provided for @completeWorkoutsRank.
  ///
  /// In en, this message translates to:
  /// **'Complete workouts to climb the rankings!'**
  String get completeWorkoutsRank;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @participants.
  ///
  /// In en, this message translates to:
  /// **'participants'**
  String get participants;

  /// No description provided for @athleteProfile.
  ///
  /// In en, this message translates to:
  /// **'ATHLETE PROFILE'**
  String get athleteProfile;

  /// No description provided for @tapChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Tap to change photo'**
  String get tapChangePhoto;

  /// No description provided for @athlete.
  ///
  /// In en, this message translates to:
  /// **'Athlete'**
  String get athlete;

  /// No description provided for @levelLabel.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String levelLabel(int level);

  /// No description provided for @workoutsStat.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get workoutsStat;

  /// No description provided for @streakStat.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get streakStat;

  /// No description provided for @bodyProfile.
  ///
  /// In en, this message translates to:
  /// **'BODY PROFILE'**
  String get bodyProfile;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'EDIT'**
  String get edit;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get height;

  /// No description provided for @weightLabel.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weightLabel;

  /// No description provided for @trainingFocus.
  ///
  /// In en, this message translates to:
  /// **'Training Focus'**
  String get trainingFocus;

  /// No description provided for @calisthenics.
  ///
  /// In en, this message translates to:
  /// **'Calisthenics'**
  String get calisthenics;

  /// No description provided for @bodybuilding.
  ///
  /// In en, this message translates to:
  /// **'Bodybuilding'**
  String get bodybuilding;

  /// No description provided for @hybridCrossfit.
  ///
  /// In en, this message translates to:
  /// **'Hybrid / CrossFit'**
  String get hybridCrossfit;

  /// No description provided for @experience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get experience;

  /// No description provided for @supplements.
  ///
  /// In en, this message translates to:
  /// **'Supplements'**
  String get supplements;

  /// No description provided for @editTrainingSupps.
  ///
  /// In en, this message translates to:
  /// **'Edit Training & Supplements'**
  String get editTrainingSupps;

  /// No description provided for @achievementsTitle.
  ///
  /// In en, this message translates to:
  /// **'ACHIEVEMENTS ({unlocked}/{total})'**
  String achievementsTitle(int unlocked, int total);

  /// No description provided for @noAchievements.
  ///
  /// In en, this message translates to:
  /// **'No achievements yet'**
  String get noAchievements;

  /// No description provided for @targetSkills.
  ///
  /// In en, this message translates to:
  /// **'TARGET SKILLS'**
  String get targetSkills;

  /// No description provided for @noTargetSkills.
  ///
  /// In en, this message translates to:
  /// **'No target skills set yet'**
  String get noTargetSkills;

  /// No description provided for @integrations.
  ///
  /// In en, this message translates to:
  /// **'INTEGRATIONS'**
  String get integrations;

  /// No description provided for @appleHealth.
  ///
  /// In en, this message translates to:
  /// **'Apple Health'**
  String get appleHealth;

  /// No description provided for @googleFit.
  ///
  /// In en, this message translates to:
  /// **'Google Fit'**
  String get googleFit;

  /// No description provided for @connected.
  ///
  /// In en, this message translates to:
  /// **'CONNECTED'**
  String get connected;

  /// No description provided for @disconnect.
  ///
  /// In en, this message translates to:
  /// **'DISCONNECT'**
  String get disconnect;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'SETTINGS'**
  String get settingsTitle;

  /// No description provided for @preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// No description provided for @bodyMetrics.
  ///
  /// In en, this message translates to:
  /// **'Body Metrics'**
  String get bodyMetrics;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @pushNotifications.
  ///
  /// In en, this message translates to:
  /// **'Push Notifications'**
  String get pushNotifications;

  /// No description provided for @unitsMeasurements.
  ///
  /// In en, this message translates to:
  /// **'Units & Measurements'**
  String get unitsMeasurements;

  /// No description provided for @kgCm.
  ///
  /// In en, this message translates to:
  /// **'KG/CM'**
  String get kgCm;

  /// No description provided for @integrationsDevices.
  ///
  /// In en, this message translates to:
  /// **'Integrations & Devices'**
  String get integrationsDevices;

  /// No description provided for @heartRateMonitor.
  ///
  /// In en, this message translates to:
  /// **'Heart Rate Monitor'**
  String get heartRateMonitor;

  /// No description provided for @disconnected.
  ///
  /// In en, this message translates to:
  /// **'DISCONNECTED'**
  String get disconnected;

  /// No description provided for @supportLegal.
  ///
  /// In en, this message translates to:
  /// **'Support & Legal'**
  String get supportLegal;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & AI Support'**
  String get helpSupport;

  /// No description provided for @aboutApp.
  ///
  /// In en, this message translates to:
  /// **'About App'**
  String get aboutApp;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'EDIT PROFILE'**
  String get editProfile;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'LOG OUT'**
  String get logout;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @step1Biometrics.
  ///
  /// In en, this message translates to:
  /// **'Step 1 of 3: Biometrics'**
  String get step1Biometrics;

  /// No description provided for @percent33.
  ///
  /// In en, this message translates to:
  /// **'33%'**
  String get percent33;

  /// No description provided for @tellUsAbout.
  ///
  /// In en, this message translates to:
  /// **'Tell Us About Yourself'**
  String get tellUsAbout;

  /// No description provided for @biometricsDesc.
  ///
  /// In en, this message translates to:
  /// **'This helps your AI Coach calculate your daily calories.'**
  String get biometricsDesc;

  /// No description provided for @genderSection.
  ///
  /// In en, this message translates to:
  /// **'GENDER'**
  String get genderSection;

  /// No description provided for @ageLabel.
  ///
  /// In en, this message translates to:
  /// **'AGE'**
  String get ageLabel;

  /// No description provided for @years.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get years;

  /// No description provided for @heightLabel.
  ///
  /// In en, this message translates to:
  /// **'HEIGHT'**
  String get heightLabel;

  /// No description provided for @cm.
  ///
  /// In en, this message translates to:
  /// **'cm'**
  String get cm;

  /// No description provided for @weightLabelInput.
  ///
  /// In en, this message translates to:
  /// **'WEIGHT'**
  String get weightLabelInput;

  /// No description provided for @nextStep.
  ///
  /// In en, this message translates to:
  /// **'Next Step'**
  String get nextStep;

  /// No description provided for @editBiometrics.
  ///
  /// In en, this message translates to:
  /// **'EDIT BIOMETRICS'**
  String get editBiometrics;

  /// No description provided for @updateStats.
  ///
  /// In en, this message translates to:
  /// **'Update Your Stats'**
  String get updateStats;

  /// No description provided for @biometricsUpdateDesc.
  ///
  /// In en, this message translates to:
  /// **'Keep your profile updated for accurate calorie and macro calculations.'**
  String get biometricsUpdateDesc;

  /// No description provided for @bodyFatPercent.
  ///
  /// In en, this message translates to:
  /// **'Body Fat'**
  String get bodyFatPercent;

  /// No description provided for @percent.
  ///
  /// In en, this message translates to:
  /// **'%'**
  String get percent;

  /// No description provided for @biometricsUpdated.
  ///
  /// In en, this message translates to:
  /// **'Biometrics updated!'**
  String get biometricsUpdated;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @forgeElite.
  ///
  /// In en, this message translates to:
  /// **'FORGE ELITE'**
  String get forgeElite;

  /// No description provided for @step2Training.
  ///
  /// In en, this message translates to:
  /// **'Step 2 of 3: Training Profile'**
  String get step2Training;

  /// No description provided for @percent66.
  ///
  /// In en, this message translates to:
  /// **'66% Complete'**
  String get percent66;

  /// No description provided for @mainFocus.
  ///
  /// In en, this message translates to:
  /// **'What Is Your Main Focus?'**
  String get mainFocus;

  /// No description provided for @trainingFocusDesc.
  ///
  /// In en, this message translates to:
  /// **'Personalize your journey by selecting your primary training methodology.'**
  String get trainingFocusDesc;

  /// No description provided for @calisthenicsSub.
  ///
  /// In en, this message translates to:
  /// **'bodyweight mastery'**
  String get calisthenicsSub;

  /// No description provided for @bodybuildingSub.
  ///
  /// In en, this message translates to:
  /// **'hypertrophy & gym'**
  String get bodybuildingSub;

  /// No description provided for @hybridSub.
  ///
  /// In en, this message translates to:
  /// **'strength & endurance'**
  String get hybridSub;

  /// No description provided for @yearsExperience.
  ///
  /// In en, this message translates to:
  /// **'Years of Experience'**
  String get yearsExperience;

  /// No description provided for @rookie.
  ///
  /// In en, this message translates to:
  /// **'Rookie'**
  String get rookie;

  /// No description provided for @beginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get beginner;

  /// No description provided for @intermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get intermediate;

  /// No description provided for @advanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get advanced;

  /// No description provided for @elite.
  ///
  /// In en, this message translates to:
  /// **'Elite'**
  String get elite;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// No description provided for @yearsPlural.
  ///
  /// In en, this message translates to:
  /// **'Years'**
  String get yearsPlural;

  /// No description provided for @newStarter.
  ///
  /// In en, this message translates to:
  /// **'New Starter'**
  String get newStarter;

  /// No description provided for @eliteAthlete.
  ///
  /// In en, this message translates to:
  /// **'Elite Athlete'**
  String get eliteAthlete;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @editProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'EDIT PROFILE'**
  String get editProfileTitle;

  /// No description provided for @trainingSupplements.
  ///
  /// In en, this message translates to:
  /// **'Training & Supplements'**
  String get trainingSupplements;

  /// No description provided for @updateTrainingDesc.
  ///
  /// In en, this message translates to:
  /// **'Update your training focus and supplement intake.'**
  String get updateTrainingDesc;

  /// No description provided for @trainingFocusSection.
  ///
  /// In en, this message translates to:
  /// **'TRAINING FOCUS'**
  String get trainingFocusSection;

  /// No description provided for @supplementsSection.
  ///
  /// In en, this message translates to:
  /// **'SUPPLEMENTS'**
  String get supplementsSection;

  /// No description provided for @creatine.
  ///
  /// In en, this message translates to:
  /// **'Creatine'**
  String get creatine;

  /// No description provided for @wheyProtein.
  ///
  /// In en, this message translates to:
  /// **'Whey Protein'**
  String get wheyProtein;

  /// No description provided for @preWorkout.
  ///
  /// In en, this message translates to:
  /// **'Pre-Workout'**
  String get preWorkout;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @trainingUpdated.
  ///
  /// In en, this message translates to:
  /// **'Training profile updated!'**
  String get trainingUpdated;

  /// No description provided for @onboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'ONBOARDING'**
  String get onboardingTitle;

  /// No description provided for @step3Goals.
  ///
  /// In en, this message translates to:
  /// **'Step 3 of 3: Unlock Goals'**
  String get step3Goals;

  /// No description provided for @percent100.
  ///
  /// In en, this message translates to:
  /// **'100%'**
  String get percent100;

  /// No description provided for @supplementsHeader.
  ///
  /// In en, this message translates to:
  /// **'Supplements'**
  String get supplementsHeader;

  /// No description provided for @supplementsDesc.
  ///
  /// In en, this message translates to:
  /// **'Select the supplements you currently take.'**
  String get supplementsDesc;

  /// No description provided for @generateAIPlan.
  ///
  /// In en, this message translates to:
  /// **'Generate My AI Plan'**
  String get generateAIPlan;

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get emailRequired;

  /// No description provided for @enterValidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get enterValidEmail;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get passwordRequired;

  /// No description provided for @passwordMin8.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get passwordMin8;

  /// No description provided for @mustContainUpper.
  ///
  /// In en, this message translates to:
  /// **'Must contain uppercase letter'**
  String get mustContainUpper;

  /// No description provided for @mustContainLower.
  ///
  /// In en, this message translates to:
  /// **'Must contain lowercase letter'**
  String get mustContainLower;

  /// No description provided for @mustContainNumber.
  ///
  /// In en, this message translates to:
  /// **'Must contain a number'**
  String get mustContainNumber;

  /// No description provided for @confirmYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm your password'**
  String get confirmYourPassword;

  /// No description provided for @passwordsNoMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsNoMatch;

  /// No description provided for @usernameRequired.
  ///
  /// In en, this message translates to:
  /// **'Username is required'**
  String get usernameRequired;

  /// No description provided for @usernameMin3.
  ///
  /// In en, this message translates to:
  /// **'Username must be at least 3 characters'**
  String get usernameMin3;

  /// No description provided for @usernameInvalid.
  ///
  /// In en, this message translates to:
  /// **'Username can only contain letters, numbers, and underscores'**
  String get usernameInvalid;

  /// No description provided for @noWorkoutsScheduled.
  ///
  /// In en, this message translates to:
  /// **'No workouts scheduled for today'**
  String get noWorkoutsScheduled;

  /// No description provided for @daySummary.
  ///
  /// In en, this message translates to:
  /// **'Day Summary'**
  String get daySummary;

  /// No description provided for @totalCalories.
  ///
  /// In en, this message translates to:
  /// **'Total Calories'**
  String get totalCalories;

  /// No description provided for @fieldNameRequired.
  ///
  /// In en, this message translates to:
  /// **'{fieldName} is required'**
  String fieldNameRequired(String fieldName);

  /// No description provided for @enterValidField.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid {field}'**
  String enterValidField(String field);

  /// No description provided for @fieldBetween.
  ///
  /// In en, this message translates to:
  /// **'{field} must be between {min} and {max}'**
  String fieldBetween(String field, int min, int max);

  /// No description provided for @selectExercise.
  ///
  /// In en, this message translates to:
  /// **'Select Exercise'**
  String get selectExercise;

  /// No description provided for @searchExercises.
  ///
  /// In en, this message translates to:
  /// **'Search exercises...'**
  String get searchExercises;

  /// No description provided for @searchByMuscleOrExercise.
  ///
  /// In en, this message translates to:
  /// **'Search exercise or muscle...'**
  String get searchByMuscleOrExercise;

  /// No description provided for @customExercise.
  ///
  /// In en, this message translates to:
  /// **'Custom Exercise'**
  String get customExercise;

  /// No description provided for @rpe.
  ///
  /// In en, this message translates to:
  /// **'RPE'**
  String get rpe;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @saveTemplate.
  ///
  /// In en, this message translates to:
  /// **'Save Program'**
  String get saveTemplate;

  /// No description provided for @loadTemplate.
  ///
  /// In en, this message translates to:
  /// **'Load Program'**
  String get loadTemplate;

  /// No description provided for @templateNameHint.
  ///
  /// In en, this message translates to:
  /// **'Program name'**
  String get templateNameHint;

  /// No description provided for @noTemplates.
  ///
  /// In en, this message translates to:
  /// **'No saved programs'**
  String get noTemplates;

  /// No description provided for @templateSaved.
  ///
  /// In en, this message translates to:
  /// **'Program saved!'**
  String get templateSaved;

  /// No description provided for @confirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete this program?'**
  String get confirmDelete;

  /// No description provided for @deleteWorkout.
  ///
  /// In en, this message translates to:
  /// **'Delete Workout'**
  String get deleteWorkout;

  /// No description provided for @confirmDeleteWorkout.
  ///
  /// In en, this message translates to:
  /// **'Delete this workout?'**
  String get confirmDeleteWorkout;

  /// No description provided for @addAsRoutine.
  ///
  /// In en, this message translates to:
  /// **'Add as Routine'**
  String get addAsRoutine;

  /// No description provided for @routineAdded.
  ///
  /// In en, this message translates to:
  /// **'Routine added!'**
  String get routineAdded;

  /// No description provided for @selectDays.
  ///
  /// In en, this message translates to:
  /// **'Select Days'**
  String get selectDays;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @bodyComposition.
  ///
  /// In en, this message translates to:
  /// **'BODY COMPOSITION'**
  String get bodyComposition;

  /// No description provided for @bodyMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Body Measurement'**
  String get bodyMeasurement;

  /// No description provided for @leanMass.
  ///
  /// In en, this message translates to:
  /// **'Lean Mass'**
  String get leanMass;

  /// No description provided for @fatMass.
  ///
  /// In en, this message translates to:
  /// **'Fat Mass'**
  String get fatMass;

  /// No description provided for @measure.
  ///
  /// In en, this message translates to:
  /// **'Measure'**
  String get measure;

  /// No description provided for @tapToMeasure.
  ///
  /// In en, this message translates to:
  /// **'Tap to take your first measurement'**
  String get tapToMeasure;

  /// No description provided for @lastMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Last Measurement'**
  String get lastMeasurement;

  /// No description provided for @noMeasurements.
  ///
  /// In en, this message translates to:
  /// **'No measurements yet'**
  String get noMeasurements;

  /// No description provided for @neckCm.
  ///
  /// In en, this message translates to:
  /// **'Neck'**
  String get neckCm;

  /// No description provided for @waistCm.
  ///
  /// In en, this message translates to:
  /// **'Waist'**
  String get waistCm;

  /// No description provided for @hipCm.
  ///
  /// In en, this message translates to:
  /// **'Hip'**
  String get hipCm;

  /// No description provided for @measurementSaved.
  ///
  /// In en, this message translates to:
  /// **'Measurement saved!'**
  String get measurementSaved;

  /// No description provided for @measurementInfo.
  ///
  /// In en, this message translates to:
  /// **'US Navy method: measure neck, waist, and hip (for females) to estimate body fat percentage.'**
  String get measurementInfo;

  /// No description provided for @measurementHistory.
  ///
  /// In en, this message translates to:
  /// **'MEASUREMENT HISTORY'**
  String get measurementHistory;

  /// No description provided for @deleteMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Delete Measurement'**
  String get deleteMeasurement;

  /// No description provided for @deleteMeasurementConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this measurement?'**
  String get deleteMeasurementConfirm;

  /// No description provided for @bodyFatAthletic.
  ///
  /// In en, this message translates to:
  /// **'Athletic'**
  String get bodyFatAthletic;

  /// No description provided for @bodyFatFitness.
  ///
  /// In en, this message translates to:
  /// **'Fitness'**
  String get bodyFatFitness;

  /// No description provided for @bodyFatAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get bodyFatAverage;

  /// No description provided for @bodyFatAboveAverage.
  ///
  /// In en, this message translates to:
  /// **'Above Average'**
  String get bodyFatAboveAverage;

  /// No description provided for @bodyFatEssential.
  ///
  /// In en, this message translates to:
  /// **'Essential Fat'**
  String get bodyFatEssential;

  /// No description provided for @updatedJuly2026.
  ///
  /// In en, this message translates to:
  /// **'Updated July 2026'**
  String get updatedJuly2026;

  /// No description provided for @informationWeCollect.
  ///
  /// In en, this message translates to:
  /// **'Information We Collect'**
  String get informationWeCollect;

  /// No description provided for @personalData.
  ///
  /// In en, this message translates to:
  /// **'Personal Data'**
  String get personalData;

  /// No description provided for @personalDataDesc.
  ///
  /// In en, this message translates to:
  /// **'Name, email, age, gender, and body measurements used to personalize your experience.'**
  String get personalDataDesc;

  /// No description provided for @healthMetrics.
  ///
  /// In en, this message translates to:
  /// **'Health Metrics'**
  String get healthMetrics;

  /// No description provided for @healthMetricsDesc.
  ///
  /// In en, this message translates to:
  /// **'Workout logs, nutrition data, sleep, heart rate, and body composition over time.'**
  String get healthMetricsDesc;

  /// No description provided for @aiInteractionLogs.
  ///
  /// In en, this message translates to:
  /// **'AI Interaction Logs'**
  String get aiInteractionLogs;

  /// No description provided for @aiInteractionLogsDesc.
  ///
  /// In en, this message translates to:
  /// **'Conversation history with your AI Coach to improve coaching quality and personalization.'**
  String get aiInteractionLogsDesc;

  /// No description provided for @howAiUsesYourData.
  ///
  /// In en, this message translates to:
  /// **'How AI Uses Your Data'**
  String get howAiUsesYourData;

  /// No description provided for @aiDataUsageQuote.
  ///
  /// In en, this message translates to:
  /// **'Your data powers your personal AI Coach.'**
  String get aiDataUsageQuote;

  /// No description provided for @solelyForPersonalizedCoaching.
  ///
  /// In en, this message translates to:
  /// **'Solely for personalized coaching'**
  String get solelyForPersonalizedCoaching;

  /// No description provided for @noThirdPartySelling.
  ///
  /// In en, this message translates to:
  /// **'No third-party selling — your data stays yours.'**
  String get noThirdPartySelling;

  /// No description provided for @yourRightsAndControl.
  ///
  /// In en, this message translates to:
  /// **'Your Rights & Control'**
  String get yourRightsAndControl;

  /// No description provided for @exportAllData.
  ///
  /// In en, this message translates to:
  /// **'Export All Data'**
  String get exportAllData;

  /// No description provided for @deleteAccountAndData.
  ///
  /// In en, this message translates to:
  /// **'Delete Account & Data'**
  String get deleteAccountAndData;

  /// No description provided for @precisionSecurityForElitePerformance.
  ///
  /// In en, this message translates to:
  /// **'Precision security for elite performance.'**
  String get precisionSecurityForElitePerformance;

  /// No description provided for @iAcceptAndUnderstand.
  ///
  /// In en, this message translates to:
  /// **'I Accept & Understand'**
  String get iAcceptAndUnderstand;

  /// No description provided for @yourDataIsProtected.
  ///
  /// In en, this message translates to:
  /// **'Your Data Is Protected'**
  String get yourDataIsProtected;

  /// No description provided for @encryptedHealthData.
  ///
  /// In en, this message translates to:
  /// **'End-to-end encrypted health data'**
  String get encryptedHealthData;

  /// No description provided for @zeroUnwantedDataSharing.
  ///
  /// In en, this message translates to:
  /// **'Zero unwanted data sharing'**
  String get zeroUnwantedDataSharing;

  /// No description provided for @fullDataOwnership.
  ///
  /// In en, this message translates to:
  /// **'Full data ownership & deletion rights'**
  String get fullDataOwnership;

  /// No description provided for @commonQuestions.
  ///
  /// In en, this message translates to:
  /// **'Common Questions'**
  String get commonQuestions;

  /// No description provided for @submitTicket.
  ///
  /// In en, this message translates to:
  /// **'Submit a Ticket'**
  String get submitTicket;

  /// No description provided for @communityForum.
  ///
  /// In en, this message translates to:
  /// **'Community Forum'**
  String get communityForum;

  /// No description provided for @ourMission.
  ///
  /// In en, this message translates to:
  /// **'Our Mission'**
  String get ourMission;

  /// No description provided for @missionDescription.
  ///
  /// In en, this message translates to:
  /// **'To empower every athlete with AI-driven coaching that adapts to their body, goals, and lifestyle. We believe fitness technology should be accessible, intelligent, and deeply personal.'**
  String get missionDescription;

  /// No description provided for @socialCommunity.
  ///
  /// In en, this message translates to:
  /// **'Social & Community'**
  String get socialCommunity;

  /// No description provided for @releaseNotes.
  ///
  /// In en, this message translates to:
  /// **'Release Notes & Updates'**
  String get releaseNotes;

  /// No description provided for @thirdPartyLicenses.
  ///
  /// In en, this message translates to:
  /// **'Third-Party Software & Licenses'**
  String get thirdPartyLicenses;

  /// No description provided for @termsConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsConditions;

  /// No description provided for @aiOnline.
  ///
  /// In en, this message translates to:
  /// **'AI Online'**
  String get aiOnline;

  /// No description provided for @searchHelpHint.
  ///
  /// In en, this message translates to:
  /// **'Search issues or ask AI Support...'**
  String get searchHelpHint;

  /// No description provided for @instantAiAssistant.
  ///
  /// In en, this message translates to:
  /// **'Instant AI Support Assistant'**
  String get instantAiAssistant;

  /// No description provided for @aiAssistantDesc.
  ///
  /// In en, this message translates to:
  /// **'Get personalized help 24/7 from our AI coach'**
  String get aiAssistantDesc;

  /// No description provided for @startLiveAiChat.
  ///
  /// In en, this message translates to:
  /// **'Start Live AI Chat'**
  String get startLiveAiChat;

  /// No description provided for @directSupportOptions.
  ///
  /// In en, this message translates to:
  /// **'Direct Support Options'**
  String get directSupportOptions;

  /// No description provided for @faqHowAiScanning.
  ///
  /// In en, this message translates to:
  /// **'How does AI Meal Scanning work?'**
  String get faqHowAiScanning;

  /// No description provided for @faqAiScanningAnswer.
  ///
  /// In en, this message translates to:
  /// **'Our AI uses neural vision models to analyze your food photos. It identifies individual ingredients, estimates portion sizes, and calculates macros (protein, carbs, fat) and calories with high accuracy. Just snap a photo and let the AI do the work!'**
  String get faqAiScanningAnswer;

  /// No description provided for @faqHowToPair.
  ///
  /// In en, this message translates to:
  /// **'How to pair Apple Health or Smartwatch?'**
  String get faqHowToPair;

  /// No description provided for @faqPairAnswer.
  ///
  /// In en, this message translates to:
  /// **'Go to Profile → Integrations. Tap \"Connect\" next to Apple Health or Google Fit. Grant the requested permissions. Your workouts, steps, heart rate, and sleep data will sync automatically to Surpass for better insights and calorie adjustments.'**
  String get faqPairAnswer;

  /// No description provided for @faqHowToReset.
  ///
  /// In en, this message translates to:
  /// **'How to reset my skill progression tree?'**
  String get faqHowToReset;

  /// No description provided for @faqResetAnswer.
  ///
  /// In en, this message translates to:
  /// **'Skill trees auto-reset every 90 days based on your training frequency. To manually reset: go to Settings → Training Profile → Reset Skill Progress. Note: this clears all unlocked progress but keeps your workout history.'**
  String get faqResetAnswer;

  /// No description provided for @designedDevelopedBy.
  ///
  /// In en, this message translates to:
  /// **'Designed & Developed by Yagiz'**
  String get designedDevelopedBy;

  /// No description provided for @soloDeveloper.
  ///
  /// In en, this message translates to:
  /// **'Solo developer'**
  String get soloDeveloper;

  /// No description provided for @openSourceDependencies.
  ///
  /// In en, this message translates to:
  /// **'Open source dependencies'**
  String get openSourceDependencies;

  /// No description provided for @legalAgreements.
  ///
  /// In en, this message translates to:
  /// **'Legal agreements'**
  String get legalAgreements;

  /// No description provided for @copyrightText.
  ///
  /// In en, this message translates to:
  /// **'2026 Calisthenics AI. All rights reserved.'**
  String get copyrightText;

  /// No description provided for @calisthenicsAiCoach.
  ///
  /// In en, this message translates to:
  /// **'Calisthenics AI Coach'**
  String get calisthenicsAiCoach;

  /// No description provided for @versionBuild.
  ///
  /// In en, this message translates to:
  /// **'Version 1.0.0 (Build 2026.7)'**
  String get versionBuild;

  /// No description provided for @poweredByAi.
  ///
  /// In en, this message translates to:
  /// **'Powered by AI-Driven Fitness Analytics'**
  String get poweredByAi;

  /// No description provided for @releaseNotesComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Release notes coming soon!'**
  String get releaseNotesComingSoon;

  /// No description provided for @licensesTitle.
  ///
  /// In en, this message translates to:
  /// **'Licenses'**
  String get licensesTitle;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @levelCalisthenicsAthlete.
  ///
  /// In en, this message translates to:
  /// **'Level 14 - Calisthenics Athlete'**
  String get levelCalisthenicsAthlete;

  /// No description provided for @workouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get workouts;

  /// No description provided for @kcalWeek.
  ///
  /// In en, this message translates to:
  /// **'kcal/week'**
  String get kcalWeek;

  /// No description provided for @perWeek.
  ///
  /// In en, this message translates to:
  /// **'/week'**
  String get perWeek;

  /// No description provided for @dayStreakLabel.
  ///
  /// In en, this message translates to:
  /// **'Day Streak'**
  String get dayStreakLabel;

  /// No description provided for @skills.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get skills;

  /// No description provided for @achievementsTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achievementsTitleLabel;

  /// No description provided for @nearlyUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Nearly Unlocked!'**
  String get nearlyUnlocked;

  /// No description provided for @intermediatePhase.
  ///
  /// In en, this message translates to:
  /// **'Intermediate Phase'**
  String get intermediatePhase;

  /// No description provided for @requiresLevel15.
  ///
  /// In en, this message translates to:
  /// **'Requires Level 15'**
  String get requiresLevel15;

  /// No description provided for @targetSkillProgress.
  ///
  /// In en, this message translates to:
  /// **'Target Skill Progress'**
  String get targetSkillProgress;

  /// No description provided for @mastered.
  ///
  /// In en, this message translates to:
  /// **'Mastered'**
  String get mastered;

  /// No description provided for @barMuscleUpTree.
  ///
  /// In en, this message translates to:
  /// **'Bar Muscle-Up Tree'**
  String get barMuscleUpTree;

  /// No description provided for @levelAdvancedGymnastics.
  ///
  /// In en, this message translates to:
  /// **'Level 4: Advanced Gymnastics'**
  String get levelAdvancedGymnastics;

  /// No description provided for @aiPerformanceCoach.
  ///
  /// In en, this message translates to:
  /// **'AI PERFORMANCE COACH'**
  String get aiPerformanceCoach;

  /// No description provided for @aiAdviceMuscleUp.
  ///
  /// In en, this message translates to:
  /// **'Focus on pulling height — get your chest to the bar. Explosive transition speed is key: practice fast sit-throughs on low bar. 3x/week skill sessions, 48h rest between.'**
  String get aiAdviceMuscleUp;

  /// No description provided for @startSkillWorkout.
  ///
  /// In en, this message translates to:
  /// **'Start Skill Focused Workout'**
  String get startSkillWorkout;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'COMPLETED'**
  String get statusCompleted;

  /// No description provided for @statusCurrentFocus.
  ///
  /// In en, this message translates to:
  /// **'CURRENT FOCUS'**
  String get statusCurrentFocus;

  /// No description provided for @statusLocked.
  ///
  /// In en, this message translates to:
  /// **'LOCKED'**
  String get statusLocked;

  /// No description provided for @statusUltimateTarget.
  ///
  /// In en, this message translates to:
  /// **'ULTIMATE TARGET'**
  String get statusUltimateTarget;

  /// No description provided for @metricSystem.
  ///
  /// In en, this message translates to:
  /// **'Kilograms & Centimeters'**
  String get metricSystem;

  /// No description provided for @imperialSystem.
  ///
  /// In en, this message translates to:
  /// **'Pounds & Inches'**
  String get imperialSystem;

  /// No description provided for @workoutDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Workout {month}/{day}'**
  String workoutDateLabel(Object day, Object month);

  /// No description provided for @remainingCaloriesLabel.
  ///
  /// In en, this message translates to:
  /// **'You have {count} kcal remaining today. Stay on track!'**
  String remainingCaloriesLabel(Object count);

  /// No description provided for @noWorkoutToday.
  ///
  /// In en, this message translates to:
  /// **'No Workout Today'**
  String get noWorkoutToday;

  /// No description provided for @activeMinutes.
  ///
  /// In en, this message translates to:
  /// **'Active Minutes'**
  String get activeMinutes;

  /// No description provided for @netCalories.
  ///
  /// In en, this message translates to:
  /// **'Net Calories'**
  String get netCalories;

  /// No description provided for @consumedLabel.
  ///
  /// In en, this message translates to:
  /// **'Consumed'**
  String get consumedLabel;

  /// No description provided for @burnedLabel.
  ///
  /// In en, this message translates to:
  /// **'Burned'**
  String get burnedLabel;

  /// No description provided for @remainingLabel.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remainingLabel;

  /// No description provided for @selectDayHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to see details'**
  String get selectDayHint;

  /// No description provided for @hydrationGoalMet.
  ///
  /// In en, this message translates to:
  /// **'Goal Met!'**
  String get hydrationGoalMet;

  /// No description provided for @hydrationRemaining.
  ///
  /// In en, this message translates to:
  /// **'{liters}L remaining'**
  String hydrationRemaining(String liters);

  /// No description provided for @waterAdded.
  ///
  /// In en, this message translates to:
  /// **'Water added'**
  String get waterAdded;

  /// No description provided for @waterRemoved.
  ///
  /// In en, this message translates to:
  /// **'Water removed'**
  String get waterRemoved;

  /// No description provided for @dailyWaterGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily Water Goal'**
  String get dailyWaterGoal;

  /// No description provided for @calculateGoal.
  ///
  /// In en, this message translates to:
  /// **'Calculate Goal'**
  String get calculateGoal;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
