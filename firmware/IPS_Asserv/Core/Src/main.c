/* USER CODE BEGIN Header */
/**
  ******************************************************************************
  * @file           : main.c
  * @brief          : Temperature control of a heating resistor (NUCLEO-F411RE).
  ******************************************************************************
  * Every 100 ms: read the thermistor, the heater current and the supply voltage,
  * run the PI controller (control.c) and update the PWM duty cycle. A CSV line
  * is sent every second on the ST-LINK virtual COM port (115200 8N1).
  *
  * User LED LD2: steady = regulating, slow blink = 15 V supply absent,
  * fast blink = fault (heater off until reset).
  ******************************************************************************
  */
/* USER CODE END Header */
/* Includes ------------------------------------------------------------------*/
#include "main.h"

/* Private includes ----------------------------------------------------------*/
/* USER CODE BEGIN Includes */
#include "board.h"
#include "control.h"
/* USER CODE END Includes */

/* Private define ------------------------------------------------------------*/
/* USER CODE BEGIN PD */
#define ADC_SAMPLES        16u     /* averaged conversions per channel and period */
#define TELEMETRY_PERIODS  10u     /* one CSV line per second                      */
#define WATCHDOG_MS        500u    /* resets the MCU (heater off) if the loop stops */
/* USER CODE END PD */

/* Private variables ---------------------------------------------------------*/
/* USER CODE BEGIN PV */
static ctrl_t ctrl;
/* USER CODE END PV */

/* Private function prototypes -----------------------------------------------*/
void SystemClock_Config(void);
/* USER CODE BEGIN PFP */
static void watchdog_start(uint32_t timeout_ms);
static void watchdog_feed(void);
static void update_led(uint32_t period);
/* USER CODE END PFP */

/**
  * @brief  The application entry point.
  * @retval int
  */
int main(void)
{
  HAL_Init();
  SystemClock_Config();

  /* USER CODE BEGIN 2 */
  board_init();
  ctrl_init(&ctrl);
  watchdog_start(WATCHDOG_MS);
  char line[128];
  uart_write("\r\n# NUCLEO-F411RE heating resistor, PI temperature control\r\n");
  uart_write(CTRL_CSV_HEADER);

  uint32_t period = 0;
  uint32_t next = HAL_GetTick();
  /* USER CODE END 2 */

  /* Infinite loop */
  /* USER CODE BEGIN WHILE */
  while (1)
  {
    /* fixed 100 ms period (SysTick at 1 ms), whatever the duration of the step */
    next += CONTROL_PERIOD_MS;
    while ((int32_t)(HAL_GetTick() - next) < 0) {
    }

    const ctrl_inputs_t in = {
      .temp    = adc_read_average(ADC_CH_TEMP, ADC_SAMPLES),
      .current = adc_read_average(ADC_CH_CURRENT, ADC_SAMPLES),
      .supply  = adc_read_average(ADC_CH_SUPPLY, ADC_SAMPLES),
    };
    pwm_set_duty(ctrl_step(&ctrl, &in, SETPOINT_C));
    watchdog_feed();

    period++;
    update_led(period);
    if (period % TELEMETRY_PERIODS == 0u) {
      ctrl_format_csv(line, sizeof line, &ctrl, (float)period * CONTROL_PERIOD_S, SETPOINT_C);
      uart_write(line);
    }
    /* USER CODE END WHILE */

    /* USER CODE BEGIN 3 */
  }
  /* USER CODE END 3 */
}

/**
  * @brief System Clock Configuration
  *        HSI 16 MHz -> PLL (M = 16, N = 336, P = 4) -> SYSCLK = 84 MHz,
  *        APB1 = 42 MHz (timers 84 MHz), APB2 = 84 MHz, 2 flash wait states.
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
  RCC_OscInitStruct.PLL.PLLState = RCC_PLL_ON;
  RCC_OscInitStruct.PLL.PLLSource = RCC_PLLSOURCE_HSI;
  RCC_OscInitStruct.PLL.PLLM = 16;
  RCC_OscInitStruct.PLL.PLLN = 336;
  RCC_OscInitStruct.PLL.PLLP = RCC_PLLP_DIV4;
  RCC_OscInitStruct.PLL.PLLQ = 7;
  if (HAL_RCC_OscConfig(&RCC_OscInitStruct) != HAL_OK)
  {
    Error_Handler();
  }

  /** Initializes the CPU, AHB and APB buses clocks
  */
  RCC_ClkInitStruct.ClockType = RCC_CLOCKTYPE_HCLK|RCC_CLOCKTYPE_SYSCLK
                              |RCC_CLOCKTYPE_PCLK1|RCC_CLOCKTYPE_PCLK2;
  RCC_ClkInitStruct.SYSCLKSource = RCC_SYSCLKSOURCE_PLLCLK;
  RCC_ClkInitStruct.AHBCLKDivider = RCC_SYSCLK_DIV1;
  RCC_ClkInitStruct.APB1CLKDivider = RCC_HCLK_DIV2;
  RCC_ClkInitStruct.APB2CLKDivider = RCC_HCLK_DIV1;

  if (HAL_RCC_ClockConfig(&RCC_ClkInitStruct, FLASH_LATENCY_2) != HAL_OK)
  {
    Error_Handler();
  }
}

/* USER CODE BEGIN 4 */
static void watchdog_start(uint32_t timeout_ms)
{
  DBGMCU->APB1FZ |= DBGMCU_APB1_FZ_DBG_IWDG_STOP;  /* frozen while halted by the debugger */
  IWDG->KR = 0xCCCCu;                              /* start (LSI ~32 kHz)               */
  IWDG->KR = 0x5555u;                              /* unlock PR and RLR                 */
  IWDG->PR = 3u;                                   /* LSI / 32 -> ~1 kHz                */
  IWDG->RLR = timeout_ms;
  while (IWDG->SR != 0u) {
  }
  IWDG->KR = 0xAAAAu;
}

static void watchdog_feed(void)
{
  IWDG->KR = 0xAAAAu;
}

static void update_led(uint32_t period)
{
  if (ctrl_is_fault(&ctrl)) {
    led_toggle();                                  /* 5 Hz   */
  } else if (ctrl.state == CTRL_NO_SUPPLY) {
    led_set((period / 5u) % 2u == 0u);             /* 1 Hz   */
  } else {
    led_set(true);
  }
}
/* USER CODE END 4 */

/**
  * @brief  This function is executed in case of error occurrence.
  * @retval None
  */
void Error_Handler(void)
{
  /* USER CODE BEGIN Error_Handler_Debug */
  TIM3->CCR2 = 0;                                  /* heater off */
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
  (void)file;
  (void)line;
  /* USER CODE END 6 */
}
#endif /* USE_FULL_ASSERT */
