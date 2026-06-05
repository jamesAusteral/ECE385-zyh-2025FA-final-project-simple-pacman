#include <stdio.h>
#include <stdlib.h>
#include <string.h> // 用于 memset
#include "platform.h"
#include "lw_usb/GenericMacros.h"
#include "lw_usb/GenericTypeDefs.h"
#include "lw_usb/MAX3421E.h"
#include "lw_usb/USB.h"
#include "lw_usb/usb_ch9.h"
#include "lw_usb/transfer.h"
#include "lw_usb/HID.h"

#include "map.h"
#include "xparameters.h"
#include <xgpio.h>

extern HID_DEVICE hid_device;

// --- 方向定义 ---
#ifndef DIR_STOP
#define DIR_STOP  0
#define DIR_UP    1
#define DIR_DOWN  2
#define DIR_LEFT  3
#define DIR_RIGHT 4
#endif

// --- 游戏状态定义 【新增】 ---
#define GAME_STATE_PLAYING 0
#define GAME_STATE_WIN     1
#define GAME_STATE_OVER    2

// --- 游戏参数 ---
#define OFFSET_X    96
#define OFFSET_Y    0
#define TILE_SIZE   16
#define MAP_W       28
#define MAP_H       31

// --- 全局变量 ---
// 游戏状态
static int game_state = GAME_STATE_PLAYING; // 【新增】

// 角色运动
int current_direction = DIR_STOP;
int next_direction = DIR_STOP;
int pacman_x = 320; // 初始位置需确保对齐网格： (320-96)%16 == 0
int pacman_y = 224 + 16*4; // 稍微向下移动，避免与鬼魂初始位置重叠

// Ghost A (AI BFS)
int ghostA_x = 320 - 32;
int ghostA_y = 224;
int ghostA_dir = DIR_LEFT;

// Ghost B (手动 IJKL)
int ghostB_x = 320 + 32;
int ghostB_y = 224;
int ghostB_dir = DIR_STOP;
int ghostB_next_dir = DIR_STOP;

// 玩家（Pacman）的基础速度
int pacman_speed = 4; // 建议设置为 2 或 4 (能被 TILE_SIZE=16 整除)
// 幽灵（Ghost）的速度，是玩家的一半
int ghost_speed = 2; // 必须是 pacman_speed 的一半

int score = 0;

// GPIO
static XGpio Gpio_hex;
static XGpio Gpio_pacman;
static XGpio Gpio_score;
static XGpio Gpio_ghostA;
static XGpio Gpio_ghostB;

static BYTE addr = 1;
const char* const devclasses[] = { " Uninitialized", " HID Keyboard", " HID Mouse", " Mass storage" };


// =============================================================
// 辅助函数 【新增】
// =============================================================

// 清空角色函数：通过发送屏幕外坐标使其消失
void clear_characters() {
    u32 offscreen_data = (0xFFFF << 16) | 0xFFFF; // 远超屏幕的坐标
    XGpio_DiscreteWrite(&Gpio_pacman, 1, offscreen_data);
    XGpio_DiscreteWrite(&Gpio_ghostA, 1, offscreen_data);
    XGpio_DiscreteWrite(&Gpio_ghostB, 1, offscreen_data);
    xil_printf("--- Characters Cleared ---\n");
}

// 检测 Pac-Man 是否碰到 Ghost 的简化函数
int check_ghost_collision(int px, int py, int gx, int gy) {
    // 简单的矩形碰撞检测 (16x16 的角色)
    // 两个矩形 (px, py, TILE_SIZE, TILE_SIZE) 和 (gx, gy, TILE_SIZE, TILE_SIZE)
    if (px < gx + TILE_SIZE &&
        px + TILE_SIZE > gx &&
        py < gy + TILE_SIZE &&
        py + TILE_SIZE > gy) {
        return 1; // 碰撞
    }
    return 0; // 未碰撞
}


// =============================================================
// BFS 算法部分
// =============================================================

// 简单的队列结构
typedef struct {
    short x;
    short y;
} Point;

// BFS 全局缓存，避免栈溢出
static unsigned char visited[MAP_H][MAP_W];
static unsigned char pred_dir[MAP_H][MAP_W];
static Point queue[MAP_H * MAP_W];

// 【注意】：is_grid_wall 必须在 map.c 中定义并声明在 map.h 中 (extern int is_grid_wall(int, int);)
extern int is_grid_wall(int gx, int gy);
extern int can_move(int x, int y, int direction); // 确保 can_move 也在 map.h 中声明


// 核心 BFS 函数：输入 Ghost 网格坐标和 Pacman 网格坐标，返回下一步最佳方向
int bfs_next_move(int gx, int gy, int target_gx, int target_gy) {
    // 1. 边界检查和目标检查
    if (gx < 0 || gx >= MAP_W || gy < 0 || gy >= MAP_H) return DIR_STOP;
    if (target_gx < 0 || target_gx >= MAP_W || target_gy < 0 || target_gy >= MAP_H) return DIR_STOP;
    if (gx == target_gx && gy == target_gy) return DIR_STOP;

    // 2. 初始化
    memset(visited, 0, sizeof(visited));
    memset(pred_dir, 0, sizeof(pred_dir));

    int head = 0;
    int tail = 0;

    // 起点入队
    queue[tail].x = gx;
    queue[tail].y = gy;
    tail++;
    visited[gy][gx] = 1;

    int found = 0;

    // 3. 开始搜索
    while (head < tail) {
        Point u = queue[head];
        head++;

        if (u.x == target_gx && u.y == target_gy) {
            found = 1;
            break;
        }

        // 检查四个方向: 上下左右
        int dx[5] = {0, 0, 0, -1, 1}; // 0, UP, DOWN, LEFT, RIGHT
        int dy[5] = {0, -1, 1, 0, 0};

        for (int dir = 1; dir <= 4; dir++) {
            int nx = u.x + dx[dir];
            int ny = u.y + dy[dir];

            // 检查边界
            if (nx >= 0 && nx < MAP_W && ny >= 0 && ny < MAP_H) {
                // 检查是否访问过 且 不是墙
                // 注意：is_grid_wall(nx, ny) 必须存在于你的 map.c/map.h 中
                if (!visited[ny][nx] && !is_grid_wall(nx, ny)) {
                    visited[ny][nx] = 1;
                    pred_dir[ny][nx] = dir; // 记录是从哪个方向来到这里的
                    queue[tail].x = nx;
                    queue[tail].y = ny;
                    tail++;
                }
            }
        }
    }

    // 4. 路径处理
    if (!found) {
        // 没找到路径：返回当前方向或随机方向解困
        if (can_move(gx * TILE_SIZE + OFFSET_X, gy * TILE_SIZE + OFFSET_Y, ghostA_dir)) {
            return ghostA_dir; // 保持当前方向
        }
        return (rand() % 4) + 1; // 随机转向
    }

    // 5. 回溯路径 (Backtracking)
    int curr_x = target_gx;
    int curr_y = target_gy;
    int move_dir = DIR_STOP;

    while (curr_x != gx || curr_y != gy) {
        int dir_arrival = pred_dir[curr_y][curr_x];
        move_dir = dir_arrival;

        // 逆推上一个坐标
        if (dir_arrival == DIR_UP) curr_y += 1;      // 如果是UP来的，上一步在下面
        else if (dir_arrival == DIR_DOWN) curr_y -= 1;
        else if (dir_arrival == DIR_LEFT) curr_x += 1;
        else if (dir_arrival == DIR_RIGHT) curr_x -= 1;

        if (curr_x == gx && curr_y == gy) break;
    }

    return move_dir;
}


// =============================================================
// USB & Main Logic
// =============================================================

BYTE GetDriverandReport() {
    BYTE i;
    BYTE rcode;
    BYTE device = 0xFF;
    BYTE tmpbyte;
    DEV_RECORD* tpl_ptr;

    for (i = 1; i < USB_NUMDEVICES; i++) {
        tpl_ptr = GetDevtable(i);
        if (tpl_ptr->epinfo != NULL) {
            device = tpl_ptr->devclass;
        }
    }
    rcode = XferGetIdle(addr, 0, hid_device.interface, 0, &tmpbyte);
    rcode = XferGetProto(addr, 0, hid_device.interface, &tmpbyte);
    return device;
}

void printHex (u32 data, unsigned channel) {
    XGpio_DiscreteWrite (&Gpio_hex, channel, data);
}

int main() {
    init_platform();

    // --- GPIO 初始化 ---
    XGpio_Initialize(&Gpio_hex, XPAR_GPIO_USB_KEYCODE_DEVICE_ID);
    XGpio_SetDataDirection(&Gpio_hex, 1, 0x0);
    XGpio_SetDataDirection(&Gpio_hex, 2, 0x0);

    XGpio_Initialize(&Gpio_score, XPAR_AXI_GPIO_1_DEVICE_ID);
    XGpio_SetDataDirection(&Gpio_score, 1, 0x0);

    int status = XGpio_Initialize(&Gpio_pacman, XPAR_AXI_GPIO_0_DEVICE_ID);
    if (status != XST_SUCCESS) xil_printf("Pacman GPIO Init Failed!\n");
    XGpio_SetDataDirection(&Gpio_pacman, 1, 0x0);

    XGpio_Initialize(&Gpio_ghostA, XPAR_GPIO_GHOSTA_REGS_DEVICE_ID);
    XGpio_SetDataDirection(&Gpio_ghostA, 1, 0x0);

    XGpio_Initialize(&Gpio_ghostB, XPAR_GPIO_GHOSTB_REGS_DEVICE_ID);
    XGpio_SetDataDirection(&Gpio_ghostB, 1, 0x0);

    // --- USB ---
    BYTE rcode;
    BOOT_MOUSE_REPORT buf;
    BOOT_KBD_REPORT kbdbuf;
    BYTE runningdebugflag = 0;
    BYTE errorflag = 0;
    BYTE device;

    // --- 初始化坐标 ---
    XGpio_DiscreteWrite(&Gpio_pacman, 1, (pacman_y << 16) | pacman_x);
    XGpio_DiscreteWrite(&Gpio_ghostA, 1, (ghostA_y << 16) | ghostA_x);
    XGpio_DiscreteWrite(&Gpio_ghostB, 1, (ghostB_y << 16) | ghostB_x);

    xil_printf("System Init Done. BFS Algorithm Ready.\n");
    MAX3421E_init();
    USB_init();
    init_map_memory();
    XGpio_DiscreteWrite(&Gpio_score, 1, score); // 初始化分数显示

    while (1) {
        MAX3421E_Task();
        USB_Task();

        // ----------------------------------------------------
        // 游戏状态机
        // ----------------------------------------------------
        if (game_state == GAME_STATE_PLAYING) {

            // --- USB 处理 ---
            if (GetUsbTaskState() == USB_STATE_RUNNING) {
                if (!runningdebugflag) {
                    runningdebugflag = 1;
                    device = GetDriverandReport();
                } else if (device == 1) {
                    rcode = kbdPoll(&kbdbuf);
                    if (rcode == hrNAK) {
                    } else if (rcode) {
                        continue;
                    } else {
                        if (kbdbuf.keycode[0] != 0) {
                            char keycode = kbdbuf.keycode[0];
                            // Pacman: WASD / Arrows
                            switch (keycode) {
                                case 0x04: case 0x50: next_direction = DIR_LEFT; break;
                                case 0x07: case 0x4F: next_direction = DIR_RIGHT; break;
                                case 0x1A: case 0x52: next_direction = DIR_UP; break;
                                case 0x16: case 0x51: next_direction = DIR_DOWN; break;
                                // Ghost B: IJKL
                                case 0x0C: ghostB_next_dir = DIR_UP; break;
                                case 0x0D: ghostB_next_dir = DIR_LEFT; break;
                                case 0x0E: ghostB_next_dir = DIR_DOWN; break;
                                case 0x0F: ghostB_next_dir = DIR_RIGHT; break;
                            }
                        }
                    }
                    printHex (kbdbuf.keycode[0], 1);
                } else if (device == 2) {
                    // Ignore Mouse
                }
            } else if (GetUsbTaskState() == USB_STATE_ERROR) {
                if (!errorflag) errorflag = 1;
            } else {
                if (runningdebugflag) {
                    runningdebugflag = 0;
                    MAX3421E_init();
                    USB_init();
                }
                errorflag = 0;
            }

            // --- 物理运动循环 ---
            static int move_counter = 0;
            move_counter++;

            // 速度控制，每隔一个周期 move 一次
            if (move_counter > 1) {
                move_counter = 0;

                // ----------------------------------------
                // 1. Pacman (玩家) 移动
                // ----------------------------------------
                if (next_direction != DIR_STOP && next_direction != current_direction) {
                    if (can_move(pacman_x, pacman_y, next_direction)) {
                        current_direction = next_direction;
                    }
                }
                if (current_direction != DIR_STOP) {
                    if (can_move(pacman_x, pacman_y, current_direction)) {
                        switch (current_direction) {
                            case DIR_LEFT:  pacman_x -= pacman_speed; break;
                            case DIR_RIGHT: pacman_x += pacman_speed; break;
                            case DIR_UP:    pacman_y -= pacman_speed; break;
                            case DIR_DOWN:  pacman_y += pacman_speed; break;
                        }
                    }

                    // 吃豆检测和胜利判定
                    if (check_bean_eat(pacman_x, pacman_y)) {
                        score += 10;
                        XGpio_DiscreteWrite(&Gpio_score, 1, score);

                        // 【胜利判定】
                        if (get_remaining_beans() == 0) {
                            game_state = GAME_STATE_WIN;
                            xil_printf("--- VICTORY! Total Score: %d ---\n", score);
                        }
                    }

                    // 更新 Pacman GPIO
                    XGpio_DiscreteWrite(&Gpio_pacman, 1, (pacman_y << 16) | pacman_x);
                }

                // ----------------------------------------
                // 2. Ghost B (手动 IJKL) 移动
                // ----------------------------------------
                if (ghostB_next_dir != DIR_STOP && ghostB_next_dir != ghostB_dir) {
                    if (can_move(ghostB_x, ghostB_y, ghostB_next_dir))
                        ghostB_dir = ghostB_next_dir;
                }
                if (ghostB_dir != DIR_STOP) {
                    if (can_move(ghostB_x, ghostB_y, ghostB_dir)) {
                        switch (ghostB_dir) {
                            case DIR_LEFT:  ghostB_x -= ghost_speed; break;
                            case DIR_RIGHT: ghostB_x += ghost_speed; break;
                            case DIR_UP:    ghostB_y -= ghost_speed; break;
                            case DIR_DOWN:  ghostB_y += ghost_speed; break;
                        }
                    }
                    XGpio_DiscreteWrite(&Gpio_ghostB, 1, (ghostB_y << 16) | ghostB_x);
                }

                // ----------------------------------------
                // 3. Ghost A (智能 AI - BFS 寻路) 移动
                // ----------------------------------------
                int rel_x_A = ghostA_x - OFFSET_X;
                int rel_y_A = ghostA_y - OFFSET_Y;
                int is_aligned_A = ((rel_x_A % TILE_SIZE == 0) && (rel_y_A % TILE_SIZE == 0));

                if (is_aligned_A) {
                    int gx = rel_x_A / TILE_SIZE;
                    int gy = rel_y_A / TILE_SIZE;
                    int tx = (pacman_x - OFFSET_X + TILE_SIZE/2) / TILE_SIZE;
                    int ty = (pacman_y - OFFSET_Y + TILE_SIZE/2) / TILE_SIZE;

                    if (gx != tx || gy != ty) {
                        int best_dir = bfs_next_move(gx, gy, tx, ty);

                        if (best_dir != DIR_STOP) {
                            ghostA_dir = best_dir;
                        } else if (!can_move(ghostA_x, ghostA_y, ghostA_dir)) {
                             // 如果 BFS 没找到路且当前方向撞墙，随机转向解困
                             ghostA_dir = (rand() % 4) + 1;
                        }
                    }
                }

                // 执行 Ghost A 移动
                if (ghostA_dir != DIR_STOP) {
                    if (can_move(ghostA_x, ghostA_y, ghostA_dir)) {
                        switch (ghostA_dir) {
                            case DIR_LEFT:  ghostA_x -= ghost_speed; break;
                            case DIR_RIGHT: ghostA_x += ghost_speed; break;
                            case DIR_UP:    ghostA_y -= ghost_speed; break;
                            case DIR_DOWN:  ghostA_y += ghost_speed; break;
                        }
                    } else if (is_aligned_A) {
                        // 如果中途撞墙了，并且对齐，立即重新随机选择方向
                        ghostA_dir = (rand() % 4) + 1;
                    }
                }
                XGpio_DiscreteWrite(&Gpio_ghostA, 1, (ghostA_y << 16) | ghostA_x);

                // ----------------------------------------
                // 4. 碰撞检测 【新增】
                // ----------------------------------------

                if (check_ghost_collision(pacman_x, pacman_y, ghostA_x, ghostA_y) ||
                    check_ghost_collision(pacman_x, pacman_y, ghostB_x, ghostB_y)) {

                    game_state = GAME_STATE_OVER;
                    xil_printf("--- GAME OVER! Final Score: %d ---\n", score);
                }

            } // End move_counter

        // ----------------------------------------------------
        // 游戏结束/胜利状态 【新增】
        // ----------------------------------------------------
        } else if (game_state == GAME_STATE_WIN) {

            // 胜利处理：清空角色，停止运动
            clear_characters();
            xil_printf("Game Halted. Press ESC (0x29) to exit.\n");
            // 可以在此添加胜利动画或循环

        } else if (game_state == GAME_STATE_OVER) {

            // 失败处理：清空角色，停止运动
            clear_characters();
            xil_printf("Game Halted. Press ESC (0x29) to exit.\n");
            // 可以在此添加失败动画或循环
        }

    } // End while(1)

    cleanup_platform();
    return 0;
}
