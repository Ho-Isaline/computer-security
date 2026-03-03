#direct the output of AFL to /tmp folder to increase the execution speed.
#usage ./afl-test.sh dictionary
rm -r out/
rm -r /tmp/$HOSTNAME/out/
mkdir -p /tmp/$HOSTNAME/out/
if [ -z "$1" ]
    then
        echo "running afl without dictionary";
        AFL_I_DONT_CARE_ABOUT_MISSING_CRASHES=1 ../afl/afl-fuzz \
        -i in -o /tmp/$HOSTNAME/out ./target @@
    else
        AFL_I_DONT_CARE_ABOUT_MISSING_CRASHES=1 ../afl/afl-fuzz \
        -i in -o /tmp/$HOSTNAME/out -x $1/ ./target @@
fi
mv /tmp/$HOSTNAME/out/ ./
