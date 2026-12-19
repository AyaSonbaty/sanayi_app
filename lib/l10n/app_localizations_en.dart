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
  String get onbStep2Title => 'Specialty';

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
      'Choose the trade you work in. It appears on your profile and in search results.';

  @override
  String get onbCategoriesError => 'Choose a specialty to continue.';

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

  @override
  String get beWorkerNotAvailable => 'This worker is not available right now.';

  @override
  String get beInvalidTransition =>
      'The booking status has changed. The page was refreshed.';

  @override
  String get beForbidden => 'You don\'t have permission to do this.';

  @override
  String get bkListTitle => 'My bookings';

  @override
  String get bkTabActive => 'Active';

  @override
  String get bkTabCompleted => 'Completed';

  @override
  String get bkTabClosed => 'Cancelled and rejected';

  @override
  String get bkEmptyTitle => 'No bookings yet';

  @override
  String get bkEmptyBody =>
      'When you request a service from a worker, it shows up here with its status.';

  @override
  String get bkExplore => 'Explore workers';

  @override
  String get bkViewDetails => 'View details';

  @override
  String bkAreaPendingCustomer(String area) {
    return '$area · Full address shown after acceptance';
  }

  @override
  String bkAreaPendingWorker(String area) {
    return '$area · Address and phone shown after acceptance';
  }

  @override
  String bkAreaDetails(String area) {
    return '$area · Full address in details';
  }

  @override
  String get bkStatusPending => 'Pending';

  @override
  String get bkStatusAccepted => 'Accepted';

  @override
  String get bkStatusInProgress => 'In progress';

  @override
  String get bkStatusCompleted => 'Completed';

  @override
  String get bkStatusRejected => 'Rejected';

  @override
  String get bkStatusCancelled => 'Cancelled';

  @override
  String get bkDatePending => 'Requested time (not confirmed)';

  @override
  String get bkDateConfirmed => 'Confirmed time';

  @override
  String get bkDateStarted => 'Started';

  @override
  String get bkDateDone => 'Completed on';

  @override
  String get bkDateRequested => 'Requested time';

  @override
  String get bkDetailTitleCustomer => 'Booking details';

  @override
  String get bkDetailTitleWorker => 'Request details';

  @override
  String get bkMsgPendingC =>
      'Waiting for the worker\'s reply. The requested time isn\'t confirmed until the request is accepted.';

  @override
  String get bkMsgAcceptedC =>
      'Your request was accepted. The time is confirmed and the worker\'s phone number is shown below.';

  @override
  String get bkMsgInProgressC =>
      'Work has started. The booking can\'t be cancelled now, but you can report a problem.';

  @override
  String get bkMsgCompletedC =>
      'The booking is complete. You can rate the worker once.';

  @override
  String get bkMsgRejectedC =>
      'The worker rejected the request. This page is view-only.';

  @override
  String get bkMsgCancelledC =>
      'The booking was cancelled. This page is view-only.';

  @override
  String get bkMsgPendingW =>
      'New request from the customer. Your reply is needed to confirm the time.';

  @override
  String get bkMsgAcceptedW =>
      'Request accepted. Contact details and address are now visible.';

  @override
  String get bkMsgInProgressW =>
      'Work has started. Confirm completion when you\'re done.';

  @override
  String get bkMsgCompletedW =>
      'The request is complete. This page is view-only.';

  @override
  String get bkMsgRejectedW => 'The worker rejected the request.';

  @override
  String get bkMsgCancelledW =>
      'The request was cancelled. This page is view-only.';

  @override
  String get bkRowWorker => 'Worker';

  @override
  String get bkRowCustomer => 'Customer';

  @override
  String get bkRowArea => 'Area';

  @override
  String get bkRowPrice => 'Price';

  @override
  String get bkRowAddress => 'Address';

  @override
  String get bkRowPhoneWorker => 'Worker\'s phone number';

  @override
  String get bkRowPhoneCustomer => 'Phone';

  @override
  String get bkPhoneLockedPending => 'Shown after the request is accepted';

  @override
  String get bkContactHidden =>
      'Contact details aren\'t available for this booking.';

  @override
  String get bkWorkerLockNote =>
      'The full address and phone number are shown after you accept the request.';

  @override
  String get bkBoxDescription => 'Problem description';

  @override
  String get bkBoxCustomerDescription => 'Customer\'s description';

  @override
  String get bkBoxRejectReasonCustomer => 'Rejection reason · Worker';

  @override
  String get bkBoxRejectReasonWorker => 'Rejection reason';

  @override
  String bkBoxCancelReason(String who) {
    return 'Cancellation reason · $who';
  }

  @override
  String get bkBoxReviewCustomer => 'Your review';

  @override
  String get bkBoxReviewWorker => 'Customer\'s review';

  @override
  String get bkRoleCustomer => 'Customer';

  @override
  String get bkRoleWorker => 'Worker';

  @override
  String get bkTimelineCustomer => 'Booking timeline';

  @override
  String get bkTimelineWorker => 'Request timeline';

  @override
  String get bkEvCreatedCustomer => 'Booking requested';

  @override
  String get bkEvCreatedWorker => 'Request received';

  @override
  String get bkEvAcceptedCustomer => 'Request accepted';

  @override
  String get bkEvAcceptedWorker => 'Request accepted';

  @override
  String get bkEvRejectedCustomer => 'Request rejected';

  @override
  String get bkEvRejectedWorker => 'Request rejected';

  @override
  String get bkEvCancelledCustomer => 'Booking cancelled';

  @override
  String get bkEvCancelledWorker => 'Request cancelled';

  @override
  String get bkEvStarted => 'Work started';

  @override
  String get bkEvCompletedCustomer => 'Booking completed';

  @override
  String get bkEvCompletedWorker => 'Work completed';

  @override
  String bkEvReason(String note) {
    return 'Reason: $note';
  }

  @override
  String get bkAcceptRequest => 'Accept request';

  @override
  String get bkRejectRequest => 'Reject request';

  @override
  String get bkStartWork => 'Start work';

  @override
  String get bkCompleteWork => 'Confirm work completed';

  @override
  String get bkCancelRequest => 'Cancel request';

  @override
  String get bkCancelRequestWorker => 'Cancel request';

  @override
  String get bkCancelBooking => 'Cancel booking';

  @override
  String get bkReportProblem => 'Report a problem';

  @override
  String get bkRateWorker => 'Rate the worker';

  @override
  String get bkFindAnother => 'Find another worker';

  @override
  String get bkNoCancelNote =>
      'A booking can\'t be cancelled once work has started.';

  @override
  String get bkWorking => 'Processing';

  @override
  String get bkBack => 'Back';

  @override
  String get bkDoneAccepted =>
      'Request accepted. Contact details and address are now visible.';

  @override
  String get bkDoneRejected => 'Request rejected.';

  @override
  String get bkDoneStarted => 'Work started.';

  @override
  String get bkDoneCompleted => 'Work marked as completed.';

  @override
  String get bkDoneCancelled => 'Cancelled.';

  @override
  String get bkCancelPendingTitle => 'Cancel the request?';

  @override
  String get bkCancelPendingBody =>
      'The worker will be told you cancelled. This can\'t be undone.';

  @override
  String get bkCompleteTitle => 'Confirm the work is done?';

  @override
  String get bkCompleteBody =>
      'The customer will be notified that the job is done. This can\'t be changed after you confirm.';

  @override
  String get bkCompleteConfirm => 'Confirm completion';

  @override
  String get bkCustomerCancelTitle => 'Cancellation reason';

  @override
  String get bkCustomerCancelBody =>
      'A reason is required to cancel, and the worker will see it.';

  @override
  String get bkCustomerCancelReason1 => 'My schedule changed';

  @override
  String get bkCustomerCancelReason2 => 'I found another worker';

  @override
  String get bkCustomerCancelReason3 => 'I no longer need the service';

  @override
  String get bkCancelChoiceError =>
      'Choose a reason to complete the cancellation.';

  @override
  String get bkCancelConfirm => 'Confirm cancellation';

  @override
  String get bkWorkerCancelTitle => 'Reason for cancelling';

  @override
  String get bkWorkerCancelBody =>
      'The customer will see the reason. Cancelling after acceptance requires one.';

  @override
  String get bkWorkerCancelReason1 => 'An emergency came up';

  @override
  String get bkWorkerCancelReason2 => 'I can\'t reach the address';

  @override
  String get bkWorkerCancelReason3 => 'The scope of work changed';

  @override
  String get bkRejectTitle => 'Reason for rejecting';

  @override
  String get bkRejectBody => 'The customer will see the reason. Choose one.';

  @override
  String get bkRejectReason1 => 'I can\'t reach this area';

  @override
  String get bkRejectReason2 => 'The requested time doesn\'t suit me';

  @override
  String get bkRejectReason3 => 'The service is outside my specialty';

  @override
  String get bkRejectChoiceError => 'Choose a reason.';

  @override
  String get bkRejectConfirm => 'Confirm rejection';

  @override
  String get bkRejectOtherError => 'Write the reason to continue.';

  @override
  String get bkReasonOther => 'Other reason';

  @override
  String get bkReasonOtherShort => 'Other';

  @override
  String get bkReasonOtherHint => 'Write the reason here';

  @override
  String get bkReasonOtherError => 'Please write the reason.';

  @override
  String get rpTitle => 'Report a problem';

  @override
  String get rpInfo =>
      'Once work has started it can\'t be cancelled. You can send a report to the admins.';

  @override
  String get rpReasonTitle => 'Reason for the report';

  @override
  String get rpReasonOther => 'Other';

  @override
  String get rpWorkerReason1 => 'The customer isn\'t answering';

  @override
  String get rpWorkerReason2 => 'The address is wrong';

  @override
  String get rpWorkerReason3 => 'The job differs from the description';

  @override
  String get rpCustomerReason1 => 'The worker isn\'t answering';

  @override
  String get rpCustomerReason2 => 'The work differs from what was agreed';

  @override
  String get rpCustomerReason3 => 'Inappropriate behavior';

  @override
  String get rpChoiceError => 'Choose a reason to continue.';

  @override
  String get rpDetailsLabel => 'Problem details';

  @override
  String get rpDetailsHelper =>
      'Describe the problem in at least one sentence.';

  @override
  String get rpDetailsError => 'Describe the problem to continue.';

  @override
  String get rpSend => 'Send report';

  @override
  String get rpSending => 'Sending report';

  @override
  String get rpSentSnack => 'Your report was sent to the admins.';

  @override
  String get rqTitle => 'Requests';

  @override
  String get rqTabNew => 'New';

  @override
  String get rqTabAccepted => 'Accepted';

  @override
  String get rqTabInProgress => 'In progress';

  @override
  String get rqTabDone => 'Completed';

  @override
  String get rqEmptyNewTitle => 'No new requests';

  @override
  String get rqEmptyNewBody =>
      'New customer requests show up here as soon as they arrive.';

  @override
  String get rqEmptyAcceptedTitle => 'No accepted requests';

  @override
  String get rqEmptyAcceptedBody =>
      'Requests you accept show up here until you start them.';

  @override
  String get rqEmptyProgressTitle => 'No requests in progress';

  @override
  String get rqEmptyProgressBody => 'Requests you\'ve started show up here.';

  @override
  String get rqEmptyDoneTitle => 'No completed requests';

  @override
  String get rqEmptyDoneBody => 'Requests you complete show up here.';

  @override
  String get rqRefreshList => 'Refresh the list';

  @override
  String get cnHome => 'Home';

  @override
  String get cnBookings => 'My bookings';

  @override
  String get cnNotifications => 'Notifications';

  @override
  String get cnAccount => 'Account';

  @override
  String get contactCall => 'Call';

  @override
  String get contactWhatsapp => 'WhatsApp';

  @override
  String get contactOpenFailed => 'Couldn\'t open the app on this device.';

  @override
  String get pagedLoadingMore => 'Loading more';

  @override
  String get pagedStale =>
      'Couldn\'t refresh. What you see may be out of date.';

  @override
  String custGreeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get custGreetingSub => 'What service do you need today?';

  @override
  String get custSearchHint => 'Search for a worker or service';

  @override
  String get custHomeOffline =>
      'You\'re offline. Some data may be out of date.';

  @override
  String get custActiveBooking => 'Your active booking';

  @override
  String get custCategoriesTitle => 'Categories';

  @override
  String get custTopRated => 'Top rated';

  @override
  String get custShowAll => 'View all';

  @override
  String get custVerifiedWorker => 'Verified worker';

  @override
  String get custViewProfile => 'View profile';

  @override
  String custPriceFrom(int price) {
    return 'From $price EGP';
  }

  @override
  String get custPriceNote =>
      'The final price is agreed directly between both parties.';

  @override
  String get custNoRatingsYet => 'No ratings yet';

  @override
  String custRatingCount(int count) {
    return '($count reviews)';
  }

  @override
  String get custSearchTitle => 'Find a worker';

  @override
  String get custSearchLabel => 'Search';

  @override
  String get custSearchClear => 'Clear search';

  @override
  String get custSearchTooShort => 'Type at least two characters to search.';

  @override
  String get custChipCategory => 'Specialty';

  @override
  String get custChipArea => 'Area';

  @override
  String get custChipRating => 'Min rating';

  @override
  String get custAllCategories => 'All specialties';

  @override
  String get custAllAreas => 'All areas';

  @override
  String get custResultsOne => '1 worker in Damietta';

  @override
  String get custResultsTwo => '2 workers in Damietta';

  @override
  String custResultsFew(int count) {
    return '$count workers in Damietta';
  }

  @override
  String custResultsMany(int count) {
    return '$count workers in Damietta';
  }

  @override
  String get custEmptyTitle => 'No matching results';

  @override
  String get custEmptyBody =>
      'Try another specialty or another area in Damietta.';

  @override
  String get custClearFilters => 'Clear filters';

  @override
  String get custFilterTitle => 'Filter and sort';

  @override
  String get custSortBy => 'Sort by';

  @override
  String get custSortRating => 'Top rated';

  @override
  String get custSortPrice => 'Lowest price';

  @override
  String get custSortName => 'Name (A - Z)';

  @override
  String get custFilterArea => 'Area';

  @override
  String get custFilterMinRating => 'Minimum rating';

  @override
  String get custMinRatingAny => 'Any rating';

  @override
  String get custMinRating3 => '3 and up';

  @override
  String get custMinRating4 => '4 and up';

  @override
  String get custFilterApply => 'Apply';

  @override
  String get custFilterClear => 'Clear all';

  @override
  String get custProfileTitle => 'Worker profile';

  @override
  String get custSectionCategories => 'Specialties';

  @override
  String get custSectionAreas => 'Service areas';

  @override
  String get custSectionBio => 'About';

  @override
  String get custYearsLabel => 'Experience';

  @override
  String get custYearsNone => 'Less than a year';

  @override
  String get custYearsOne => '1 year';

  @override
  String get custYearsTwo => '2 years';

  @override
  String custYearsFew(int count) {
    return '$count years';
  }

  @override
  String custYearsMany(int count) {
    return '$count years';
  }

  @override
  String get custLockNote =>
      'Phone number and address are shown to both sides only after the request is accepted.';

  @override
  String custReviewsTitle(int count) {
    return 'Reviews ($count)';
  }

  @override
  String get custShowAllReviews => 'View all reviews';

  @override
  String get custAllReviewsTitle => 'All reviews';

  @override
  String get custNoReviewsTitle => 'No reviews yet';

  @override
  String get custNoReviewsBody =>
      'Reviews show up here after bookings are completed.';

  @override
  String get custRequestService => 'Request service';

  @override
  String get nbTitle => 'Request a service';

  @override
  String get nbInfo =>
      'This is a request, not a confirmed booking. The time isn\'t final until the worker accepts, and the final price is agreed directly.';

  @override
  String get nbFieldCategory => 'Specialty';

  @override
  String get nbFieldDate => 'Date';

  @override
  String get nbDateHelper => 'Pick a date from today onward';

  @override
  String get nbFieldTime => 'Requested time';

  @override
  String get nbTimeHelper => 'The time is requested, not confirmed';

  @override
  String get nbFieldArea => 'Area';

  @override
  String get nbFieldAddress => 'Address';

  @override
  String get nbAddressHelper =>
      'Shown to the worker only after the request is accepted';

  @override
  String get nbFieldDescription => 'Problem description';

  @override
  String get nbDescriptionHint => 'Describe the problem in detail';

  @override
  String get nbDescriptionHelper => 'Details that help the worker prepare';

  @override
  String get nbToday => 'Today';

  @override
  String get nbTomorrow => 'Tomorrow';

  @override
  String get nbPickDateFirst => 'Pick the date first.';

  @override
  String get nbNoTimesToday => 'No times left today. Pick another day.';

  @override
  String get nbErrCategory => 'Choose a specialty.';

  @override
  String get nbErrArea => 'Choose an area.';

  @override
  String get nbErrDateRequired => 'Choose a date.';

  @override
  String get nbErrDatePast => 'The date can\'t be in the past.';

  @override
  String get nbErrTimeRequired => 'Choose a time.';

  @override
  String get nbErrTimePast => 'Choose a time later than now.';

  @override
  String get nbErrAddress => 'The address is required.';

  @override
  String get nbErrDescription => 'The problem description is required.';

  @override
  String get nbSummaryTitle => 'Request summary';

  @override
  String get nbSend => 'Send request';

  @override
  String get nbSending => 'Sending request';

  @override
  String get nbSentTitle => 'Your request was sent';

  @override
  String get nbSentBody =>
      'Waiting for the worker\'s reply. The requested time isn\'t confirmed until the request is accepted.';

  @override
  String get nbSentNext => 'What happens next?';

  @override
  String get nbSentStep1 =>
      'The worker reviews the request and accepts or rejects it.';

  @override
  String get nbSentStep2 =>
      'Once accepted, the phone number and address are shown to both sides.';

  @override
  String get nbSentStep3 => 'The final price and details are agreed directly.';

  @override
  String get nbSentViewBookings => 'View my bookings';

  @override
  String get nbSentBackHome => 'Back to home';

  @override
  String get ntfTitle => 'Notifications';

  @override
  String get ntfMarkAllRead => 'Mark all as read';

  @override
  String get ntfGroupToday => 'Today';

  @override
  String get ntfGroupYesterday => 'Yesterday';

  @override
  String get ntfGroupOlder => 'Earlier';

  @override
  String get ntfEmptyTitle => 'No notifications';

  @override
  String get ntfEmptyBody =>
      'Updates about your bookings show up here as they happen.';

  @override
  String get ntfNow => 'Just now';

  @override
  String get ntfMinOne => '1 minute ago';

  @override
  String get ntfMinTwo => '2 minutes ago';

  @override
  String ntfMinFew(int count) {
    return '$count minutes ago';
  }

  @override
  String ntfMinMany(int count) {
    return '$count minutes ago';
  }

  @override
  String get ntfHourOne => '1 hour ago';

  @override
  String get ntfHourTwo => '2 hours ago';

  @override
  String ntfHourFew(int count) {
    return '$count hours ago';
  }

  @override
  String ntfHourMany(int count) {
    return '$count hours ago';
  }

  @override
  String ntfYesterdayAt(String time) {
    return 'Yesterday · $time';
  }

  @override
  String get rvTitle => 'Rate the worker';

  @override
  String get rvEditInfo => 'You can edit your review within 7 days.';

  @override
  String get rvLeftOne => '1 day left.';

  @override
  String get rvLeftTwo => '2 days left.';

  @override
  String rvLeftMany(int days) {
    return '$days days left.';
  }

  @override
  String get rvExpiredInfo =>
      'The 7-day edit window has ended. Your review is saved and view-only.';

  @override
  String get rvRateLabel => 'Rate the service';

  @override
  String get rvYourRating => 'Your rating';

  @override
  String rvOutOf(int n) {
    return '$n of 5';
  }

  @override
  String get rvRatingRequired => 'Please choose a rating.';

  @override
  String get rvCommentLabel => 'Comment (optional)';

  @override
  String get rvCommentHint => 'Sharing your experience helps others';

  @override
  String rvCommentHelper(int max) {
    return 'Up to $max characters';
  }

  @override
  String get rvNote =>
      'One review per completed booking. You can edit it within 7 days.';

  @override
  String get rvSend => 'Submit review';

  @override
  String get rvSending => 'Submitting review';

  @override
  String get rvSaveEdit => 'Save changes';

  @override
  String get rvSaving => 'Saving changes';

  @override
  String get rvEditSaved => 'Your changes were saved';

  @override
  String get rvSentTitle => 'Review submitted';

  @override
  String get rvSentBody =>
      'Thanks for sharing your feedback. You can edit it within 7 days of submitting.';

  @override
  String get rvBackToBooking => 'Back to booking';

  @override
  String get rvViewAllBookings => 'View all my bookings';

  @override
  String get rvUnavailableTitle => 'Review not available';

  @override
  String get rvUnavailableBody =>
      'You can rate the worker once the booking is completed.';

  @override
  String get rvEditButton => 'Edit review';

  @override
  String get rvErrNotAllowed => 'This booking can\'t be reviewed right now.';

  @override
  String get rvErrAlreadyExists => 'This booking already has a review.';

  @override
  String get rvErrEditExpired => 'The edit window for this review has ended.';

  @override
  String get accVerificationRow => 'Verification status';

  @override
  String get accEditData => 'Edit details';

  @override
  String get accLanguage => 'Language';

  @override
  String get accChangePassword => 'Change password';

  @override
  String get accLogoutTitle => 'Sign out?';

  @override
  String get accLogoutBody =>
      'You\'ll need to sign in again to reach your account and bookings.';

  @override
  String get accLogoutCancel => 'Cancel';

  @override
  String get acEditTitle => 'Edit details';

  @override
  String get acNameLabel => 'Full name';

  @override
  String get acPhoneLabel => 'Phone number';

  @override
  String get acPhoneHelperCustomer =>
      'Shown to the worker only after they accept your request.';

  @override
  String get acPhoneHelperWorker =>
      'Shown to the customer only after you accept the request.';

  @override
  String get acAreaLabel => 'Area';

  @override
  String get acEmailLabel => 'Email';

  @override
  String get acEmailHelper => 'Email can\'t be changed here.';

  @override
  String get acFixFields =>
      'Please complete the highlighted fields to continue.';

  @override
  String get acErrName => 'Name is required.';

  @override
  String get acErrPhone => 'Phone number must be 11 digits.';

  @override
  String get acErrArea => 'Choose a valid area.';

  @override
  String get acSave => 'Save changes';

  @override
  String get acSaving => 'Saving';

  @override
  String get acSaved => 'Changes saved';

  @override
  String get acCurrentPasswordLabel => 'Current password';

  @override
  String get acNewPasswordLabel => 'New password';

  @override
  String get acNewPasswordHelper =>
      'At least 8 characters, including a letter and a number.';

  @override
  String get acConfirmPasswordLabel => 'Confirm new password';

  @override
  String get acChangePasswordButton => 'Change password';

  @override
  String get acChangingPassword => 'Changing password';

  @override
  String get acPasswordChanged => 'Password changed';

  @override
  String get acErrCurrentRequired => 'Enter your current password.';

  @override
  String get acErrCurrentWrong => 'The current password is incorrect.';

  @override
  String get acErrNewRequired => 'Enter a new password.';

  @override
  String get acErrNewShort =>
      'The new password is too short: at least 8 characters.';

  @override
  String get acErrNewWeak => 'The password must include a letter and a number.';

  @override
  String get acErrNewSame =>
      'The new password must be different from the current one.';

  @override
  String get acErrMismatch => 'The passwords don\'t match.';

  @override
  String get lgsSubtitle => 'Choose the app language.';

  @override
  String get lgsArabicSub => 'Default language';

  @override
  String get lgsEnglishSub => 'International language';

  @override
  String get lgsNoteCurrent => 'This is the current language.';

  @override
  String get lgsNoteToEnglish =>
      'The app\'s direction and language will change to English.';

  @override
  String get lgsNoteToArabic =>
      'The app\'s direction and language will change to Arabic.';

  @override
  String get lgsApply => 'Apply';

  @override
  String get adCatCountOne => '1 category';

  @override
  String get adCatCountTwo => '2 categories';

  @override
  String adCatCountFew(int n) {
    return '$n categories';
  }

  @override
  String adCatCountMany(int n) {
    return '$n categories';
  }

  @override
  String adCatActiveOf(int active, int total) {
    return '$active active of $total';
  }

  @override
  String get adCatActive => 'Active · visible to customers';

  @override
  String get adCatInactive => 'Inactive · hidden from customers';

  @override
  String adCatToggleLabel(String name) {
    return 'Activate category $name';
  }

  @override
  String get adCatEditTooltip => 'Edit';

  @override
  String get adCatAdd => 'Add category';

  @override
  String get adCatOffline =>
      'No internet connection. Categories can\'t be changed right now.';

  @override
  String get adCatLoadErrorTitle => 'Couldn\'t load categories';

  @override
  String get adCatLoadErrorBody =>
      'Please check your connection and try again.';

  @override
  String get adCatSaveFailed => 'Couldn\'t save the change. Please try again.';

  @override
  String get adCatSheetAddTitle => 'Add category';

  @override
  String get adCatSheetEditTitle => 'Edit category';

  @override
  String get adCatNameLabel => 'Category name';

  @override
  String get adCatNameHint => 'e.g. Curtain installation';

  @override
  String get adCatNameHelper => 'Shown to customers in search and booking.';

  @override
  String get adCatIconLabel => 'Icon';

  @override
  String get adCatIconLocked =>
      'Icons of base categories are fixed and can\'t be changed.';

  @override
  String get adCatErrName => 'Enter a category name.';

  @override
  String get adCatErrNameLong => 'The name is too long: 30 characters at most.';

  @override
  String get adCatErrTaken => 'A category with this name already exists.';

  @override
  String get adCatErrIcon => 'Choose an icon.';

  @override
  String get adCatAddButton => 'Add';

  @override
  String get adCatSaveButton => 'Save changes';

  @override
  String get adCatSaving => 'Saving';

  @override
  String get adCatCancel => 'Cancel';

  @override
  String adCatDeactivateTitle(String name) {
    return 'Deactivate “$name”?';
  }

  @override
  String get adCatDeactivateBody =>
      'The category won\'t appear to customers in search and booking. Existing bookings aren\'t affected.';

  @override
  String get adCatDeactivateConfirm => 'Deactivate';

  @override
  String adCatDeactivatedSnack(String name) {
    return '“$name” was deactivated.';
  }

  @override
  String adCatActivatedSnack(String name) {
    return '“$name” was activated.';
  }

  @override
  String get adCatUndo => 'Undo';

  @override
  String adCatAddedSnack(String name) {
    return '“$name” was added.';
  }

  @override
  String get adCatEditedSnack => 'Changes saved.';

  @override
  String get errTooManyRequests =>
      'Too many attempts in a short time. Please wait a minute and try again.';

  @override
  String get loginStaffLink => 'Staff sign in';

  @override
  String get adLoginBackToLogin => 'Back to sign in';

  @override
  String get termsReadLink => 'Read the Terms and Privacy Policy';

  @override
  String get legalTitle => 'Terms & Privacy';

  @override
  String get legalTabTerms => 'Terms';

  @override
  String get legalTabPrivacy => 'Privacy';

  @override
  String get accTermsRow => 'Terms & Privacy';

  @override
  String get accDeleteRow => 'Delete account';

  @override
  String get accEditWorkProfile => 'Edit work profile';

  @override
  String get wpEditTitle => 'Edit work profile';

  @override
  String get wpEditSubtitle =>
      'Changes show to customers as soon as you save. Your photo and documents are not changed here.';

  @override
  String get wpSaved => 'Changes saved';

  @override
  String get dlTitle => 'Delete account';

  @override
  String get dlHeading => 'Deleting your account is permanent';

  @override
  String get dlIntro =>
      'This cannot be undone. All your sessions will be closed and the account cannot be recovered.';

  @override
  String get dlErasedTitle => 'What will be erased';

  @override
  String get dlErasedIdentity => 'Your name, email, phone number and area';

  @override
  String get dlErasedWorkerFiles =>
      'Your photo, documents and work profile details, and your profile disappears from search';

  @override
  String get dlErasedAddresses => 'The address on your old bookings';

  @override
  String get dlErasedNotifications => 'Notifications and confirmation codes';

  @override
  String get dlErasedSessions => 'Sign-in sessions on every device';

  @override
  String get dlKeptTitle => 'What will remain';

  @override
  String get dlKeptHistory =>
      'The record of old bookings and reviews stays visible to the other side as \"Deleted account\", with no identifying details';

  @override
  String get dlKeptEmailFree =>
      'Your email address becomes free to register again';

  @override
  String get dlPasswordLabel => 'Password';

  @override
  String get dlPasswordHelper => 'We ask for it to make sure it is really you';

  @override
  String get dlErrPasswordRequired => 'Password is required';

  @override
  String get dlErrPasswordWrong => 'Incorrect password';

  @override
  String get dlPrivacyLink => 'How we handle your data: Privacy Policy';

  @override
  String get dlButton => 'Delete my account permanently';

  @override
  String get dlButtonBusy => 'Deleting';

  @override
  String get dlConfirmTitle => 'Delete your account permanently?';

  @override
  String get dlConfirmBody =>
      'You will not be able to recover the account after deleting it.';

  @override
  String get dlConfirmAction => 'Delete account';

  @override
  String get dlDoneSnack => 'Your account has been deleted';

  @override
  String get dlActiveBookings =>
      'You cannot delete your account while a booking is ongoing (new, accepted or in progress). Finish or cancel it first.';

  @override
  String get dlViewBookings => 'View bookings';

  @override
  String get adReportsRow => 'Reports';

  @override
  String get adReportsTitle => 'Reports';

  @override
  String get adReportsEmptyTitle => 'No reports';

  @override
  String get adReportsEmptyBody =>
      'Reports that customers and craftsmen send from ongoing bookings appear here.';

  @override
  String get adReportFrom => 'Reported by';

  @override
  String get adReportAbout => 'Reported about';

  @override
  String get adReportMessage => 'Report';

  @override
  String get adReportBooking => 'Request';

  @override
  String get adReportSuspended => 'Account suspended';

  @override
  String get adReportDeleted => 'Account deleted';

  @override
  String get adSuspendAction => 'Suspend account';

  @override
  String get adSuspendTitle => 'Suspend this account?';

  @override
  String adSuspendBody(String name) {
    return '$name will not be able to sign in or use the app, and will disappear from search if a craftsman. You can restore the account at any time.';
  }

  @override
  String get adSuspendConfirm => 'Suspend';

  @override
  String get adSuspendDone => 'Account suspended';

  @override
  String get adReactivateAction => 'Restore account';

  @override
  String get adReactivateTitle => 'Restore this account?';

  @override
  String adReactivateBody(String name) {
    return '$name will be able to sign in and use the app again.';
  }

  @override
  String get adReactivateConfirm => 'Restore';

  @override
  String get adReactivateDone => 'Account restored';

  @override
  String get nbPhotosTitle => 'Photos of the problem (optional)';

  @override
  String get nbPhotosHelper =>
      'Up to 3 photos in JPG or PNG, each up to 5 MB. They help the craftsman understand the problem and prepare.';

  @override
  String get nbPhotosAdd => 'Add a photo';

  @override
  String get nbPhotosRemove => 'Remove';

  @override
  String get nbPhotoErrType =>
      'This photo is not valid. Allowed formats: JPG or PNG.';

  @override
  String get nbSendingPhotos => 'Uploading photos';

  @override
  String get nbSentPhotosFailed =>
      'Your request was sent, but some photos could not be uploaded. You can describe the problem to the craftsman when you contact them after they accept.';

  @override
  String get bkBoxPhotos => 'Photos of the problem';

  @override
  String get bkPhotoLoadFailed =>
      'The photo could not be loaded. Tap to try again.';

  @override
  String get dlErasedPhotos =>
      'The photos of the problem you attached to your requests';
}
