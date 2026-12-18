#ifndef IIR_CONFIG_H_
#define IIR_CONFIG_H_
#include "_config/_config.h"

#define IIR_CONFIG_VERSION				261218

#if PRODUCT_DEMO
	#define IIR_USE_DEMO_COMMANDS 		1
	#define IIR_CONFIG_DONE
#endif

// ========================================
// Error handling
// ========================================

#ifndef IIR_CONFIG_DONE
	#error "Missing config"
#endif

#endif
