// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Sanayi';

  @override
  String get splashTagline => 'Damietta\'s craftsmen, all in one place';

  @override
  String get languageTitle => 'Choose language';

  @override
  String get languageSubtitle =>
      'Arabic is the default language. You can change it later in Settings.';

  @override
  String get languageArabicSub => 'Default language';

  @override
  String get languageEnglishSub => 'Secondary language';

  @override
  String get continueButton => 'Continue';

  @override
  String get welcomeHeadline =>
      'A verified craftsman for every job in Damietta';

  @override
  String get welcomeBody =>
      'Request a service and track your booking in one place, with craftsmen we have reviewed.';

  @override
  String get createAccount => 'Create account';

  @override
  String get haveAccount => 'I already have an account';

  @override
  String get categoryPlumbing => 'Plumbing';

  @override
  String get categoryElectrical => 'Electrical';

  @override
  String get categoryCarpentry => 'Carpentry';

  @override
  String get categoryPainting => 'Painting';

  @override
  String get passwordRuleLength => 'At least 8 characters';

  @override
  String get passwordRuleLetter => 'At least one letter';

  @override
  String get passwordRuleDigit => 'At least one number';

  @override
  String get accountTypeCustomer => 'Customer';

  @override
  String get accountTypeWorker => 'Craftsman';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get retry => 'Try again';

  @override
  String get sending => 'Sending';

  @override
  String get createAccountButton => 'Create account';

  @override
  String get verifyEmailTitle => 'Verify email';

  @override
  String get accountTypeLabel => 'Account type';

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get fullNameHint => 'e.g. Ahmed Hassan';

  @override
  String get fullNameHelper => 'The name shown on your profile';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get emailHelperRegister =>
      'We will send a verification code to this email';

  @override
  String get phoneLabel => 'Phone number';

  @override
  String get phoneHint => '01001234567';

  @override
  String get phoneHelper => 'An Egyptian number of 11 digits';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHelperStrong => 'Choose a strong password';

  @override
  String get termsLabel =>
      'I agree to the Terms, Conditions and Privacy Policy';

  @override
  String get errNameRequired => 'Name is required.';

  @override
  String get errNameTooLong => 'Name is too long.';

  @override
  String get errEmailRequired => 'Email is required.';

  @override
  String get errEmailInvalid => 'The email format is not valid.';

  @override
  String get errEmailTaken => 'This email is already registered.';

  @override
  String get errPhoneInvalid => 'Phone number must be 11 digits.';

  @override
  String get errPasswordWeak => 'Password does not meet the requirements.';

  @override
  String get errTermsRequired => 'You must accept the terms to continue.';

  @override
  String get errNetwork => 'No internet connection.';

  @override
  String get errUnexpected =>
      'Something went wrong. Please try again in a moment.';

  @override
  String get errEmailSendFailed =>
      'We could not send the email. Please try again in a moment.';

  @override
  String get verifyHeading => 'Enter the verification code';

  @override
  String get verifyBody => 'We sent a 6-digit code to';

  @override
  String get verifyButton => 'Verify';

  @override
  String get resendCode => 'Resend code';

  @override
  String get sendNewCode => 'Send a new code';

  @override
  String get changeEmail => 'Change email';

  @override
  String get codeSentInfo => 'We sent a code to your email.';

  @override
  String get errOtpExpired =>
      'The code has expired. You can request a new one.';

  @override
  String get errOtpTooMany =>
      'You have used all your attempts. You can request a new code.';

  @override
  String resendCountdown(String time) {
    return 'You can resend the code in $time';
  }

  @override
  String errOtpInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attempts left.',
      one: '1 attempt left.',
    );
    return 'That code is incorrect. $_temp0';
  }

  @override
  String get loginTitle => 'Sign in';

  @override
  String get loginHeading => 'Welcome back';

  @override
  String get loginSubtitle =>
      'Sign in to reach your bookings and notifications.';

  @override
  String get loginButton => 'Sign in';

  @override
  String get signingIn => 'Signing in';

  @override
  String get forgotPasswordLink => 'Forgot password?';

  @override
  String get createNewAccount => 'Create a new account';

  @override
  String get errPasswordRequired => 'Password is required.';

  @override
  String get errInvalidCredentials => 'The email or password is incorrect.';

  @override
  String get errAccountDisabled => 'This account is currently suspended.';

  @override
  String get forgotTitle => 'Forgot password';

  @override
  String get forgotHeading => 'Forgot your password?';

  @override
  String get forgotBody => 'Enter the registered email to send a reset code.';

  @override
  String get sendCodeButton => 'Send code';

  @override
  String get backToLogin => 'Back to sign in';

  @override
  String get forgotSentInfo =>
      'If the email is registered with us, you will receive a reset code within minutes.';

  @override
  String get resetTitle => 'Reset password';

  @override
  String get resetHeading => 'New password';

  @override
  String get resetBody =>
      'Enter the code sent to your email, then choose a new password.';

  @override
  String get codeLabel => 'Verification code';

  @override
  String get codeHint => '000000';

  @override
  String get codeHelper => '6 digits';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get confirmPasswordHelper => 'Re-enter the same password';

  @override
  String get savePasswordButton => 'Save password';

  @override
  String get errCodeInvalid => 'The code is incorrect.';

  @override
  String get errPasswordMismatch => 'The passwords do not match.';

  @override
  String get resetSuccessTitle => 'Password changed';

  @override
  String get resetSuccessBody => 'You can now sign in with your new password.';

  @override
  String get logoutButton => 'Sign out';

  @override
  String get wkRetry => 'Try again';

  @override
  String get wkOffline =>
      'No internet connection. Check your connection and try again.';

  @override
  String get wkErrFileTooLarge =>
      'The file is larger than 5 MB. Choose a smaller file.';

  @override
  String get wkErrFileType => 'Invalid file. Allowed formats: JPG, PNG or PDF.';

  @override
  String get wkErrLocked =>
      'Your profile is under review and cannot be edited now.';

  @override
  String get wkErrIncomplete =>
      'Your profile is incomplete. Complete it before submitting.';

  @override
  String get wkErrInvalidState =>
      'The profile status has changed. Refresh and try again.';

  @override
  String get wkErrNotFound => 'The requested item was not found.';

  @override
  String get relToday => 'today';

  @override
  String get relYesterday => 'yesterday';

  @override
  String get relTwoDays => '2 days ago';

  @override
  String relFewDays(int n) {
    return '$n days ago';
  }

  @override
  String relManyDays(int n) {
    return '$n days ago';
  }

  @override
  String get wkNavDashboard => 'Dashboard';

  @override
  String get wkNavRequests => 'Requests';

  @override
  String get wkNavNotifications => 'Notifications';

  @override
  String get wkNavAccount => 'Account';

  @override
  String get accRoleWorker => 'Worker';

  @override
  String get accRoleAdmin => 'Admin';

  @override
  String get accRoleCustomer => 'Customer';

  @override
  String get stubBody => 'This screen will be built in a later phase.';

  @override
  String get onbTitle => 'Create your worker profile';

  @override
  String onbStepOf(int n, int total, String title) {
    return 'Step $n of $total · $title';
  }

  @override
  String get onbStep1Title => 'Basic info';

  @override
  String get onbStep2Title => 'Specialties';

  @override
  String get onbStep3Title => 'Service areas';

  @override
  String get onbStep4Title => 'Verification documents';

  @override
  String get onbStep5Title => 'Review and submit';

  @override
  String get onbPrev => 'Back';

  @override
  String get onbNext => 'Next';

  @override
  String get onbStep1Subtitle =>
      'This info is shown to customers on your page.';

  @override
  String get onbAddPhoto => 'Add a profile photo';

  @override
  String get onbNameLabel => 'Display name';

  @override
  String get onbNameHint => 'Example: Mahmoud Elshimy';

  @override
  String get onbNameHelper => 'Shown to customers on your card';

  @override
  String get onbBioLabel => 'Short bio';

  @override
  String get onbBioHint => 'One or two sentences about your experience';

  @override
  String get onbBioHelper =>
      'Optional: one or two sentences about your experience';

  @override
  String get onbYearsLabel => 'Years of experience';

  @override
  String get onbYearsHelper => 'Shown on your profile';

  @override
  String get onbYearsZero => 'Less than a year';

  @override
  String get onbYearsOne => '1 year';

  @override
  String get onbYearsTwo => '2 years';

  @override
  String onbYearsFew(int n) {
    return '$n years';
  }

  @override
  String onbYearsMany(int n) {
    return '$n years';
  }

  @override
  String get onbPhoneLabel => 'Phone number';

  @override
  String get onbPhoneHelper =>
      'Shown to the customer only after you accept a request';

  @override
  String get onbPriceLabel => 'Starting price (EGP)';

  @override
  String get onbPriceHelper =>
      'The price shown is a starting price and may change after inspection';

  @override
  String get onbErrFixFields => 'Complete the highlighted fields to continue.';

  @override
  String get onbErrNameRequired => 'Name is required';

  @override
  String get onbErrNameLong => 'Name must be 100 characters or fewer';

  @override
  String get onbErrPhone => 'Phone number must be 11 digits';

  @override
  String get onbErrPrice => 'Enter a price greater than 0';

  @override
  String get onbErrPriceMax => 'Price must not exceed 100000 EGP';

  @override
  String get onbCategoriesBody =>
      'You can choose more than one specialty. They appear on your profile and in search results.';

  @override
  String onbCategoriesCounter(int n, int total) {
    return '$n of $total selected';
  }

  @override
  String get onbCategoriesError => 'Choose at least one specialty to continue.';

  @override
  String get onbAreasBody =>
      'Choose the areas you can reach to carry out requests.';

  @override
  String get onbAreasNone => 'No areas selected';

  @override
  String get onbAreasOne => '1 area selected';

  @override
  String get onbAreasTwo => '2 areas selected';

  @override
  String onbAreasFew(int n) {
    return '$n areas selected';
  }

  @override
  String onbAreasMany(int n) {
    return '$n areas selected';
  }

  @override
  String get onbAreasError => 'Choose at least one area.';

  @override
  String get onbDocsBody =>
      'Upload a clear photo of your national ID, both sides.';

  @override
  String get onbDocsPrivacy =>
      'Documents are used for verification only and are never shown to customers.';

  @override
  String get onbDocsRequired => 'Upload both sides of your ID to continue.';

  @override
  String get onbReviewBody =>
      'Review your details before submitting. You can edit from any card.';

  @override
  String get onbReviewBasic => 'Basic info';

  @override
  String get onbReviewDocs => 'Documents';

  @override
  String onbSummaryName(String name, String years) {
    return '$name · $years of experience';
  }

  @override
  String onbSummaryPrice(int price) {
    return 'Starting from $price EGP';
  }

  @override
  String onbSummaryPhone(String phone) {
    return 'Phone: $phone';
  }

  @override
  String get onbEdit => 'Edit';

  @override
  String get onbReviewInfo =>
      'Your profile is reviewed before customers can see it. The result arrives in your notifications.';

  @override
  String get onbConfirm =>
      'I confirm the details and uploaded documents are correct';

  @override
  String get onbSubmit => 'Submit for review';

  @override
  String get onbSubmitting => 'Submitting';

  @override
  String get onbSubmitOffline =>
      'No internet connection. The profile could not be submitted.';

  @override
  String get dtIdFront => 'National ID, front';

  @override
  String get dtIdBack => 'National ID, back';

  @override
  String get dtProof => 'Experience certificate or proof of trade';

  @override
  String get dtIdFrontShort => 'ID, front';

  @override
  String get dtIdBackShort => 'ID, back';

  @override
  String get dtProofShort => 'Proof of trade';

  @override
  String get docRequired => 'Required';

  @override
  String get docOptional => 'Optional';

  @override
  String get docReupload => 'Re-upload needed';

  @override
  String get docUpload => 'Upload file';

  @override
  String get docUploadHint => 'Up to 5 MB, PDF, PNG or JPG';

  @override
  String docUploading(int percent) {
    return 'Uploading $percent%';
  }

  @override
  String get docCancel => 'Cancel';

  @override
  String get docUploaded => 'Uploaded';

  @override
  String get docAccepted => 'Accepted';

  @override
  String get docPreview => 'Preview';

  @override
  String get docReplace => 'Replace';

  @override
  String get docDelete => 'Delete';

  @override
  String get docPickAnother => 'Choose another file';

  @override
  String get docMbUnit => 'MB';

  @override
  String get docDragHint => 'Drag to move the document';

  @override
  String get docZoomIn => 'Zoom in';

  @override
  String get docZoomOut => 'Zoom out';

  @override
  String get docFit => 'Fit to screen';

  @override
  String get docPdfTitle => 'PDF files cannot be previewed here';

  @override
  String get docPdfBody =>
      'PDF preview is not supported in this version. Only images can be previewed.';

  @override
  String get docLoadFailedTitle => 'Could not load the document';

  @override
  String get docLoadFailedBody => 'Check your connection and try again.';

  @override
  String get vsChipDraft => 'Draft';

  @override
  String get vsChipUnderReview => 'Under review';

  @override
  String get vsChipApproved => 'Verified';

  @override
  String get vsChipNeedsCorrection => 'Needs correction';

  @override
  String get vsChipRejected => 'Rejected';

  @override
  String get vsTitle => 'Verification status';

  @override
  String get vsUnderReviewTitle => 'Your profile is under review';

  @override
  String get vsUnderReviewBody =>
      'The admin team reviews your details and documents before your profile is shown to customers. The result arrives in your notifications, and you start receiving requests once verified.';

  @override
  String get vsApprovedTitle => 'Your profile is verified';

  @override
  String get vsApprovedBody =>
      'Your profile is now visible to customers with the “Verified worker” badge. You can now receive requests.';

  @override
  String get vsCorrectionTitle => 'Some documents need changes';

  @override
  String get vsCorrectionBody =>
      'The admin team reviewed your profile and a small change is needed before verification. The requested change is shown below.';

  @override
  String get vsRejectedTitle => 'Your profile was not verified';

  @override
  String get vsRejectedBody =>
      'Your profile could not be verified this time. The reason is shown below. You can submit a new request after addressing it.';

  @override
  String get vsSubmittedAt => 'Submitted on';

  @override
  String get vsLastUpdate => 'Last update';

  @override
  String get vsDocuments => 'Documents';

  @override
  String get vsDocsIds => 'National ID · both sides';

  @override
  String get vsDocsIdsProof =>
      'National ID · both sides · experience certificate';

  @override
  String get vsReceived => 'Received';

  @override
  String get vsAdminNotes => 'Admin notes';

  @override
  String get vsRejectionReason => 'Reason for rejection';

  @override
  String get vsEditDocs => 'Edit documents';

  @override
  String get vsNewRequest => 'Submit a new request';

  @override
  String get vsGoToDashboard => 'Go to dashboard';

  @override
  String get vsBackToDashboard => 'Back to dashboard';

  @override
  String get rsTitle => 'Edit documents';

  @override
  String get rsAcceptedInfo =>
      'Accepted documents do not need to be uploaded again.';

  @override
  String get rsSubmit => 'Resubmit for review';

  @override
  String wdGreeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get wdVerifiedBadge => 'Verified worker';

  @override
  String get wdNewRequests => 'New requests';

  @override
  String get wdAcceptedRequests => 'Accepted requests';

  @override
  String get wdInProgressRequests => 'In progress';

  @override
  String get wdCompletedRequests => 'Completed';

  @override
  String get wdLimitedBody =>
      'You start receiving requests once your profile is verified. You can look around the dashboard.';

  @override
  String get wdEmptyTitle => 'No requests right now';

  @override
  String get wdEmptyBody =>
      'New customer requests appear here once your profile is verified.';

  @override
  String get wdEmptyBodyApproved =>
      'New customer requests appear here as soon as they arrive.';

  @override
  String get wdViewStatus => 'View verification status';

  @override
  String get adLoginTitle => 'Admin sign in';

  @override
  String get adLoginBody => 'This page is for the Sanayi admin team.';

  @override
  String get adLoginEmailLabel => 'Email';

  @override
  String get adLoginEmailHelper => 'The email registered with the admin team';

  @override
  String get adLoginPasswordLabel => 'Password';

  @override
  String get adLoginPasswordHelper => 'The password is case sensitive';

  @override
  String get adLoginButton => 'Sign in';

  @override
  String get adLoginFooter =>
      'For internal use only. There is no admin sign-up.';

  @override
  String get adLoginEmailError => 'Enter a valid email address';

  @override
  String get adLoginPasswordError => 'Password is required';

  @override
  String get adLoginInvalid => 'Incorrect email or password.';

  @override
  String get adShowPassword => 'Show password';

  @override
  String get adHidePassword => 'Hide password';

  @override
  String get adNavVerification => 'Verification';

  @override
  String get adNavCategories => 'Categories';

  @override
  String get adDashboardTitle => 'Admin dashboard';

  @override
  String get adStatPending => 'New verification requests';

  @override
  String get adStatApproved => 'Verified workers';

  @override
  String get adStatCategories => 'Active categories';

  @override
  String get adStatBookings => 'Bookings this month';

  @override
  String get adAwaitingReview => 'Awaiting review';

  @override
  String get adViewAll => 'View all';

  @override
  String get adEmptyTitle => 'No verification requests';

  @override
  String get adEmptyBody =>
      'No profiles are waiting for review right now. New requests appear here as soon as they are submitted.';

  @override
  String get adRefreshList => 'Refresh list';

  @override
  String adManageCategories(int n) {
    return 'Manage categories · $n categories';
  }

  @override
  String get adQueueEmptyTitle => 'No profiles awaiting review';

  @override
  String get adQueueEmptyBody =>
      'New profiles appear here as soon as workers submit them.';

  @override
  String get adQueueEmptyOther => 'No profiles in this list';

  @override
  String get adSearchHint => 'Search by worker name';

  @override
  String get adChipReviewed => 'Reviewed';

  @override
  String get adActionFailed =>
      'The action failed. Check your connection and try again.';

  @override
  String adWhenSubmitted(String when) {
    return 'Submitted $when';
  }

  @override
  String adWhenCorrection(String when) {
    return 'Correction requested $when';
  }

  @override
  String adWhenApproved(String when) {
    return 'Approved $when';
  }

  @override
  String adWhenRejected(String when) {
    return 'Rejected $when';
  }

  @override
  String get adReviewTitle => 'Review profile';

  @override
  String get adBio => 'Bio';

  @override
  String adDocsCount(int n) {
    return '$n documents';
  }

  @override
  String get adViewDoc => 'View';

  @override
  String get adDocPending => 'Pending review';

  @override
  String get adApproveAction => 'Verify worker';

  @override
  String get adCorrectionAction => 'Request changes';

  @override
  String get adRejectAction => 'Reject profile';

  @override
  String get adApproveTitle => 'Verify this profile?';

  @override
  String adApproveBody(String name) {
    return '$name will appear in search results and can receive new requests.';
  }

  @override
  String get adApprove => 'Verify';

  @override
  String adApprovedViewOnly(String date) {
    return 'This profile was verified on $date. This page is view only.';
  }

  @override
  String get adReviewedViewOnly =>
      'This profile has been reviewed. This page is view only.';

  @override
  String get adBackToQueue => 'Back to verification';

  @override
  String get adActionDone => 'Done.';

  @override
  String get adAlreadyDecided => 'This profile has already been reviewed.';

  @override
  String get adCancel => 'Cancel';

  @override
  String get adCorrectionTitle => 'Request document changes';

  @override
  String get adCorrectionBody =>
      'The worker receives your note, updates the documents and resubmits.';

  @override
  String get adCorrectionDocs => 'Documents to re-upload';

  @override
  String get adCorrectionDocsError => 'Choose at least one document.';

  @override
  String get adCorrectionNoteLabel => 'What needs to change?';

  @override
  String get adCorrectionNoteHint => 'Write your note here';

  @override
  String get adCorrectionNoteError => 'Write a note for the worker.';

  @override
  String get adCorrectionSend => 'Send request';

  @override
  String get adRejectTitle => 'Reason for rejecting the profile';

  @override
  String get adRejectBody =>
      'The worker receives the reason and it cannot be changed after sending.';

  @override
  String get adRejectReason1 => 'The name does not match the national ID';

  @override
  String get adRejectReason2 => 'The national ID is invalid or expired';

  @override
  String get adRejectReason3 => 'The profile details are incorrect';

  @override
  String get adRejectReasonOther => 'Other';

  @override
  String get adRejectChoiceError => 'Choose a reason to continue.';

  @override
  String get adRejectDetailsLabel => 'Reason details';

  @override
  String get adRejectDetailsHint => 'Write the reason for rejection here';

  @override
  String get adRejectDetailsError => 'Write the reason for rejection.';

  @override
  String get adRejectConfirm => 'Confirm rejection';
}
