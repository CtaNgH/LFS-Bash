#!/bin/bash

# Build7 the project

set -euo pipefail

echo "7.1. Introduction "

cd /sources || { echo "ERROR: Could not change to /sources directory. Exiting."; exit 1; }


# 7.7. Gettext-1.0 
echo "7.7. Gettext-1.0 "

tar -xf gettext-1.0.tar.xz
cd gettext-1.0

./configure --disable-shared

make

cp -v gettext-tools/src/{msgfmt,msgmerge,xgettext} /usr/bin

cd /sources
rm -rf gettext-1.0


#  7.8. Bison-3.8.2 
echo "7.8. Bison-3.8.2 "

tar -xf bison-3.8.2.tar.xz
cd bison-3.8.2

./configure --prefix=/usr \
            --docdir=/usr/share/doc/bison-3.8.2

make
make install


cd /sources
rm -rf bison-3.8.2


#  7.9. Perl-5.42.0 
echo "7.9. Perl-5.42.0 "

tar -xf perl-5.42.0.tar.xz
cd perl-5.42.0

sh Configure -des                                         \
             -D prefix=/usr                               \
             -D vendorprefix=/usr                         \
             -D useshrplib                                \
             -D privlib=/usr/lib/perl5/5.42/core_perl     \
             -D archlib=/usr/lib/perl5/5.42/core_perl     \
             -D sitelib=/usr/lib/perl5/5.42/site_perl     \
             -D sitearch=/usr/lib/perl5/5.42/site_perl    \
             -D vendorlib=/usr/lib/perl5/5.42/vendor_perl \
             -D vendorarch=/usr/lib/perl5/5.42/vendor_perl


make
make install

cd /sources
rm -rf perl-5.42.0


#  7.10. Python-3.14.3 
echo "7.10. Python-3.14.3 "

tar -xf Python-3.14.3.tar.xz
cd Python-3.14.3

./configure --prefix=/usr       \
            --enable-shared     \
            --without-ensurepip \
            --without-static-libpython

make
make install

cd /sources
rm -rf Python-3.14.3

#  7.11. Texinfo-7.2 
echo "7.11. Texinfo-7.2 "

tar -xf texinfo-7.2.tar.xz
cd texinfo-7.2

./configure --prefix=/usr

make
make install

cd /sources
rm -rf texinfo-7.2


#  7.12. Util-linux-2.41.3 
echo "7.12. Util-linux-2.41.3 "

tar -xf util-linux-2.41.3.tar.xz
cd util-linux-2.41.3

mkdir -pv /var/lib/hwclock

./configure --libdir=/usr/lib     \
            --runstatedir=/run    \
            --disable-chfn-chsh   \
            --disable-login       \
            --disable-nologin     \
            --disable-su          \
            --disable-setpriv     \
            --disable-runuser     \
            --disable-pylibmount  \
            --disable-static      \
            --disable-liblastlog2 \
            --without-python      \
            ADJTIME_PATH=/var/lib/hwclock/adjtime \
            --docdir=/usr/share/doc/util-linux-2.41.3

make
make install

cd /sources
rm -rf util-linux-2.41.3


echo "All done! You can now proceed to Chapter 7."

