build_target=lib/main.dart
build_flavor=amanjayaProd
build_name=$1
build_number=$2
build_env=.env/amanjaya/.env.prod.json

sh ../../build_apk.sh $build_target $build_flavor $build_name $build_number $build_env
