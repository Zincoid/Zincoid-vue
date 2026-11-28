# Zincoid

个人站点前端：Vue 3 单页应用，对接独立后端服务（REST API `/api`、文件 `/uploads`、缩略图 `/thumbnails`，文章正文由后端渲染为 HTML）。线上地址：[zincoid.online](https://zincoid.online)。

## 技术栈

Vue 3 `<script setup>` · Vite · Vue Router · Pinia · Axios · ECharts · highlight.js · marked

纯 JavaScript，无 TypeScript、无测试与 lint 配置。

## 功能

- 文章：列表、详情、Markdown 编辑器、代码高亮与行号
- 动态与评论：@ 提及、点赞、图片查看
- 仓库展示、成员、聊天
- 个人中心与后台管理（用户、数据、系统设置等）
- 中英双语、明暗主题、音乐播放器、版本更新检测

## 开发

```bash
npm install
npm run dev   # http://localhost:3000，需后端运行在 localhost:8080
```

开发服务器将 `/api`、`/uploads`、`/thumbnails` 代理到 `http://localhost:8080`。

## 构建

```bash
npm run build     # 产物输出到 dist/
npm run preview   # 本地预览构建结果
```

## 部署

```powershell
powershell -File deploy.ps1
```

前置条件：`~/.ssh/config` 中已配置 `zn-server` 免密登录。脚本会构建、打包并上传至服务器 `/home/zincoid/nginx/dist/zincoid`，解压后重载 nginx。

## 目录结构

```
src/
├── api/          # axios 实例与各业务接口封装
├── views/        # 路由页面（懒加载）
├── components/   # 通用组件
├── composables/  # 组合式函数（i18n、toast、confirm 等）
├── stores/       # Pinia：auth / theme / locale
├── locales/      # 中英文案
├── styles/       # 设计令牌与全局样式
├── router/       # 路由与守卫
└── utils/        # 工具函数
```
