#include <stm32f1xx.h>

static void delay(int ms)
{
    while (ms-- > 0)
    {
        volatile int x = 1000;
        while (x-- > 0)
            __asm("nop");
    }
}

int main(void)
{
    RCC->APB2ENR |= RCC_APB2ENR_IOPCEN; /* Enable GPIOC clock */
    GPIOC->CRH |= GPIO_CRH_MODE13_1;    /* PC13 output mode, max speed 2 MHz. */

    while (1)
    {
        GPIOC->BSRR = GPIO_BSRR_BS13;
        delay(1000);
        GPIOC->BRR = GPIO_BRR_BR13;
        delay(1000);
    }
}
