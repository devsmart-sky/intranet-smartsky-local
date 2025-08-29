// hooks/useWebSocket.ts
import { useState, useEffect, useRef, useCallback } from 'react';
import { OnlineUser } from '../types';

interface WebSocketMessage {
  type: string;
  data?: any;
  message?: string;
  timestamp?: number;
}

interface UseWebSocketProps {
  user: any;
  token: string | null;
}

export const useWebSocket = ({ user, token }: UseWebSocketProps) => {
  const [onlineUsers, setOnlineUsers] = useState<OnlineUser[]>([]);
  const [isConnected, setIsConnected] = useState(false);
  const [connectionError, setConnectionError] = useState<string | null>(null);
  
  const wsRef = useRef<WebSocket | null>(null);
  const heartbeatRef = useRef<number | null>(null);
  const reconnectTimeoutRef = useRef<number | null>(null);
  const reconnectAttempts = useRef(0);
  const maxReconnectAttempts = 5;

  const connect = useCallback(() => {
    if (!user || !token) return;

    try {
      const wsUrl = `http://localhost:5000`;
      
      wsRef.current = new WebSocket(wsUrl);

      wsRef.current.onopen = () => {
        setIsConnected(true);
        setConnectionError(null);
        reconnectAttempts.current = 0;

        // Autentica o usuário
        wsRef.current?.send(JSON.stringify({
          type: 'auth',
          token,
          userData: {
            name: user.name,
            email: user.email,
            role: user.role,
            photo: user.photo
          }
        }));

        // Inicia heartbeat
        startHeartbeat();
      };

      wsRef.current.onmessage = (event) => {
        try {
          const message: WebSocketMessage = JSON.parse(event.data);
          
          switch (message.type) {
            case 'authSuccess':
              // Solicita lista de usuários online
              wsRef.current?.send(JSON.stringify({
                type: 'getOnlineUsers'
              }));
              break;

            case 'authError':
              console.error('Erro de autenticação:', message.message);
              setConnectionError(message.message || 'Erro de autenticação');
              break;

            case 'onlineUsers':
              setOnlineUsers(message.data || []);
              break;

            case 'heartbeatAck':
              // Heartbeat confirmado
              break;

            case 'userTyping':
              // Para futuras funcionalidades
              break;

            default:
              console.log('Mensagem WebSocket não reconhecida:', message);
          }
        } catch (error) {
          console.error('Erro ao processar mensagem WebSocket:', error);
        }
      };

      wsRef.current.onclose = (event) => {
        console.log('WebSocket desconectado', event.code, event.reason);
        setIsConnected(false);
        stopHeartbeat();

        // Reconecta automaticamente se não foi intencional
        if (event.code !== 1000 && reconnectAttempts.current < maxReconnectAttempts) {
          const delay = Math.pow(2, reconnectAttempts.current) * 1000; // Backoff exponencial
          console.log(`Tentativa de reconexão em ${delay}ms (tentativa ${reconnectAttempts.current + 1})`);
          
          reconnectTimeoutRef.current = setTimeout(() => {
            reconnectAttempts.current++;
            connect();
          }, delay);
        } else if (reconnectAttempts.current >= maxReconnectAttempts) {
          setConnectionError('Não foi possível reconectar ao servidor');
        }
      };

      wsRef.current.onerror = (error) => {
        console.error('Erro no WebSocket:', error);
        setConnectionError('Erro de conexão com o servidor');
      };

    } catch (error) {
      console.error('Erro ao conectar WebSocket:', error);
      setConnectionError('Erro ao inicializar conexão');
    }
  }, [user, token]);

  const disconnect = useCallback(() => {
    
    stopHeartbeat();
    
    if (reconnectTimeoutRef.current) {
      clearTimeout(reconnectTimeoutRef.current);
      reconnectTimeoutRef.current = null;
    }

    if (wsRef.current) {
      wsRef.current.close(1000, 'Desconexão intencional');
      wsRef.current = null;
    }

    setIsConnected(false);
    setOnlineUsers([]);
  }, []);

  const startHeartbeat = useCallback(() => {
    heartbeatRef.current = setInterval(() => {
      if (wsRef.current?.readyState === WebSocket.OPEN) {
        wsRef.current.send(JSON.stringify({
          type: 'heartbeat',
          timestamp: Date.now()
        }));
      }
    }, 25000); // Envia heartbeat a cada 25 segundos
  }, []);

  const stopHeartbeat = useCallback(() => {
    if (heartbeatRef.current) {
      clearInterval(heartbeatRef.current);
      heartbeatRef.current = null;
    }
  }, []);

  const sendMessage = useCallback((message: any) => {
    if (wsRef.current?.readyState === WebSocket.OPEN) {
      wsRef.current.send(JSON.stringify(message));
    } else {
      console.warn('WebSocket não está conectado');
    }
  }, []);

  const refreshOnlineUsers = useCallback(() => {
    sendMessage({ type: 'getOnlineUsers' });
  }, [sendMessage]);

  // Conecta quando o usuário faz login
  useEffect(() => {
    if (user && token) {
      connect();
    } else {
      disconnect();
    }

    return () => {
      disconnect();
    };
  }, [user, token, connect, disconnect]);

  // Cleanup na desmontagem do componente
  useEffect(() => {
    return () => {
      disconnect();
    };
  }, [disconnect]);

  // Detecta quando a página está sendo fechada
  useEffect(() => {
    const handleBeforeUnload = () => {
      disconnect();
    };

    const handleVisibilityChange = () => {
      if (document.visibilityState === 'hidden') {
        // Página ficou oculta (usuário trocou de aba ou minimizou)
        // Não desconecta, apenas para o heartbeat temporariamente
      } else if (document.visibilityState === 'visible') {
        // Página ficou visível novamente
        if (!isConnected && user && token) {
          connect();
        }
      }
    };

    window.addEventListener('beforeunload', handleBeforeUnload);
    document.addEventListener('visibilitychange', handleVisibilityChange);

    return () => {
      window.removeEventListener('beforeunload', handleBeforeUnload);
      document.removeEventListener('visibilitychange', handleVisibilityChange);
    };
  }, [disconnect, isConnected, user, token, connect]);

  return {
    onlineUsers,
    isConnected,
    connectionError,
    sendMessage,
    refreshOnlineUsers,
    connect,
    disconnect
  };
};