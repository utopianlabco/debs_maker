cd build.desk
./desk_deb_maker.sh
cd ..
echo ""
echo "============================================"
echo ""
ls -al build.desk/tupitube_0.2.24-1_amd64.deb
ls -al build.desk/tupitube-data_0.2.24-1_all.deb
dpkg -i build.desk/tupitube_0.2.24-1_amd64.deb
dpkg -i build.desk/tupitube-data_0.2.24-1_all.deb
