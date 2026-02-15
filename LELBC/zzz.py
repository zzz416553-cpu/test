import matplotlib.pyplot as plt
import numpy as np
from matplotlib.table import Table

# 使用Agg后端，避免显示问题
plt.switch_backend('Agg')

# 设置中文字体
plt.rcParams['font.sans-serif'] = ['SimHei', 'Microsoft YaHei', 'DejaVu Sans']
plt.rcParams['axes.unicode_minus'] = False

# 创建图形
fig, ax = plt.subplots(figsize=(12, 8))
ax.axis('off')
ax.set_title('自动化密码分析研究成果', fontsize=20, fontweight='bold', pad=20)

# 研究数据 - LBC-IOT恢复57位，LELBC恢复92位
data = [
    ['算法', '总攻击轮数', '核心区分器轮数', '数据复杂度', '时间复杂度', '恢复密钥'],
    ['LBC-IOT', '22轮', '16轮', '2^19', '2^68.1', '57比特'],
    ['LELBC', '12轮', '9轮', '2^28', '2^114.42', '92比特']
]

# 创建表格
table = ax.table(cellText=data,
                 cellLoc='center',
                 loc='center',
                 colWidths=[0.15, 0.15, 0.15, 0.15, 0.15, 0.15])

# 设置表格样式
table.auto_set_font_size(False)
table.set_fontsize(14)
table.scale(1, 2)  # 调整行高

# 设置表头样式
for i in range(len(data[0])):
    table[(0, i)].set_facecolor('#3498DB')
    table[(0, i)].set_text_props(weight='bold', color='white')

# 设置数据行样式
for i in range(1, len(data)):
    for j in range(len(data[0])):
        if i % 2 == 1:
            table[(i, j)].set_facecolor('#F8F9FA')
        else:
            table[(i, j)].set_facecolor('#EAECEE')

        # 所有数据加粗显示
        if j > 0:
            table[(i, j)].set_text_props(weight='bold')

# 添加技术方法说明
method_text = "分析方法: 基于CP/MILP的自动化搜索 + 差分-线性密码分析"
plt.figtext(0.5, 0.02, method_text, ha='center', fontsize=14,
            bbox=dict(boxstyle="round,pad=0.5", facecolor='#FCF3CF', edgecolor='#F1C40F'))

# 添加突破性成果说明
breakthrough_text = "★ 研究成果: LBC-IOT攻击22轮，LELBC攻击12轮，均实现密钥恢复 ★"
plt.figtext(0.5, 0.92, breakthrough_text, ha='center', fontsize=16, fontweight='bold',
            bbox=dict(boxstyle="round,pad=0.5", facecolor='#FFEAA7', edgecolor='#FDCB6E'))

# 调整布局
plt.tight_layout(rect=[0, 0.05, 1, 0.95])

# 保存图像
plt.savefig('research_results_table.png', dpi=300, bbox_inches='tight', facecolor='white')
print("研究成果表格已成功保存为 'research_results_table.png'")
print("请查看当前目录下的图片文件")