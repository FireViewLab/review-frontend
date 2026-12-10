// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navHome => 'Home';

  @override
  String get navSearch => 'Search';

  @override
  String get navMyPage => 'My Page';

  @override
  String get navSettings => 'Settings';

  @override
  String get actionSave => 'Save';

  @override
  String get actionConfirm => 'OK';

  @override
  String get actionRetry => 'Retry';

  @override
  String get actionLogin => 'Log in';

  @override
  String get actionViewAll => 'View all';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get sideNavAccountSettings => 'Account Settings';

  @override
  String get sideNavFeedbackHistory => 'Feedback History';

  @override
  String get settingsSubtitle =>
      'Manage your notifications, filters, and account.';

  @override
  String settingsSubtitleNamed(String nickname) {
    return 'Manage $nickname\'s notifications, filters, and account.';
  }

  @override
  String get settingsAccountTitle => 'Account';

  @override
  String get settingsAccountChangePassword => 'Change Password';

  @override
  String get settingsDeleteAccount => 'Delete Account';

  @override
  String get settingsDeleteAccountConfirmTitle => 'Delete account';

  @override
  String get settingsDeleteAccountConfirmBody =>
      'Deleting your account removes your saved information and cannot be undone. Delete your account?';

  @override
  String get settingsDeleteAccountCancel => 'Cancel';

  @override
  String get settingsDeleteAccountConfirm => 'Delete';

  @override
  String get settingsDeleteAccountFailed =>
      'Couldn\'t delete your account. Please try again later.';

  @override
  String get settingsAccountLabelName => 'Name';

  @override
  String get settingsAccountLabelEmail => 'Email';

  @override
  String get settingsAccountLabelJoinDate => 'Joined';

  @override
  String get settingsAccountLabelMemberType => 'Member Type';

  @override
  String get settingsAccountDefaultName => 'User';

  @override
  String settingsAccountMemberLabel(String role) {
    return '$role Member';
  }

  @override
  String get settingsLanguageSection => 'Language';

  @override
  String get settingsLanguageApplyNow => 'Changes apply immediately.';

  @override
  String get settingsSavedFeedback => 'Saved!';

  @override
  String get wishlistTitle => 'Saved Products';

  @override
  String get wishlistSubtitle =>
      'View saved products and check prices and review trust scores at a glance.';

  @override
  String wishlistCount(int count) {
    return '$count saved';
  }

  @override
  String get wishlistEmpty => 'No saved products';

  @override
  String get wishlistEmptyDesc =>
      'Tap the heart on a product card to add it to your list.';

  @override
  String get wishlistBrowse => 'Browse Products';

  @override
  String get wishlistFilteredEmpty =>
      'No saved products match the selected filter.';

  @override
  String get wishlistSummaryTitle => 'Wishlist Summary';

  @override
  String wishlistSummaryTotal(int count) {
    return 'Total $count';
  }

  @override
  String get wishlistSummaryPriceDrop => 'Price Drop';

  @override
  String get wishlistSummaryNewAlert => 'New Alert';

  @override
  String get wishlistSummaryTotalReview => 'Total Reviews';

  @override
  String get wishlistProductView => 'View Product';

  @override
  String get wishlistProductPriceDrop => 'Price Drop';

  @override
  String get wishlistSortRecent => 'Recently Saved';

  @override
  String get wishlistSortPriceLow => 'Price: Low to High';

  @override
  String get wishlistSortPriceHigh => 'Price: High to Low';

  @override
  String get wishlistSortRti => 'RTI: High to Low';

  @override
  String get wishlistSortReviewCount => 'Most Reviews';

  @override
  String get wishlistFilterAll => 'All';

  @override
  String get wishlistFilterPriceDrop => 'Price Drop';

  @override
  String get wishlistFilterRti => 'RTI Score';

  @override
  String get wishlistFilterLowestPrice => 'Lowest Price';

  @override
  String get wishlistFilterCategory => 'Category';

  @override
  String get myPageTitle => 'My Page';

  @override
  String get myPageLoading => 'Loading your page…';

  @override
  String get myPageWishlistLoading => 'Loading saved products…';

  @override
  String get myPageWishlistEmpty => 'No saved products.';

  @override
  String get myPageInterestProducts => 'Saved Products';

  @override
  String get myPageDefaultName => 'User';

  @override
  String get myPageSideNavMyPage => 'My Page';

  @override
  String get myPageSideNavOrders => 'Orders';

  @override
  String get myPageSideNavWishlist => 'Saved';

  @override
  String get myPageSideNavRecentlyViewed => 'Recently Viewed';

  @override
  String get myPageSideNavRiskyProducts => 'Risky Products';

  @override
  String get myPageSideNavAlerts => 'Alerts';

  @override
  String get myPageRecentActivity => 'Recent Activity';

  @override
  String get myPageRecentActivityEmpty => 'No recent activity.';

  @override
  String get myPageReviewTrustSummary => 'Review Trust Summary';

  @override
  String get myPageAvgRti => 'Avg. RTI of Saved Products';

  @override
  String get myPageRtiSaveHint =>
      'Save products to see the review trust summary.';

  @override
  String get myPageRiskyNone => 'No products need attention in your dashboard.';

  @override
  String myPageRiskyCount(int count) {
    return 'Check $count risky products.';
  }

  @override
  String get myPageAccountInfo => 'Account Info';

  @override
  String get myPageAccountInfoSubtitle =>
      'Manage your personal and basic information.';

  @override
  String myPageAccountNickname(String nickname) {
    return 'Nickname: $nickname';
  }

  @override
  String myPageAccountEmail(String email) {
    return 'Email: $email';
  }

  @override
  String myPageAccountMemberType(String role) {
    return 'Member Type: $role';
  }

  @override
  String get myPageDefaultMemberRole => 'Basic';

  @override
  String get myPageLoginInfo => 'Login Info';

  @override
  String get myPageLoginInfoSubtitle => 'Manage your email and login method.';

  @override
  String myPageLoginEmail(String email) {
    return 'Login email: $email';
  }

  @override
  String get myPageLoginStatus => 'Auth status: Logged in';

  @override
  String get myPageOnboardingComplete => 'Complete';

  @override
  String get myPageOnboardingIncomplete => 'Incomplete';

  @override
  String myPageOnboarding(String status) {
    return 'Onboarding: $status';
  }

  @override
  String get myPageChangePassword => 'Change Password';

  @override
  String get myPageChangePasswordSubtitle => 'Keep your account secure.';

  @override
  String get myPageNotificationSettings => 'Notifications';

  @override
  String get myPageNotificationSettingsSubtitle =>
      'Set up email and push notifications.';

  @override
  String get myPageAccountSecurity => 'Account / Security';

  @override
  String get navCategory => 'Category';

  @override
  String get navWishShort => 'Saved';

  @override
  String get navMyShort => 'My';

  @override
  String get homeSearchHint => 'Search products based on reviews';

  @override
  String get homeSearchSuggestionsTitle => 'Related Searches';

  @override
  String get homeSearchSuggestionsLoading => 'Loading related searches...';

  @override
  String get homeSearchSuggestionsHint =>
      'Type at least 2 characters to see related searches.';

  @override
  String get homeRecentSearchTitle => 'Recent Searches';

  @override
  String get homeRecentSearchDeleteAll => 'Clear All';

  @override
  String homeRecentSearchDelete(String query) {
    return 'Remove “$query” from recent searches';
  }

  @override
  String get homeRecentSearchEmpty => 'No recent searches.';

  @override
  String get homePopularSearchTitle => 'Popular';

  @override
  String get homeSearchProductsTitle => 'Suggested Products';

  @override
  String get homeTrendingTitle => 'Trending Keywords';

  @override
  String get homeKeywordsEmpty => 'No keywords to display.';

  @override
  String get homeRecommendedTitle => 'Editor\'s Review-Based Picks';

  @override
  String get homeViewAll => 'View All';

  @override
  String get homeLoginRequired => 'Login required.';

  @override
  String get homeBenefitTitle => 'Benefits for New Customers';

  @override
  String get homeBenefitSubtitle =>
      'Enjoy member benefits when you start review-based shopping.';

  @override
  String get homeBenefitButton => 'Get Benefits';

  @override
  String get homeTrustDescription =>
      'We filter promotional and manipulated reviews, analyze genuine reviews, and provide a trust score.';

  @override
  String get homeTrustViewMore => 'Learn More';

  @override
  String get homeTrustLabel1 => 'Real Review Analysis';

  @override
  String get homeTrustLabel2 => 'Ad/Manipulation Filtering';

  @override
  String get homeTrustLabel3 => 'Trust Score';

  @override
  String get homePopularCategoryTitle => 'Popular Categories';

  @override
  String get homeCategoryEmpty => 'No categories to display.';

  @override
  String get feedbackHistoryTitle => 'My Feedback History';

  @override
  String get feedbackHistorySubtitle =>
      'View the history of product/review feedback you\'ve submitted.';

  @override
  String get feedbackHistoryLoading => 'Loading feedback history...';

  @override
  String get feedbackHistoryEmpty => 'No feedback submitted yet.';

  @override
  String get feedbackHistoryEmptyDesc =>
      'You can submit review feedback on the product detail page.';

  @override
  String feedbackHistoryCount(int count) {
    return '$count feedback item(s)';
  }

  @override
  String get feedbackHistoryViewProduct => 'View Product';

  @override
  String get feedbackStatusSubmitted => 'Submitted';

  @override
  String get feedbackStatusPending => 'Under Review';

  @override
  String get feedbackStatusAccepted => 'Accepted';

  @override
  String get feedbackStatusRejected => 'Rejected';

  @override
  String get adminSidebarTitle => 'Admin';

  @override
  String get adminCloseDetail => 'Close details panel';

  @override
  String get adminMenuDashboard => 'Dashboard';

  @override
  String get adminMenuSuspiciousReviews => 'Suspicious Reviews';

  @override
  String get adminMenuReports => 'Reports';

  @override
  String get adminMenuAnalysisFeedbacks => 'Analysis Feedback';

  @override
  String get adminMenuUsers => 'Users';

  @override
  String get adminMenuBanners => 'Banner management';

  @override
  String get adminBannersSubtitle =>
      'Add home banners and manage their display order and visibility.';

  @override
  String get adminBannerSetupNotice =>
      'Saving is unavailable until the banner service is connected. You can still fill out the form and preview the banner. Enter a public HTTPS image URL. File uploads are unavailable.';

  @override
  String get adminBannerNew => 'New banner';

  @override
  String get adminBannerRefreshList => 'Refresh list';

  @override
  String get adminBannersEmpty => 'No banners yet.';

  @override
  String adminBannerListDetails(int order, String status, String target) {
    return 'Order $order · $status\n$target';
  }

  @override
  String get adminBannerActive => 'Active';

  @override
  String get adminBannerInactive => 'Inactive';

  @override
  String get adminBannerCreate => 'Add banner';

  @override
  String get adminBannerEdit => 'Edit banner';

  @override
  String get adminBannerTitle => 'Title';

  @override
  String get adminBannerTitleHint =>
      'Used for administration and accessibility.';

  @override
  String get adminBannerTitleRequired => 'Enter a title.';

  @override
  String get adminBannerImageUrl => 'Image URL';

  @override
  String get adminBannerImageHint =>
      'Public HTTPS image. Current banners are about 2.33:1.';

  @override
  String get adminBannerImageInvalid => 'Enter a public HTTPS image URL.';

  @override
  String get adminBannerMobileImageUrl => 'Mobile';

  @override
  String get adminBannerMobileImageUrlHint => 'Optional image URL for mobile.';

  @override
  String get adminBannerMobileImageInvalid => 'Enter an HTTPS image URL.';

  @override
  String get adminBannerTarget => 'Link';

  @override
  String get adminBannerTargetHint =>
      'An app path like /search?q=… or an HTTPS URL.';

  @override
  String get adminBannerTargetInvalid => 'Enter an app path or an HTTPS URL.';

  @override
  String get adminBannerDisplayOrder => 'Order';

  @override
  String get adminBannerDisplayOrderHint => 'Lower numbers appear first.';

  @override
  String get adminBannerDisplayOrderInvalid =>
      'Enter a valid display order of 0 or higher.';

  @override
  String get adminBannerShowOnHome => 'Active (visible on home)';

  @override
  String get adminBannerPreview => 'Preview';

  @override
  String adminBannerPreviewTarget(String target) {
    return 'Destination: $target';
  }

  @override
  String get adminBannerPreviewHint =>
      'On home, the image fills the card and is cropped around its center. Keep important content near the center.';

  @override
  String get adminBannerSaving => 'Saving…';

  @override
  String get adminBannerSaved => 'Banner saved.';

  @override
  String get adminBannerApiUnavailable =>
      'Loading and saving are unavailable until the banner service is connected. You can still fill out the form and preview the banner.';

  @override
  String get adminBannerForbidden =>
      'You don\'t have permission to manage banners.';

  @override
  String get adminBannerRequestFailed =>
      'Could not complete the banner request. Try again.';

  @override
  String get adminBannerBusy =>
      'Wait for the current request to finish, then try again.';

  @override
  String get adminBannerInvalid =>
      'Check the banner title, HTTPS image URL, destination, and display order (0 or higher).';

  @override
  String get adminMenuLogout => 'Log out';

  @override
  String get adminDashboardTitle => 'Operations Dashboard';

  @override
  String get adminTopBarNotifications => 'Notifications';

  @override
  String get chatLauncherTooltip => 'Open AI assistant';

  @override
  String get chatTitle => 'Re:view AI';

  @override
  String get chatSubtitle => 'Help with reviews and buying decisions';

  @override
  String get chatNewConversation => 'New chat';

  @override
  String get chatInputHint => 'Type your question';

  @override
  String get chatSend => 'Send';

  @override
  String get chatOtherProductNotice =>
      'This conversation keeps a different context from the current page.';

  @override
  String get chatStartWithThisProduct => 'New chat for this product';

  @override
  String get chatEmptyTitle => 'Ask what you want to know about reviews';

  @override
  String get chatEmptyBody =>
      'Suggestions only fill the input. Review the question before sending.';

  @override
  String get chatSuggestProduct1 => 'Are this product\'s reviews trustworthy?';

  @override
  String get chatSuggestProduct2 => 'Are there many sponsored reviews?';

  @override
  String get chatSuggestProduct4 => 'Recommend similar products';

  @override
  String get chatSuggestProduct3 => 'What downsides do real buyers mention?';

  @override
  String get chatSuggestGeneral1 => 'How is the RTI score calculated?';

  @override
  String get chatSuggestGeneral2 => 'How do I spot sponsored reviews?';

  @override
  String get chatThinking => 'Preparing an answer';

  @override
  String get chatLoginTitle => 'Log in to ask the AI';

  @override
  String get chatLoginBody => 'Your chats are saved to your account.';

  @override
  String get chatLoginButton => 'Log in';

  @override
  String get chatErrorUnavailable =>
      'The assistant is temporarily unavailable. Please try again shortly.';

  @override
  String get chatErrorTimeout =>
      'The answer is taking too long. Please try again.';

  @override
  String get chatErrorNetwork => 'Please check your network connection.';

  @override
  String get chatErrorUnknown => 'Couldn\'t get an answer.';

  @override
  String get chatRetry => 'Retry';

  @override
  String get chatDisclaimer => 'AI answers are for reference and may be wrong.';

  @override
  String get settingsReviewDisplay => 'Review display';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get settingsRtiThreshold => 'Minimum RTI threshold';

  @override
  String get settingsRtiThresholdDesc => 'Filter reviews below this RTI score.';

  @override
  String get settingsReviewSort => 'Default review order';

  @override
  String get settingsSortVerifiedRecent => 'Verified, newest first';

  @override
  String get settingsSortRecent => 'Newest first';

  @override
  String get settingsSortHelpful => 'Most helpful';

  @override
  String get settingsRtiLabel => 'RTI label style';

  @override
  String get settingsLabelSmall => 'Small badge';

  @override
  String get settingsLabelLarge => 'Large badge';

  @override
  String get settingsLabelNone => 'Hidden';

  @override
  String get settingsCardDensity => 'Product card density';

  @override
  String get settingsDensityComfortable => 'Comfortable';

  @override
  String get settingsDensityCompact => 'Compact';

  @override
  String get settingsLoading => 'Loading settings.';

  @override
  String get settingsLoadFailed => 'Could not load settings.';

  @override
  String get settingsSaveFailed => 'Could not save settings.';

  @override
  String get settingsRiskyProduct => 'Risky product alerts';

  @override
  String get settingsRiskyProductDesc =>
      'Get notified when a saved product becomes risky.';

  @override
  String get settingsAnalysisComplete => 'Analysis complete alerts';

  @override
  String get settingsAnalysisCompleteDesc =>
      'Get notified when product analysis is complete.';

  @override
  String get settingsFeedbackResult => 'Feedback result alerts';

  @override
  String get settingsFeedbackResultDesc =>
      'Get updates on submitted reports and feedback.';

  @override
  String get settingsMarketing => 'Marketing notifications';

  @override
  String get settingsMarketingDesc =>
      'Receive recommendations and marketing notifications.';

  @override
  String get settingsHideRisky => 'Hide risky reviews';

  @override
  String get settingsHideRiskyDesc => 'Collapse risky reviews by default.';

  @override
  String get settingsSuspiciousLabel => 'Show suspicious review labels';

  @override
  String get settingsSuspiciousLabelDesc =>
      'Label reviews with suspicious behavior.';

  @override
  String get settingsVerifiedFirst => 'Prioritize verified reviews';

  @override
  String get settingsVerifiedFirstDesc =>
      'Show verified purchase reviews first.';

  @override
  String get settingsAutoAnalysis => 'Open analysis automatically';

  @override
  String get settingsAutoAnalysisDesc =>
      'Open analysis details when a risky review is clicked.';

  @override
  String get settingsDataAnalysis => 'Allow review data analysis';

  @override
  String get settingsDataAnalysisDesc =>
      'Allow your data to be used for review analysis.';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsMarkAllRead => 'Mark all as read';

  @override
  String get notificationsLoading => 'Loading notifications';

  @override
  String get notificationsEmpty => 'No notifications yet';

  @override
  String get notificationsEmptyBody =>
      'We\'ll let you know here when reports, feedback, or analyses are processed.';

  @override
  String get headerNotifications => 'Alerts';

  @override
  String get chatPreviousConversations => 'Previous conversations';

  @override
  String get chatBackToConversation => 'Back to conversation';

  @override
  String get chatHistoryLoading => 'Loading previous conversations.';

  @override
  String get chatHistoryEmpty => 'No previous conversations.';

  @override
  String get chatHistoryLoadError =>
      'Could not load previous conversations. Please try again.';

  @override
  String get chatHistoryLoadMoreError => 'Could not load more conversations.';

  @override
  String get chatHistoryLoadMore => 'Load more';

  @override
  String get chatHistoryUntitled => 'Untitled conversation';

  @override
  String get adminUsersSubtitle => 'View registered users, newest first.';

  @override
  String get adminRefresh => 'Refresh';

  @override
  String get adminTotalUsers => 'Total users';

  @override
  String get adminRetry => 'Retry';

  @override
  String get adminEmail => 'Email';

  @override
  String get adminNickname => 'Nickname';

  @override
  String get adminRole => 'Role';

  @override
  String get adminSignupProvider => 'Sign-up method';

  @override
  String get adminAtiScore => 'ATI score';

  @override
  String get adminJoinedAt => 'Joined';

  @override
  String get adminUserRole => 'User';

  @override
  String get adminUsersEmpty => 'No registered users.';

  @override
  String get adminNaver => 'Naver';

  @override
  String get adminReportPending => 'Awaiting review';

  @override
  String get adminUnderReview => 'Under review';

  @override
  String get adminReportAccepted => 'Accepted';

  @override
  String get adminReportRejected => 'Rejected';

  @override
  String get adminDanger => 'Risky';

  @override
  String get adminWarning => 'Warning';

  @override
  String get adminSafe => 'Safe';

  @override
  String get adminFeedbackSubmitted => 'Submitted';

  @override
  String get adminFeedbackResolved => 'Resolved';

  @override
  String get adminFeedbackRejected => 'Rejected';

  @override
  String get adminJudgmentTrustworthy => 'More trustworthy';

  @override
  String get adminJudgmentRisky => 'More risky';

  @override
  String get adminJudgmentUndecided => 'Undecided';

  @override
  String get adminReviewDetails => 'Review details';

  @override
  String get adminViewProduct => 'View product';

  @override
  String get adminRtiAnalysis => 'RTI analysis';

  @override
  String get adminScoreUnit => 'points';

  @override
  String get adminReviewContent => 'Review content';

  @override
  String adminDetectedSignals(int count) {
    return 'Detected signals ($count)';
  }

  @override
  String get adminVerifiedPurchase => 'Verified purchase';

  @override
  String get adminVerified => 'Verified';

  @override
  String get adminNotVerified => 'Not verified';

  @override
  String get adminReviewerInfo => 'Reviewer information';

  @override
  String get adminReviewer => 'Reviewer';

  @override
  String get adminRating => 'Rating';

  @override
  String get adminWrittenAt => 'Written';

  @override
  String adminSelectedCount(int count) {
    return '$count selected';
  }

  @override
  String get adminSaved => 'Changes saved.';

  @override
  String get adminSaveFailed => 'Could not save changes.';

  @override
  String get adminFeedbackDetails => 'Feedback details';

  @override
  String get adminSaveChanges => 'Save changes';

  @override
  String get adminFeedbackId => 'Feedback ID';

  @override
  String get adminReviewId => 'Review ID';

  @override
  String get adminProductName => 'Product';

  @override
  String get adminCreatedAt => 'Created';

  @override
  String get adminUpdatedAt => 'Updated';

  @override
  String get adminFeedbackType => 'Feedback type';

  @override
  String get adminUserJudgment => 'User judgment';

  @override
  String adminRelatedSignals(int count) {
    return 'Related signals ($count)';
  }

  @override
  String get adminFeedbackContent => 'Feedback content';

  @override
  String get adminAttachmentLink => 'Attachment / link';

  @override
  String get adminReplyEmail => 'Reply email';

  @override
  String get adminComment => 'Admin note';

  @override
  String get adminCommentHint => 'Enter review notes or actions taken...';

  @override
  String get adminChangeStatus => 'Change status';

  @override
  String get adminReportDetails => 'Report details';

  @override
  String get adminSave => 'Save';

  @override
  String get adminReportInfo => 'Report information';

  @override
  String get adminReportId => 'Report ID';

  @override
  String get adminReportReason => 'Report reason';

  @override
  String get adminReportedAt => 'Reported';

  @override
  String get adminUpdatedTime => 'Updated';

  @override
  String get adminReportedReview => 'Reported review';

  @override
  String get adminReportContent => 'Report content';

  @override
  String get adminAttachment => 'Attachment';

  @override
  String get adminEvidenceIncluded => 'AI evidence included';

  @override
  String get adminIncluded => 'Included';

  @override
  String get adminNotIncluded => 'Not included';

  @override
  String get adminOptionalCommentHint => 'Enter a note (optional).';

  @override
  String get adminSuspiciousReviewsSubtitle =>
      'Review suspicious reviews detected by RTI analysis and take appropriate action.';

  @override
  String get adminRtiUpperBound => 'RTI score limit';

  @override
  String adminScoreBelow(int score) {
    return 'Below $score';
  }

  @override
  String get adminAll => 'All';

  @override
  String get adminTotalSuspiciousReviews => 'Total suspicious reviews';

  @override
  String get adminCurrentFilter => 'Current filter';

  @override
  String get adminRtiScore => 'RTI score';

  @override
  String get adminTrustGrade => 'Trust grade';

  @override
  String get adminSuspiciousReviewsEmpty => 'No suspicious reviews to show.';

  @override
  String get adminFeedbacksSubtitle =>
      'Review and handle user feedback on RTI analysis results.';

  @override
  String get adminTotalFeedbacks => 'Total feedback';

  @override
  String get adminAllTime => 'All time';

  @override
  String get adminStatus => 'Status';

  @override
  String get adminFeedbacksEmpty => 'No analysis feedback to show.';

  @override
  String get adminReportsSubtitle =>
      'Review user reports and update their status.';

  @override
  String get adminTotalReports => 'Total reports';

  @override
  String get adminReportsCountHelper => 'All reports';

  @override
  String get adminPendingReportsHelper => 'Reports awaiting review';

  @override
  String get adminUnderReviewReportsHelper => 'Reports under review';

  @override
  String get adminAcceptedReportsHelper => 'Accepted reports';

  @override
  String get adminRejectedReportsHelper => 'Rejected reports';

  @override
  String adminBulkSuccess(int total) {
    return 'Processed $total items.';
  }

  @override
  String adminBulkFailure(int total, int failed) {
    return 'Failed to process $failed of $total items. Failed items remain selected.';
  }

  @override
  String get adminAcceptReports => 'Accept';

  @override
  String get adminRejectReports => 'Reject';

  @override
  String get adminEvidence => 'AI evidence';

  @override
  String get adminReportsEmpty => 'No reports to show.';

  @override
  String get adminDashboardSubtitle =>
      'See review analysis and pending tasks at a glance.';

  @override
  String get adminModelPerformance => 'AI model performance';

  @override
  String adminPeriodDays(int days) {
    return '$days days';
  }

  @override
  String get adminTotalReviews => 'Total reviews';

  @override
  String get adminTotalReviewsHelper => 'All reviews for analysis';

  @override
  String get adminSuspiciousReviews => 'Suspicious reviews';

  @override
  String get adminRiskyReviews => 'Risky reviews';

  @override
  String get adminPendingReports => 'Pending reports';

  @override
  String get adminPendingFeedbacks => 'Pending analysis feedback';

  @override
  String get adminOpenSection => 'Click to open';

  @override
  String adminCountPercent(String count, String percent) {
    return '$count · $percent%';
  }

  @override
  String get adminRtiDistribution => 'RTI grade distribution';

  @override
  String adminAnalyzedCount(String count) {
    return '$count analyzed reviews';
  }

  @override
  String get adminSuspicious => 'Suspicious';

  @override
  String get adminAverageRti => 'Overall average RTI';

  @override
  String adminDailyTrendTitle(int days) {
    return 'Daily average RTI · analysis count (last $days days)';
  }

  @override
  String get adminTrendEmpty => 'No reviews analyzed in this period.';

  @override
  String adminTrendTooltip(String date, String score, String count) {
    return '$date\nAverage RTI $score · $count reviews';
  }

  @override
  String get adminUserAgreement => 'User agreement rate';

  @override
  String adminFeedbackCount(String count) {
    return '$count feedback items';
  }

  @override
  String get adminAgree => 'Agree';

  @override
  String get adminDisagree => 'Disagree';

  @override
  String get adminFeedbackStats => 'Analysis feedback status';

  @override
  String adminResolutionRate(String percent) {
    return 'Resolution rate $percent%';
  }

  @override
  String get adminApplied => 'Applied';

  @override
  String get adminDismissed => 'Dismissed';

  @override
  String get sessionExpiredMessage =>
      'Your session has expired. Please log in again.';

  @override
  String get sessionExpiredLogin => 'Log in';

  @override
  String get settingsAccountLabelLoginMethod => 'Sign-in method';

  @override
  String get settingsLoginMethodEmail => 'Email';

  @override
  String get settingsLoginMethodNaver => 'Naver';

  @override
  String get chatLauncherLabel => 'Ask AI';

  @override
  String get chatProductCta => 'Ask AI about this product';

  @override
  String get chatEmptyProductTitle =>
      'What would you like to know about this product?';

  @override
  String get chatCopy => 'Copy';

  @override
  String get chatCopied => 'Copied';

  @override
  String get chatThinkingLong => 'This is taking a little longer';

  @override
  String get chatThinkingVeryLong =>
      'Still waiting for the answer. You can close this panel and the conversation stays.';

  @override
  String get chatBlockedTitle => 'I can\'t answer this question';

  @override
  String get chatModeStandard => 'Standard';

  @override
  String get chatModePro => 'Pro';

  @override
  String get chatModeProActive => 'Pro mode gives more detailed answers';

  @override
  String get chatModeProLocked => 'Pro mode is available on the Pro plan';

  @override
  String get chatPlanFree => 'Free';

  @override
  String get chatPlanPlus => 'Plus';

  @override
  String get chatPlanPro => 'Pro';

  @override
  String get planTitle => 'Plans';

  @override
  String get planSubtitle => 'Choose how much you use the AI assistant.';

  @override
  String get planCurrent => 'Current plan';

  @override
  String planUsageToday(int used, int limit) {
    return '$used of $limit questions used today';
  }

  @override
  String planUsageUnlimited(int used) {
    return '$used questions used today · unlimited';
  }

  @override
  String planResetAt(String time) {
    return 'Resets at $time';
  }

  @override
  String planExpiresAt(String date) {
    return 'Active until $date';
  }

  @override
  String planDailyQuestions(int count) {
    return '$count questions a day';
  }

  @override
  String get planDailyUnlimited => 'Unlimited questions a day';

  @override
  String get planFeatureStandard => 'Standard answers';

  @override
  String get planFeatureLimited => 'Fewest questions a day';

  @override
  String get planFeatureMore => 'More questions a day than Free';

  @override
  String get planFeatureMost => 'The most questions a day';

  @override
  String get planFeaturePro => 'Pro mode: more detailed answers';

  @override
  String get planSelect => 'Switch to this plan';

  @override
  String get planCurrentBadge => 'Current';

  @override
  String planConfirmTitle(String plan) {
    return 'Switch to the $plan plan?';
  }

  @override
  String get planConfirmBody =>
      'For now it changes right away, with no payment.';

  @override
  String get planConfirmAction => 'Switch';

  @override
  String get planCancel => 'Cancel';

  @override
  String planChanged(String plan) {
    return 'You are now on the $plan plan';
  }

  @override
  String get planChangeUnavailable => 'Changing plans is not available yet.';

  @override
  String get planChangeFailed => 'Could not change the plan. Please try again.';

  @override
  String get planLoadFailed => 'Could not load your plan.';

  @override
  String get myPageSideNavPlan => 'Plans';

  @override
  String get chatViewPlans => 'View plans';

  @override
  String get extProductCollectingTitle => 'Fetching product details';

  @override
  String get extProductCollectingBody =>
      'We are fetching product and review information from the shop. Product details will appear automatically when available.';

  @override
  String get extProductCollectingSlow =>
      'We are still waiting for product information from the shop. Product details will appear automatically when available.';

  @override
  String get extProductUnavailableTitle => 'Could not get this product';

  @override
  String get extProductUnavailableBody =>
      'The product may still exist. We could not reach the shop right now. Please try again shortly.';

  @override
  String get extProductLoadFailed => 'Could not load the product.';

  @override
  String get extProductRetry => 'Retry';

  @override
  String get extProductStale => 'Refreshing with the latest information';

  @override
  String extProductVisitShop(String shop) {
    return 'View on $shop';
  }

  @override
  String extProductReviewCount(int count) {
    return '$count reviews';
  }

  @override
  String extProductPrice(String price) {
    return '₩$price';
  }

  @override
  String get extProductAnalysisPendingTitle => 'Not analyzed yet';

  @override
  String get extProductAnalysisPendingBody =>
      'Reviews for this product have not been analyzed. No trust score is available.';

  @override
  String get extProductReviewsTitle => 'Reviews';

  @override
  String get extProductReviewsEmpty => 'No reviews have been collected.';

  @override
  String get extProductReviewsMore => 'Show more reviews';

  @override
  String get extProductReviewsMoreFailed => 'Could not load more reviews.';

  @override
  String extProductReviewOption(String option) {
    return 'Option: $option';
  }

  @override
  String chatQuotaRemaining(int remaining, int limit) {
    return '$remaining of $limit questions left today';
  }

  @override
  String get chatQuotaUnlimited => 'Unlimited questions';

  @override
  String get chatQuotaExceededTitle => 'You\'ve used all of today\'s questions';

  @override
  String chatQuotaExceededBody(String time) {
    return 'You can ask again at $time';
  }

  @override
  String get chatQuotaExceededBodyNoTime =>
      'You can ask again once the limit resets';

  @override
  String get chatPlanRequiredTitle => 'Available on the Pro plan';

  @override
  String get chatPlanRequiredAction => 'Ask again in Standard mode';

  @override
  String get chatSuggestGeneral3 => 'How do I pick trustworthy reviews?';

  @override
  String get adminUserPlanColumn => 'Plan';

  @override
  String get adminUserPlanChange => 'Change plan';

  @override
  String get adminUserPlanTitle => 'Change plan';

  @override
  String get adminUserPlanExpiry => 'Expiration';

  @override
  String get adminUserPlanUnlimited => 'No expiration';

  @override
  String get adminUserPlanThirtyDays => '30 days';

  @override
  String get adminUserPlanCustomDate => 'Choose a date';

  @override
  String get adminUserPlanSelectDate => 'Select date';

  @override
  String get adminUserPlanExpired => 'Expired';

  @override
  String get adminUserPlanUnknown => 'Unknown';

  @override
  String get adminUserPlanSave => 'Save';

  @override
  String get adminUserPlanCancel => 'Cancel';

  @override
  String get adminUserPlanSaving => 'Saving';

  @override
  String get adminUserPlanDateRequired =>
      'Choose an expiration date from today onward.';

  @override
  String get externalWishAdd => 'Save';

  @override
  String get externalWishRemove => 'Unsave';

  @override
  String get externalCartAdd => 'Add to cart';

  @override
  String get externalCartAdded => 'Added to cart';

  @override
  String get externalReviewMenu => 'Review menu';

  @override
  String get externalReport => 'Report review';

  @override
  String get externalReal => 'Looks real';

  @override
  String get externalFake => 'This review needs attention';

  @override
  String get externalNotCollected =>
      'Try again after product collection is complete.';

  @override
  String get externalUnavailable =>
      'The data server is unavailable. Try again later.';

  @override
  String get externalReportDuplicate => 'You already reported this review.';

  @override
  String get externalFeedbackDuplicate =>
      'You already gave feedback on this review.';

  @override
  String get externalFailed => 'Could not complete the request. Try again.';

  @override
  String get externalSuccess => 'Done.';

  @override
  String get externalUnanalyzed => 'Not analyzed';

  @override
  String get externalReason => 'Report reason';

  @override
  String get externalDetail => 'Details';

  @override
  String get externalDetailValidation => 'Enter 20 to 500 characters.';

  @override
  String get externalAttachment => 'Attachment URL (optional)';

  @override
  String get externalAttachmentValidation => 'Enter a valid http or https URL.';

  @override
  String get externalEvidence => 'Include analysis evidence';

  @override
  String get externalCancel => 'Cancel';

  @override
  String get externalSubmit => 'Submit';

  @override
  String get externalReasonFake => 'Suspected fake review';

  @override
  String get externalReasonAi => 'Suspected generated content';

  @override
  String get externalReasonIrrelevant => 'Unrelated content';

  @override
  String get externalReasonInappropriate =>
      'Inappropriate content / personal information';

  @override
  String get externalReasonAd => 'Advertisement';

  @override
  String get externalReasonRepeated => 'Repetitive content';

  @override
  String get externalReasonOffensive => 'Offensive content';

  @override
  String get externalReasonOther => 'Other';

  @override
  String get productImageEnlarge => 'Enlarge product image';

  @override
  String get productImagePrevious => 'Previous product image';

  @override
  String get productImageNext => 'Next product image';

  @override
  String productImagePosition(int current, int total) {
    return 'Product image $current of $total';
  }

  @override
  String get imagePreviewOpen => 'Enlarge image';

  @override
  String get imagePreviewTitle => 'Image preview';

  @override
  String get imagePreviewPrevious => 'Previous image';

  @override
  String get imagePreviewNext => 'Next image';

  @override
  String get chatFreshContext => 'New conversation · history is preserved';

  @override
  String get chatHistoryContext => 'Conversation opened from history';

  @override
  String get chatActiveContext => 'Ongoing conversation';

  @override
  String get chatGeneralContext => 'General conversation · no product selected';

  @override
  String get chatTargetProduct => 'Question target product';

  @override
  String get chatQuotaLoading => 'Checking your question quota.';

  @override
  String get chatQuotaUnavailable =>
      'Could not refresh quota. Last confirmed values are retained.';

  @override
  String get chatQuotaRefresh => 'Refresh';

  @override
  String get chatClosePreserve => 'Close (keep conversation)';

  @override
  String get chatHistoryWait => 'History is available after sending completes.';

  @override
  String get extProductReviewPreferencesNote =>
      'Sorting applies to loaded reviews. Reviews are not hidden or classified using unavailable purchase verification or trust scores.';

  @override
  String get extProductSummaryLoading => 'Checking basic product information.';

  @override
  String get extProductListSummary =>
      'Product information from the list. Checking current details and reviews.';

  @override
  String get extProductPreviousSummary =>
      'Previously viewed product information. Checking current details and reviews.';

  @override
  String get recentRecordFailed =>
      'Could not confirm recently viewed history. Retry';

  @override
  String get recentRecordUnavailable =>
      'The product ID needed for server view history is unavailable.';

  @override
  String reviewAttentionOnly(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Needs attention only ($countString)';
  }

  @override
  String get reviewPhotoOnly => 'Reviews with photos';

  @override
  String get reviewListView => 'Review list';

  @override
  String get reviewPhotosView => 'Photo gallery';

  @override
  String reviewPhotoScope(int loaded, int photos) {
    return '$loaded loaded reviews · $photos with photos';
  }

  @override
  String get reviewPhotosEmpty =>
      'No valid photos in the currently loaded reviews.';

  @override
  String get externalForbidden => 'You do not have permission for this action.';

  @override
  String get externalAuthRequestFailed =>
      'Authentication for this request could not be confirmed. Check your current session and try again.';

  @override
  String get externalNetworkFailure =>
      'Check your network connection and try again.';

  @override
  String get externalTimeout => 'The request timed out. Please try again.';

  @override
  String get reportTitle => 'Review trust report';

  @override
  String get reportDetails => 'View detailed analysis';

  @override
  String get reportClose => 'Close';

  @override
  String get reportBefore => 'Not analyzed';

  @override
  String get reportCollecting =>
      'Product and reviews are being collected. This is separate from analysis.';

  @override
  String get reportRunning => 'Analysis is in progress.';

  @override
  String get reportFailed => 'Analysis results could not be retrieved.';

  @override
  String get reportDisabled => 'Analysis is currently disabled.';

  @override
  String get reportStale => 'The previous analysis is out of date.';

  @override
  String get reportUnavailable => 'Analysis status is unavailable.';

  @override
  String get reportDone =>
      'Review results are ready. Explore the detailed analysis for supporting reasons.';

  @override
  String get reportLoadedScope =>
      'Results cover the reviews currently loaded and may differ from the full product analysis.';

  @override
  String get reportInputCount => 'Analysis input reviews';

  @override
  String get reportSourceCount => 'Collected source reviews';

  @override
  String get reportSampled => 'Sampled reviews analyzed';

  @override
  String get reportFull => 'All collected reviews analyzed';

  @override
  String get reportModel => 'Model version';

  @override
  String get reportPolicy => 'Policy version';

  @override
  String get reportNoReviewResults =>
      'No analysis results were provided for the loaded reviews.';

  @override
  String get reportReasons => 'Provided reasons';

  @override
  String get reportCurrentCount => 'Loaded analyzed reviews';

  @override
  String get reportCatalogAverage => 'Product average RTI';

  @override
  String get reportCatalogSource =>
      'This aggregate comes from the product listing. Its update time may differ from the detailed review results.';

  @override
  String get reviewAnalysisSafe => 'High trust';

  @override
  String get reviewAnalysisWarn => 'Caution';

  @override
  String get reviewAnalysisDanger => 'Low trust';

  @override
  String get reviewAnalysisMissing =>
      'No analysis result was provided for this review.';

  @override
  String get reportIntro => 'Understand review reliability before you buy.';

  @override
  String get reportScoreLabel => 'Product review trust';

  @override
  String get reportStateReady => 'Results ready';

  @override
  String get reportStateCollecting => 'Collecting reviews';

  @override
  String get reportStateRunning => 'Analyzing';

  @override
  String get reportStateFailed => 'Results unavailable';

  @override
  String get reportStateStale => 'Update needed';

  @override
  String get reportStateDisabled => 'Analysis unavailable';

  @override
  String get reportStateUnavailable => 'Status unavailable';

  @override
  String get reportPendingBody =>
      'No analysis results yet. Review trust and supporting reasons will appear here when available.';

  @override
  String get reportOverview => 'Analysis summary';

  @override
  String get reportCoverage => 'Analysis coverage';

  @override
  String get reportReviewResults => 'Review results and reasons';

  @override
  String get reviewOriginal => 'Original review';

  @override
  String get reviewResultTitle => 'Analysis of this review';

  @override
  String get reviewIndividualScope =>
      'These results apply to the selected review. Their scope differs from the product report.';

  @override
  String get reviewLoadedAggregate => 'Aggregate of loaded reviews';

  @override
  String get evidenceRepetitionLabel => 'Repeated wording';

  @override
  String get evidenceRepetitionBody => 'The same wording appears repeatedly.';

  @override
  String get evidenceShortLabel => 'Short review';

  @override
  String get evidenceShortBody =>
      'The review is short and provides limited information.';

  @override
  String get evidenceExclamationLabel => 'Frequent exclamation marks';

  @override
  String get evidenceExclamationBody => 'Many exclamation marks are used.';

  @override
  String get evidencePositiveLabel => 'Strong positive wording';

  @override
  String get evidencePositiveBody =>
      'Strong positive wording was detected. This alone does not establish advertising.';

  @override
  String get evidencePurchaseLabel => 'Purchase not verified';

  @override
  String get evidencePurchaseBody =>
      'This review does not have a verified purchase.';

  @override
  String get evidenceNewAccountLabel => 'New-account review';

  @override
  String get evidenceNewAccountBody =>
      'The account was recently created when the review was posted.';

  @override
  String get evidenceDailyLabel => 'Multiple reviews in one day';

  @override
  String get evidenceDailyBody =>
      'The same author posted multiple reviews in one day.';

  @override
  String get evidenceSimilarLabel => 'Similar review wording';

  @override
  String get evidenceSimilarBody =>
      'Other reviews with similar wording were found. Similarity alone does not establish manipulation.';

  @override
  String get evidenceClusterLabel => 'Group of similar reviews';

  @override
  String get evidenceClusterBody =>
      'A group of reviews with similar wording was found. Manipulation has not been established.';

  @override
  String get evidenceQualityLabel => 'Low content-quality score';

  @override
  String get evidenceQualityBody =>
      'The review received a low content-quality score.';

  @override
  String get evidenceUnknownPurchaseLabel => 'Purchase status unknown';

  @override
  String get evidenceUnknownPurchaseBody =>
      'Purchase status cannot be determined from the supplied information.';

  @override
  String get evidenceTrialLabel => 'Possible trial or free sample';

  @override
  String get evidenceTrialBody =>
      'The review may relate to a trial or free sample.';

  @override
  String get evidenceNoImageLabel => 'No attached photo';

  @override
  String get evidenceNoImageBody => 'No photo is attached to the review.';

  @override
  String get evidenceRepurchaseLabel => 'Repurchase signal';

  @override
  String get evidenceRepurchaseBody =>
      'Information indicating a repurchase was found.';

  @override
  String get evidenceUnknownLabel => 'Additional analysis evidence';

  @override
  String get evidenceUnknownBody =>
      'Additional evidence was supplied, but a description is not yet available.';

  @override
  String get homeSearchSuggestionsEmpty =>
      'No related searches. You can search for the text you entered.';

  @override
  String get homeSearchSuggestionsError =>
      'Related searches are unavailable. Search for your text or try again.';

  @override
  String get homeSearchSuggestionsRetry => 'Reload related searches';

  @override
  String get authAccountHelp => 'Account help';

  @override
  String get authAccountHelpBody =>
      'Reset your email account password using Forgot password. For Google or Naver accounts, use the social login button you signed up with.';

  @override
  String get authForgotPassword => 'Forgot password';

  @override
  String get authSignup => 'Sign up';

  @override
  String get authClose => 'Close';

  @override
  String get authLogin => 'Log in';

  @override
  String get authLoginDescription =>
      'Log in to your Re:view account to access saved products and trust filters.';

  @override
  String get authEmail => 'Email';

  @override
  String get authEmailHint => 'Enter your email';

  @override
  String get authPassword => 'Password';

  @override
  String get authShowPassword => 'Show password';

  @override
  String get authHidePassword => 'Hide password';

  @override
  String get authPasswordHint => 'Enter your password';

  @override
  String get authShow => 'Show';

  @override
  String get authHide => 'Hide';

  @override
  String get authRememberMe => 'Keep me logged in';

  @override
  String get authOr => 'or';

  @override
  String get authContinueNaver => 'Continue with Naver';

  @override
  String get authContinueGoogle => 'Continue with Google';

  @override
  String get authNoAccount => 'Don’t have an account yet?';

  @override
  String get authSignupAction => 'Sign up';

  @override
  String get authPrivacyNotice =>
      'Your preferences are securely stored in your account. Saved products and analysis history are only visible to you when logged in.';

  @override
  String get authSignupDescription =>
      'Create a Re:view account to start saving products and setting up trust filters and notifications.';

  @override
  String get authName => 'Name';

  @override
  String get authNameHint => 'Enter your name';

  @override
  String get authPasswordGuidance =>
      'Use at least 8 characters, including letters, numbers, and symbols.';

  @override
  String get authConfirmPassword => 'Confirm password';

  @override
  String get authConfirmPasswordHint => 'Enter your password again';

  @override
  String get authSignupOnboarding => 'Sign up and get started';

  @override
  String get authSignupNaver => 'Sign up with Naver';

  @override
  String get authSignupGoogle => 'Sign up with Google';

  @override
  String get authHasAccount => 'Already have an account?';

  @override
  String get authLoginAction => 'Log in';

  @override
  String get authTermsConsent =>
      'I agree to the Terms of Service and Privacy Policy. (Required)';

  @override
  String get authMarketingConsent =>
      'Send me alerts about saved products and trust score changes. (Optional)';

  @override
  String get authOnboardingNotice =>
      'Next, you’ll set up your account. After signing up, choose your interests and default RTI filters.';

  @override
  String get authResetTitle => 'Reset password';

  @override
  String get authResetDescription =>
      'Verify your registered email and set a new password.';

  @override
  String get authRememberAccount => 'Remember your account?';

  @override
  String get authBackToLogin => 'Back to login';

  @override
  String get authRegisteredEmail => 'Registered email';

  @override
  String get authSendVerification => 'Send verification email';

  @override
  String get authEmailSent => 'Email sent';

  @override
  String get authEmailSentGuide =>
      'Click the link in the email or check the token you received, then continue to the next step.';

  @override
  String get authNext => 'Next';

  @override
  String get authResendEmail => 'Resend email';

  @override
  String get authNewPassword => 'New password';

  @override
  String get authNewPasswordHint => 'Enter a new password';

  @override
  String get authNewPasswordGuide =>
      'Choose a different password from your previous one, combining letters, numbers, and symbols.';

  @override
  String get authConfirmNewPassword => 'Confirm new password';

  @override
  String get authConfirmNewPasswordHint => 'Enter your new password again';

  @override
  String get authCompleteReset => 'Change password';

  @override
  String get authResendVerification => 'Resend verification email';

  @override
  String get authMinLength => 'At least 8 characters';

  @override
  String get authLettersNumbers => 'Includes letters and numbers';

  @override
  String get authSymbolsRecommended => 'Symbols recommended';

  @override
  String get authNoEmail => 'Didn’t receive the email?';

  @override
  String get authNoEmailGuide =>
      'Check your spam folder or make sure you entered your registered email.';

  @override
  String get authVerifyEmail => 'Verify email';

  @override
  String get authVerificationCode => 'Verification code';

  @override
  String get authResetSuccess => 'Your password has been changed';

  @override
  String get authResetSuccessGuide => 'Please log in with your new password.';

  @override
  String get authGoToLogin => 'Go to login';

  @override
  String get searchFilterTitle => 'Filters';

  @override
  String get searchFilterReset => 'Reset';

  @override
  String get searchFilterCategory => 'Category';

  @override
  String get searchFilterPriceRange => 'Price range';

  @override
  String get searchFilterWon => 'KRW';

  @override
  String get searchFilterSeller => 'Seller';

  @override
  String get searchFilterSellerHint => 'Select a seller';

  @override
  String get searchFilterRtiScore => 'RTI trust score';

  @override
  String get searchFilterAllRti => 'All (including unanalyzed)';

  @override
  String get searchFilterZeroPoints => '0 points';

  @override
  String get searchFilterHundredPoints => '100 points';

  @override
  String get searchFilterEightyMinimum => '80 points or more';

  @override
  String get searchFilterNinetyMinimum => '90 points or more';

  @override
  String get searchFilterNinetyFiveMinimum => '95 points or more';

  @override
  String get searchFilterInfoStatus => 'Information status';

  @override
  String get searchFilterReviewConditions => 'Review criteria';

  @override
  String get searchFilterSelectSeller => 'Select seller';

  @override
  String get searchFilterAllSellers => 'All sellers';

  @override
  String get searchFilterUnanalyzedOnly => 'Unanalyzed only';

  @override
  String get searchFilterMissingPriceOnly => 'Missing price only';

  @override
  String get searchFilterMinimumReviews => 'At least 50 reviews';

  @override
  String get searchFilterUnderTenThousand => '₩10,000 or less';

  @override
  String get searchFilterTenToThirtyThousand => '₩100,000–300,000';

  @override
  String get searchFilterAboveThreeHundredThousand => '₩300,000 or more';

  @override
  String searchFilterPriceAmount(String amount) {
    return '$amount KRW';
  }

  @override
  String searchFilterMinimumScore(int score) {
    return '$score points or more';
  }

  @override
  String searchFilterShowResults(int count) {
    return 'Show $count results';
  }

  @override
  String get analysisPolicyIndex => 'RTI';

  @override
  String get analysisNotCalculable => 'Not calculable';

  @override
  String get analysisPolicyExplanation =>
      'A relative index based on policy criteria.';

  @override
  String get analysisTextScore => 'Text score';

  @override
  String get analysisBehaviorScore => 'Behavior score';

  @override
  String get analysisNetworkScore => 'Network score';

  @override
  String get analysisScore => 'RTI';

  @override
  String get analysisSeparateContracts =>
      'Scores from different contracts are shown separately.';

  @override
  String get analysisPolicyAverage => 'Product average RTI';

  @override
  String get owlGuideName => 'Review Owl';

  @override
  String get extProgressProductStep => 'Product collection';

  @override
  String get extProgressReviewsStep => 'Review collection';

  @override
  String get extProgressAnalysisStep => 'Review analysis';

  @override
  String get extProgressStatusComplete => 'Complete';

  @override
  String get extProgressStatusInProgress => 'In progress';

  @override
  String get extProgressStatusWaiting => 'Waiting';

  @override
  String get extProgressStatusFailed => 'Failed';

  @override
  String get extProgressStatusNotAnalyzed => 'Not yet analyzed';

  @override
  String get extProgressStatusUnknown => 'Checking status';

  @override
  String get extProgressStatusRefreshing => 'Collecting again';

  @override
  String get extProgressStatusDisabled => 'Disabled';

  @override
  String get extProgressStatusUnavailable => 'Unavailable';

  @override
  String get extProgressStatusPartial => 'Partially complete';

  @override
  String get extProgressNoticeCollecting =>
      'Waiting for product and review collection.';

  @override
  String get extProgressNoticeRefreshing =>
      'Previously collected information is shown. A new collection job is waiting or in progress.';

  @override
  String get extProgressNoticeAnalyzing =>
      'Review analysis is waiting or in progress.';

  @override
  String get extProgressNoticeNotAnalyzed =>
      'Reviews have not been analyzed yet.';

  @override
  String get extProgressNoticeComplete => 'Review analysis is complete.';

  @override
  String get extProgressNoticeFailed =>
      'A problem was reported during collection or analysis. Check the status of each step.';

  @override
  String get extProgressNoticeDelayed =>
      'This is taking some time. Please check again.';

  @override
  String get extProgressNoticeChecking =>
      'Checking the collection and analysis status.';

  @override
  String get extProgressNoticeDisabled => 'Review analysis is disabled.';

  @override
  String get extProgressNoticeUnavailable =>
      'Review analysis information is currently unavailable.';

  @override
  String get extProgressRetry => 'Check again';

  @override
  String extProgressStepSemantics(String step, String status) {
    return '$step, $status';
  }

  @override
  String get extSummaryTitle => 'Review analysis summary';

  @override
  String get extSummaryFallbackTitle => 'Analysis status and evidence';

  @override
  String get extSummaryFallbackIntro =>
      'Here are the analysis status and credibility evidence for the reviews currently loaded.';

  @override
  String get extSummaryNoEvidence =>
      'Analysis is complete, but no evidence is available to summarize yet.';

  @override
  String get extSummaryNotAnalyzed =>
      'There is no summary to display before analysis.';

  @override
  String get extSummaryInProgress =>
      'See the steps above for analysis progress.';

  @override
  String get extSummaryFailed =>
      'A summary cannot be displayed because analysis failed.';

  @override
  String get extSummaryDisabled =>
      'No summary is displayed while analysis is disabled.';

  @override
  String get extSummaryUnavailable =>
      'The analysis status needed to display a summary has not been confirmed.';

  @override
  String get extSummaryMissingValue => 'Not provided';

  @override
  String get extSummarySampling => 'Sampling';

  @override
  String get extSummaryNotSampled => 'Not sampled';

  @override
  String extSummaryLoadedScope(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Based on the $countString reviews currently loaded';
  }

  @override
  String get extSummaryV2Grades => 'RTI grades';

  @override
  String get extSummaryLegacyGrades => 'RTI grades';

  @override
  String get extSummaryUnknownVersion => 'Unknown analysis version';

  @override
  String extSummaryGradeCount(String grade, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$grade: $countString';
  }

  @override
  String get extSummaryGradeSafe => 'High trust';

  @override
  String get extSummaryGradeWarn => 'Caution';

  @override
  String get extSummaryGradeDanger => 'Low trust';

  @override
  String get extSummaryEvidenceTitle => 'Most frequent credibility evidence';

  @override
  String get extSummaryEvidenceScope =>
      'This is credibility evidence from the reviews currently loaded, not an assessment of product quality.';

  @override
  String extSummaryReasonCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Found in $countString reviews';
  }

  @override
  String get extSummaryNoLoadedReviews =>
      'No reviews are currently loaded, so no grade distribution is available.';

  @override
  String extSummaryFact(String label, String value) {
    return '$label: $value';
  }

  @override
  String get extTrustDetailSource => 'Detailed analysis result';

  @override
  String get extTrustCatalogSource => 'Average from the product list';

  @override
  String get extTrustNoAverage =>
      'No review trust scores or grades are available yet.';

  @override
  String get extTrustBefore => 'There is no product score before analysis.';

  @override
  String get extTrustRunning =>
      'The product score is not displayed while analysis is in progress.';

  @override
  String get extTrustGradeMissing => 'Grade not provided';

  @override
  String get extTrustGuideSafe =>
      'The analyzed reviews show generally stable credibility signals.';

  @override
  String get extTrustGuideCaution => 'Check the supporting evidence as well.';

  @override
  String get extTrustGuideUnknown =>
      'Check the score source and any evidence provided.';

  @override
  String get extTrustNoEvidence => 'No product analysis evidence was provided.';

  @override
  String get extTrustComponents => 'Score breakdown';

  @override
  String get extTrustTextExplanation =>
      'A score based on wording and repetition patterns in review text.';

  @override
  String get extTrustBehaviorExplanation =>
      'A score based on review authors’ activity patterns.';

  @override
  String get extTrustNetworkExplanation =>
      'A score based on connection patterns among reviews and authors.';

  @override
  String get extTrustCoverageInSummary =>
      'See the summary card above for analysis coverage and versions.';

  @override
  String extTrustScoreValue(String label, String score) {
    return '$label $score / 100';
  }

  @override
  String get extNavProgress => 'Progress';

  @override
  String get extNavSummary => 'Review summary';

  @override
  String get extNavReport => 'Trust report';

  @override
  String get extNavReviews => 'Reviews';

  @override
  String get extNavLabel => 'Jump to section';

  @override
  String get extDescriptionTitle => 'Product description';

  @override
  String get extDescriptionSource => 'Content from the store product page';

  @override
  String get extDescriptionExpand => 'Expand product description';

  @override
  String get extDescriptionCollapse => 'Collapse product description';

  @override
  String extDescriptionImage(int index) {
    return 'Detail image $index';
  }

  @override
  String get extNavDescription => 'Description';

  @override
  String get failureTitleOffline => 'Check your connection';

  @override
  String get failureMessageOffline =>
      'Cannot connect to the server. Check your internet connection and try again.';

  @override
  String get failureTitleTimeout => 'The response is taking too long';

  @override
  String get failureMessageTimeout =>
      'The connection or response timed out. Please try again shortly.';

  @override
  String get failureTitleUnauthorized => 'Sign in required';

  @override
  String get failureMessageUnauthorized =>
      'Your sign-in information is missing or has expired. Please sign in again.';

  @override
  String get failureTitleForbidden => 'Access denied';

  @override
  String get failureMessageForbidden =>
      'You do not have permission to use this feature.';

  @override
  String get failureTitleNotFound => 'Content not found';

  @override
  String get failureMessageNotFound =>
      'The requested information does not exist or is no longer available.';

  @override
  String get failureTitleRateLimited => 'Too many requests';

  @override
  String get failureMessageRateLimited =>
      'There are too many requests. Please try again shortly.';

  @override
  String get failureTitleServer => 'A server error occurred';

  @override
  String get failureMessageServer =>
      'The server encountered an error. Please try again shortly.';

  @override
  String get failureTitleCancelled => 'Request cancelled';

  @override
  String get failureMessageCancelled =>
      'The request was cancelled, so no result was loaded.';

  @override
  String get failureTitleBadResponse => 'Cannot read the response';

  @override
  String get failureMessageBadResponse =>
      'The response could not be processed. Please check again.';

  @override
  String get failureTitleUnknown => 'Something went wrong';

  @override
  String get failureMessageUnknown =>
      'The request could not be completed. Please try again shortly.';

  @override
  String get failureRetry => 'Try again';

  @override
  String get failureSearchRetry => 'Search again';

  @override
  String get analysisPending => 'Analysis in progress';

  @override
  String get analysisTextCaution =>
      'Check the review text for repeated, promotional, or descriptive wording.';

  @override
  String analysisAttentionReviews(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Reviews needing attention: $countString';
  }

  @override
  String get scrollToTop => 'Back to top';

  @override
  String get actionUndo => 'Undo';

  @override
  String get wishlistRemoved => 'Removed from wishlist';

  @override
  String get cartRemoved => 'Removed from cart';

  @override
  String get cartWishlistRemovalFailed =>
      'Saved to your wishlist, but the item couldn’t be removed from your cart.';

  @override
  String get cartRetryRemoval => 'Retry removal';

  @override
  String get listLoading => 'Loading';

  @override
  String get cartEmptyTitle => 'Your cart is empty';

  @override
  String get cartEmptyDescription => 'Add products you like to your cart.';

  @override
  String get emptyViewWishlist => 'View wishlist';

  @override
  String get recentProductsEmptyTitle => 'No recently viewed products';

  @override
  String get recentProductsEmptyDescription =>
      'Explore products that interest you. Your recent views appear here.';

  @override
  String get warningProductsEmptyTitle => 'No products needing attention';

  @override
  String get warningProductsFilteredEmptyTitle =>
      'No products needing attention in this grade';

  @override
  String get warningProductsEmptyDescription =>
      'Explore more products and save any that interest you.';

  @override
  String get searchEmptyTitle => 'No search results';

  @override
  String get searchEmptyQueryDescription =>
      'Try searching by product name or category.';

  @override
  String get searchEmptyDescription =>
      'Try another search term or a broader category.';

  @override
  String get searchFilteredEmptyTitle => 'No products match your filters';

  @override
  String get searchFilteredEmptyDescription =>
      'Reset your filters or broaden the conditions.';

  @override
  String get searchResetFilters => 'Reset filters';

  @override
  String get extProductVisitShopGeneric => 'View in shop';

  @override
  String get headerSupport => 'Customer support';

  @override
  String get headerSellerRegistration => 'Sell with us';

  @override
  String get headerAppDownload => 'Download the app';

  @override
  String get headerCart => 'Cart';

  @override
  String get headerMyAccount => 'My account';

  @override
  String get headerMember => 'Member';

  @override
  String headerMemberName(String name) {
    return '$name';
  }

  @override
  String get headerMemberBadge => 'Re:view member';

  @override
  String get headerOrderActivity => 'Orders / activity';

  @override
  String get homeNavBest => 'Best sellers';

  @override
  String get homeNavNew => 'New arrivals';

  @override
  String get homeNavReviewRanking => 'Review ranking';

  @override
  String get homeNavPets => 'Pets';

  @override
  String get homeQuickBeauty => 'Beauty';

  @override
  String get homeQuickAppliances => 'Appliances';

  @override
  String get homeQuickInterior => 'Decor';

  @override
  String get homeQuickFood => 'Food';

  @override
  String get homeQuickSports => 'Sports';

  @override
  String homeCategoryAllOption(String category) {
    return 'View all $category';
  }

  @override
  String get homeBenefitWelcomeCoupon => 'Welcome coupon';

  @override
  String get homeBenefitFree => 'Free';

  @override
  String get homeBenefitShippingCoupon => 'Shipping coupon';

  @override
  String get homeBenefitRewardPoints => 'Reward points';

  @override
  String get homeFallbackCheckNow => 'See now';

  @override
  String get homeFallbackViewDetails => 'View details';

  @override
  String get homeFallbackBrowse => 'Browse';

  @override
  String get homeFallbackLearnMore => 'Learn more';

  @override
  String get homeFallbackRtiPick => 'RTI pick';

  @override
  String get homeFallbackRtiStable => 'Stable RTI';

  @override
  String get homeFallbackSummerTitle => 'Get ready for summer';

  @override
  String get homeFallbackSummerEmphasis => 'Popular summer essentials';

  @override
  String get homeFallbackSummerDescription =>
      'Trusted picks backed by real reviews';

  @override
  String get homeFallbackFreshFoodTitle => 'Taste the freshness';

  @override
  String get homeFallbackFreshFoodEmphasis => 'Farm-direct deals';

  @override
  String get homeFallbackFreshFoodDescription =>
      'Start with fresh foods that earn consistently good reviews';

  @override
  String get homeFallbackBeautyTitle => 'Beauty picks with trusted reviews';

  @override
  String get homeFallbackBeautyEmphasis =>
      'Shop without worrying about ads in reviews';

  @override
  String get homeFallbackBeautyDescription =>
      'Beauty products with fewer repetitive or promotional reviews';

  @override
  String get homeFallbackPetTitle => 'Pet care essentials';

  @override
  String get homeFallbackPetEmphasis => 'Everyday picks backed by reviews';

  @override
  String get homeFallbackPetDescription =>
      'Browse picks based on verified review trends';

  @override
  String get homeFallbackRiceCookerTitle => 'Cook better rice';

  @override
  String get homeFallbackRiceCookerEmphasis => 'Smart rice cooker picks';

  @override
  String get homeFallbackRiceCookerDescription =>
      'Popular rice cookers backed by real reviews';

  @override
  String get homeFallbackCoffeeTitle => 'Start the day with fresh coffee';

  @override
  String get homeFallbackCoffeeEmphasis => 'Home coffee favorites';

  @override
  String get homeFallbackCoffeeDescription =>
      'Coffee gear backed by real reviews';

  @override
  String get homeFallbackHumidifierTitle => 'For dry days';

  @override
  String get homeFallbackHumidifierEmphasis => 'Humidifiers for your home';

  @override
  String get homeFallbackHumidifierDescription =>
      'Popular humidifiers backed by real reviews';

  @override
  String get homeFallbackVacuumTitle => 'Top-rated by reviewers';

  @override
  String get homeFallbackVacuumEmphasis => 'Cordless vacuum picks';

  @override
  String get homeFallbackVacuumDescription =>
      'Popular vacuums backed by real reviews';

  @override
  String get homeFallbackPickAirPods => 'Apple AirPods Pro (2nd generation)';

  @override
  String get homeFallbackPickToner => 'Deepte Mist Toner';

  @override
  String get homeFallbackPickTuna => 'Dongwon Tuna, 150 g × 10 cans';

  @override
  String get homeFallbackPickVacuum => 'Dyson V15 Vacuum';

  @override
  String get homeFallbackCategoryElectronics => 'Electronics and appliances';

  @override
  String get homeFallbackCategoryGroceries => 'Groceries';

  @override
  String get homeFallbackCategoryHomeKitchen => 'Home and kitchen';

  @override
  String get homePopularCategoriesNow => 'Trending categories';

  @override
  String get homeCategoryPickTitle => 'Category picks';

  @override
  String get homeAllCategoriesTitle => 'All categories at a glance';

  @override
  String get homeAllCategoriesDescription =>
      'Explore popular products and categories based on review data.';

  @override
  String homeCategoryViewAll(String category) {
    return 'View all $category  >';
  }

  @override
  String get homeBannerFallbackNotice =>
      'Could not load banners. Showing default banners.';

  @override
  String get homeProductsLoadFailed => 'Could not load products.';

  @override
  String get homeViewAllProducts => 'View all products';

  @override
  String get homeBannerLinkFailed => 'Could not open the banner link.';

  @override
  String get homePriceUnavailable => 'Price unavailable';

  @override
  String get homeRecommendationsPending =>
      'Waiting for the recommended products API';

  @override
  String get homeRecommendationsPendingDescription =>
      'Product cards will appear when real product data is connected; no sample products are generated.';

  @override
  String get homeTrustTitle => 'Why you can trust Re:view';

  @override
  String get homeTrustIndexTitle => 'RTI review trust index';

  @override
  String get homeFooterAbout => 'About the service';

  @override
  String get homeFooterTerms => 'Terms of service';

  @override
  String get homeFooterPrivacy => 'Privacy policy';

  @override
  String get homeSuggestedProductsPending =>
      'Waiting for the recommended products API';

  @override
  String get homeRtiChecking => 'Checking RTI';

  @override
  String get homeTrustAnalyzedProduct => 'Trust-analyzed product';

  @override
  String get homeBannerPlay => 'Play';

  @override
  String get homeBannerPause => 'Pause';

  @override
  String get homeBannerPrevious => 'Previous banner';

  @override
  String get homeBannerNext => 'Next banner';

  @override
  String homeBannerPosition(int index, int count) {
    return 'Banner $index/$count';
  }

  @override
  String homeBannerTrustLabel(String badge) {
    return '$badge\nCheck trust';
  }

  @override
  String get landingHomeTooltip => 'Go home';

  @override
  String get landingFeatureRti => 'RTI-based';

  @override
  String get landingFeatureAdPatterns => 'Ad pattern analysis';

  @override
  String get landingFeatureEvidence => 'Evidence behind the assessment';

  @override
  String get landingHeroDescription =>
      'We analyze product reviews and provide an RTI trust index\nto help you make more confident purchase decisions.';

  @override
  String get landingHeroHeadline =>
      'Smarter shopping,\nunswayed by fake reviews, ';

  @override
  String get landingStart => 'Get started';

  @override
  String get landingLearnRti => 'Learn about RTI';

  @override
  String get landingCloseHint => 'You can close this and go home at any time';

  @override
  String get landingGradeHigh => 'High trust';

  @override
  String landingRtiReliabilityScore(String score) {
    return 'RTI trust $score%';
  }

  @override
  String get landingRtiAnalyzing => 'Analyzing RTI trust';

  @override
  String get landingSummaryLowAd => 'Few ad patterns';

  @override
  String get landingSummaryFewRepeats => 'Few repeated phrases';

  @override
  String get landingSummaryNoAnomalies => 'No anomalies';

  @override
  String get landingAnalysisSummary => 'Re:view analysis summary';

  @override
  String get landingAnalysisDisclaimer =>
      'Analysis is based on real user reviews.\nAdvertising and manipulation signals are filtered in the analysis.';

  @override
  String get settingsEditInterests =>
      'Edit category interests and notifications again';

  @override
  String get homeCategoryBenefitReviewBased => 'Review-based recommendations';

  @override
  String get homeCategoryBenefitRtiRanking => 'View RTI rankings';

  @override
  String get homeCategoryBenefitFastShippingProducts =>
      'Fast-shipping products';

  @override
  String get homeCategoryBenefitAllOffers => 'Browse offers';

  @override
  String get homeCategoryBenefitSize => 'Size recommendations';

  @override
  String get homeCategoryBenefitStyle => 'Style recommendations';

  @override
  String get homeCategoryBenefitGenderDeals => 'Deals by gender';

  @override
  String get homeCategoryBenefitGifts => 'Top gifts';

  @override
  String get homeCategoryBenefitAuthenticityCheck =>
      'Authenticity verification';

  @override
  String get homeCategoryBenefitBrandEvents => 'Brand showcases';

  @override
  String get homeCategoryBenefitGiftWrapping => 'Gift wrapping';

  @override
  String get homeCategoryBenefitFreeReturns => 'Free returns';

  @override
  String get homeCategoryBenefitIngredients => 'Search by ingredient';

  @override
  String get homeCategoryBenefitSkinType => 'Skin type recommendations';

  @override
  String get homeCategoryBenefitReviewRanking => 'Review ranking';

  @override
  String get homeCategoryBenefitSamples => 'Try samples';

  @override
  String get homeCategoryBenefitDawnDelivery => 'Early-morning delivery';

  @override
  String get homeCategoryBenefitBulkDiscount => 'Bulk discounts';

  @override
  String get homeCategoryBenefitReviewFavorites => 'Review favorites';

  @override
  String get homeCategoryBenefitSubscriptions => 'Subscription delivery';

  @override
  String get homeCategoryBenefitTodayDeals => 'Today\'s deals';

  @override
  String get homeCategoryBenefitHousewarming => 'Housewarming picks';

  @override
  String get homeCategoryBenefitFastShipping => 'Fast shipping';

  @override
  String get homeCategoryBenefitByRoom => 'Picks by room';

  @override
  String get homeCategoryBenefitPopularInteriors => 'Popular interiors';

  @override
  String get homeCategoryBenefitInstallation => 'Installation service';

  @override
  String get homeCategoryBenefitSeasonalDecor => 'Seasonal decor';

  @override
  String get homeCategoryBenefitBeginners => 'Beginner picks';

  @override
  String get homeCategoryBenefitTopGear => 'Top equipment';

  @override
  String get homeCategoryBenefitSeasonalOutdoors => 'Seasonal outdoor gear';

  @override
  String get homeCategoryBenefitQuickCompare => 'Quick comparison';

  @override
  String get homeCategoryBenefitCarCare => 'Car-care essentials';

  @override
  String get homeCategoryBenefitMaintenance => 'Maintenance picks';

  @override
  String get homeCategoryBenefitBrandDeals => 'Brand deals';

  @override
  String get homeCategoryBenefitSafetyGear => 'Safety equipment';

  @override
  String get homeCategoryBenefitParenting => 'Parenting essentials';

  @override
  String get homeCategoryBenefitByAge => 'Picks by age';

  @override
  String get homeCategoryBenefitSafetyCertification => 'Safety certification';

  @override
  String get homeCategoryBenefitSpecialOffers => 'Special offers';

  @override
  String get homeCategoryBenefitPopularTreats => 'Popular treats';

  @override
  String get homeCategoryBenefitVetPicks => 'Veterinarian picks';

  @override
  String get homeCategoryBenefitPetPersonalized => 'Tailored to your pet';

  @override
  String get homeCategoryBenefitMerchandiserPicks => 'Merchandiser picks';

  @override
  String get homeCategoryBenefitPreorders => 'Preorders';

  @override
  String get homeCategoryBenefitLimitedMerch => 'Limited-edition merchandise';

  @override
  String get homeCategoryBenefitBestsellers => 'Bestsellers';

  @override
  String get homeCategoryBenefitTravelChecklist =>
      'Travel preparation checklist';

  @override
  String get homeCategoryBenefitPopularStays => 'Popular stays';

  @override
  String get homeCategoryBenefitDiscountTickets => 'Discount tickets';

  @override
  String get homeCategoryBenefitSubscriptionOffers => 'Subscription benefits';

  @override
  String get homeCategoryBenefitAuthenticityGuarantee =>
      'Authenticity guarantee';

  @override
  String get homeCategoryBenefitBrandWeek => 'Brand week';

  @override
  String get homeCategoryBenefitPremiumOffers => 'Premium benefits';

  @override
  String get homeCategoryBenefitExclusiveOffers => 'Exclusive offers';

  @override
  String get homeCategoryRecommendedLabel => 'Recommended';

  @override
  String get authLoginContinue => 'Keep managing products you care about.';

  @override
  String get authLoginTrackHeadline =>
      'Keep tracking review trust\nfor the products you care about.';

  @override
  String get authLoginManageDescription =>
      'Log in to keep managing saved products, trust filters, and analysis feedback in one account.';

  @override
  String get authLoginSafeShopping => 'Log in for safer shopping';

  @override
  String get authLoginRecentProducts => 'Recently viewed products';

  @override
  String get authLoginRestoreRecords =>
      'Saved products and analysis records load after login.';

  @override
  String get authLoginKeepTrackingRti => 'Keep tracking RTI';

  @override
  String get authMetricText => 'Text';

  @override
  String get authMetricBehavior => 'Behavior';

  @override
  String get authMetricPurchaseContext => 'Purchase context';

  @override
  String get authProductUncategorized => 'Uncategorized';

  @override
  String get authLoginSavedProducts => 'Manage saved products';

  @override
  String get authLoginSavedProductsDescription =>
      'Collect products you care about and check RTI changes and risk signals.';

  @override
  String get authLoginPersonalFilters => 'Personal trust filters';

  @override
  String get authLoginPersonalFiltersDescription =>
      'Keep filters that suit you, including hidden risky reviews and a minimum RTI threshold.';

  @override
  String get authLoginFeedbackTracking => 'Track analysis feedback';

  @override
  String get authLoginFeedbackTrackingDescription =>
      'Check report and feedback status in one place.';

  @override
  String get authFooterContact => 'Contact';

  @override
  String get authSignupFilterHeadline =>
      'Create review trust filters\nthat match your\nshopping standards.';

  @override
  String get authSignupFilterDescription =>
      'After signing up, set your interests and trust filters to get RTI signals and notifications matching your standards when browsing products.';

  @override
  String get authSignupCreateAccount => 'Create a new account';

  @override
  String get authSignupAccountStep => 'Create account';

  @override
  String get authSignupAccountStepDescription =>
      'Create a Re:view account with your name and email.';

  @override
  String get authSignupCurrentStep => 'Current step';

  @override
  String get authSignupInterestStep => 'Choose interests';

  @override
  String get authSignupInterestStepDescription =>
      'Your interests help us provide better trust signals.';

  @override
  String get authSignupFilterStep => 'Set trust filters';

  @override
  String get authSignupFilterStepDescription =>
      'Set risky review visibility and a minimum RTI threshold.';

  @override
  String get authSignupFollowupFlow => 'What follows signup';

  @override
  String get authSignupFollowupDescription =>
      'After signup, set your interests and default filters during onboarding.';

  @override
  String get authSignupPersonalizedBrowse => 'Personalized product browsing';

  @override
  String get authSignupPersonalizedBrowseDescription =>
      'See the trust feed for your interests first.';

  @override
  String get authSignupSavedAlerts => 'Saved product alerts';

  @override
  String get authSignupSavedAlertsDescription =>
      'Receive alerts when risk signals increase for products you care about.';

  @override
  String get authSignupFeedbackHistory => 'Manage feedback history';

  @override
  String get authSignupFeedbackHistoryDescription =>
      'Track reports and analysis feedback status.';

  @override
  String authSetupMinutes(int minutes) {
    return '$minutes-minute setup';
  }

  @override
  String get authValidationNameRequired => 'Please enter your name.';

  @override
  String get authValidationEmailRequired => 'Please enter your email.';

  @override
  String get authValidationEmailInvalid =>
      'Please enter a valid email address.';

  @override
  String get authValidationPasswordRequired => 'Please enter your password.';

  @override
  String get authValidationPasswordComposition =>
      'Include letters, numbers, and special characters.';

  @override
  String get authValidationPasswordConfirmRequired =>
      'Please enter your password again.';

  @override
  String get authValidationPasswordMismatch => 'Passwords do not match.';

  @override
  String get authValidationTermsRequired =>
      'Please agree to the required terms.';

  @override
  String authValidationPasswordMinLength(int minLength) {
    return 'Password must be at least $minLength characters.';
  }

  @override
  String get authResetVerifyHeadline => 'Verify securely\n';

  @override
  String get authResetHeadlineEmphasis => 'reset your password';

  @override
  String get authResetHeadlineEnd => '.';

  @override
  String get authResetValueDescription =>
      'After email verification, set a new password to protect your saved products, trust filters, and feedback history in Re:view.';

  @override
  String get authResetRecoveryBadge => 'Account recovery';

  @override
  String get authResetEmailStepDescription =>
      'A verification code is sent to your registered email address.';

  @override
  String get authResetCodeStep => 'Enter verification code';

  @override
  String get authResetNewPasswordStep => 'Set a new password';

  @override
  String get authResetNewPasswordStepDescription =>
      'Register a new password that meets the security requirements.';

  @override
  String get authResetProcessTitle => 'Password reset process';

  @override
  String get authResetProcessDescription =>
      'Change your password securely after verifying account ownership.';

  @override
  String get authResetSecurityBadge => 'Security verification';

  @override
  String get authResetKeepData => 'Keep account data';

  @override
  String get authResetKeepDataDescription =>
      'Saved filter settings stay the same when you change your password';

  @override
  String get authResetProtectCode => 'Protect verification codes';

  @override
  String get authResetProtectCodeDescription =>
      'Verification codes expire after a time and must not be shared with others.';

  @override
  String get authResetSignInAgain => 'Sign in again';

  @override
  String get authResetSignInAgainDescription =>
      'After changing your password, log in again with the new password.';

  @override
  String authResetCodeStepDescription(int digits) {
    return 'Enter the $digits-digit code from your email to verify your account.';
  }

  @override
  String get authOAuthLoginFailed => 'OAuth login failed.';

  @override
  String get onboardingCategoryTitle =>
      'Choose the categories you are interested in';

  @override
  String get onboardingCategoryDescription =>
      'You can continue without selecting any. You can change your interests later in settings.';

  @override
  String get onboardingUnanalyzedNotice =>
      'Products that have not been analyzed are not classified as safe.';

  @override
  String get onboardingSkipExisting => 'Skip with existing settings';

  @override
  String onboardingTrustThreshold(int score) {
    return 'Trust threshold: $score points';
  }

  @override
  String get onboardingNotificationDescription =>
      'Choose notifications for your inbox. Related notifications are available only when actual analysis results are generated.';

  @override
  String get onboardingFeedbackResults => 'Feedback results';

  @override
  String get onboardingMarketingConsent =>
      'Consent to marketing and event notifications';

  @override
  String get onboardingNotificationAvailability =>
      'Browser push, email, text messages, and weekly reports are not currently available. This screen saves inbox notification settings.';

  @override
  String get onboardingPrevious => 'Previous';

  @override
  String get onboardingSaveComplete => 'Save and finish';

  @override
  String get onboardingPreferredCategories => 'Preferred categories';

  @override
  String get onboardingReload => 'Reload';

  @override
  String get reportSubmit => 'Submit report';

  @override
  String get reportReceived => 'Report received';

  @override
  String get reportReceivedDescription =>
      'The review and report reasons are saved.';

  @override
  String get reportAssistedReview => 'AI-assisted review';

  @override
  String get reportAssistedReviewDescription =>
      'RTI signals and similar review history are checked together.';

  @override
  String get reportTeamDecision => 'Operations team decision';

  @override
  String get reportTeamDecisionDescription =>
      'The review status is updated if false or malicious intent is found.';

  @override
  String get reportResultNotification => 'Result notification';

  @override
  String get reportResultNotificationDescription =>
      'Results appear in feedback history when the review is complete.';

  @override
  String get reportProcessTitle => 'Review process';

  @override
  String get reportProcessDescription =>
      'This is how the operations team reviews a report.';

  @override
  String get reportGuideRepeated => 'Describe repeated phrases specifically';

  @override
  String get reportGuideRepeatedDescription =>
      'Specify the location, wording, or pattern that stood out.';

  @override
  String get reportGuideContext => 'Check the product usage context';

  @override
  String get reportGuideContextDescription =>
      'Point out content unrelated to the product or actual use.';

  @override
  String get reportGuideAttachments => 'Attach supporting material';

  @override
  String get reportGuideAttachmentsDescription =>
      'Attachments help when the same evidence appears in multiple contexts.';

  @override
  String get reportGuideTitle => 'Reporting guide';

  @override
  String get reportGuideDescription => 'These details help us process reports.';

  @override
  String get reportSummaryTitle => 'Submission summary';

  @override
  String get reportSummaryDescription =>
      'Check your details before submitting.';

  @override
  String get reportLiveBadge => 'Live';

  @override
  String get reportSelectedReasons => 'Selected reasons';

  @override
  String get reportAnalysisEvidence => 'AI evidence';

  @override
  String get reportTargetReviews => 'Target reviews';

  @override
  String get reportMissingTargetTitle => 'No review selected';

  @override
  String get reportMissingTargetDescription =>
      'Open the product page and select the review you want to report.';

  @override
  String get reportReasonTitle => 'Select report reasons';

  @override
  String get reportReasonDescription =>
      'Tap cards to select · Multiple selections allowed.';

  @override
  String get reportViewCriteria => 'View reporting criteria';

  @override
  String get reportStepTarget => 'Check target';

  @override
  String get reportStepTargetDescription => 'Check product and review details';

  @override
  String get reportStepReasonDescription => 'Choose issue types';

  @override
  String get reportStepDetails => 'Supporting details';

  @override
  String get reportStepDetailsDescription => 'Enter additional details';

  @override
  String get reportStepComplete => 'Submitted';

  @override
  String get reportStepCompleteDescription => 'Track review status';

  @override
  String get reportTargetDescription =>
      'Confirm the product and review you want to report.';

  @override
  String get reportFromAnalysis => 'Opened from analysis popup';

  @override
  String get reportPrivacyConsent =>
      'I agree to the data collection and report processing notice.';

  @override
  String get reportPrivacyDescription =>
      'Report details are used for review intake, result notices, and model quality improvements, and retained as needed.';

  @override
  String get reportTruthConsent => 'I confirm this is not a false report.';

  @override
  String get reportTruthDescription =>
      'Reports that do not match the facts may receive lower priority.';

  @override
  String get reportTitleText => 'Report a review';

  @override
  String get reportDescription =>
      'Describe the issue and evidence for a suspicious review. Reports support operations checks and model improvement feedback.';

  @override
  String get reportViewMyFeedback => 'View my feedback';

  @override
  String get reportReportBreadcrumb => 'Report';

  @override
  String get reportEvidenceTitle => 'Include analysis evidence (optional)';

  @override
  String get reportEvidenceDescription =>
      'You can attach this review\'s RTI signals as evidence.';

  @override
  String get reportAttachEvidence => 'Attach AI analysis evidence';

  @override
  String get reportAttachEvidenceDescription =>
      'RTI signal data is submitted with your evidence.';

  @override
  String get reportViewEvidence => 'View evidence';

  @override
  String get reportDetailsTitle => 'Enter supporting details';

  @override
  String get reportDetailsDescription =>
      'Provide details that help assess the report.';

  @override
  String get reportType => 'Report type';

  @override
  String get reportVisibility => 'Result visibility';

  @override
  String get reportDetailHint =>
      'Describe the issue and its context specifically.';

  @override
  String get reportAttachments => 'Attachments ';

  @override
  String get reportOptional => '(optional)';

  @override
  String get reportAttachmentsFull => 'Attachment limit reached';

  @override
  String get reportAttachmentsHint =>
      'Attach screenshots or additional evidence';

  @override
  String get reportChooseFiles => 'Choose files';

  @override
  String get reportRemoveAttachment => 'Remove attachment';

  @override
  String get reportConsentsRequired => 'Please check all consent items.';

  @override
  String get reportSubmittedTitle => 'Report submitted';

  @override
  String get reportSubmittedDescription =>
      'Your report was received.\nCheck the result in your feedback history.';

  @override
  String get reportViewFeedback => 'View feedback history';

  @override
  String get reportAlreadyReportedTitle => 'Already reported';

  @override
  String get reportAlreadyReportedDescription =>
      'You have already reported this review.\nDuplicate reports are not accepted.';

  @override
  String reportReviewCount(int count) {
    return '$count reviews';
  }

  @override
  String reportAverageReviewRound(int round) {
    return 'Average round $round review';
  }

  @override
  String reportRiskyReviewScore(String score) {
    return 'Risky review · RTI $score';
  }

  @override
  String reportMaxAttachments(int count) {
    return 'You can attach up to $count files.';
  }

  @override
  String reportFileTooLarge(String name, int size) {
    return '$name exceeds ${size}MB.';
  }

  @override
  String reportMinimumCharacters(int count) {
    return 'Enter at least $count characters.';
  }

  @override
  String reportMinimumCharactersHelp(int count) {
    return 'At least $count characters help the operations team review your report.';
  }

  @override
  String reportCharacterCount(int count) {
    return '$count characters';
  }

  @override
  String reportAttachmentLimits(int size, int count) {
    return 'PNG, JPG, PDF · Up to ${size}MB · Up to $count files';
  }

  @override
  String reportReasonRequired(int count) {
    return 'Select at least $count report reason.';
  }

  @override
  String reportDetailsRequired(int count) {
    return 'Enter at least $count characters of detail.';
  }

  @override
  String get reportReasonFake => 'Suspected fake review / paid reviewer';

  @override
  String get reportReasonGenerated => 'Signs of AI generation';

  @override
  String get reportReasonFakeDescription =>
      'A review with repetition, excessive praise, or possibly coordinated purchase histories.';

  @override
  String get reportReasonGeneratedDescription =>
      'A review with overly precise repetition or recurring sentence structures.';

  @override
  String get reportReasonIrrelevantDescription =>
      'Content unrelated to actual product use, or copied from another product or page.';

  @override
  String get reportReasonInappropriateDescription =>
      'A review containing slander, hate speech, or personal information such as names.';

  @override
  String get reportReasonAdDescription => 'This is an advertising review.';

  @override
  String get reportReasonRepeatDescription => 'This content is repetitive.';

  @override
  String get reportReasonOtherDescription => 'Another reason for reporting.';

  @override
  String get reportTypeRepetition => 'Repeated phrases';

  @override
  String get reportTypeNewAccount => 'Immediately after account creation';

  @override
  String get reportTypeSimilarCluster => 'Similar review cluster';

  @override
  String get reportPrivate => 'Private';

  @override
  String get reportOnlyMe => 'Only visible to me';

  @override
  String get reportTeamOnly => 'Share with operations team';

  @override
  String get reportSelectPrompt => 'Please select';

  @override
  String get reportGuideBadge => 'Guide';

  @override
  String get paymentTestCartTitle => 'Cart Toss TEST payment';

  @override
  String get paymentTestServiceTitle => 'Toss TEST service payment';

  @override
  String get paymentTestCartDescription =>
      'For TEST orders and payments only. No real payment or shipping occurs. Server quotes confirm eligible products and final amounts.';

  @override
  String get paymentTestServiceDescription =>
      'For testing only. No external shop orders, real payments, or automatic plan changes occur.';

  @override
  String get paymentTestLoginRequired =>
      'Log in to view orders and pay. Reopen the payment callback URL after login.';

  @override
  String get paymentTestNotConfigured =>
      'TEST payment keys and server order/approval contracts are not ready. Payments cannot currently be started or completed.';

  @override
  String get paymentTestWebOnly =>
      'TEST payments are currently supported only in a web browser.';

  @override
  String get paymentTestOrder => 'TEST order';

  @override
  String get paymentTestReloadTargets => 'Reload payment targets';

  @override
  String get paymentTestOpening => 'Opening TEST payment';

  @override
  String get paymentTestOpen => 'Open TEST payment';

  @override
  String get paymentTestReloadWindow => 'Reload payment window';

  @override
  String get paymentTestReloadApproval => 'Check server approval again';

  @override
  String get paymentTestBackToOrders => 'Back to TEST order selection';

  @override
  String get paymentTestCheckPlan => 'Check current plan';

  @override
  String get paymentCheckoutTitle => 'Cart TEST order';

  @override
  String get paymentCheckoutDescription =>
      'No real payment or shipping occurs. The server must confirm whether this service can sell and ship shop products. Displayed prices are indicative; shipping and final totals come from server quotes.';

  @override
  String get paymentCheckoutNotConfigured =>
      'TEST public keys and cart quote/order/approval APIs are not available yet. Orders and payments are unavailable. Addresses are neither sent to nor saved on the server.';

  @override
  String get paymentCheckoutLoginSelect => 'Log in to select an order';

  @override
  String get paymentCheckoutNoSelection =>
      'No products selected for this account. Select products in your cart.';

  @override
  String get paymentCheckoutRecipient => 'Recipient';

  @override
  String get paymentCheckoutPhone => 'Phone number';

  @override
  String get paymentCheckoutPostalCode => 'Postal code';

  @override
  String get paymentCheckoutAddress => 'Address';

  @override
  String get paymentCheckoutAddressDetail => 'Address details (optional)';

  @override
  String get paymentCheckoutRequired => 'Please enter a value.';

  @override
  String get paymentCheckoutPhoneInvalid => 'Check the phone number format.';

  @override
  String get paymentCheckoutQuote => 'Check server TEST quote';

  @override
  String get paymentCheckoutBack => 'Back to cart';

  @override
  String paymentCheckoutUnitPrice(String price) {
    return 'Indicative unit price: ₩$price';
  }

  @override
  String paymentCheckoutQuantity(int count, String price) {
    return '$count items · $price';
  }

  @override
  String paymentCheckoutPostalLength(int count) {
    return 'Enter a $count-digit postal code.';
  }

  @override
  String get paymentTestRequestFailed =>
      'The payment request was canceled or failed. It was not marked as complete.';

  @override
  String get paymentTestLoadFailed =>
      'Could not load TEST payment. Check your network and configuration, then retry.';

  @override
  String get paymentTestWebBrowserOnly =>
      'TEST payment is available only in a web browser.';

  @override
  String get planRefreshFailed =>
      'The plan change was processed, but the current plan and limits could not be verified. Reload to check.';

  @override
  String get detailSettingsRetry => 'Could not load display settings. Retry';

  @override
  String get detailHelpfulUnavailable =>
      'Helpful counts are unavailable, so the original review order is used.';

  @override
  String get detailNoReviews => 'No reviews have been posted yet.';

  @override
  String get detailNoMatchingReviews => 'No reviews match these conditions.';

  @override
  String get detailVerified => 'Verified purchase';

  @override
  String get detailSortRti => 'Highest RTI';

  @override
  String get detailViewReviewAnalysis => 'View review analysis';

  @override
  String get detailHelpful => 'Helpful';

  @override
  String get detailNotHelpful => 'Not helpful';

  @override
  String get detailFeedbackSubmitted => 'Feedback submitted.';

  @override
  String get detailFeedbackFailed => 'Could not submit feedback. Please retry.';

  @override
  String detailShowHiddenReviews(int count) {
    return 'Show $count reviews below your threshold';
  }

  @override
  String detailMoreReviewsRemaining(int count) {
    return 'More reviews ($count remaining)';
  }

  @override
  String get detailLowestPrice => 'Lowest price';

  @override
  String get detailPurchaseLinkUnavailable => 'Link unavailable';

  @override
  String get detailPurchaseLinkFailed =>
      'Could not open the purchase link. Please try again.';

  @override
  String get detailShipping => 'Shipping';

  @override
  String detailCompareAllSellers(int count) {
    return 'Compare prices from all $count sellers';
  }

  @override
  String get detailInsights => 'Review insights';

  @override
  String get detailMentionedKeywords => 'Frequently mentioned keywords';

  @override
  String get detailPositivePoints => 'What people liked';

  @override
  String get detailNegativePoints => 'What could be better';

  @override
  String get detailMoreInsights => 'More review insights';

  @override
  String get detailRiskSummary => 'Overall risk summary';

  @override
  String get detailRiskSummaryTooltip =>
      'AI trust analysis results\nfor all reviews of this product.';

  @override
  String get detailScoreTooltip =>
      'RTI trust scores combine purchase verification, text trust,\nrepeated expressions, timing patterns, and more.';

  @override
  String get detailDisclaimer =>
      'Analysis is for reference. Check multiple reviews before making a final judgment.';

  @override
  String get detailCriteria => 'Analysis criteria';

  @override
  String get detailReported => 'Reported';

  @override
  String get detailReportReview => 'Report review';

  @override
  String get detailSignalsTitle => 'RTI component signals';

  @override
  String get detailSignalsTooltip =>
      'Signals contributing to RTI and their scores.\nCalculated from text, behavior, and network analysis.';

  @override
  String get detailEvidenceTooltip =>
      'Specific evidence behind review trust assessments\nand its contribution to the score.';

  @override
  String get detailAlsoViewed =>
      'Products also viewed by customers who viewed this item';

  @override
  String get detailKeySignals => 'Key assessment signals';

  @override
  String get detailTrend => 'Risk trend';

  @override
  String get detailTrendDescription =>
      'Shows changes in average review RTI and the share of risky reviews.';

  @override
  String get detailTrendPending =>
      'Risk trends are available after AI analysis is complete';

  @override
  String get detailTrendEmptyPeriod =>
      'No analysis data for the selected period.';

  @override
  String detailTrendSingleScore(double score) {
    final intl.NumberFormat scoreNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String scoreString = scoreNumberFormat.format(score);

    return 'Average RTI: $scoreString';
  }

  @override
  String get detailTrendData => 'Trend data by date';

  @override
  String detailTrendRiskyRatioValue(String ratio) {
    return 'Risky review ratio: $ratio';
  }

  @override
  String get detailAverageRti => 'Average RTI';

  @override
  String get detailRiskyReviewRatio => 'Risky review ratio';

  @override
  String get detailToday => 'Today';

  @override
  String get detailRecentReviewOrder => 'Most recent reviews';

  @override
  String get detailAnalyzing => 'AI analysis in progress';

  @override
  String get detailNoAnalyzedReviews => 'No analyzed reviews.';

  @override
  String get detailOfficialSeller => 'Official seller';

  @override
  String get detailTrustHigh => 'High review trust';

  @override
  String get detailTrustMedium => 'Moderate review trust';

  @override
  String get detailTrustLow => 'Low review trust';

  @override
  String detailFormattedReviewCount(String count) {
    return '$count reviews';
  }

  @override
  String get detailBrand => 'Brand';

  @override
  String get detailAverageRating => 'Average rating';

  @override
  String detailSellerCount(int count) {
    return '$count sellers';
  }

  @override
  String detailRatingReviewCount(String rating, String count) {
    return '$rating ($count reviews)';
  }

  @override
  String get detailAnalysisInProgress => 'AI review analysis in progress';

  @override
  String get detailAnalysisInProgressDescription =>
      'Re:view AI is analyzing reviews in real time. Trust scores update automatically when complete.';

  @override
  String get detailInformation => 'Product information';

  @override
  String detailReviewTabCount(String count) {
    return 'Reviews $count';
  }

  @override
  String detailComparisonTabCount(int count) {
    return 'Compare prices $count';
  }

  @override
  String get searchGridView => 'Card view';

  @override
  String get searchListView => 'List view';

  @override
  String get searchSort => 'Sort';

  @override
  String get searchPageSize => 'Products per page';

  @override
  String searchResultCountLabel(int count) {
    return '$count results';
  }

  @override
  String searchPageSizeCount(int count) {
    return 'Show $count per page';
  }

  @override
  String get searchCartAdded => 'Added to cart.';

  @override
  String get searchCartAddFailed => 'Could not add to cart.';

  @override
  String searchFormattedReviewCount(String count) {
    return '($count reviews)';
  }

  @override
  String get searchAllProducts => 'All products';

  @override
  String get searchCategoryProducts => 'Category products';

  @override
  String get searchResultsTitle => 'Search results';

  @override
  String get searchAboutRti => 'What is the Re:view Trust Index (RTI)?';

  @override
  String get searchAboutRtiDescription =>
      'An index combining the trustworthiness of reviews from actual buyers.';

  @override
  String searchFormattedProductCount(String count) {
    return '$count products';
  }

  @override
  String get searchQuickFilterHighRti => 'RTI 80+';

  @override
  String searchQuickFilterAllCount(int count) {
    return 'All $count';
  }

  @override
  String get searchMultiStoreTitle => 'Multi-store search';

  @override
  String get searchComparedProducts => 'Products compared';

  @override
  String get searchCollectedReviews => 'Collected reviews';

  @override
  String get searchNotCounted => 'Not counted';

  @override
  String get searchReviewBasedComparison => 'Compare with real-use reviews';

  @override
  String get searchComparisonDescription =>
      'Compare prices, reviews, and RTI trust at once to find trustworthy products faster.';

  @override
  String get searchLowestPriceComparison => 'Compare lowest prices';

  @override
  String get searchReviewTrust => 'Review trust';

  @override
  String get searchFastDelivery => 'Fast delivery';

  @override
  String get searchOfficialStores => 'Includes official stores';

  @override
  String get searchVeryHighTrust => 'Very high trust';

  @override
  String get searchModerateTrust => 'Moderate';

  @override
  String get searchLowTrust => 'Low';

  @override
  String searchComparedProductCount(String count) {
    return '$count products';
  }

  @override
  String searchCollectedReviewCount(String count) {
    return '$count reviews';
  }

  @override
  String get searchUnconfirmedCategoriesNotice =>
      'Shop products are searched by category name and may include unconfirmed classifications. Check the shop\'s original listing for detailed categories.';

  @override
  String searchPaginationPosition(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Page $pageString of $totalString';
  }

  @override
  String searchPaginationCompactPosition(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$pageString / $totalString';
  }

  @override
  String get searchPaginationPrevious => 'Previous page';

  @override
  String get searchPaginationNext => 'Next page';

  @override
  String searchPaginationGoToPage(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Go to page $pageString';
  }

  @override
  String get searchCatalogPageScope =>
      'Filters and sorting apply to the current page.';

  @override
  String get searchCatalogParentScope =>
      'Filters and sorting apply to the current page. The product total and pages are for the top-level category.';

  @override
  String searchLoadedProductsScope(int count, int limit) {
    return 'Filters and sorting apply to the $count loaded products. Keyword searches return up to $limit results, not all shop products. Shipping, sales, release dates, and photo-review data are unavailable, so those conditions are unsupported.';
  }

  @override
  String get searchSortAccuracy => 'Recommended';

  @override
  String get searchSortRti => 'By RTI';

  @override
  String get searchSortReviewCount => 'Most reviews';

  @override
  String get searchSortSales => 'Most sales';

  @override
  String get searchSortPriceLow => 'Lowest price';

  @override
  String get searchSortPriceHigh => 'Highest price';

  @override
  String get searchSortNewest => 'Newest';

  @override
  String get searchMissingClassification => 'No classification information';

  @override
  String get cartSelectionSummary => 'Selected products summary';

  @override
  String get cartUnknownPriceExcluded =>
      'Products without price information are excluded from the total.';

  @override
  String get cartReferencePriceNotice =>
      'Displayed prices are indicative. Purchase and check shipping/coupons at each shop.';

  @override
  String get cartViewSelectedSellers => 'View sellers for selected products';

  @override
  String get cartContinueShopping => 'Continue shopping';

  @override
  String get cartShippingConditions => 'Check delivery terms at the seller';

  @override
  String get cartSaveLater => 'Save for later';

  @override
  String get cartDelete => 'Delete';

  @override
  String get cartIncreaseQuantity => 'Increase quantity';

  @override
  String get cartDecreaseQuantity => 'Decrease quantity';

  @override
  String cartTrustLevel(String level) {
    return 'Trust $level';
  }

  @override
  String cartPriceReduction(String price) {
    return '$price reduction';
  }

  @override
  String cartEstimatedArrival(String date) {
    return 'Expected arrival: $date';
  }

  @override
  String cartStockRemaining(int count) {
    return '$count left in stock';
  }

  @override
  String get cartDeleteSelected => 'Delete selected';

  @override
  String get cartMoveToWishlist => 'Move to wishlist';

  @override
  String cartSelectItem(String name) {
    return 'Select $name';
  }

  @override
  String cartSelectAllCount(int selected, int total) {
    return 'Select all ($selected/$total)';
  }

  @override
  String get cartSellersTitle => 'View sellers';

  @override
  String get cartSellersDescription =>
      'Use the shop links in product details. TEST ordering is being prepared on a separate screen; server sales/shipping contracts are not available yet.';

  @override
  String get cartViewProductAndSeller => 'View product details and seller';

  @override
  String get cartDescription =>
      'Check saved products and compare review trust before ordering.';

  @override
  String get cartTrustCheckTitle => 'Check review trust';

  @override
  String get cartTrustCheckDescription =>
      'Check each product\'s RTI and choose products with more trustworthy reviews.';

  @override
  String cartTotalProducts(int count) {
    return '$count products in total';
  }

  @override
  String wishlistCountItems(int count) {
    return '$count items';
  }

  @override
  String get wishlistShoppingMall => 'Shop';

  @override
  String get wishlistPriceComparisonUnavailable =>
      'The server does not provide price-drop comparisons. This does not mean prices have stayed the same.';

  @override
  String get wishlistUncategorized => 'Uncategorized';

  @override
  String get wishlistShopUnknown => 'Shop information unavailable';

  @override
  String get myPageTrustUnavailable =>
      'Could not check analysis information for wishlisted products.';

  @override
  String get myPageTrustScope =>
      'Based on average analyzed RTI and server attention grades for wishlisted products.';

  @override
  String myPageTrustScorePoints(int score) {
    return '$score points';
  }

  @override
  String get myPageBack => 'Back to my page';

  @override
  String get myPageActivityLoadFailed => 'Could not load recent activity.';

  @override
  String get myPageActivityRecent => 'Recent';

  @override
  String get myPageActivityJustNow => 'Just now';

  @override
  String myPageActivityDaysAgo(int count) {
    return '$count days ago';
  }

  @override
  String myPageActivityHoursAgo(int count) {
    return '$count hours ago';
  }

  @override
  String myPageNamedDescription(String name) {
    return 'Manage $name’s information and saved-product activity.';
  }

  @override
  String get myPageWarningScope =>
      'Wishlisted products graded suspicious or dangerous by the server. Unanalyzed products are excluded.';

  @override
  String get myPageCheckList => 'Check list';

  @override
  String get myPageAllWarnings => 'All attention grades';

  @override
  String get myPageLoadFailed => 'Could not check products needing attention.';

  @override
  String myPageViewListCount(int count) {
    return 'View list ($count)';
  }

  @override
  String recentProductsScope(int count) {
    return 'Duplicates were removed from the server’s latest $count view records. This may differ from the all-time product count.';
  }

  @override
  String get recentProductsLoadFailed =>
      'Could not load recently viewed products.';

  @override
  String get notificationsAll => 'All notifications';

  @override
  String get notificationsPriceAlerts => 'Price alerts';

  @override
  String get notificationsSavedSettings => 'Saved notification preferences';

  @override
  String get notificationsMore => 'View more';

  @override
  String notificationsSentAt(DateTime date, String time) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString, $time';
  }

  @override
  String get notificationsTime12HourPattern => 'h:mm a';

  @override
  String get notificationsTargetUnsupported =>
      'This notification’s destination is not supported yet.';

  @override
  String get notificationsCheckingUnreadShort =>
      'Checking unread notifications';

  @override
  String get notificationsUnreadFailedShort =>
      'Could not check the notification count.';

  @override
  String get notificationsManageInboxAndPrices => 'Inbox · Manage price alerts';

  @override
  String get notificationsServiceTitle => 'Service notifications';

  @override
  String get notificationsCheckingUnread => 'Checking unread notifications.';

  @override
  String get notificationsUnreadFailed => 'Could not check the unread count.';

  @override
  String get notificationsSettingsFailed =>
      'Could not load saved notification settings.';

  @override
  String get notificationsSettingsChecking =>
      'Checking saved notification settings';

  @override
  String get notificationsReviewSettings => 'Notification and review settings';

  @override
  String get notificationsMonitoringNotice =>
      'Automatic risk monitoring requires server integration. Enabling notifications alone does not start monitoring.';

  @override
  String get notificationsInboxNotice =>
      'View notifications saved in your inbox. Browser push, email, and SMS are unsupported.';

  @override
  String notificationsUnreadCount(int count) {
    return '$count unread notifications';
  }

  @override
  String get notificationsReceiving => 'On';

  @override
  String get notificationsNotReceiving => 'Off';

  @override
  String notificationsRiskStatus(String status) {
    return 'Risk detection $status';
  }

  @override
  String notificationsAnalysisStatus(String status) {
    return 'Analysis results $status';
  }

  @override
  String notificationsFeedbackStatus(String status) {
    return 'Review outcomes $status';
  }

  @override
  String get priceWatchTitle => 'Price drops · Manage price alerts';

  @override
  String get priceWatchHistoryNotice =>
      'Price alert history and saved subscriptions are not supported yet. Below are server price-drop indicators for wishlisted products, rather than notification records.';

  @override
  String get priceWatchComparisonUnavailable =>
      'The server does not provide comparative prices for wishlisted products, so price drops cannot be checked.';

  @override
  String get priceWatchRefreshWishlistPrices => 'Refresh wishlist prices';

  @override
  String get priceWatchViewWishlist => 'View wishlisted products';

  @override
  String get priceWatchSubscriptionNotice =>
      'Available once server price history and subscription storage are connected.';

  @override
  String get priceWatchSubscriptionUnavailable =>
      'Price alert signup · Unavailable';

  @override
  String get priceWatchDropIndicator =>
      'Server price-drop indicator · No amount/percentage provided';

  @override
  String priceWatchLoadFailed(String message) {
    return 'Could not check price-drop indicators. $message';
  }

  @override
  String priceWatchDropCounts(int total, int known, int drops) {
    return 'Of $total wishlisted products, $known have price-drop data and $drops are marked as lower. Reference prices and dates are unavailable.';
  }

  @override
  String get extProgressPreviousComplete =>
      'Collection and analysis complete · Previously collected information';

  @override
  String get extProgressPreviousInfo => 'Previously collected information';

  @override
  String get extReviewSummaryTitle => 'Review summary';

  @override
  String extReviewRatingSummary(int count, String rating, String distribution) {
    return '$count loaded reviews · Average $rating stars · $distribution';
  }

  @override
  String extReviewStarCount(int stars, int count) {
    return '$stars★ $count';
  }

  @override
  String extReviewKeywords(String keywords) {
    return 'Frequently mentioned: $keywords';
  }

  @override
  String extReviewPositive(String excerpt) {
    return 'Positive review: “$excerpt”';
  }

  @override
  String extReviewNegative(String excerpt) {
    return 'Critical review: “$excerpt”';
  }

  @override
  String get extReviewSummaryRequest => 'Get a review summary with AI';

  @override
  String get extReviewSummaryQuestion =>
      'Briefly summarize the strengths and shortcomings in this product’s reviews.';

  @override
  String get extSummaryEvidenceToggle => 'View analysis status and evidence';

  @override
  String get chatHistoryProductLoading => 'Loading product information';

  @override
  String get chatHistoryEmptyHint =>
      'Start a conversation to find it here later.';

  @override
  String chatHistoryConversationCount(int count) {
    return '$count conversations';
  }

  @override
  String chatHistoryToday(String time) {
    return 'Today $time';
  }

  @override
  String get chatHistoryMenu => 'More options';

  @override
  String get chatHistoryDelete => 'Delete conversation';

  @override
  String get chatHistoryDeleteAll => 'Delete all';

  @override
  String get chatHistoryDeleteConfirm =>
      'Remove this conversation from the list on this device?';

  @override
  String get chatHistoryDeleteAllProgress =>
      'Removing conversations from this device’s list…';

  @override
  String get chatHistoryDeleteAllConfirm =>
      'Remove all conversations from the list on this device?';

  @override
  String get chatHistoryCancel => 'Cancel';

  @override
  String get chatHistoryDeleteError =>
      'Could not delete the conversation. Please try again.';

  @override
  String get extSummaryCompleteBadge => 'Collection and analysis complete';

  @override
  String extSummaryReviewBasis(String count) {
    return '$count reviews';
  }

  @override
  String get extSummaryFrequentPhrases => 'Frequently mentioned';

  @override
  String get extSummaryPositiveLabel => 'Positive review';

  @override
  String get extSummaryNegativeLabel => 'Room for improvement';

  @override
  String get extSummaryQuotaHint => 'Uses 1 daily question';

  @override
  String get extSummaryLayoutComment =>
      'Ratings and common expressions from the loaded reviews.';

  @override
  String extSummaryRatedReviewBasis(String count) {
    return 'Based on $count reviews with ratings';
  }

  @override
  String extTrustLoadedSource(String count) {
    return 'Based on $count loaded reviews';
  }

  @override
  String get extTrustLoadedAverage => 'Average RTI';
}
