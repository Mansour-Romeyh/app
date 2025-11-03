# alias flutter=".fvm/flutter_sdk/bin/flutter"

localization_fvm:
	$(flutter) pub run easy_localization:generate -S assets/translations
	$(flutter) pub run easy_localization:generate -f keys -S assets/translations -o locale_keys.g.dart

build_split_android_fvm:
	clear
	$(flutter) clean
	$(flutter) pub get
	$(flutter) pub run build_runner build --delete-conflicting-outputs
	# make localization_fvm
	$(flutter) build apk --split-per-abi --target-platform android-arm,android-arm64,android-x64
	open build/app/outputs/flutter-apk

build_split_android_v2:
	clear
	# $(flutter) clean
	# $(flutter) pub get
	# $(flutter) pub run build_runner build --delete-conflicting-outputs
	make localization_fvm
	$(flutter) build apk --split-per-abi --target-platform android-arm64
	open build/app/outputs/flutter-apk

build_android_fvm:
	clear
	# $(flutter) clean
	# $(flutter) pub get
	make localization_fvm
	# $(flutter) pub run build_runner build --delete-conflicting-outputs
	$(flutter) build appbundle
	open build/app/outputs/bundle/release

clean:
	clear
	$(flutter) clean
	$(flutter) pub get

build_ios_fvm:
	# make clean
	# make localization_fvm
	# $(flutter) pub run build_runner build --delete-conflicting-outputs
	$(flutter) build ipa
	open build/ios/ipa


