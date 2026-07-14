/**
 * @file main.c
 * @brief MSPM0G3507 最小应用入口
 */

#include "ti_msp_dl_config.h"

/**
 * @brief 应用入口
 * @return int 不返回
 */
int main(void)
{
    SYSCFG_DL_init();

    // 默认仅完成板级初始化，不启动 FreeRTOS 调度器
    while (1)
    {
        
    }
}
