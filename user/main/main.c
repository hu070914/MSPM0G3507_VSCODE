/**
 * @file main.c
 * @brief MSPM0G3507 最小应用入口
 */

#include "ti_msp_dl_config.h"

int main(void)
{
    SYSCFG_DL_init();

    DL_GPIO_initPeripheralOutputFunction(IOMUX_PINCM50, IOMUX_PINCM50_PF_GPIOB_DIO22);
    DL_GPIO_enableOutput(GPIOB, DL_GPIO_PIN_22);
    DL_GPIO_setPins(GPIOB, DL_GPIO_PIN_22);

    while (1)
    {
    }
}