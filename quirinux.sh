./01_install_dependencies.sh  
./02_get_sources.sh  
./03_make_desk.sh  
./04_make_server.sh
mkdir debs
mv build.desk/tupitube_0.2.24-1_amd64.deb debs
mv build.desk/tupitube-data_0.2.24-1_all.deb debs
mv build.server/tupitube-server_1.0-1_amd64.deb debs
echo ""
echo "*********************************************"
echo ""
echo "ls -al debs"
ls -al debs

