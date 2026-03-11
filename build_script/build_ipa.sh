build_target=$1
build_flavor=$2
build_name=$3
build_number=$4
build_env=$5
export_method=$6

# Clean previous build artifacts
rm -rf build/ios/ipa/*
rm -rf ./build/"$build_name"/"$build_flavor"/ios/*

# Build IPA
flutter build ipa -t "$build_target" --flavor "$build_flavor" --build-name="$build_name" --build-number="$build_number" --dart-define-from-file=$build_env --export-method $export_method

# Define source and destination paths
source_directory="../../../build/ios/ipa/"
archive_directory="../../../build/ios/archive/"
destination_directory="./build/$build_name/$build_flavor/ios/"

# Create destination directory if it doesn't exist
mkdir -p "$destination_directory"

# Copy IPA and archive files to the destination directory
cp -r "$source_directory"* "$destination_directory"
cp -r "$archive_directory"* "$destination_directory"

echo "iOS IPA copied to $destination_directory"

git tag "ios/$build_flavor/${build_name}_$build_number"
