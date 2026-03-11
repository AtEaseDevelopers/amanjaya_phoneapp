build_target=lib/main.dart
build_flavor=aisBukitProd
build_name=$1
build_number=$2
build_env=.env/aisbukit/.env.prod.json
export_method=app-store

sh ../../build_ipa.sh $build_target $build_flavor $build_name $build_number $build_env $export_method
