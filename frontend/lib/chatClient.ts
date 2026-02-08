import { ChatResponse } from '../types/chat';

const API_BASE_URL = process.env.NEXT_PUBLIC_API_BASE_URL || 'http://localhost:8000';

interface ChatRequest {
  conversation_id?: string;
  message: string;
}

/**
 * Sends a chat message to the backend API
 * @param userId The ID of the user sending the message
 * @param request The chat request containing the message and optional conversation ID
 * @returns Promise resolving to the chat response
 */
export const sendChatMessage = async (
  userId: string,
  request: ChatRequest
): Promise<ChatResponse> => {
  try {
    const response = await fetch(`${API_BASE_URL}/api/${userId}/chat`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
      },
      body: JSON.stringify(request),
    });

    if (!response.ok) {
      const errorData = await response.json();
      throw new Error(errorData.detail || `HTTP error! status: ${response.status}`);
    }

    const data: ChatResponse = await response.json();
    return data;
  } catch (error) {
    console.error('Error sending chat message:', error);
    throw error;
  }
};

/**
 * Gets conversation history from the backend API
 * @param userId The ID of the user whose conversation history to retrieve
 * @param conversationId The ID of the conversation to retrieve
 * @returns Promise resolving to the conversation history
 */
export const getConversationHistory = async (
  userId: string,
  conversationId: string
): Promise<any[]> => {
  try {
    const response = await fetch(`${API_BASE_URL}/api/${userId}/conversations/${conversationId}/messages`, {
      method: 'GET',
      headers: {
        'Content-Type': 'application/json',
      },
    });

    if (!response.ok) {
      const errorData = await response.json();
      throw new Error(errorData.detail || `HTTP error! status: ${response.status}`);
    }

    const data: any[] = await response.json();
    return data;
  } catch (error) {
    console.error('Error getting conversation history:', error);
    throw error;
  }
};

/**
 * Creates a new conversation
 * @param userId The ID of the user creating the conversation
 * @returns Promise resolving to the new conversation ID
 */
export const createConversation = async (userId: string): Promise<string> => {
  try {
    // In the current implementation, we can just initiate a chat without a conversation ID
    // which will create a new conversation on the backend
    const response = await fetch(`${API_BASE_URL}/api/${userId}/chat`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({ message: "" }), // Empty message to initialize conversation
    });

    if (!response.ok) {
      const errorData = await response.json();
      throw new Error(errorData.detail || `HTTP error! status: ${response.status}`);
    }

    const data: { conversation_id: string } = await response.json();
    return data.conversation_id;
  } catch (error) {
    console.error('Error creating conversation:', error);
    throw error;
  }
};