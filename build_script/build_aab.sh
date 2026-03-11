build_target=$1
build_flavor=$2
build_name=$3
build_number=$4
build_env=$5


# Clean previous build artifacts
rm -rf ./build/"$build_name"/"$build_flavor"/android/*

# Build APK
flutter build appbundle -t "$build_target" --flavor "$build_flavor" --build-name="$build_name" --build-number="$build_number" --dart-define-from-file="$build_env"

# Define source and destination paths
source_directory="../../../build/app/outputs/bundle/$(echo "$build_flavor" | tr '[:upper:]' '[:lower:]')Release/app-$(echo "$build_flavor" | tr '[:upper:]' '[:lower:]')-release.aab"
destination_directory="./build/$build_name/$build_flavor/android/"

# Create destination directory if it doesn't exist
mkdir -p "$destination_directory"

# Copy APK file to the destination directory
cp -r "$source_directory" "$destination_directory"

echo "Android AAB copied to $destination_directory"

git tag "android/$build_flavor/${build_name}_$build_number"
