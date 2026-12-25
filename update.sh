#! /usr/bin/env bash
set -uvx
set -e
cd "$(dirname "$0")"
cwd=`pwd`
ts=`date "+%Y.%m%d.%H%M.%S"`

cd $cwd
rm -rf src
mkdir src

cd $cwd
rm -rf tmp
mkdir tmp

cd $cwd/tmp

git clone --recursive https://github.com/nuget-pkg/PlainObjectInterface
cp -rv PlainObjectInterface/Latest/PlainObjectInterface $cwd/src/

git clone --recursive https://github.com/nuget-pkg/CommonJsonInterface
cp -rv CommonJsonInterface/CommonJsonInterface $cwd/src/

#git clone --recursive https://github.com/nuget-pkg/PlainObjectConverter
#cp -rv PlainObjectConverter/PlainObjectConverter $cwd/src/

#git clone --recursive https://github.com/nuget-pkg/JsoncParser
#cp -rv JsoncParser/JsoncParser $cwd/src/

#git clone --recursive https://github.com/nuget-pkg/EasyObject
#cp -rv EasyObject/EasyObject $cwd/src/

git clone --recursive https://github.com/nuget-pkg/CoreParser
cp -rv CoreParser/CoreParser $cwd/src/

git clone --recursive https://github.com/nuget-pkg/CoreObject
cp -rv CoreObject/CoreObject $cwd/src/

git clone --recursive https://github.com/nuget-pkg/Internals
mkdir -p $cwd/src/Internals
cp -rv Internals/*.cs $cwd/src/Internals/

git clone --recursive https://github.com/nuget-pkg/HyperOperatingSystem
mkdir -p $cwd/src/Internals
cp -rv HyperOperatingSystem/HyperOperatingSystem $cwd/src/

cd $cwd
rm -rf tmp

cd $cwd/src
find . -name "*.csproj" -exec rm -rf {} +
