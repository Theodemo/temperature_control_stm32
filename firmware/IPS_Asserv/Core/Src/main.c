/* USER CODE BEGIN Header */
/**
  ******************************************************************************
  * @file           : main.c
  * @brief          : Main program body
  ******************************************************************************
  * @attention
  *
  * Copyright (c) 2024 STMicroelectronics.
  * All rights reserved.
  *
  * This software is licensed under terms that can be found in the LICENSE file
  * in the root directory of this software component.
  * If no LICENSE file comes with this software, it is provided AS-IS.
  *
  ******************************************************************************
  */
/* USER CODE END Header */
/* Includes ------------------------------------------------------------------*/
#include "main.h"
#include <stdio.h>
#define MIN(i, j) (((i) < (j)) ? (i) : (j))

/* Private includes ----------------------------------------------------------*/
/* USER CODE BEGIN Includes */

/* USER CODE END Includes */

/* Private typedef -----------------------------------------------------------*/
/* USER CODE BEGIN PTD */

/* USER CODE END PTD */

/* Private define ------------------------------------------------------------*/
/* USER CODE BEGIN PD */

/* USER CODE END PD */

/* Private macro -------------------------------------------------------------*/
/* USER CODE BEGIN PM */

/* USER CODE END PM */

/* Private variables ---------------------------------------------------------*/

/* USER CODE BEGIN PV */

/* USER CODE END PV */

/* Private function prototypes -----------------------------------------------*/
void SystemClock_Config(void);
void TIM2_PWM_Init(uint32_t frequency, uint32_t dutyCycle);
void ADC1_Init(void);
uint32_t ADC1_Read_voltage(void);
uint32_t ADC1_Read_current(void);
/* USER CODE BEGIN PFP */

/* USER CODE END PFP */

/* Private user code ---------------------------------------------------------*/
/* USER CODE BEGIN 0 */

/* USER CODE END 0 */


/**
  * @brief  The application entry point.
  * @retval int
  */
int main(void)
{
    HAL_Init();
    SystemClock_Config();

    TIM2_PWM_Init(1000, 50);
    ADC1_Init();

    float Kp = 10.0;
    float Ki = 0.01;

    float PCp = 23.0;
    float hc = 0.33;

    // T0 recuperable en mesurant la résistance à t=0
    float T0 = 20.5;    // Arbitraire
    float TC = 60.0;

    float T = T0;


    // Constantes pour conversion tension/resistance
    float R1 = 47000;
    float R3 = 47000;
    float R4 = 47000;
    float es = 3.3;

    float rshunt = 0.05;


    float Pe = 0.0;

    float error = 0.0;

    float integral = 0.0;
    float dt = 0.1;
    float t = 0.0;

    uint32_t adc_value;
    float voltage;
    float res;

    float i;
    float v;

    /* Infinite loop */
    /* USER CODE BEGIN WHILE */
    while (1)
    {

    	//Lecture tension
    	adc_value = ADC1_Read_voltage();
    	voltage = (adc_value / 4096.0) * 3.3;

    	//Conversion tension->resistance
    	res = (-R1*(es*R4+voltage*(R3+R4)))/(voltage*(R3+R4)-es*R3);

    	//Conversion resistance->température
    	T = 179.4206241*pow(res,6) -940.11980661*pow(res, 5) + 1951.66842186*pow(res,4) - 2068.89627698*pow(res,3) + 1216.64561436*pow(res,2) - 425.70408789*res + 112.10731758;

    	//Calcul du signal d'erreur
        error = TC - T;
        integral += error * dt;

        //Calcul de la puissance à fournir
        float Pe = Kp * error + Ki * integral;
        Pe = MIN(Pe, 15);

        //Lecture du courant dans la résistance chauffante
        i = ADC1_Read_current()/rshunt;

        //Calcul de la tension à fournir
        v = Pe/i;

        //Calcul du duty cycle à appliquer pour obtenir la tension v
        float duty_cycle = 100 * v/(15/i);
        TIM2->CCR1 = (duty_cycle * (TIM2->ARR + 1)) / 100 - 1;
    }
    /* USER CODE END 3 */
}

void TIM2_PWM_Init(uint32_t frequency, uint32_t dutyCycle)
{
    // Enable clocks for GPIOA and TIM2
    RCC->AHB1ENR |= RCC_AHB1ENR_GPIOAEN;   // Enable clock for GPIOA
    RCC->APB1ENR |= RCC_APB1ENR_TIM2EN;    // Enable clock for TIM2

    // Configure PA0 as alternate function push-pull (PWM output)
    GPIOA->MODER &= ~GPIO_MODER_MODER0;     // Clear mode bits for PA0
    GPIOA->MODER |= GPIO_MODER_MODER0_1;    // Alternate function mode
    GPIOA->OTYPER &= ~GPIO_OTYPER_OT_0;     // Push-pull
    GPIOA->OSPEEDR |= GPIO_OSPEEDER_OSPEEDR0; // High speed
    GPIOA->PUPDR &= ~GPIO_PUPDR_PUPDR0;     // No pull-up, no pull-down
    GPIOA->AFR[0] &= ~GPIO_AFRL_AFRL0;      // Clear AFRL bits for PA0
    GPIOA->AFR[0] |= 0x01;                  // Set PA0 to AF1 (TIM2_CH1)

    // Calculate prescaler and auto-reload register value for desired frequency
    uint32_t timerClock = 84000000; // Assuming APB1 runs at 84 MHz
    uint32_t prescaler = (timerClock / 1000000) - 1; // 1 MHz timer clock
    uint32_t period = (1000000 / frequency) - 1;     // ARR value for desired frequency

    // Configure TIM2
    TIM2->PSC = prescaler;      // Set prescaler value
    TIM2->ARR = period;         // Set auto-reload value
    TIM2->CCR1 = (dutyCycle * (period + 1)) / 100 - 1; // Set duty cycle
    TIM2->CCMR1 &= ~TIM_CCMR1_OC1M;                   // Clear output compare mode bits for channel 1
    TIM2->CCMR1 |= (6 << TIM_CCMR1_OC1M_Pos);         // PWM mode 1
    TIM2->CCMR1 |= TIM_CCMR1_OC1PE;                   // Enable preload register on CCR1
    TIM2->CCER |= TIM_CCER_CC1E;                      // Enable capture/compare on channel 1

    // Enable TIM2
    TIM2->CR1 |= TIM_CR1_CEN;
}

void ADC1_Init(void)                // ADC1 Initialization function
{
    // Enable clocks for GPIOA and ADC1
    RCC->AHB1ENR |= RCC_AHB1ENR_GPIOAEN;   // Enable clock for GPIOA
    RCC->APB2ENR |= RCC_APB2ENR_ADC1EN;    // Enable clock for ADC1

    // Configure PA1 as analog input
    GPIOA->MODER |= GPIO_MODER_MODER1 | GPIO_MODER_MODER1;     // Set PA1 to analog mode
    GPIOA->PUPDR &= ~GPIO_PUPDR_PUPDR1;    // No pull-up, no pull-down

    // Configure ADC1
    ADC1->CR2 &= ~ADC_CR2_ADON;            // Disable ADC1
    ADC1->SQR3 = 1;                        // Set channel 1 in regular sequence register
    ADC1->CR2 |= ADC_CR2_ADON;             // Enable ADC1
}

uint32_t ADC1_Read_voltage(void)            // ADC1 Read function
{
	ADC1->SQR3 = 1;
    ADC1->CR2 |= ADC_CR2_SWSTART;          // Start conversion
    while (!(ADC1->SR & ADC_SR_EOC));      // Wait for conversion complete
    return ADC1->DR;                       // Read conversion result
}

uint32_t ADC1_Read_current(void)            // ADC1 Read function
{
	ADC1->SQR3 = 2;
    ADC1->CR2 |= ADC_CR2_SWSTART;          // Start conversion
    while (!(ADC1->SR & ADC_SR_EOC));      // Wait for conversion complete
    return ADC1->DR;                       // Read conversion result
}

/**
  * @brief System Clock Configuration
  * @retval None
  */
void SystemClock_Config(void)
{
    RCC_OscInitTypeDef RCC_OscInitStruct = {0};
    RCC_ClkInitTypeDef RCC_ClkInitStruct = {0};

    /** Configure the main internal regulator output voltage
    */
    __HAL_RCC_PWR_CLK_ENABLE();
    __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);

    /** Initializes the RCC Oscillators according to the specified parameters
    * in the RCC_OscInitTypeDef structure.
    */
    RCC_OscInitStruct.OscillatorType = RCC_OSCILLATORTYPE_HSI;
    RCC_OscInitStruct.HSIState = RCC_HSI_ON;
    RCC_OscInitStruct.HSICalibrationValue = RCC_HSICALIBRATION_DEFAULT;
    RCC_OscInitStruct.PLL.PLLState = RCC_PLL_NONE;
    if (HAL_RCC_OscConfig(&RCC_OscInitStruct) != HAL_OK)
    {
        Error_Handler();
    }

    /** Initializes the CPU, AHB and APB buses clocks
    */
    RCC_ClkInitStruct.ClockType = RCC_CLOCKTYPE_HCLK | RCC_CLOCKTYPE_SYSCLK
                                | RCC_CLOCKTYPE_PCLK1 | RCC_CLOCKTYPE_PCLK2;
    RCC_ClkInitStruct.SYSCLKSource = RCC_SYSCLKSOURCE_HSI;
    RCC_ClkInitStruct.AHBCLKDivider = RCC_SYSCLK_DIV1;
    RCC_ClkInitStruct.APB1CLKDivider = RCC_HCLK_DIV1;
    RCC_ClkInitStruct.APB2CLKDivider = RCC_HCLK_DIV1;

    if (HAL_RCC_ClockConfig(&RCC_ClkInitStruct, FLASH_LATENCY_0) != HAL_OK)
    {
        Error_Handler();
    }
}

/* USER CODE BEGIN 4 */

/* USER CODE END 4 */

/**
  * @brief  This function is executed in case of error occurrence.
  * @retval None
  */
void Error_Handler(void)
{
    /* USER CODE BEGIN Error_Handler_Debug */
    /* User can add his own implementation to report the HAL error return state */
    __disable_irq();
    while (1)
    {
    }
    /* USER CODE END Error_Handler_Debug */
}

#ifdef  USE_FULL_ASSERT
/**
  * @brief  Reports the name of the source file and the source line number
  *         where the assert_param error has occurred.
  * @param  file: pointer to the source file name
  * @param  line: assert_param error line source number
  * @retval None
  */
void assert_failed(uint8_t *file, uint32_t line)
{
    /* USER CODE BEGIN 6 */
    /* User can add his own implementation to report the file name and line number,
       ex: printf("Wrong parameters value: file %s on line %d\r\n", file, line) */
    /* USER CODE END 6 */
}
#endif /* USE_FULL_ASSERT */
