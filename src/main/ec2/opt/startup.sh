                                                                     /opt/startup.sh                                                                                                                          Modified  
#!/bin/bash

/usr/sbin/mkfs.xfs /dev/nvme1n1
mkdir -p /home/ec2-user/nvme
mount /dev/nvme1n1 /home/ec2-user/nvme
/usr/bin/chown ec2-user:ec2-user /home/ec2-user/nvme

/usr/bin/aws s3 cp  s3://solr-demo-220851193523-us-east-2-an/solr_demo_disk/disk.tgz /home/ec2-user/nvme
cd /home/ec2-user/nvme
/usr/bin/tar xzvf disk.tgz
rm disk.tgz


ZK_PROC=$(lsof -i -n -P | grep LIST | grep 2181 | awk '{ print$2 }')

if [ -z "$ZK_PROC" ]; then
  echo "Starting Zookeeper at $(date)"
  sudo -u ec2-user /home/ec2-user/nvme/apache-zookeeper-3.9.5-bin/bin/zkServer.sh start
  ZK_PROC=$(lsof -i -n -P | grep LIST | grep 2181 | awk '{ print$2 }')
fi

S1_PROC=$(lsof -i -n -P | grep LIST | grep 8981 | awk '{ print$2 }')

if [ -n "$ZK_PROC" ] && [ -z "$S1_PROC" ]; then
  echo "Starting Solr # 1 at $(date)"
  sudo -u ec2-user /home/ec2-user/nvme/eub-test7/solr-9.8.1-SNAPSHOT/bin/solr -z localhost:2181/solr__home_gus_projects_gus-asf_solr_testing_eub-test7 -c -p 8981 --solr-home /home/ec2-user/nvme/eub-test7/n1 -m 2g
fi

S2_PROC=$(lsof -i -n -P | grep LIST | grep 8982 | awk '{ print$2 }')

if [ -n "$ZK_PROC" ] && [ -z "$S2_PROC" ]; then
  echo "Starting Solr # 2 at $(date)"
  sudo -u ec2-user /home/ec2-user/nvme/eub-test7/solr-9.8.1-SNAPSHOT/bin/solr -z localhost:2181/solr__home_gus_projects_gus-asf_solr_testing_eub-test7 -c -p 8982 --solr-home /home/ec2-user/nvme/eub-test7/n2 -m 2g
fi

S3_PROC=$(lsof -i -n -P | grep LIST | grep 8983 | awk '{ print$2 }')

if [ -n "$ZK_PROC" ] && [ -z "$S3_PROC" ]; then
  echo "Starting Solr # 3 at $(date)"
  sudo -u ec2-user /home/ec2-user/nvme/eub-test7/solr-9.8.1-SNAPSHOT/bin/solr -z localhost:2181/solr__home_gus_projects_gus-asf_solr_testing_eub-test7 -c -p 8983 --solr-home /home/ec2-user/nvme/eub-test7/n3 -m 2g
fi

S4_PROC=$(lsof -i -n -P | grep LIST | grep 8984 | awk '{ print$2 }')

if [ -n "$ZK_PROC" ] && [ -z "$S4_PROC" ]; then
  echo "Starting Solr # 1 at $(date)"
  sudo -u ec2-user /home/ec2-user/nvme/eub-test7/solr-9.8.1-SNAPSHOT/bin/solr -z localhost:2181/solr__home_gus_projects_gus-asf_solr_testing_eub-test7 -c -p 8984 --solr-home /home/ec2-user/nvme/eub-test7/n4 -m 2g
fi













