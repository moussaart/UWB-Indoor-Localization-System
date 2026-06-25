/*
 * Random Forest Classifier Prediction Header
 * 
 * This header file provides the interface for the RFC model prediction function.
 */

#ifndef MODEL_PREDICT_H
#define MODEL_PREDICT_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

// Number of input features
#define N_FEATURES 4

// Feature indices
#define FEAT_RANGE 0
#define FEAT_FP_AMP1 1
#define FEAT_FP_AMP3 2
#define FEAT_RXPACC 3

/**
 * Predict class label for input features using Random Forest
 * 
 * @param features Array of length N_FEATURES containing:
 *                 [RANGE, FP_AMP1, FP_AMP3, RXPACC]
 * @return Predicted class label: 0 for LOS (Line-of-Sight), 1 for NLOS (Non-Line-of-Sight)
 */
int rfc_predict(const float *features);

/**
 * Get prediction probability (confidence)
 * 
 * @param features Array of length N_FEATURES
 * @return Probability (0.0 to 1.0) representing confidence in the prediction
 */
float predict_proba(const float *features);

#ifdef __cplusplus
}
#endif

#endif /* MODEL_PREDICT_H */
