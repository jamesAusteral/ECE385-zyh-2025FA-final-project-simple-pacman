#include "map.h"
//#include "lw_usb_main.h" // 为了引用 DIR_UP 等宏定义，或者你把宏定义移到 map.h
volatile u32 *map_vram = (u32 *)BRAM_BASE_ADDR;

static int total_beans = 0;
// 存储地图数据：32位整数，只用低28位
// 1 = 墙, 0 = 路
// 这里直接把二进制转成了十六进制
static u32 map_data[MAP_HEIGHT] = {
    0x0FFFFFFF, // 0
    0x08006001, // 1
    0x0BDF6FBD, // 2
    0x0BDF6FBD, // 3
    0x08000001, // 4
    0x0BDBFDBD, // 5
    0x08186181, // 6
    0x0FDF6FBF, // 7
    0x0FD801BF, // 8
    0x0003FC00, // 9
    0x0FDA05BF, // 10
    0x0FDBFDBF, // 11
    0x0FD801BF, // 12
    0x081BFD81, // 13
    0x0BC0003D, // 14
    0x0BDBFDBD, // 15
    0x0BDBFDBD, // 16
    0x08006001, // 17
    0x0BDF6FBD, // 18
    0x0BDF6FBD, // 19
    0x08C00031, // 20
    0x0EDBFDB7, // 21
    0x0EDBFDB7, // 22
    0x08186181, // 23
    0x0BFF6FFD, // 24
    0x0BFF6FFD, // 25
    0x08000001, // 26
    0x0FFFFFFF, // 27
    0,0,0       // 28-30
};

// 辅助：检查网格 (gx, gy) 是否是墙
int is_grid_wall(int gx, int gy) {
    if (gx < 0 || gx >= MAP_WIDTH || gy < 0 || gy >= MAP_HEIGHT) return 1; // 越界视为墙
    // C语言数组 map_data[gy] 是一个整数，我们需要检查它的第 (27 - gx) 位
    // 因为 SV 里 28'b1... 对应 index 0
    return (map_data[gy] >> (27 - gx)) & 1;
}

// --- 核心功能 1: 初始化显存 ---
void init_map_memory() {
	total_beans = 0;
    for (int y = 0; y < MAP_HEIGHT; y++) {
        for (int x = 0; x < MAP_WIDTH; x++) {
            int index = y * MAP_WIDTH + x;

            // 1. 判断是否是墙
            if (is_grid_wall(x, y)) {
                map_vram[index] = TILE_WALL; // 【修改】写入显存
            }
            // 2. 判断是否是鬼屋，鬼屋及其附近不放豆子
            else if (y >= 8 && y <= 12 && x >= 9 && x <= 18) {
                map_vram[index] = TILE_EMPTY; // 【修改】写入显存
            }
            else if(y >= 28){
            	map_vram[index] = TILE_EMPTY; // 【修改】写入显存

            }
            // 3. 剩下的路铺满豆子
            else {
                map_vram[index] = TILE_BEAN; // 【修改】写入显存
                total_beans++;
            }
        }
    }
}

// --- 核心功能 2: 吃豆判定 ---
int check_bean_eat(int x, int y) {
    // 计算 Pac-Man 中心点所在的网格
    // +8 是为了取中心
    int gx = (x - OFFSET_X + 8) / TILE_SIZE;
    int gy = (y - OFFSET_Y + 8) / TILE_SIZE;

    // 防止越界
    if (gx < 0 || gx >= MAP_WIDTH || gy < 0 || gy >= MAP_HEIGHT) return 0;

    int index = gy * MAP_WIDTH + gx;

    // 读取 BRAM，看当前格子是不是豆子
    if (map_vram[index] == TILE_BEAN) {
        // 是豆子！吃掉它！
        map_vram[index] = TILE_EMPTY; // 写 0 到显存，硬件会自动让豆子消失
        total_beans--;
        return 1; // 告诉 main 函数加分
    }
    return 0;
}

int get_remaining_beans() {
    return total_beans;
}
// 像素碰撞检测
// 我们检查 Pac-Man (16x16) 的四个角或者中心点是否进入了墙壁
// 为了简化，我们假设 Pac-Man 必须完全在“路”上。
// 这里的关键是：Pac-Man 只有在完全对齐网格的时候才能转弯，或者在通过“隧道”时
int is_wall_at(int x, int y) {
    // 转换到相对于地图左上角的坐标
    int map_x = x - OFFSET_X;
    int map_y = y - OFFSET_Y;

    // 定义 Pac-Man 的碰撞箱 (稍微比 16x16 小一点，容错)
    // 比如中心点周围 12x12 的区域
    int center_x = map_x + 8;
    int center_y = map_y + 8;

    // 检查中心点所在的网格
    int gx = center_x / TILE_SIZE;
    int gy = center_y / TILE_SIZE;

    return is_grid_wall(gx, gy);
}

// 碰撞检测
// 这里的核心逻辑是：不仅检查中心点，还要检查边缘
int can_move(int x, int y, int direction) {
    int check_x = x - OFFSET_X;
    int check_y = y - OFFSET_Y;

    // 假设移动速度是 1 或 2，我们预判几个像素
    int offset = 2; // 预判距离

    // 我们检查 Pac-Man 的“前锋”点。
    // Pac-Man 是 16x16。
    // 如果向右走，我们检查 (x+15+offset, y) 和 (x+15+offset, y+15)
    // 为了严谨，最好检查两个角

    int g_x1, g_y1, g_x2, g_y2;

    switch (direction) {
        case DIR_UP:
            check_y -= offset;
            // 检查左上角和右上角
            g_x1 = check_x / TILE_SIZE;
            g_y1 = check_y / TILE_SIZE;
            g_x2 = (check_x + 15) / TILE_SIZE;
            g_y2 = check_y / TILE_SIZE;
            break;
        case DIR_DOWN:
            check_y += 16 + offset; // 底部
            // 检查左下角和右下角
            g_x1 = check_x / TILE_SIZE;
            g_y1 = (check_y - 1) / TILE_SIZE; // -1 是为了不越过边界线
            g_x2 = (check_x + 15) / TILE_SIZE;
            g_y2 = (check_y - 1) / TILE_SIZE;
            break;
        case DIR_LEFT:
            check_x -= offset;
            // 检查左上角和左下角
            g_x1 = check_x / TILE_SIZE;
            g_y1 = check_y / TILE_SIZE;
            g_x2 = check_x / TILE_SIZE;
            g_y2 = (check_y + 15) / TILE_SIZE;
            break;
        case DIR_RIGHT:
            check_x += 16 + offset;
            // 检查右上角和右下角
            g_x1 = (check_x - 1) / TILE_SIZE;
            g_y1 = check_y / TILE_SIZE;
            g_x2 = (check_x - 1) / TILE_SIZE;
            g_y2 = (check_y + 15) / TILE_SIZE;
            break;
        default:
            return 0;
    }

    // 如果两个角都不是墙，那就是可以通过
    if (is_grid_wall(g_x1, g_y1) || is_grid_wall(g_x2, g_y2)) {
        return 0; // 撞墙了
    }
    return 1; // 可以走
}


