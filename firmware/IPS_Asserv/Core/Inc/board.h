/**
 * @file    board.h
 * @brief   Register-level drivers of the NUCLEO-F411RE for the heater shield.
 *
 * Pin map (Arduino connectors of the Nucleo, see hardware/kicad):
 *   PB5  D4  TIM3_CH2 (AF2)   PWM 1 kHz -> MIC4427 gate driver -> IRLZ34N
 *   PA0  A0  ADC1_IN0         heater current  (AD623 U3)
 *   PA1  A1  ADC1_IN1         heater supply   (47 k / 10 k divider)
 *   PB0  A3  ADC1_IN8         thermistor      (AD623 U2)
 *   PA2  --  USART2_TX (AF7)  ST-LINK virtual COM port, 115200 8N1
 *   PA5  D13 GPIO             user LED LD2 of the Nucleo
 */
#ifndef BOARD_H
#define BOARD_H

#include <stdbool.h>
#include <stdint.h>

#define ADC_CH_CURRENT  0u
#define ADC_CH_SUPPLY   1u
#define ADC_CH_TEMP     8u

void     board_init(void);                      /* call after SystemClock_Config() */
void     pwm_set_duty(float duty);              /* 0..1                            */
uint16_t adc_read_average(uint32_t channel, uint32_t samples);
void     uart_write(const char *s);
void     led_set(bool on);
void     led_toggle(void);

#endif /* BOARD_H */
