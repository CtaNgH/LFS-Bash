#!/bin/bash

# Build6 the project

set -euo pipefail

echo "6.1. Introduction "


# 6.2. M4-1.4.21 
echo "6.2. M4-1.4.21 "
# read -p "Press [Enter] to continue..." -s

cd "$LFS/sources"
rm -rf "$LFS/sources/m4-1.4.21"
tar -xf "$LFS/sources/m4-1.4.21.tar.xz" -C "$LFS/sources"
cd "$LFS/sources/m4-1.4.21"

./configure --prefix=/usr   \
            --host=$LFS_TGT \
            --build=$(build-aux/config.guess)

make

make DESTDIR=$LFS install


cd $LFS/sources

rm -rf m4-1.4.21


# 6.3. Ncurses-6.6 
echo "6.3. Ncurses-6.6 "
# read -p "Press [Enter] to continue..." -s

cd "$LFS/sources"
rm -rf "$LFS/sources/ncurses-6.6"
tar -xf "$LFS/sources/ncurses-6.6.tar.gz" -C "$LFS/sources"
cd "$LFS/sources/ncurses-6.6"

mkdir build
pushd build
  ../configure --prefix=$LFS/tools AWK=gawk
  make -C include
  make -C progs tic
  install progs/tic $LFS/tools/bin
popd


./configure --prefix=/usr                \
            --host=$LFS_TGT              \
            --build=$(./config.guess)    \
            --mandir=/usr/share/man      \
            --with-manpage-format=normal \
            --with-shared                \
            --without-normal             \
            --with-cxx-shared            \
            --without-debug              \
            --without-ada                \
            --disable-stripping          \
            AWK=gawk

make

make DESTDIR=$LFS install
ln -sv libncursesw.so $LFS/usr/lib/libncurses.so
sed -e 's/^#if.*XOPEN.*$/#if 1/' \
    -i $LFS/usr/include/curses.h


cd $LFS/sources
rm -rf ncurses-6.6


# 6.4. Bash-5.3 
echo "6.4. Bash-5.3 "
# read -p "Press [Enter] to continue..." -s

cd "$LFS/sources"
rm -rf "$LFS/sources/bash-5.3"
tar -xf "$LFS/sources/bash-5.3.tar.gz" -C "$LFS/sources"
cd "$LFS/sources/bash-5.3"

./configure --prefix=/usr                      \
            --build=$(sh support/config.guess) \
            --host=$LFS_TGT                    \
            --without-bash-malloc

make

make DESTDIR=$LFS install

ln -sv bash $LFS/bin/sh


cd $LFS/sources
rm -rf bash-5.3


# 6.5. Coreutils-9.10 
echo "6.5. Coreutils-9.10 "
# read -p "Press [Enter] to continue..." -s

cd "$LFS/sources"
rm -rf "$LFS/sources/coreutils-9.10"
tar -xf "$LFS/sources/coreutils-9.10.tar.xz" -C "$LFS/sources"
cd "$LFS/sources/coreutils-9.10"

./configure --prefix=/usr                     \
            --host=$LFS_TGT                   \
            --build=$(build-aux/config.guess) \
            --enable-install-program=hostname \
            --enable-no-install-program=kill,uptime

make

make DESTDIR=$LFS install

mv -v $LFS/usr/bin/chroot              $LFS/usr/sbin
mkdir -pv $LFS/usr/share/man/man8
mv -v $LFS/usr/share/man/man1/chroot.1 $LFS/usr/share/man/man8/chroot.8
sed -i 's/"1"/"8"/'                    $LFS/usr/share/man/man8/chroot.8


cd $LFS/sources
rm -rf coreutils-9.10


# 6.6. Diffutils-3.12 
echo "6.6. Diffutils-3.12 "
# read -p "Press [Enter] to continue..." -s

cd "$LFS/sources"
rm -rf "$LFS/sources/diffutils-3.12"
tar -xf "$LFS/sources/diffutils-3.12.tar.xz" -C "$LFS/sources"
cd "$LFS/sources/diffutils-3.12"

./configure --prefix=/usr   \
            --host=$LFS_TGT \
            gl_cv_func_strcasecmp_works=y \
            --build=$(./build-aux/config.guess)

make

make DESTDIR=$LFS install


cd $LFS/sources
rm -rf diffutils-3.12


# 6.7. File-5.46 
echo "6.7. File-5.46 "
# read -p "Press [Enter] to continue..." -s

cd "$LFS/sources"
rm -rf "$LFS/sources/file-5.46"
tar -xf "$LFS/sources/file-5.46.tar.gz" -C "$LFS/sources"
cd "$LFS/sources/file-5.46"

mkdir build
pushd build
  ../configure --disable-bzlib      \
               --disable-libseccomp \
               --disable-xzlib      \
               --disable-zlib
  make
popd

./configure --prefix=/usr --host=$LFS_TGT --build=$(./config.guess)

make FILE_COMPILE=$(pwd)/build/src/file

make DESTDIR=$LFS install

rm -v $LFS/usr/lib/libmagic.la


cd $LFS/sources
rm -rf file-5.46


#  6.8. Findutils-4.10.0 
echo "6.8. Findutils-4.10.0 "
# read -p "Press [Enter] to continue..." -s

cd "$LFS/sources"
rm -rf "$LFS/sources/findutils-4.10.0"
tar -xf "$LFS/sources/findutils-4.10.0.tar.xz" -C "$LFS/sources"
cd "$LFS/sources/findutils-4.10.0"

./configure --prefix=/usr                   \
            --localstatedir=/var/lib/locate \
            --host=$LFS_TGT                 \
            --build=$(build-aux/config.guess)

make

make DESTDIR=$LFS install

cd $LFS/sources
rm -rf findutils-4.10.0


#  6.9. Gawk-5.3.2 
echo "6.9. Gawk-5.3.2 "
# read -p "Press [Enter] to continue..." -s

cd "$LFS/sources"
rm -rf "$LFS/sources/gawk-5.3.2"
tar -xf "$LFS/sources/gawk-5.3.2.tar.xz" -C "$LFS/sources"
cd "$LFS/sources/gawk-5.3.2"

sed -i 's/extras//' Makefile.in

./configure --prefix=/usr   \
            --host=$LFS_TGT \
            --build=$(build-aux/config.guess)

make

make DESTDIR=$LFS install

cd $LFS/sources
rm -rf gawk-5.3.2


# 6.10. Grep-3.12 
echo "6.10. Grep-3.12 "
# read -p "Press [Enter] to continue..." -s

cd "$LFS/sources"
rm -rf "$LFS/sources/grep-3.12"
tar -xf "$LFS/sources/grep-3.12.tar.xz" -C "$LFS/sources"
cd "$LFS/sources/grep-3.12"

./configure --prefix=/usr   \
            --host=$LFS_TGT \
            --build=$(build-aux/config.guess)

make

make DESTDIR=$LFS install


cd $LFS/sources
rm -rf grep-3.12


#  6.11. Gzip-1.14 
echo "6.11. Gzip-1.14 "
# read -p "Press [Enter] to continue..." -s

cd "$LFS/sources"
rm -rf "$LFS/sources/gzip-1.14"
tar -xf "$LFS/sources/gzip-1.14.tar.xz" -C "$LFS/sources"
cd "$LFS/sources/gzip-1.14"

./configure --prefix=/usr --host=$LFS_TGT

make

make DESTDIR=$LFS install


cd $LFS/sources
rm -rf gzip-1.14


#  6.12. Make-4.4.1 
echo "6.12. Make-4.4.1 "
# read -p "Press [Enter] to continue..." -s

cd "$LFS/sources"
rm -rf "$LFS/sources/make-4.4.1"
tar -xf "$LFS/sources/make-4.4.1.tar.gz" -C "$LFS/sources"
cd "$LFS/sources/make-4.4.1"

./configure --prefix=/usr   \
            --host=$LFS_TGT \
            --build=$(build-aux/config.guess)

make

make DESTDIR=$LFS install


cd $LFS/sources
rm -rf make-4.4.1


#  6.13. Patch-2.8 
echo "6.13. Patch-2.8 "
# read -p "Press [Enter] to continue..." -s

cd "$LFS/sources"
rm -rf "$LFS/sources/patch-2.8"
tar -xf "$LFS/sources/patch-2.8.tar.xz" -C "$LFS/sources"
cd "$LFS/sources/patch-2.8"

./configure --prefix=/usr   \
            --host=$LFS_TGT \
            --build=$(build-aux/config.guess)

make

make DESTDIR=$LFS install


cd $LFS/sources
rm -rf patch-2.8


#  6.14. Sed-4.9 
echo "6.14. Sed-4.9 "
# read -p "Press [Enter] to continue..." -s

cd "$LFS/sources"
rm -rf "$LFS/sources/sed-4.9"
tar -xf "$LFS/sources/sed-4.9.tar.xz" -C "$LFS/sources"
cd "$LFS/sources/sed-4.9"

./configure --prefix=/usr   \
            --host=$LFS_TGT \
            --build=$(build-aux/config.guess)

make

make DESTDIR=$LFS install


cd $LFS/sources
rm -rf sed-4.9


#  6.15. Tar-1.35
echo "6.15. Tar-1.35 "
# read -p "Press [Enter] to continue..." -s

cd "$LFS/sources"
rm -rf "$LFS/sources/tar-1.35"
tar -xf "$LFS/sources/tar-1.35.tar.xz" -C "$LFS/sources"
cd "$LFS/sources/tar-1.35"

./configure --prefix=/usr   \
            --host=$LFS_TGT \
            --build=$(build-aux/config.guess)

make

make DESTDIR=$LFS install


cd $LFS/sources
rm -rf tar-1.35


#  6.16. Xz-5.8.2 
echo "6.16. Xz-5.8.2 "
# read -p "Press [Enter] to continue..." -s

cd "$LFS/sources"
rm -rf "$LFS/sources/xz-5.8.2"
tar -xf "$LFS/sources/xz-5.8.2.tar.xz" -C "$LFS/sources"
cd "$LFS/sources/xz-5.8.2"

./configure --prefix=/usr                     \
            --host=$LFS_TGT                   \
            --build=$(build-aux/config.guess) \
            --disable-static                  \
            --docdir=/usr/share/doc/xz-5.8.2

make

make DESTDIR=$LFS install

rm -v $LFS/usr/lib/liblzma.la


cd $LFS/sources
rm -rf xz-5.8.2


#  6.17. Binutils-2.46.0 - Pass 2 
echo "6.17. Binutils-2.46.0 - Pass 2 "
# read -p "Press [Enter] to continue..." -s

cd "$LFS/sources"
rm -rf "$LFS/sources/binutils-2.46.0"
tar -xf "$LFS/sources/binutils-2.46.0.tar.xz" -C "$LFS/sources"
cd "$LFS/sources/binutils-2.46.0"

sed '6031s/$add_dir//' -i ltmain.sh

mkdir -v build
cd       build

../configure                   \
    --prefix=/usr              \
    --build=$(../config.guess) \
    --host=$LFS_TGT            \
    --disable-nls              \
    --enable-shared            \
    --enable-gprofng=no        \
    --disable-werror           \
    --enable-64-bit-bfd        \
    --enable-new-dtags         \
    --enable-default-hash-style=gnu

make

make DESTDIR=$LFS install

rm -v $LFS/usr/lib/lib{bfd,ctf,ctf-nobfd,opcodes,sframe}.{a,la}


cd $LFS/sources
rm -rf binutils-2.46.0


# 6.18. GCC-15.2.0 - Pass 2 
echo "6.18. GCC-15.2.0 - Pass 2 "
# read -p "Press [Enter] to continue..." -s

cd "$LFS/sources"
rm -rf "$LFS/sources/gcc-15.2.0"
tar -xf "$LFS/sources/gcc-15.2.0.tar.xz" -C "$LFS/sources"
cd "$LFS/sources/gcc-15.2.0"

tar -xf ../mpfr-4.2.2.tar.xz
mv -v mpfr-4.2.2 mpfr
tar -xf ../gmp-6.3.0.tar.xz
mv -v gmp-6.3.0 gmp
tar -xf ../mpc-1.3.1.tar.gz
mv -v mpc-1.3.1 mpc

case $(uname -m) in
  x86_64)
    sed -e '/m64=/s/lib64/lib/' \
        -i.orig gcc/config/i386/t-linux64
  ;;
esac

sed '/thread_header =/s/@.*@/gthr-posix.h/' \
    -i libgcc/Makefile.in libstdc++-v3/include/Makefile.in

mkdir -v build
cd       build

../configure                   \
    --build=$(../config.guess) \
    --host=$LFS_TGT            \
    --target=$LFS_TGT          \
    --prefix=/usr              \
    --with-build-sysroot=$LFS  \
    --enable-default-pie       \
    --enable-default-ssp       \
    --disable-nls              \
    --disable-multilib         \
    --disable-libatomic        \
    --disable-libgomp          \
    --disable-libquadmath      \
    --disable-libsanitizer     \
    --disable-libssp           \
    --disable-libvtv           \
    --enable-languages=c,c++   \
    LDFLAGS_FOR_TARGET=-L$PWD/$LFS_TGT/libgcc

make

make DESTDIR=$LFS install

ln -sv gcc $LFS/usr/bin/cc


cd $LFS/sources
rm -rf gcc-15.2.0


echo "All done! You can now proceed to Chapter 6."

