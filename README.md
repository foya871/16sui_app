
<img width="354" height="723" alt="image" src="https://github.com/user-attachments/assets/29304bdc-d63b-447c-99de-7771e80a12c0" />
<img width="342" height="693" alt="image" src="https://github.com/user-attachments/assets/3344a8d2-2178-47bd-9b3c-58283038096f" />

<img width="366" height="713" alt="image" src="https://github.com/user-attachments/assets/12ccfede-148f-4fed-8dd1-9287f7681fb4" />

<img width="364" height="719" alt="image" src="https://github.com/user-attachments/assets/07bc8deb-c099-49d9-ad8b-0f6e58875dcf" />
<img width="364" height="719" alt="image" src="https://github.com/user-attachments/assets/c777fd9b-c596-484e-b15e-5c2dd993821d" />
<img width="355" height="764" alt="image" src="https://github.com/user-attachments/assets/1d760eb3-e575-4f3a-9b29-39bf30316a14" />

<!--
 * @Author: wangdazhuang
 * @Date: 2024-09-27 20:48:32
 * @LastEditTime: 2025-02-18 09:25:22
 * @LastEditors: wangdazhuang
 * @Description:
 * @FilePath: /years_old_16/README.md
-->



cd 到当前路径
flutter pub get
dart run build_runner watch --delete-conflicting-outputs

cd scripts 
sh auto_assets.sh


然后再 flutter run

当在 ios 设备或者模拟器上 run 不起来的时候 cd 到 ios 目录下 并运行 pod install 命令，
如果还是运行不起来的话，cd 到 ios 目录下 删除 Podfile.lock 然后再运行 pod install

关于在 web 上运行调试的注意事项:

lib > src > http 目录下的两个文件

1.porxy.dart

/前端页面访问本地域名 将这里改成自己的本地 IP 地址
const String localHost = '192.168.1.248';

/// 要访问的服务端 api 地址
String realHttpURL = '<http://118.107.45.22:9754>';

2.environment_service

kbaseAPI 改成自己的本地 IP+代理端口号：

<http://192.168.1.248:5271>

3.运行 dart run porxy.dart 然后再启动 web 调试

清理缓存

```.sh
dart run build_runner clean
```

只执行一次构建并删除冲突的文件

```.sh
dart run build_runner build --delete-conflicting-outputs --verbose

```

持续监控文件变化并自动重新生成

```.sh
model报错的情况下 ，请运行这个命令：
dart run build_runner watch --delete-conflicting-outputs --verbose
```

报错图片路径找不到的话 可以运行 scripts 文件下的 auto_assets.sh 脚本

./fast_auto_assets.sh
fvm flutter pub run build_runner build --delete-conflicting-outputs
