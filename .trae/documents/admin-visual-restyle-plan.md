# 后台管理端「暖白杏橙」视觉改造计划

## 一、目标与边界

将 `admin/`（Vue 3 + Element Plus 后台）从默认 RuoYi 蓝色 / 深色侧边栏风格，改造为与 `frontend/`（UniApp 微信小程序）一致的**暖白杏橙 · 简约清新**风格。

**硬性约束（用户要求）**

- 只改样式：不修改任何业务逻辑、接口、路由、权限、事件、`template` 结构。
- 允许改动的非 CSS 内容仅限「主题默认值」：`settings.js` 的默认侧边栏主题、`settings` store 的默认主题色、设置面板的预置色板。
- 深色模式、主题色选择、深色侧边栏切换能力全部保留。
- 不迁移浏览器里已保存的 `layout-setting`（避免覆盖用户已保存的偏好）；如有旧配置，通过「布局设置 → 重置配置」即可看到新默认风格。
- `views/lock.vue`（独立锁屏页）、`views/error/*`（404/401 插画页）不属于本次范围，保持原样。

## 二、现状分析（已核实）

| 项 | 现状 | 位置 |
| --- | --- | --- |
| 主题色 | `#409EFF`，运行时由 `handleThemeStyle()` 写到 `documentElement` 内联变量 | `admin/src/store/modules/settings.js`、`admin/src/utils/theme.js`、`admin/src/App.vue` |
| 默认侧边栏 | `theme-dark`（`#1a1f2e` 深色） | `admin/src/settings.js` |
| 菜单/Logo 颜色 | 由 `variables.module.scss` 的 `:export` 导出给组件 | `Sidebar/index.vue`、`Sidebar/Logo.vue` |
| 页签 | 组件内 CSS 变量 + 激活项内联 `theme` 背景色 | `TagsView/index.vue`、`tagActiveStyle()` |
| 全局样式入口 | `index.scss` → `element-ui.scss` / `sidebar.scss` / `common.scss` / `btn.scss`，在 `main.js` 中晚于 Element Plus CSS 引入，可覆盖组件变量 | `admin/src/main.js`、`admin/src/assets/styles/` |
| 小程序设计令牌 | 暖白杏橙完整令牌 | `frontend/uni.scss`（`$brand-primary` 等） |

小程序令牌（本次直接复用）：

- 品牌色：`#FCB857` / 深 `#E9A23C` / 墨 `#8A5A12` / 浅底 `#FFF4E1`
- 背景：页面 `#FAF8F4`、卡片 `#FFFFFF`、次级底 `#F7F3EC`、hover `#F2EDE4`
- 文字：主 `#2E2A24`、次 `#6E675D`、三级 `#A39B90`
- 边框：`#F1ECE4` / `#F0EAE1`
- 状态：成功 `#5BBD8E`、危险 `#E56B62`、信息 `#8FA8C8`
- 阴影：`0 6px 20px rgba(122, 94, 45, 0.06)`

## 三、设计决策

1. **主色取 `#E9A23C`（小程序品牌深色）**，而不是更浅的 `#FCB857`：用于按钮、开关、分页激活、聚焦边框等填充场景；小程序中图标、激活态也使用 `#E9A23C`。
2. **正文类主色文字使用墨橙 `#8A5A12`**：Element Plus 的 `link` / `text` 按钮、下拉链接、面包屑 hover 等若直接用 `#E9A23C` 在白底上对比度偏低，统一改为墨橙，既贴合小程序 `$brand-primary-ink` 也保证可读性。填充型 primary 按钮仍为白字 + 杏橙底（与小程序 `form-submit` 一致）。
3. **默认浅色侧边栏**：`sideTheme: 'theme-light'`，白底 + 暖色 hover + 杏橙浅底激活项；深色侧边栏仍可在布局设置中切换。
4. **圆角与阴影分级**：控件 8px、菜单项 10px、卡片/表格 14px、弹窗/抽屉 16px、标签/胶囊 999px；阴影只保留小程序那两级暖色阴影。
5. **不改 DOM**：所有效果通过现有 class、Element Plus CSS 变量、`:deep()` / 全局选择器完成；标签页激活背景继续使用现有内联 `theme`，CSS 只负责形状、字色、去掉绿点。
6. **深色模式隔离**：涉及浅色专用的覆盖，用 `html:not(.dark)` 包裹，避免影响 `html.dark` 现有规则。

## 四、逐文件改造方案

### 4.1 主题默认值

**`admin/src/settings.js`**

- `sideTheme: 'theme-dark'` → `'theme-light'`。
- 其余配置（`navType: 1`、`tagsView`、`fixedHeader` 等）保持不变。

**`admin/src/store/modules/settings.js`**

- `theme: storageSetting.theme || '#409EFF'` → `storageSetting.theme || '#E9A23C'`。
- 不新增迁移逻辑，保持「已保存配置优先」的现有行为。

**`admin/src/layout/components/Settings/index.vue`**

- `predefineColors` 首项由 `#409EFF` 改为 `#E9A23C`，其余色板保留。
- 导航预览缩略图里的 `#1b2a47`（深海军蓝）改为 `#4A443C`（暖深灰），与新侧边栏一致。

### 4.2 设计令牌与全局变量

**`admin/src/assets/styles/variables.module.scss`**

新增/更新 SCSS 令牌：

```scss
// 暖白杏橙（与 frontend/uni.scss 对齐）
$brand-primary: #FCB857;
$brand-primary-deep: #E9A23C;
$brand-primary-ink: #8A5A12;
$brand-primary-soft: #FFF4E1;
$brand-primary-fade: #FFFBF4;

$bg-page: #FAF8F4;
$bg-card: #FFFFFF;
$bg-subtle: #F7F3EC;
$bg-hover: #F2EDE4;

$text-primary: #2E2A24;
$text-secondary: #6E675D;
$text-tertiary: #A39B90;

$border-base: #F1ECE4;
$border-light: #F0EAE1;

$color-success: #5BBD8E;
$color-danger: #E56B62;
$color-info: #8FA8C8;
```

更新菜单与组件变量：

- `$menuActiveText: #B8741C`（深色菜单激活字，浅底场景不刺眼）
- `$menuLightBg: #FFFFFF`、`$menuLightHover: #F7F3EC`、`$menuLightText: #4A443C`、`$menuLightActiveText: #8A5A12`
- `$--color-primary: #E9A23C`；`$--color-success: #5BBD8E`；`$--color-warning: #E9A23C`；`$--color-danger: #E56B62`；`$--color-info: #8FA8C8`
- 同步更新 `:export` 中对应导出项。

` :root ` 亮色变量（供全局组件读取）：

```scss
--app-bg: #FAF8F4;
--sidebar-bg: #FFFFFF;
--sidebar-text: #4A443C;
--menu-hover: #F7F3EC;
--menu-active-text: #8A5A12;

--navbar-bg: #FFFFFF;
--navbar-text: #2E2A24;

--tags-bg: #FFFFFF;
--tags-item-bg: #F7F3EC;
--tags-item-border: #F1ECE4;
--tags-item-text: #6E675D;
--tags-item-hover: #F2EDE4;
--tags-close-hover: #D8CBB8;

--splitpanes-default-bg: #FFFFFF;

/* Element Plus 首屏回退（JS 计算前避免蓝色闪烁） */
--el-color-primary: #E9A23C;
--el-color-primary-light-3: #F0BE76;
--el-color-primary-light-5: #F4D09D;
--el-color-primary-light-7: #F8E3C4;
--el-color-primary-light-8: #FAECD8;
--el-color-primary-light-9: #FCF5EB;
--el-color-primary-dark-2: #BA8230;
--el-border-radius-base: 8px;
--el-border-radius-small: 6px;
--el-bg-color-page: #FAF8F4;
--el-text-color-primary: #2E2A24;
--el-text-color-regular: #4A443C;
--el-text-color-secondary: #6E675D;
--el-text-color-placeholder: #A39B90;
--el-border-color: #E8E1D6;
--el-border-color-light: #F1ECE4;
--el-border-color-lighter: #F5F1EA;
--el-fill-color-light: #F7F3EC;
--el-fill-color-lighter: #FAF7F2;
--el-color-success: #5BBD8E;
--el-color-warning: #E9A23C;
--el-color-danger: #E56B62;
--el-color-error: #E56B62;
--el-color-info: #8FA8C8;
--el-input-bg-color: #FAF7F2;
--el-input-border-color: #F1ECE4;
--el-input-hover-border-color: #E3D8C6;
--el-input-focus-border-color: #E9A23C;
```

`html.dark` 补充/调整：

- 新增 `--app-bg: #141414;`
- `--menu-active-text` 改为 `#FCB857`（深色模式也用暖杏色强调）
- 其余现有深色变量保持不变。

> 说明：Element 的 `html.dark` 变量选择器特异性高于 `:root`，深色模式不会被浅色变量覆盖。

**`admin/src/assets/styles/index.scss`**

- `body` 增加 `background-color: var(--app-bg); color: var(--el-text-color-primary);`。
- `label { font-weight: 700 }` 改为 `500`（表单标签更轻盈）。
- NProgress 颜色改为品牌色（带 `!important`，因为 `nprogress.css` 在 `permission.js` 中后引入）：
  - `.bar` 背景 `#E9A23C`
  - `.peg` 阴影使用 `#E9A23C`
  - `.spinner-icon` 边框色 `#E9A23C`
- `.app-container` 内边距由 `20px` 调整为 `20px 24px`。

### 4.3 侧边栏（浅色主题）

**`admin/src/assets/styles/sidebar.scss`**（只改 `&.theme-light` 分支，`theme-dark` 保持原样）

- `.sidebar-container.theme-light`：`background: #fff`、`border-right: 1px solid $border-base`、`box-shadow: none`。
- 菜单滚动区加内边距，形成「卡片内嵌」效果：
  `.scrollbar-wrapper .el-scrollbar__view { padding: 8px 10px; }`
- 菜单项：
  - `.el-menu-item, .el-sub-menu__title { color: $menuLightText; border-radius: 10px; margin: 2px 0; }`
  - 激活项：`background-color: $brand-primary-soft !important; color: $brand-primary-ink !important; font-weight: 600;`，并 `&::before { display: none; }`（原 `::before` 覆盖层会遮住文字，且圆角不好控制）。
  - hover：`background-color: $bg-subtle; color: $text-primary !important;`
  - 子菜单项：`min-width: 0 !important; background-color: transparent;`，hover 同样 `$bg-subtle`。
- 折叠态：`.hideSidebar .sidebar-container.theme-light .el-scrollbar__view { padding: 8px 2px; }`，保证 54px 宽度下图标不溢出。

**`admin/src/layout/components/Sidebar/Logo.vue`**

- `.sidebar-logo-container` 增加 `border-bottom: 1px solid #F1ECE4;`（颜色可直接用 `var(--el-border-color-light)`，深色下自动适配）。
- 标题字重保持 600，字号保持 14px（不改布局）。

### 4.4 顶栏 / 页签 / 面包屑

**`admin/src/layout/components/Navbar.vue`**

- `.navbar`：`background: var(--navbar-bg); border-bottom: 1px solid #F1ECE4; box-shadow: none;`（高度 50px 不变）。
- `.right-menu-item`：颜色 `var(--el-text-color-secondary)`，`border-radius: 10px`；`.hover-effect:hover { background: #F7F3EC; }`。
- `.user-avatar` 增加 `border: 2px solid #F1ECE4`；`.user-nickname` 颜色 `var(--el-text-color-primary)`、字重 600。
- 汉堡 hover 背景改为 `#F7F3EC`。

**`admin/src/layout/components/TagsView/index.vue`**（只改样式）

- 标签栏：`background: var(--tags-bg)`、`border-bottom: 1px solid var(--tags-item-border)`。
- 普通标签：`border-radius: 999px; height: 24px; line-height: 22px; padding: 0 10px; background: var(--tags-item-bg); border-color: transparent; color: var(--tags-item-text);`，hover 背景 `var(--tags-item-hover)`。
- 激活标签：保留现有内联 `theme` 背景；CSS 只补充 `color: #fff; font-weight: 500; box-shadow: 0 2px 8px rgba(233,162,60,.28);`，并隐藏原来的白色圆点 `&::before { display: none; }`；原兜底色 `#42b983` 改为 `var(--el-color-primary)`。
- `chrome` 风格：`--chrome-tab-active-bg: #FFF4E1; --chrome-tab-text-active: #8A5A12;`（深色由 `html.dark` 中的既有变量覆盖）。
- 右键菜单、切换箭头、刷新按钮的 hover 背景改为 `#F7F3EC`，圆角 10px，阴影改为暖色阴影。

**`admin/src/components/Breadcrumb/index.vue`**

- `.no-redirect` 颜色 `#97a8be` → `var(--el-text-color-placeholder)`（`#A39B90`）。
- 面包屑链接颜色在 `element-ui.scss` 统一为 `#6E675D`，hover `#8A5A12`。

### 4.5 Element Plus 组件统一覆盖

**`admin/src/assets/styles/element-ui.scss`**（新增覆盖，浅色专用规则包在 `html:not(.dark)` 内）

- 按钮：
  - `--el-border-radius-base` 已统一为 8px；
  - `.el-button--primary.is-link, .el-button--primary.is-text` 文字色 `#8A5A12`，hover `#6F480E`；
  - `.el-button--primary.is-plain` 文字 `#8A5A12`、边框 `#F0DDBE`、背景 `#FFFBF4`；
  - primary 填充按钮 hover 背景由 Element 的 `primary-light-3` 派生，保持白字。
- 表格：
  - `html:not(.dark) .el-table` 设置 `--el-table-header-bg-color: #F7F3EC; --el-table-header-text-color: #6E675D; --el-table-border-color: #F1ECE4; --el-table-row-hover-bg-color: #FFFBF4; --el-table-text-color: #4A443C;`
  - `border-radius: 14px; overflow: hidden;`（需验证 `fixed="right"` 操作列正常）。
- 卡片：`.el-card { border-radius: 14px; border-color: #F1ECE4; box-shadow: 0 6px 20px rgba(122,94,45,.06); }`
- 标签：`.el-tag { border-radius: 999px; padding: 0 10px; }`
- 分页：`html:not(.dark) .el-pagination.is-background .el-pager li { border-radius: 8px; }`，激活项使用主题变量。
- 弹窗/抽屉/消息：
  - `.el-dialog { border-radius: 16px; }`
  - `.el-drawer.rtl { border-radius: 16px 0 0 16px; }`（现有抽屉均从右侧打开）
  - `.el-message-box { border-radius: 16px; }`
  - `.el-message { border-radius: 10px; border-color: #F1ECE4; }`
- 下拉菜单 / 弹层菜单：`.el-dropdown-menu, .el-menu--popup { border-radius: 12px; padding: 6px 0; }`；`.el-dropdown-menu__item { border-radius: 8px; margin: 0 6px; }`
- 描述列表：`.el-descriptions__label { background: #F7F3EC !important; color: #6E675D; }`
- 空状态：`.el-empty__description p { color: #A39B90; }`
- 输入类：`--el-input-bg-color` 等变量已在 `:root` 定义；补充 `.el-textarea__inner { background-color: #FAF7F2; border-radius: 8px; }`。
- 表格内操作链接：`.el-table .el-dropdown-link { color: #8A5A12; }`（替换现有 `#409EFF`）。

**`admin/src/assets/styles/common.scss`**

- 顶部引入 `@use './variables.module.scss' as vars;`，将硬编码蓝色 `#409EFF` 替换为 `vars.$brand-primary-ink` / `vars.$brand-primary-deep`。
- `.el-table` 表头背景 `#f8f8f9` → `#F7F3EC`，文字 `#515a6e` → `#6E675D`，字重 600。
- `.el-form .el-form-item__label { font-weight: 700 }` → `500; color: #4A443C;`。
- 查询表单卡片（仅作用于页面直接子级，不影响抽屉/弹窗内表单）：
  ```scss
  .app-container > .el-form {
    background: #fff;
    border: 1px solid #F1ECE4;
    border-radius: 14px;
    padding: 18px 18px 0;
    margin-bottom: 16px;
    box-shadow: 0 6px 20px rgba(122, 94, 45, 0.06);
  }
  ```
- `.pagination-container { background: transparent; }`。
- `.el-card__header` 内边距调整为 `16px 20px`，`.el-card__body` 调整为 `20px 22px`。
- `.detail-*`、`.code-wrap`、`.form-header` 等硬编码冷色统一替换为暖色（`#F7F3EC` / `#F1ECE4` / `#6E675D` / `#2E2A24`）。

**`admin/src/components/Pagination/index.vue`**

- `.pagination-container { background: transparent; }`。

### 4.6 登录页

**`admin/src/views/login.vue`**（模板/脚本不动，仅改 scoped 样式）

- `.login` 背景改为暖色层叠渐变，不再使用照片：
  ```scss
  background:
    radial-gradient(600px 400px at 12% 8%, rgba(252,184,87,.22), transparent 60%),
    radial-gradient(500px 360px at 90% 92%, rgba(143,168,200,.14), transparent 62%),
    #FAF8F4;
  ```
- `.login-form`：宽 420px、`max-width: calc(100vw - 40px)`、内边距 `40px 36px 24px`、圆角 20px、白色、`border: 1px solid #F3E9DB`、阴影 `0 16px 48px rgba(122,94,45,.12)`。
- `.title`：颜色 `#2E2A24`、字号 22px、字重 600、`letter-spacing: 1px`。
- 登录按钮：`border-radius: 999px`、背景/边框 `#E9A23C`、高度 44px（小程序胶囊按钮风格）。
- `.el-login-footer`：颜色 `#A39B90`。
- `html.dark .login`：保留深色渐变遮罩逻辑，卡片使用 `--el-bg-color-overlay`，阴影改为深色。

### 4.7 首页工作台

**`admin/src/views/index.vue`**（仅改 scoped 样式）

- 欢迎卡片：`background: linear-gradient(135deg, #FFF7EA, #FFFDF9); border: 1px solid #F3E6D2; border-radius: 16px;`；`h2` 颜色 `#2E2A24`；描述 `#6E675D`。
- 快捷卡片：圆角 14px、边框 `#F1ECE4`、暖阴影；hover `translateY(-2px)` 并加深阴影（`transition: .2s ease`）。
- `.quick-icon`：`--el` 无法覆盖 svg-icon 颜色，直接设 `color: #E9A23C; background: #FFF4E1; border-radius: 12px; padding: 9px;`（42px 尺寸内收缩）。
- `.quick-title` 颜色 `#2E2A24`；`.quick-desc` 颜色 `#A39B90`。
- 系统信息卡片圆角/阴影与全局卡片一致。

### 4.8 细节品牌资产

**`admin/src/assets/logo/logo.svg`、`admin/public/favicon.svg`**

- 保持图形结构，只改颜色：底块 `#409EFF` → `#E9A23C`，内层浅色 `#D8ECFF` → `#FFF1DC`，白色路径保持不变。

**`admin/index.html`**

- 首屏加载动画（纯 CSS）：
  - `.loader-section` 背景 `#7171C6` → `#FAF8F4`
  - `#loader` 三层圆环 `border-top-color` → `#E9A23C`
  - `.load_title` 颜色 `#6E675D`；`span` 颜色 `#A39B90`

**`admin/src/layout/components/AppMain.vue`**

- 全局滚动条：轨道 `#FAF7F2`、滑块 `#DCD3C6`、hover `#C9BDAC`；`html.dark` 下保持深色滑块。

### 4.9 顶部导航模式（可选但保持一致）

**`admin/src/layout/components/TopNav/index.vue`、`TopBar/index.vue`**

- 菜单项文字 `#303133` → `#4A443C`；hover 背景 `#ffffff` → `#F7F3EC`；激活下划线继续使用 `var(--theme)`；下拉菜单圆角与全局一致。
- 仅样式，不影响 `navType` 切换逻辑。

## 五、明确不做的内容

- 不修改任何 `.vue` 的 `template` / `script`（`Settings/index.vue` 仅改 `predefineColors` 常量数组）。
- 不改 `TagsView` 的 `tagActiveStyle()`、主题切换、布局切换、页面缓存、权限指令。
- 不改 `frontend/`、`backend/`、数据库、接口。
- 不新增全局依赖、不引入字体文件/远程字体。
- 不调整侧边栏宽度、导航栏高度、页签高度、分页逻辑等布局尺寸（除侧边栏内部 padding 与卡片圆角等纯视觉量）。

## 六、验证步骤

1. `cd admin && npm run dev`（端口 3000，自动打开）。
2. 页面检查：
   - 登录页：暖色背景、白色圆角卡片、杏橙胶囊按钮；深色模式切换正常。
   - 首页：欢迎卡片、快捷卡片、系统信息卡片、标签 INK 颜色正常。
   - 用户管理 / 社团管理 / 字典管理：查询卡片、表格表头、hover、分页、右侧固定操作列、抽屉、弹窗、下拉菜单、空状态。
   - 侧边栏：默认浅色、激活项杏橙浅底 + 墨橙文字、hover、折叠态（54px）图标不溢出、移动端（<992px）抽屉式侧边栏。
   - 页签：胶囊样式、激活杏橙、关闭按钮 hover、右键菜单、刷新；`chrome` 风格切换。
   - 布局设置：主题色切换（预设首项为杏橙）、深色/浅色侧边栏切换、导航模式 2/3。
3. 若无后端可登录：至少验证登录页与 `npm run build:prod` 编译通过；需要登录页后的页面时，按 `CLAUDE.md` 启动后端：
   `backend\.venv\Scripts\python.exe -m uvicorn app.main:app --host 127.0.0.1 --port 8080 --reload --reload-dir app`
4. `cd admin && npm run build:prod` 确认无 Sass/构建错误。

## 七、风险与回退

- 全部为 CSS/主题常量改动，可用 Git 直接回退。
- 表格 `border-radius + overflow: hidden` 可能与 Element 固定列阴影冲突：验证右侧固定操作列；若裁剪异常，仅移除 `overflow: hidden`，保留圆角与边框。
- 标签页激活项背景由内联 `theme` 控制，CSS 不强制覆盖背景，避免与主题色选择器/深色模式产生 `!important` 竞争。
- 浏览器若曾保存 `layout-setting`，旧主题色会优先生效；通过「布局设置 → 重置配置」恢复新默认。
