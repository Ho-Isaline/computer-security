#direct the output of AFL to /tmp folder to increase the execution speed.
#usage ./afl-test.sh post_library.so
rm -rf out/
rm -rf /tmp/$HOSTNAME/out/
mkdir -p /tmp/$HOSTNAME/out/
if [ -z "$1" ]
    then
        echo "running afl without post library";
        AFL_I_DONT_CARE_ABOUT_MISSING_CRASHES=1 ../afl/afl-fuzz \
        -i in -o out ./driver @@
    else
    AFL_POST_LIBRARY=./$1 \
    AFL_I_DONT_CARE_ABOUT_MISSING_CRASHES=1 ../afl/afl-fuzz -i in -o out ./driver @@
fi
mv /tmp/$HOSTNAME/out/ ./
