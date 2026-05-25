#!/bin/bash

# Build8 the project

set -euo pipefail

echo "8.1. Introduction "

cd /sources || { echo "ERROR: Could not change to /sources directory. Exiting."; exit 1; }



# Man-pages-6.17
echo "Man-pages-6.17"

tar -xf man-pages-6.17.tar.xz
cd man-pages-6.17

rm -v man3/crypt*
make -R GIT=false prefix=/usr install

cd /sources
rm -rf man-pages-6.17


# Iana-Etc-20260202
echo "Iana-Etc-20260202"
tar -xf iana-etc-20260202.tar.gz
cd iana-etc-20260202

cp -v services protocols /etc


cd /sources
rm -rf iana-etc-20260202


# Glibc-2.43
echo "Glibc-2.43"
tar -xf glibc-2.43.tar.xz
cd glibc-2.43

patch -Np1 -i ../glibc-fhs-1.patch

mkdir -v build
cd       build

echo "rootsbindir=/usr/sbin" > configparms

../configure --prefix=/usr                   \
             --disable-werror                \
             --disable-nscd                  \
             libc_cv_slibdir=/usr/lib        \
             --enable-stack-protector=strong \
             --enable-kernel=5.4

make
make check

touch /etc/ld.so.conf
sed '/test-installation/s@$(PERL)@echo not running@' -i ../Makefile
make install
sed '/RTLDLIST=/s@/usr@@g' -i /usr/bin/ldd
make localedata/install-locales

echo "8.5.2. Configuring Glibc "

cat > /etc/nsswitch.conf << "EOF"
# Begin /etc/nsswitch.conf

passwd: files systemd
group: files systemd
shadow: files systemd

hosts: mymachines resolve [!UNAVAIL=return] files myhostname dns
networks: files

protocols: files
services: files
ethers: files
rpc: files

# End /etc/nsswitch.conf
EOF


tar -xf ../../tzdata2025c.tar.gz

ZONEINFO=/usr/share/zoneinfo
mkdir -pv $ZONEINFO/{posix,right}

for tz in etcetera southamerica northamerica europe africa antarctica  \
          asia australasia backward; do
    zic -L /dev/null   -d $ZONEINFO       ${tz}
    zic -L /dev/null   -d $ZONEINFO/posix ${tz}
    zic -L leapseconds -d $ZONEINFO/right ${tz}
done

cp -v zone.tab zone1970.tab iso3166.tab $ZONEINFO
zic -d $ZONEINFO -p America/New_York
unset ZONEINFO tz

ln -sfv /usr/share/zoneinfo/Asia/Shanghai /etc/localtime

cat > /etc/ld.so.conf << "EOF"
# Begin /etc/ld.so.conf
/usr/local/lib
/opt/lib

EOF

cat >> /etc/ld.so.conf << "EOF"
# Add an include directory
include /etc/ld.so.conf.d/*.conf

EOF
mkdir -pv /etc/ld.so.conf.d

cd /sources
rm -rf 


# Zlib-1.3.2
echo "Zlib-1.3.2"
tar -xf zlib-1.3.2.tar.xz
cd zlib-1.3.2

./configure --prefix=/usr

make
make check
make install
rm -fv /usr/lib/libz.a

cd /sources
rm -rf zlib-1.3.2


# Bzip2-1.0.8
echo "Bzip2-1.0.8"
tar -xf bzip2-1.0.8.tar.gz
cd bzip2-1.0.8

patch -Np1 -i ../bzip2-1.0.8-install_docs-1.patch

sed -i 's@\(ln -s -f \)$(PREFIX)/bin/@\1@' Makefile
sed -i "s@(PREFIX)/man@(PREFIX)/share/man@g" Makefile

make -f Makefile-libbz2_so
make clean

make
make PREFIX=/usr install

cp -av libbz2.so.* /usr/lib
ln -sfv libbz2.so.1.0.8 /usr/lib/libbz2.so
ln -sfv libbz2.so.1.0.8 /usr/lib/libbz2.so.1

cp -v bzip2-shared /usr/bin/bzip2
for i in /usr/bin/{bzcat,bunzip2}; do
  ln -sfv bzip2 $i
done

rm -fv /usr/lib/libbz2.a


cd /sources
rm -rf bzip2-1.0.8


# Xz-5.8.2
echo "Xz-5.8.2"
tar -xf xz-5.8.2.tar.xz
cd xz-5.8.2

./configure --prefix=/usr    \
            --disable-static \
            --docdir=/usr/share/doc/xz-5.8.2

make
make check
make install


cd /sources
rm -rf xz-5.8.2


# Lz4-1.10.0
echo "Lz4-1.10.0"
tar -xf lz4-1.10.0.tar.xz
cd lz4-1.10.0

make BUILD_STATIC=no PREFIX=/usr
make -j1 check
make BUILD_STATIC=no PREFIX=/usr install


cd /sources
rm -rf lz4-1.10.0


# Zstd-1.5.7
echo "Zstd-1.5.7"
tar -xf zstd-1.5.7.tar.xz
cd zstd-1.5.7

make prefix=/usr

make check
make prefix=/usr install

rm -v /usr/lib/libzstd.a


cd /sources
rm -rf zstd-1.5.7


# File-5.46
echo "File-5.46"
tar -xf file-5.46.tar.gz
cd file-5.46

./configure --prefix=/usr

make
make check
make install


cd /sources
rm -rf file-5.46


# Readline-8.3
echo "Readline-8.3"
tar -xf readline-8.3.tar.gz
cd readline-8.3

sed -i '/MV.*old/d' Makefile.in
sed -i '/{OLDSUFF}/c:' support/shlib-install
sed -i 's/-Wl,-rpath,[^ ]*//' support/shobj-conf

sed -e '270a\
     else\
       chars_avail = 1;'      \
    -e '288i\   result = -1;' \
    -i.orig input.c

./configure --prefix=/usr    \
            --disable-static \
            --with-curses    \
            --docdir=/usr/share/doc/readline-8.3


make SHLIB_LIBS="-lncursesw"
make install
install -v -m644 doc/*.{ps,pdf,html,dvi} /usr/share/doc/readline-8.3


cd /sources
rm -rf readline-8.3


# Pcre2-10.47
echo "Pcre2-10.47"
tar -xf pcre2-10.47.tar.gz
cd pcre2-10.47

./configure --prefix=/usr                       \
            --docdir=/usr/share/doc/pcre2-10.47 \
            --enable-unicode                    \
            --enable-jit                        \
            --enable-pcre2-16                   \
            --enable-pcre2-32                   \
            --enable-pcre2grep-libz             \
            --enable-pcre2grep-libbz2           \
            --enable-pcre2test-libreadline      \
            --disable-static


make
make check
make install


cd /sources
rm -rf pcre2-10.47


# M4-1.4.21
echo "M4-1.4.21"
tar -xf m4-1.4.21.tar.xz
cd m4-1.4.21

./configure --prefix=/usr

make
make check
make install


cd /sources
rm -rf m4-1.4.21


# Bc-7.0.3
echo "Bc-7.0.3"
tar -xf bc-7.0.3.tar.gz
cd bc-7.0.3

CC='gcc -std=c99' ./configure --prefix=/usr -G -O3 -r

make
make test
make install


cd /sources
rm -rf bc-7.0.3


# Flex-2.6.4
echo "Flex-2.6.4"
tar -xf flex-2.6.4.tar.gz
cd flex-2.6.4

./configure --prefix=/usr    \
            --disable-static \
            --docdir=/usr/share/doc/flex-2.6.4


make
make check
make install

ln -sv flex   /usr/bin/lex
ln -sv flex.1 /usr/share/man/man1/lex.1


cd /sources
rm -rf flex-2.6.4


# Tcl-8.6.17
echo ""



cd /sources
rm -rf 


# Expect-5.45.4
echo ""



cd /sources
rm -rf 


# DejaGNU-1.6.3
echo ""



cd /sources
rm -rf 


# Pkgconf-2.5.1
echo ""



cd /sources
rm -rf 


# Binutils-2.46.0
echo ""



cd /sources
rm -rf 


# GMP-6.3.0
echo ""



cd /sources
rm -rf 


# MPFR-4.2.2
echo ""



cd /sources
rm -rf 


# MPC-1.3.1
echo ""



cd /sources
rm -rf 


# Attr-2.5.2
echo ""



cd /sources
rm -rf 


# Acl-2.3.2
echo ""



cd /sources
rm -rf 


# Libcap-2.77
echo ""



cd /sources
rm -rf 


# Libxcrypt-4.5.2
echo ""



cd /sources
rm -rf 


# Shadow-4.19.3
echo ""



cd /sources
rm -rf 


# GCC-15.2.0
echo ""



cd /sources
rm -rf 


# Ncurses-6.6
echo ""



cd /sources
rm -rf 


# Sed-4.9
echo ""



cd /sources
rm -rf 


# Psmisc-23.7
echo ""



cd /sources
rm -rf 


# Gettext-1.0
echo ""



cd /sources
rm -rf 


# Bison-3.8.2
echo ""



cd /sources
rm -rf 


# Grep-3.12
echo ""



cd /sources
rm -rf 


# Bash-5.3
echo ""



cd /sources
rm -rf 


# Libtool-2.5.4
echo ""



cd /sources
rm -rf 


# GDBM-1.26
echo ""



cd /sources
rm -rf 


# Gperf-3.3
echo ""



cd /sources
rm -rf 


# Expat-2.7.4
echo ""



cd /sources
rm -rf 


# Inetutils-2.7
echo ""



cd /sources
rm -rf 


# Less-692
echo ""



cd /sources
rm -rf 


# Perl-5.42.0
echo ""



cd /sources
rm -rf 


# XML::Parser-2.47
echo ""



cd /sources
rm -rf 


# Intltool-0.51.0
echo ""



cd /sources
rm -rf 


# Autoconf-2.72
echo ""



cd /sources
rm -rf 


# Automake-1.18.1
echo ""



cd /sources
rm -rf 


# OpenSSL-3.6.1
echo ""



cd /sources
rm -rf 


# Libelf from Elfutils-0.194
echo ""



cd /sources
rm -rf 


# Libffi-3.5.2
echo ""



cd /sources
rm -rf 


# Sqlite-3510200
echo ""



cd /sources
rm -rf 


# Python-3.14.3
echo ""



cd /sources
rm -rf 


# Flit-Core-3.12.0
echo ""



cd /sources
rm -rf 


# Packaging-26.0
echo ""



cd /sources
rm -rf 


# Wheel-0.46.3
echo ""



cd /sources
rm -rf 


# Setuptools-82.0.0
echo ""



cd /sources
rm -rf 


# Ninja-1.13.2
echo ""



cd /sources
rm -rf 


# Meson-1.10.1
echo ""



cd /sources
rm -rf 


# Kmod-34.2
echo ""



cd /sources
rm -rf 


# Coreutils-9.10
echo ""



cd /sources
rm -rf 


# Diffutils-3.12
echo ""



cd /sources
rm -rf 


# Gawk-5.3.2
echo ""



cd /sources
rm -rf 


# Findutils-4.10.0
echo ""



cd /sources
rm -rf 


# Groff-1.23.0
echo ""



cd /sources
rm -rf 


# GRUB-2.14
echo ""



cd /sources
rm -rf 


# Gzip-1.14
echo ""



cd /sources
rm -rf 


# IPRoute2-6.18.0
echo ""



cd /sources
rm -rf 


# Kbd-2.9.0
echo ""



cd /sources
rm -rf 


# Libpipeline-1.5.8
echo ""



cd /sources
rm -rf 


# Make-4.4.1
echo ""



cd /sources
rm -rf 


# Patch-2.8
echo ""



cd /sources
rm -rf 


# Tar-1.35
vecho ""



cd /sources
rm -rf 


# Texinfo-7.2
echo ""



cd /sources
rm -rf 


# Vim-9.2.0078
echo ""



cd /sources
rm -rf 


# MarkupSafe-3.0.3
echo ""



cd /sources
rm -rf 


# Jinja2-3.1.6
echo ""



cd /sources
rm -rf 


# Systemd-259.1
echo ""



cd /sources
rm -rf 


# D-Bus-1.16.2
echo ""



cd /sources
rm -rf 


# Man-DB-2.13.1
echo ""



cd /sources
rm -rf 


# Procps-ng-4.0.6
echo ""



cd /sources
rm -rf 


# Util-linux-2.41.3
echo ""



cd /sources
rm -rf 


# E2fsprogs-1.47.3 
echo ""



cd /sources
rm -rf 












