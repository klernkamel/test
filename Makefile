.PHONY: format analyze run build-apk build-apk-split build-runner l10n clean get upgrade upgrade-major doctor run-release fix publish

build-runner:
	dart run build_runner build --delete-conflicting-outputs


l10n:
	flutter gen-l10n

get:
	flutter pub get

upgrade:
	flutter pub upgrade

upgrade-major:
	flutter pub upgrade --major-versions


run:
	flutter run


run-release:
	flutter run --release

build-apk:
	flutter build apk --release

build-apk-split:
	flutter build apk --split-per-abi

build-appbundle:
	flutter build appbundle


format:
	dart format lib

analyze:
	flutter analyze

fix:
	dart fix --apply

clean:
	flutter clean
	flutter pub get


doctor:
	flutter doctor -v

all: get l10n build-runner analyze

