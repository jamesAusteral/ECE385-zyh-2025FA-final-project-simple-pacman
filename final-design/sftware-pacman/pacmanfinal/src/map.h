#ifndef MAP_H_
#define MAP_H_

#include "xil_types.h"
#include "xparameters.h"

// 尝试自动匹配 BRAM 基地址
#define BRAM_BASE_ADDR 0xC0000000

// ghost B control (这些宏与 map.h 内容不直接相关，但保留)
#define I_KEY 0x0C
#define J_KEY 0x0D
#define K_KEY 0x0E
#define L_KEY 0x0F

// 地图参数
#define MAP_WIDTH  28
#define MAP_HEIGHT 31
#define TILE_SIZE  16
#define OFFSET_X   96
#define OFFSET_Y   0

// 定义方向常量 (【重要】为 lw_usb_main.c 提供)
#define DIR_STOP  0
#define DIR_UP    1
#define DIR_DOWN  2
#define DIR_LEFT  3
#define DIR_RIGHT 4

#define TILE_EMPTY 0
#define TILE_WALL  1
#define TILE_BEAN  2


// 【新增】辅助：检查网格 (gx, gy) 是否是墙 (供 BFS 算法使用)
int is_grid_wall(int gx, int gy);

// 像素碰撞检测
int is_wall_at(int x, int y);

// 检查某个方向是否可行
// 输入：当前像素坐标，意图移动的方向 (DIR_UP, etc.)
// 输出：1 = 可以走, 0 = 会撞墙
int can_move(int x, int y, int direction);

// 移除未实现的函数，避免链接错误
// void get_grid_pos(int x, int y, int *grid_x, int *grid_y);


// 初始化显存：将静态地图数据写入 BRAM
void init_map_memory();

// 吃豆检测
// 返回：1 = 吃到豆子, 0 = 没吃到
int check_bean_eat(int x, int y);

// 【新增】获取剩余豆子数量 (供 lw_usb_main.c 胜利判定使用)
int get_remaining_beans();

#endif
