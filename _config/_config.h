#ifndef GENERAL_CONFIG_H_
#define GENERAL_CONFIG_H_

// Product selection
#define PRODUCT_DEMO						1
// #define PRODUCT_DEMO_A					0
// #define PRODUCT_DEMO_B					0

// Components for each product
#if PRODUCT_DEMO
	#define COMPONENT_CRC					1
	#define COMPONENT_CIPHER_AES128			1
	#define COMPONENT_CIPHER_SBOX			1
	#define COMPONENT_FILTER_IIR			1
	#define COMPONENT_PLAYER				1
	#define COMPONENT_STORAGE				1
	
	#if ESP_PLATFORM
		#define COMPONENT_TOOLS_ESP32		1
	#endif

	#if PICO_RP2040 || PICO_RP2350
		#define COMPONENT_TOOLS_RP			1
	#endif
#endif

#if PRODUCT_DEMO_A
	#define COMPONENT_CRC					0
	#define COMPONENT_CIPHER_AES128			0
	#define COMPONENT_CIPHER_SBOX			0
	#define COMPONENT_TOOLS_ESP32			0
	#define COMPONENT_TOOLS_RP				0
#endif

#if PRODUCT_DEMO_B
	#define COMPONENT_CRC					1
	#define COMPONENT_CIPHER_AES128			0
	#define COMPONENT_CIPHER_SBOX			0
	#define COMPONENT_TOOLS_ESP32			0
	#define COMPONENT_TOOLS_RP				0
#endif

#endif