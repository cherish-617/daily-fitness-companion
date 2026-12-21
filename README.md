# 每日减脂管家｜GitHub Pages + Supabase

## 已配置内容
- 使用现有 Supabase 项目 Fitness。
- `public.daily_logs` 表、RLS 和用户隔离策略已在项目中创建。
- `supabase-config.js` 已填入 Project URL 与 Publishable Key。前端不包含 service_role 或 secret key。
- 网页支持 iPhone「添加到主屏幕」，这不是原生 WidgetKit 小组件。

## 启用 GitHub Pages
1. 打开仓库 Settings → Pages。
2. Build and deployment 的 Source 选择 **Deploy from a branch**。
3. Branch 选择 **main**，目录选择 **/(root)**，点击 Save。
4. 等待部署完成，网站地址应为 `https://cherish-617.github.io/daily-fitness-companion/`。

## 配置 Supabase 登录回跳
在 Supabase Dashboard → Authentication → URL Configuration：
- Site URL：`https://cherish-617.github.io/daily-fitness-companion/`
- Redirect URLs：添加同一完整网址（包含仓库路径和末尾斜杠）。

Email Provider 请保持启用。邮件模板使用 `{{ .Token }}` 可发送验证码；使用 `{{ .ConfirmationURL }}` 可发送登录链接。若希望稳定投递，生产环境建议配置自定义 SMTP。

## 验证
1. 打开 Pages 网站，输入邮箱并发送登录邮件。
2. 按邮件模板输入验证码或点击登录链接。
3. 登录后保存训练、饮食或奶茶记录，确认显示云端同步。
4. 在另一台设备使用同一邮箱登录，点击「立即同步」验证数据。

## 隐私与安全
- GitHub Pages 是公开静态网站；仓库中的前端代码和 Publishable Key 可被访问。
- 不要把 service_role、secret key 或数据库密码提交到仓库。
- 个人记录存储在 Supabase，RLS 按用户隔离。
- 「清空本机记录」只清理本机浏览器，不会删除云端数据。
