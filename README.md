# pyjj
windows下使用微软拼音模拟拼音加加输入法

### 说明
	拼音加加不再支持win10、win11，微软拼音支持双拼，但是不支持拼音加加，且拼音加加的一些好的输入习惯无法再微软拼音上使用，如：
1. 左右shift键，输入候选2、3字
2. 快捷特殊符号输入，如数学符号，输入sxfh，显示＋－＜等等。
### 解决微软拼音模拟拼音加加
#### 1.在win10、win11导入注册表文件，实现微软双拼支持拼音加加键位。
1. 新建文本文件，修改扩展名为".reg";
2. 修改文件内容如下：
```
[HKEY_CURRENT_USER\Software\Microsoft\InputMethod\Settings\CHS]
"Enable Double Pinyin"=dword:00000001
"UserDefinedDoublePinyinScheme0"="拼音加加*1*^*uivsfgdwrtqbjhkmlqynypbxchxvzov;"
"DoublePinyinScheme"=dword:0000000a
```
3. 保存后，双击导入注册表内容。
#### 2.使用AutoHotKey解决左右shift选择获选2、3字
1. 安装AutoHotKey2.0
2. 下载脚本input_shift.ahk
3. 用AutoHotKey编译input_shift.ahk生成exe文件
4. 下载UiAccss目录下文件，运行EnableUIAccess_launch.ahk脚本，对上述生成的exe文件进行签名，输入文件名**input_shift.exe**，生产签名文件。
5. 在安装windows电脑C盘**C:\Program Files**目录，新建文件夹**C:\Program Files\pyjj_input**，将签名后的**input_shift.exe**文件copy到该目录
6. 右键单击签名后的**input_shift.exe**文件，选择**创建快捷方式**，将快捷方式copy到**C:\ProgramData\Microsoft\Windows\Start Menu\Programs\Startup**目录
#### 3.导入拼音加加特殊字符词库
1. 按**win+X**，打开windows的设置
2. 在**时间和语言＞语言和区域＞微软拼音输入法＞词库和自学习**，点击**用户定义的短语**下的开始使用，并点击**添加和编辑自定义短语**，导入**微软拼音自定义短语导入库UserDefinedPhrase.dat**文件
#### 4.重启电脑