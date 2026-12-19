#import "../lib/lib.typ": *

#show: project.with(
  title: "席浩东-技术方向简历",
  author: (name: "席浩东"),
  contacts: (
    "18500817230",
    link("mailto:2780531511@qq.com", "2780531511@qq.com"),
  ),
  avatar: if sys.inputs.at("no-avatar", default: "") == "true" {
    none
  } else {
    "../avatar.png"
  },
  header-section: "教育经历",
)

#set par(leading: 0.61em)
#resume-education(
  university: "西南交通大学",
  degree: "本科",
  school: "电子信息工程",
  start: "2024.09",
  end: "至今",
)[
  *211工程、双一流高校*
]

#let project-divider() = block(above: 6pt, below: 6pt)[
  #line(length: 100%, stroke: 0.6pt + luma(35%))
]

#resume-section("项目经历")

#resume-project(
  title: "并联四足机器人运动控制系统",
  duty: "运动控制算法、ROS 2 控制框架",
  start: "2026.02",
  end: "2026.05",
)[
  负责 8 自由度并联四足机器人的步态规划与电机控制，实现*站立、连续行走和跳跃*，支持在线切换控制参数。
  - *轨迹规划*#h(0.5em) 将足端水平运动与竖直运动解耦，用五次多项式规划 X 轴位移，用拱形曲线规划 Z 轴抬腿高度，使足端轨迹连续，起脚和落脚时速度为零。
  - *关节控制*#h(0.5em) 设计基于雅可比矩阵的力前馈算法，结合力位混合控制，减小电机位置与力矩跟踪误差。
  - *控制框架*#h(0.5em) 在 RDK X5 上用 C++ 实现步态管理与两自由度并联腿逆运动学求解。控制层通过 ROS 2 话题发布关节目标位置和速度，驱动层经 RS-485 向宇树电机下发指令。
]

#project-divider()

#resume-project(
  title: "串联四足机器人强化学习实机控制系统",
  duty: "策略训练、实机部署",
  start: "2026.04",
  end: "2026.06",
)[
  负责自研 12 自由度串联四足机器人的策略训练与部署，实现速度跟踪与连续行走，并在*台阶、高墙和沙坑*三类地形上完成实机越障验证。
  - *仿真建模*#h(0.5em) 根据实机结构建立 URDF 和 MJCF 模型，在 Isaac Lab 中配置接触传感器及观测与动作缩放。为减小仿真与实机差异对策略的影响，在训练中引入域随机化。
  - *越障训练*#h(0.5em) 为三类地形搭建仿真场景，围绕速度跟踪和越障目标设计奖励函数与训练课程，并根据实机运动约束设置终止条件。
  - *实机部署*#h(0.5em) 将 IMU 数据、关节位置与速度、速度指令和历史动作拼接为 45 维观测，用 ONNX Runtime 执行策略推理，将输出的 *12 维动作*转换为关节控制指令。
]

#project-divider()

#resume-item(
  left: array-to-str((strong("Githard 智能焊接辅助系统"), "产品设计、项目统筹与嵌入式开发")),
  right: "2026 极客营",
)[
  面向 SMT 贴装预算有限的个人 Maker，统筹 5 人团队，*5 天内完成原型开发及路演*。选中元件后，屏幕高亮焊点，料柜同步亮灯，省去反复查图和翻找料袋的步骤。
  - *需求定义*#h(0.5em) 结合手焊经验与交流反馈，在找料功能基础上增加焊接导航、元件改值和返修时的板图版本切换。
  - *产品迭代*#h(0.5em) 调研发现阻容器件体积小、规格多，在原有抽屉柜方案上增设试管柜，每管存放一种规格。
  - *成本控制*#h(0.5em) 用 ESP32-S3 直接解析 PCB 文件、渲染板图并无线控制料柜，省去额外的 Linux 开发板。
]

#resume-section("竞赛与实践")

#resume-work(
  company: "Robocon 机器人队 G308 战队",
  duty: "电控负责人",
  start: "2025.9",
  end: "至今",
)[
  - 负责团队进度跟进、成员沟通协调与校内活动组织；完成机器人电控系统调试、赛事技术交流和训练记录，熟悉项目从需求讨论、功能调试到问题复盘的流程。

]

#resume-work(
  company: "学院教师办公室",
  duty: "学生助理 Leader",
  start: "2024.09",
  end: "2025.06",
)[
  - 参与日常事务对接、学生助理排班分工、资料归档和答辩活动支持，积累基础流程统筹、跨角色沟通、文档整理和活动执行经验。
]
#resume-section("开源贡献")
#resume-project(
  title: "《从robotlab开始的isaaclab教程》",
  duty: "作者",
)[
  *项目描述：*独立撰写并维护约 1 万字的 Isaac Lab 强化学习教程，累计浏览量 4800+、访客 4500+。
  - 针对官方文档内容冗长、上手门槛高的痛点，按“整体框架—模块解析—代码实操”的递进结构重构讲解路径，帮助读者快速搭建 Isaac Lab 环境并完成强化学习训练任务。
]

#resume-section("个人荣誉")
 - ROBOCON大学生机器人大赛仿生四足赛道障碍赛国家二等奖
 - ROBOCON大学生机器人大赛仿生四足赛道任务赛国家三等奖


#resume-section("个人能力")

- *编程与机器人：*熟悉 C、C++、Python、ROS2、Linux、Git、CMake、YAML；熟悉机器人学、运动控制，强化学习和实机部署链路。
- *嵌入式与电控：*熟悉 STM32 外设开发和 FreeRTOS 任务调度，掌握 I2C、UART、SPI、CAN 等接口通信。
- *语言能力：*CET-4 526，CET-6 467。
