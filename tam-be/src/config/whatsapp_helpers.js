const axios = require('axios');

module.exports = {
    /**
     * Send WhatsApp message invitation using Qontak API
     * @param {string} toName - Recipient name
     * @param {string} toNumber - Recipient phone number (format: 628xxx, without +)
     * @param {string} token - JWT token for authentication
     * @returns {Promise<Object>} - Response from Qontak API
     */
    sendWhatsAppInvite: async (toName, toNumber, token) => {
        try {
            const url = process.env.QONTAK_API_URL || 'https://service-chat.qontak.com/api/open/v1/broadcasts/whatsapp/direct';

            const payload = {
                to_name: toName,
                to_number: toNumber,
                message_template_id: process.env.QONTAK_MESSAGE_TEMPLATE_ID,
                channel_integration_id: process.env.QONTAK_CHANNEL_INTEGRATION_ID,
                language: {
                    code: process.env.QONTAK_LANGUAGE_CODE || 'id'
                },
                parameters: {
                    body: [
                        {
                            key: "1",
                            value_text: toName,
                            value: "participant_name"
                        }
                    ],
                    buttons: [
                        {
                            index: "0",
                            type: "url",
                            value: `/api/v1/authentication/update-login/${token}`
                        }
                    ]
                }
            };

            const response = await axios.post(url, payload, {
                headers: {
                    'Authorization': `Bearer ${process.env.QONTAK_API_TOKEN}`,
                    'Content-Type': 'application/json'
                }
            });

            console.log('WhatsApp message sent successfully:', response.data);
            return response.data;

        } catch (error) {
            console.error('Error sending WhatsApp message:', error.response?.data || error.message);
            throw error;
        }
    },

    /**
     * Send WhatsApp message invitation for spouse using Qontak API
     * @param {string} toName - Spouse name
     * @param {string} toNumber - Spouse phone number (format: 628xxx, without +)
     * @param {string} mainUserName - Main user name for the message
     * @param {string} token - JWT token for authentication
     * @returns {Promise<Object>} - Response from Qontak API
     */
    sendSpouseWhatsAppInvite: async (toName, toNumber, mainUserName, token) => {
        try {
            const url = process.env.QONTAK_API_URL || 'https://service-chat.qontak.com/api/open/v1/broadcasts/whatsapp/direct';

            const payload = {
                to_name: toName,
                to_number: toNumber,
                message_template_id: process.env.QONTAK_SPOUSE_TEMPLATE_ID || process.env.QONTAK_MESSAGE_TEMPLATE_ID,
                channel_integration_id: process.env.QONTAK_CHANNEL_INTEGRATION_ID,
                language: {
                    code: process.env.QONTAK_LANGUAGE_CODE || 'id'
                },
                parameters: {
                    body: [
                        {
                            key: "1",
                            value_text: toName,
                            value: "participant_name"
                        },
                        {
                            key: "2",
                            value_text: mainUserName,
                            value: "main_user_name"
                        }
                    ],
                    buttons: [
                        {
                            index: "0",
                            type: "url",
                            value: `${process.env.API_URL}/api/v1/authentication/update-login/${token}`
                        }
                    ]
                }
            };

            const response = await axios.post(url, payload, {
                headers: {
                    'Authorization': `Bearer ${process.env.QONTAK_API_TOKEN}`,
                    'Content-Type': 'application/json'
                }
            });

            console.log('WhatsApp message for spouse sent successfully:', response.data);
            return response.data;

        } catch (error) {
            console.error('Error sending spouse WhatsApp message:', error.response?.data || error.message);
            throw error;
        }
    },

    /**
     * Format phone number to Indonesian format (62xxx)
     * @param {string} phone - Phone number in various formats
     * @returns {string} - Formatted phone number
     */
    formatPhoneNumber: (phone) => {
        if (!phone) return null;

        // Remove all non-numeric characters
        let cleaned = phone.replace(/\D/g, '');

        // Remove leading 0 and replace with 62
        if (cleaned.startsWith('0')) {
            cleaned = '62' + cleaned.substring(1);
        }

        // If already starts with 62, keep it
        if (!cleaned.startsWith('62')) {
            cleaned = '62' + cleaned;
        }

        return cleaned;
    }
};
