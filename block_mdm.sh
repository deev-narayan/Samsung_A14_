#!/system/bin/sh
# Samsung Galaxy A14 - Knox & MDM neutralization shell script
pm disable com.samsung.android.kgclient
pm disable com.samsung.android.knox.containercore
pm disable com.sec.android.app.chromecustomizations
pm disable com.google.android.gms/.enterprise.zerotouch.ui.FactoryResetActivity
echo "Knox Guard & MDM neutralized."
