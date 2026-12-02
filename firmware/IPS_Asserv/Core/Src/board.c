/**
 * @file    board.c
 * @brief   Register-level drivers of the NUCLEO-F411RE for the heater shield.
 *
 * Clocks (SystemClock_Config in main.c): SYSCLK = HCLK = 84 MHz, PCLK1 = 42 MHz
 * (APB1 timers at 84 MHz), PCLK2 = 84 MHz. The timer prescaler and the baud rate
 * are computed from the actual bus clocks, not hard-coded.
 */
#include "board.h"

#include "main.h"

#define PWM_FREQ_HZ  1000u
#define PWM_STEPS    1000u              /* duty resolution 0.1 % */
#define UART_BAUD    115200u

enum { PIN_INPUT = 0u, PIN_OUTPUT = 1u, PIN_AF = 2u, PIN_ANALOG = 3u };

static void gpio_mode(GPIO_TypeDef *port, uint32_t pin, uint32_t mode)
{
    port->MODER = (port->MODER & ~(3u << (2u * pin))) | (mode << (2u * pin));
}

static void gpio_af(GPIO_TypeDef *port, uint32_t pin, uint32_t af)
{
    const uint32_t shift = 4u * (pin & 7u);
    port->AFR[pin >> 3] = (port->AFR[pin >> 3] & ~(0xFu << shift)) | (af << shift);
    gpio_mode(port, pin, PIN_AF);
}

static uint32_t apb1_timer_clock(void)
{
    /* the APB1 timers run at 2 x PCLK1 when the APB1 prescaler is not 1 */
    const uint32_t pclk1 = HAL_RCC_GetPCLK1Freq();
    return ((RCC->CFGR & RCC_CFGR_PPRE1) == RCC_CFGR_PPRE1_DIV1) ? pclk1 : 2u * pclk1;
}

/* ---- PWM: TIM3 channel 2 on PB5 ----------------------------------------------------- */

static void pwm_init(void)
{
    TIM3->CR1 = 0;
    TIM3->PSC = apb1_timer_clock() / (PWM_FREQ_HZ * PWM_STEPS) - 1u;   /* 1 MHz count */
    TIM3->ARR = PWM_STEPS - 1u;                                        /* 1 kHz       */
    TIM3->CCR2 = 0;                                                    /* heater off  */
    TIM3->CCMR1 = (6u << TIM_CCMR1_OC2M_Pos) | TIM_CCMR1_OC2PE;        /* PWM mode 1  */
    TIM3->CCER = TIM_CCER_CC2E;
    TIM3->CR1 = TIM_CR1_ARPE;
    TIM3->EGR = TIM_EGR_UG;                                            /* load PSC/ARR */
    TIM3->CR1 |= TIM_CR1_CEN;
    /* only now hand the pin to the timer: its output is already low (R12 holds the
       gate driver input low while the pin is still an input) */
    gpio_af(GPIOB, 5u, 2u);
}

void pwm_set_duty(float duty)
{
    if (!(duty > 0.0f)) {               /* also catches NaN */
        duty = 0.0f;
    } else if (duty > 1.0f) {
        duty = 1.0f;
    }
    /* PWM mode 1: output high while CNT < CCR2, so CCR2 = 1000 > ARR is 100 % */
    TIM3->CCR2 = (uint32_t)(duty * (float)PWM_STEPS + 0.5f);
}

/* ---- ADC1: PA0 (IN0), PA1 (IN1), PB0 (IN8) ------------------------------------------ */

static void adc_init(void)
{
    gpio_mode(GPIOA, 0u, PIN_ANALOG);
    gpio_mode(GPIOA, 1u, PIN_ANALOG);
    gpio_mode(GPIOB, 0u, PIN_ANALOG);

    ADC1_COMMON->CCR = ADC_CCR_ADCPRE_0;            /* ADCCLK = PCLK2 / 4 = 21 MHz      */
    ADC1->CR1 = 0;                                  /* 12 bits, single channel         */
    ADC1->CR2 = 0;                                  /* software start, right aligned   */
    ADC1->SMPR2 = (6u << ADC_SMPR2_SMP0_Pos)        /* 144 cycles = 6.9 us per sample  */
                | (6u << ADC_SMPR2_SMP1_Pos)
                | (6u << ADC_SMPR2_SMP8_Pos);
    ADC1->SQR1 = 0;                                 /* one conversion per sequence     */
    ADC1->CR2 = ADC_CR2_ADON;
    HAL_Delay(1);                                   /* ADC stabilisation time          */
}

static uint16_t adc_read(uint32_t channel)
{
    ADC1->SQR3 = channel;
    ADC1->SR = 0;                                   /* clear EOC and OVR */
    ADC1->CR2 |= ADC_CR2_SWSTART;
    while ((ADC1->SR & ADC_SR_EOC) == 0u) {
    }
    return (uint16_t)ADC1->DR;
}

uint16_t adc_read_average(uint32_t channel, uint32_t samples)
{
    uint32_t sum = 0;
    for (uint32_t i = 0; i < samples; i++) {
        sum += adc_read(channel);
    }
    return (uint16_t)((sum + samples / 2u) / samples);
}

/* ---- USART2 TX on PA2 (ST-LINK virtual COM port) ------------------------------------ */

static void uart_init(void)
{
    USART2->CR1 = 0;
    USART2->BRR = (HAL_RCC_GetPCLK1Freq() + UART_BAUD / 2u) / UART_BAUD;   /* oversampling 16 */
    USART2->CR1 = USART_CR1_UE | USART_CR1_TE;
    gpio_af(GPIOA, 2u, 7u);
}

void uart_write(const char *s)
{
    while (*s != '\0') {
        while ((USART2->SR & USART_SR_TXE) == 0u) {
        }
        USART2->DR = (uint8_t)*s++;
    }
}

/* ---- User LED LD2 on PA5 ------------------------------------------------------------ */

void led_set(bool on)
{
    GPIOA->BSRR = on ? (1u << 5) : (1u << (5 + 16));
}

void led_toggle(void)
{
    GPIOA->ODR ^= (1u << 5);
}

void board_init(void)
{
    RCC->AHB1ENR |= RCC_AHB1ENR_GPIOAEN | RCC_AHB1ENR_GPIOBEN;
    RCC->APB1ENR |= RCC_APB1ENR_TIM3EN | RCC_APB1ENR_USART2EN;
    RCC->APB2ENR |= RCC_APB2ENR_ADC1EN;
    (void)RCC->APB2ENR;                             /* wait for the clocks to be enabled */

    pwm_init();
    adc_init();
    uart_init();
    gpio_mode(GPIOA, 5u, PIN_OUTPUT);
    led_set(false);
}
