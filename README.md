# 星露谷主题电子婚礼请柬

## 新人信息
- 新郎：苗龙辉
- 新娘：张熠颖
- 日期：2026年9月5日 中午12:00
- 地点：金龙大酒店（河南省郑州市新郑市龙湖镇龙湖大道）

## 文件结构
```
stardew_wedding_invitation/
├── index.html              # 主页面
├── yyue.mp3                # 背景音乐
└── template_assets/        # 资源文件
    ├── fusion-pixel.woff2  # 像素字体
    ├── hero-mountains.webp # 首页背景
    ├── marriage-scene.webp # 婚礼场景
    ├── pelican-town.webp   # 鹈鹕镇地图
    ├── main.js             # 主脚本
    ├── rsvp-client.js      # RSVP客户端
    ├── rsvp-config.css     # RSVP样式
    └── rsvp-config.js      # RSVP配置
```

## 功能特性
- 🎮 星露谷像素风格主题
- 🔒 滚动锁定（点击"开启邀请函"后才能向下滑动）
- ✨ 滚动浮现动画
- 🎵 背景音乐（yyue.mp3）
- 🗺️ 地图导航
- 📝 RSVP赴约信息填写

---

## 上传到云端的方法

### 方法一：GitHub Pages（推荐，免费稳定）

#### 前置准备
1. 注册 GitHub 账号：https://github.com
2. 安装 Git：https://git-scm.com/downloads

#### 上传步骤
1. 在 GitHub 上创建新仓库（New repository），仓库名例如 `wedding-invitation`
2. 打开命令行（CMD或PowerShell），进入项目文件夹：
   ```bash
   cd D:\project\stardew_wedding_invitation
   ```
3. 初始化 Git 仓库并上传：
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin https://github.com/你的用户名/wedding-invitation.git
   git push -u origin main
   ```
4. 开启 GitHub Pages：
   - 进入仓库页面 → Settings → Pages
   - Source 选择 `Deploy from a branch`
   - Branch 选择 `main`，文件夹选择 `/ (root)`
   - 点击 Save
5. 等待1-2分钟，访问地址：`https://你的用户名.github.io/wedding-invitation/`

---

### 方法二：Netlify（最简单，拖拽上传）

#### 上传步骤
1. 访问 Netlify：https://app.netlify.com/drop
2. 直接把 `stardew_wedding_invitation` 文件夹拖到网页上
3. 等待上传完成，自动生成访问链接
4. （可选）注册账号后可以自定义域名

**优点**：无需安装Git，无需写命令，拖拽即可

---

### 方法三：Vercel（速度快，国内访问较好）

#### 上传步骤
1. 访问 Vercel：https://vercel.com
2. 用 GitHub 账号登录
3. 点击 "Add New..." → "Project"
4. 导入你的 GitHub 仓库
5. 点击 "Deploy"，等待部署完成
6. 访问地址：`https://项目名.vercel.app`

---

### 方法四：Gitee Pages（国内访问最快）

#### 上传步骤
1. 注册 Gitee 账号：https://gitee.com
2. 创建新仓库，仓库名例如 `wedding-invitation`
3. 上传所有文件（可以用网页上传或Git命令）
4. 进入仓库 → 服务 → Gitee Pages
5. 选择 `master` 分支，点击启动
6. 访问地址：`https://你的用户名.gitee.io/wedding-invitation/`

**优点**：国内访问速度快，无需翻墙

---

### 方法五：Cloudflare Pages（免费，全球CDN）

#### 上传步骤
1. 访问 Cloudflare Pages：https://pages.cloudflare.com
2. 用邮箱注册账号
3. 点击 "Create a project" → "Direct Upload"
4. 上传 `stardew_wedding_invitation` 文件夹
5. 点击 "Deploy site"
6. 访问地址：`https://项目名.pages.dev`

---

## 注意事项

1. **背景音乐**：`yyue.mp3` 必须与 `index.html` 在同一目录下
2. **资源路径**：所有资源使用相对路径，上传后无需修改
3. **RSVP功能**：赴约信息存储在浏览器本地（localStorage），不会上传到服务器
4. **移动端适配**：请柬已适配手机屏幕，建议在手机上打开体验最佳
5. **分享链接**：上传成功后，把链接分享给亲友即可

## 本地预览
直接双击 `index.html` 即可在浏览器中预览效果。

---

## 技术栈
- HTML5 + CSS3 + JavaScript
- 像素字体（fusion-pixel.woff2）
- WebP 图片格式
- IntersectionObserver 滚动动画
- LocalStorage 数据存储
