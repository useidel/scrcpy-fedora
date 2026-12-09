#!/usr/bin/bash -x 

PATH=/usr/bin:/usr/sbin/
export PATH

# This will setup the needed directory structure to build RPM packages
# please note that this will not happen in the $GITHUB_WORKSPACE 
# but in the RPMBUILD space instead
rpmdev-setuptree

# Get the version from the SPEC file
MYVER=`grep ^Version scrcpy.spec |awk '{print $2}'`

# copy the also needed patch file(s) to the RPMBUILD space
# again this is different from the $GITHUB_WORKSPACE
###cp *.patch /github/home/rpmbuild/SOURCES

# Now download the sources to the corresponding RPMBUILD directory
cp scrcpy.spec /github/home/rpmbuild/SPECS
cd /github/home/rpmbuild/SOURCES
spectool -g -R /github/home/rpmbuild/SPECS/scrcpy.spec


