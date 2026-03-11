build_target=lib/main.dart
build_flavor=everestIceDev
build_name=$1
build_number=$2
build_env=.env/everestIce/.env.dev.json

sh ../../build_apk.sh $build_target $build_flavor $build_name $build_number $build_env
