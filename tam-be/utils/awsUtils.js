const AWS = require('aws-sdk');
const { promisify } = require('util');
const sleep = promisify(setTimeout);

/**
 * Retry configuration
 */
const DEFAULT_RETRY_CONFIG = {
    maxRetries: 3,
    initialDelayMs: 1000,
    maxDelayMs: 5000,
    backoffMultiplier: 2
};

/**
 * Implements exponential backoff retry logic for AWS operations
 * @param {Function} operation - The AWS operation to retry
 * @param {Object} retryConfig - Custom retry configuration (optional)
 * @returns {Promise} - Resolves with operation result or rejects with error after all retries
 */
async function withRetry(operation, retryConfig = {}) {
    const config = { ...DEFAULT_RETRY_CONFIG, ...retryConfig };
    let lastError;
    let currentDelay = config.initialDelayMs;

    for (let attempt = 1; attempt <= config.maxRetries; attempt++) {
        try {
            return await operation();
        } catch (error) {
            lastError = error;
            
            // Check if error is retryable
            if (!isRetryableError(error) || attempt === config.maxRetries) {
                throw error;
            }

            // Log retry attempt
            console.log(`AWS operation failed (attempt ${attempt}/${config.maxRetries}). Retrying in ${currentDelay}ms...`, error.message);
            
            // Wait before retry
            await sleep(currentDelay);
            
            // Calculate next delay with exponential backoff
            currentDelay = Math.min(
                currentDelay * config.backoffMultiplier,
                config.maxDelayMs
            );
        }
    }

    throw lastError;
}

/**
 * Determines if an error is retryable
 * @param {Error} error - The error to check
 * @returns {boolean} - True if the error is retryable
 */
function isRetryableError(error) {
    // Network errors
    if (error.code === 'NetworkingError' || error.code === 'ECONNRESET' || error.code === 'ETIMEDOUT') {
        return true;
    }

    // AWS specific errors
    const retryableAwsErrors = [
        'RequestTimeout',
        'TooManyRequestsException',
        'InternalError',
        'ServiceUnavailable',
        'ThrottlingException',
        'ProvisionedThroughputExceededException'
    ];

    return retryableAwsErrors.includes(error.code);
}

/**
 * Upload a file to S3 with retry logic
 * @param {AWS.S3} s3Client - Initialized S3 client
 * @param {Object} params - S3 upload parameters
 * @param {Object} retryConfig - Custom retry configuration (optional)
 * @returns {Promise} - Resolves with upload result
 */
async function uploadToS3WithRetry(s3Client, params, retryConfig) {
    return withRetry(
        () => s3Client.upload(params).promise(),
        retryConfig
    );
}

module.exports = {
    withRetry,
    uploadToS3WithRetry,
    DEFAULT_RETRY_CONFIG
};
