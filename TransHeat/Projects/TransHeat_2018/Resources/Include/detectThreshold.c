#ifndef detectThreshold_c
#define detectThreshold_c

typedef struct { /* Structure used to store data */
	double threshold;
	double input_to_check;
	double input_a;
	double input_b;
	double output_a_or_b;
} DetectThresholdStruct;

void* initialiseDetectThreshold(double threshold, double input_to_check, double input_a, double input_b, double output_initialise) {
	
	DetectThresholdStruct* detectThresholdStruct = (DetectThresholdStruct *)malloc(sizeof(DetectThresholdStruct));
	if (detectThresholdStruct == NULL) {
		ModelicaError("Insufficient memory to allocate DetectThresholdStruct");
	}

	/* Initialise */
	detectThresholdStruct->threshold = threshold;
	detectThresholdStruct->input_to_check = input_to_check;
	detectThresholdStruct->input_a = input_a;
	detectThresholdStruct->input_b = input_b;
	detectThresholdStruct->output_a_or_b = output_initialise;

	return (void *)detectThresholdStruct;
}

void closeDetectThreshold(void *externalObject) {
	
	DetectThresholdStruct* detectThresholdStruct = (DetectThresholdStruct *)externalObject;
	
	if (detectThresholdStruct != NULL) {
		free(detectThresholdStruct);
	}
}

double detectThreshold_signalGreaterThreshold(double input_to_check, void *externalObject) {
	
	DetectThresholdStruct* detectThresholdStruct = (DetectThresholdStruct *)externalObject;

	/* Checks if input signal is greater equal threshold */
	detectThresholdStruct->input_to_check = input_to_check;
	
	if (detectThresholdStruct->input_to_check >= detectThresholdStruct->threshold) {
		detectThresholdStruct->output_a_or_b = detectThresholdStruct->input_a;
	} else  {
		detectThresholdStruct->output_a_or_b = detectThresholdStruct->input_b;
	}
	
	return detectThresholdStruct->output_a_or_b;
}

double detectThreshold_signalSlighterThreshold(double input_to_check, void *externalObject) {
	
	DetectThresholdStruct* detectThresholdStruct = (DetectThresholdStruct *)externalObject;

	/* Checks if input signal is slighter equal threshold */
	detectThresholdStruct->input_to_check = input_to_check;
	
	if (detectThresholdStruct->input_to_check <= detectThresholdStruct->threshold) {
		detectThresholdStruct->output_a_or_b = detectThresholdStruct->input_a;
	} else  {
		detectThresholdStruct->output_a_or_b = detectThresholdStruct->input_b;
	}
	
	return detectThresholdStruct->output_a_or_b;
}

#endif