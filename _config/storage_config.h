#if COMPONENT_STORAGE
#ifndef STORAGE_CONFIG_H_
#define STORAGE_CONFIG_H_
#include "_config/_config.h"

#define STORAGE_CONFIG_VERSION				261231

#if PRODUCT_DEMO
	#define STORAGE_VAR_NAME_BUF_SIZE		32					// Including NUL
	#define	STORAGE_USE_DEMO_COMMANDS		1

	#if ESP_PLATFORM
		#define STORAGE_NAMESPACE			"nvs"
	#endif

	#if WIN32 || WIN64 || __linux__
		#define STORAGE_FOLDER				"var"
	#endif

	#if PICO_RP2040 || PICO_RP2350
		#define STORAGE_FLASH_SIZE			(64 * 1024)
	#endif

	#define STORAGE_CONFIG_DONE
#endif

// ========================================
// Error handling
// ========================================

#ifndef STORAGE_CONFIG_DONE
	#error "Missing config"
#endif

#endif /* STORAGE_CONFIG_H_ */
#endif
