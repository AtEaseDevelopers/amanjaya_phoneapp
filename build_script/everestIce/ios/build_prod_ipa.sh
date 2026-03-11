build_target=lib/main.dart
build_flavor=everestIceProd
build_name=$1
build_number=$2
build_env=.env/everestIce/.env.prod.json
export_method=app-store

sh ../../build_ipa.sh $build_target $build_flavor $build_name $build_number $build_env $export_method
