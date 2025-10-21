apt install nfs-client
nano /etc/fstab
172.19.3.254:/mnt/nfs /mnt/nfs nfs nfsvers=3 0 0 
systemctl daemon-reload
mkdir /mnt/nfs
mount /mnt/nfs
ls /mnt/nfs
egrep '^flags.*(vmx|svm)' /proc/cpuinfo >/dev/null && echo OK || echo ko
apt install qemu-kvm libvirt-clients libvirt-daemon-system bridge-utils virtinst libvirt-daemon 
lsmod | grep kvm
nano /etc/default/libvirtd
systemctl start libvirtd
virsh -c qemu:/// system list
virsh -c qemu:///system list
qemu-img create -b disk.qcow2 -f qcow2 reldisk.qcow2
qemu-img create -f qcow2 disk.qcow2 20G
qemu-img create -b disk.qcow2 -f qcow2 reldisk.qcow2 
ls -l /mnt/nfs
nano /etc/hosts
ip a
nano /etc/hosts
clear
hostnamectl set-hostname machine1
reboot
apt install bridge-utils 
brctl addbr br0
reboot
azerty
apt install qemu-kvm libvirt-clients libvirt-daemon-system bridge-utils virtinst
lsmod | grep kvm
systemctl enable libvirtd.service
systemctl restart libvirtd.service
virsh -c qemu:///system list
qemu-img create -f qcow2 disk.qcow2 20G
qemu-img create -f qcow2 -b disk.qcow2 reldisk.qcow2
Déclaration de l'interface physique
auto eth0
iface eth0 inet manual

Déclaration du bridge
exit
Déclaration de l'interface physique
auto eth0
iface eth0 inet manual

Déclaration du bridge
exit
auto br0
déclaration du bridge
nano /etc/network/interfaces
systemctl restart networking
systemctl status networking.service
nano /etc/network/interfaces
systemctl restard networking
systemctl restart networking
systemctl disable NetworkManager
systemctl stop NetworkManager
nano /etc/network/interfaces
systemctl start NetworkManager
systemctl enable NetworkManager
nano /etc/network/interfaces
sudo su-
sudo su -
apt install bridge-utils
brctl addbr br0 
reboot
nano /etc/network/interfaces
systemctl restart networking
sudo su-
sudo su -
usermod -aG libvirt user
reboot
virt-install
virt-install --os-variant debian11 --connect qemu:///system --name vm10 --ram 512 --vcpus 2 --disk path=/mnt/nfs/disk.qcow2,size=12,format=qcow2 --cdrom /mnt/nfs/ISO/ubuntu-11.04-server-amd64.iso --os-type linux --network bridge=br0 --graphics vnc --noautoconsole --accelerate --hvm
ls -l /mnt/nfs/ISO
ls -l /mnt/nfs/IMAGES
virt-install --os-variant debian12 --connect qemu:///system --name vm10 --ram 512 --vcpus 2 --disk path=/mnt/nfs/disk.qcow2,size=12,format=qcow2 --cdrom /mnt/nfs/IMAGES/debian-13.1.0-amd64-netinst.iso --os-type linux --network bridge=br0 --graphics vnc --noautoconsole --accelerate --hvm
virt-install --osinfo list
[200~virt-install --os-variant debian11 --connect qemu:///system --name vm10 --ram 512 --vcpus 2 --disk path=/mnt/nfs/disk.qcow2,size=12,format=qcow2 --cdrom /mnt/nfs/IMAGES/debian-13.1.0-amd64-netinst.iso --os-type linux --network bridge=br0 --graphics vnc --noautoconsole --accelerate --hvm~
virt-install --os-variant debian11 --connect qemu:///system --name vm10 --ram 512 --vcpus 2 --disk path=/mnt/nfs/disk.qcow2,size=12,format=qcow2 --cdrom /mnt/nfs/IMAGES/debian-13.1.0-amd64-netinst.iso --os-type linux --network bridge=br0 --graphics vnc --noautoconsole --accelerate --hvm
virt-install --os-variant debian11 --connect qemu:///system --name vm10 --ram 512 --vcpus 2 --disk path=/mnt/nfs/disk.qcow2,size=12,format=qcow2 --cdrom /mnt/nfs/IMAGES/debian-13.1.0-amd64-netinst.iso --os-type linux --network bridge=br0 --graphics vnc --noautoconsole --accelerate --hvm
virt-install--connect qemu:///system -n vm10 -r 512 --vcpus=2 -f disk qcow2 -s 12 -c /mnt/nfs/IOS/ubuntu-11.04-server-amd64.iso --vnc --noautoconsole --os-type linux --accelerate --network=bridge:br0 --hvm
virt-install --connect qemu:///system -n vm10 -r 512 --vcpus=2 -f disk qcow2 -s 12 -c /mnt/nfs/IOS/ubuntu-11.04-server-amd64.iso --vnc --noautoconsole --os-type linux --accelerate --network=bridge:br0 --hvm
virt-install --connect qemu:///system -n vm10 -r 512 --vcpus=2 -f disk.qcow2 -s 12 -c /mnt/nfs/IOS/ubuntu-11.04-server-amd64.iso --vnc --noautoconsole --os-type linux --accelerate --network=bridge:br0 --hvm
virqh -c qemu:///system list
virsh -c qemu:///system list
virsh -c qemu:///system dumpxml vm10 | grep "graphics type='vnc'"
ip a
nano /etc/network/interfaces
nano /etc/network/interfaces
virt-install --os-variant debian11 --connect qemu:///system --name vm10 --ram 512 --vcpus 2 --disk path=/mnt/nfs/disk.qcow2,size=12,format=qcow2 --cdrom /mnt/nfs/IMAGES/debian-13.1.0-amd64-netinst.iso --os-type linux --network bridge=br0 --graphics vnc --noautoconsole --accelerate --hvm
ls -l /mnt/nfs
virt-install
ip a
ping 172.19.3.254
umont -l /mnt/nfs
umount -l /mnt/nfs
mount /mnt/nfs
virt-install     --connect qemu:///system     --name vm10     --ram 512     --vcpus 2     --disk path=disk.qcow2,size=12,format=qcow2     --cdrom /mnt/nfs/ISO/ubuntu-11.04-server-amd64.iso     --os-type linux     --network bridge=br0     --graphics vnc     --noautoconsole     --accelerate     --hvm
ls -l /mnt/nfs/ISO/ubuntu-11.04-server-amd64.iso
ls -l /mnt/nfs/ISO/
# Nécessite de connaître le chemin exact de l'ISO sur votre NFS.
# Le chemin /var/lib/libvirt/images est le pool de stockage par défaut.
sudo cp /mnt/nfs/ISO/ubuntu-11.04-server-amd64.iso /var/lib/libvirt/images/
sudo cp /mnt/nfs/ISO/ubuntu-11.04-server-amd64.iso /var/lib/libvirt/images/
ls -l /mnt/nfs/
ls -l /mnt/nfs/IMAGES/
virt-install     --connect qemu:///system     --name vm10     --ram 512     --vcpus 2     --disk path=disk.qcow2,size=12,format=qcow2     --cdrom /mnt/nfs/IMAGES/debian-13.1.0-amd64-netinst.iso     --network bridge=br0     --graphics vnc     --noautoconsole     --accelerate     --hvm
virt-install --connect qemu:///system -n vm10 -r 512 --vcpus=2 -f disk.qcow2 -s 12 -c /mnt/nfs/IOS/ubuntu-11.04-server-amd64.iso --vnc --noautoconsole --os-type linux --accelerate --network=bridge:br0 --hvm 
 
virt-install   --connect qemu:///system   --name vm10   --memory 512   --vcpus 2   --disk path=/var/lib/libvirt/images/disk.qcow2,size=12,format=qcow2   --cdrom /mnt/nfs/IMAGES/debian-13.1.0-amd64-netinst.iso   --vnc   --noautoconsole   --accelerate   --network bridge=br0   --hvm   --osinfo detect=on
virsh --connect qemu:///system start vm10
nano /etc/network/interfaces
apt install bridge-utils
brctl addbr br0
nano /etc/network/interfaces
brctl addbr br0
reboot
apt update
apt install gcc libvirt-dev
cp -r /mnt/nfs/EXO/exo-libvirt ~/
cd ~/exo-libvirt
./compile.sh
ls -l ~/exo-libvirt
hostname
sudo nano /etc/hosts
ping machine1
sudo nano /etc/hosts
sudo nano /etc/hosts
ssh-keygen -t rsa -b 4096
ssh-copy-id root@machine1
hostnamectl set-hostname machine2
nano /etc/network/interfaces
apt-get install gcc libvirt-dev
compile.sh
nano /etc/network/interfaces
sudo nano /etc/hosts
ssh keygen
ssh-keygen
ssh-copy-id -i
ssh-copy-id -i /root/.ssh/id_rsa.pub root@172.19.4.11
ssh-copy-id -i /root/.ssh/id_rsa.pub user@172.19.4.11
user@172.19.4.11
ssh root@172.19.4.11
ssh user@172.19.4.11
systemctl restart NetworkManager
ip a
sudo apt update
sudo apt install git build-essential cmake python3 python3-pip -y
# Clone llama.cpp
git clone https://github.com/ggml-org/llama.cpp
cd llama.cpp
# Compile
make
[200~import openai
client = ...
response = client.chat.completions.create(...)
~sudo apt install python3-pip -y
pip install openai
nano question_B.py
python3 question_B.py
python3 question_B.py
python3 -m ensurepip --upgrade
apt update
apt install python3-pip -y
pip3 --version
python3 -m pip --version
pip install openai
cd ~/llama.cpp
python3 question_B.py
which pip3
which pip3
pip3 install openai
python3 -m pip show openai
apt update
apt install python3-pip python3-venv -y
python3 -m pip install --upgrade pip setuptools wheel
python3 -m pip install openai
python3 -m pip install openai --break-system-packages
python3 -m pip show openai
cd ~/llama.cpp
python3 question_B.py
brew install llama.cpp
llama-cli --hf-repo ggml-org/tiny-llamas --hf-file stories15M-q4_0.gguf -n 400 -p "Once opon a time"
cd ~/llama.cpp
ls
make
sudo apt update
sudo apt install -y cmake g++ build-essential git
cd ~/llama.cpp
mkdir build
cd build
cmake ..
cmake --build . --config Release
./bin/llama-cli
./bin/main
cat /root/llama.cpp/build/CMakeFiles/CMakeOutput.log | tail -n 20
sudo apt update
sudo apt install -y cmake build-essential g++ git libopenblas-dev libssl-dev
cd ~/llama.cpp
rm -rf build
mkdir build
cd build
cmake ..
sudo apt update
sudo apt install -y libcurl4-openssl-dev
cd ~/llama.cpp/build
cmake ..
cmake --build . --config Release
cmake --build . --config Release
[100%] Built target llama-cli
ls bin/
./bin/llama-cli -h
ls ../models
../build/bin/llama-cli -m ../models/phi-2.Q4_K_M.gguf -p "Hello! How are you today?"
ls ../
cd ../models
wget https://huggingface.co/abacaj/phi-2-GGUF/resolve/main/phi-2.Q4_K_M.gguf -O phi-2.Q4_K_M.gguf
ls -lh
cd ../models
wget https://huggingface.co/abacaj/phi-2-GGUF/resolve/main/phi-2.Q4_K_M.gguf -O phi-2.Q4_K_M.gguf
cd ~/llama.cpp/models
wget https://huggingface.co/TheBloke/TinyLlama-1.1B-Chat-v1.0-GGUF/resolve/main/tinyllama-1.1b-chat-v1.0.Q4_K_M.gguf -O tinyllama.Q4_K_M.gguf
cd ~/llama.cpp/build
./bin/llama-cli -m ../models/tinyllama.Q4_K_M.gguf -p "Hello! How are you today?"
import subprocess
# Commande pour exécuter llama.cpp avec ton modèle
cmd = [
    "./build/bin/llama-cli",
    "-m", "./models/tinyllama.Q4_K_M.gguf",
    "-p", "Hello! Can you tell me a joke?"
]
# Exécute et affiche la sortie
result = subprocess.run(cmd, capture_output=True, text=True)
print(result.stdout)
nano ~/llama.cpp/question_B.py
cd ~/llama.cpp
python3 question_B.py
cd ~/llama.cpp
python3 question_B.py
ls ./models
ls
./build/bin/llama-cli -m ./models/tinyllama.Q4_K_M.gguf -p "Hello! How are you today?"
nano ~/llama.cpp/question_B.py
python3 ~/llama.cpp/question_B.py
nano ~/llama.cpp/question_B.py
python3 ~/llama.cpp/question_B.py
export OPENAI_API_KEY="sk-your-real-key-here"
python3 ~/llama.cpp/question_B.py
python3 question_B.py
nano ~/llama.cpp/question_B.py
python3 question_B.py
nano ~/llama.cpp/question_D.py
python3 ~/llama.cpp/question_D.py
lmstudio
ls /opt
ls ~/Downloads
ls ~/Téléchargements
find / -iname "*lmstudio*" 2>/dev/null
cd ~/Downloads || mkdir ~/Downloads && cd ~/Downloads
wget https://releases.lmstudio.ai/linux/latest -O lmstudio.AppImage
chmod +x lmstudio.AppImage
./lmstudio.AppImage
sudo mv lmstudio.AppImage /usr/local/bin/lmstudio
sudo chmod +x /usr/local/bin/lmstudio
lmstudio
echo $XDG_CURRENT_DESKTOP
exit
sudo apt install ./code_1.105.1-1760482543_amd64.deb
sudo apt install /home/user/Téléchargements/code_1.105.1-1760482543_amd64.deb
