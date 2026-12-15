# Codex Cloud Skills

这是一套给 Codex 云端任务用的技能入口，不包含账号、PPT 原件或刷题数据。

## 在 Codex 云端启用
1. 选择 **Work in → Cloud → Select environment → Create environment**，选择本仓库。
2. 在环境的安装步骤运行 `bash scripts/setup-skills.sh`。允许 GitHub 下载；不需要开放所有公网访问。
3. 安装输出应为 `Verified 12 upstream SKILL.md files.`。发布环境后，从新对话选择此环境，再调用 `$ppt-master` 或其他技能。如果沿用旧对话，它不会自动继承新环境。
4. 若运行 PPT Master 或 Playwright 的脚本，还需按实际任务安装 Python 或 Node 运行依赖。仅验证技能文件不等于已验证 PPTX 导出或浏览器启动；仓库不自动执行第三方安装脚本。

## 技能名
- `ppt-master`
- `playwright-cli`
- `gsap-core`
- `gsap-frameworks`
- `gsap-performance`
- `gsap-plugins`
- `gsap-react`
- `gsap-scrolltrigger`
- `gsap-timeline`
- `gsap-utils`
- `caveman`
- `design-taste-frontend`

## 来源（固定提交）
- [hugohe3/ppt-master](https://github.com/hugohe3/ppt-master/tree/cedaf60449a91a16e14a530d124cd9e230f8ad1a)
- [microsoft/playwright-cli](https://github.com/microsoft/playwright-cli/tree/d959ce0253a77c2d3762a7d723991c27b42911b4)
- [greensock/gsap-skills](https://github.com/greensock/gsap-skills/tree/aed9cfd3277740755f6bfc1155c7aa645403b760)
- [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman/tree/c5fea1e0b4f1a619f1c92f0ca5faa78d746bff97)
- [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill/tree/952435f63acece7d2fcb4b4d3c1786c1c43603e0)
