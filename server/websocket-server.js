// websocket-server.js
const WebSocket = require('ws');
const jwt = require('jsonwebtoken');

class OnlineUsersManager {
  constructor() {
    this.onlineUsers = new Map(); // userId -> { user, ws, lastHeartbeat }
    this.heartbeatInterval = 30000; // 30 segundos
    this.offlineThreshold = 45000; // 45 segundos para considerar offline
    
    // Verificação periódica de usuários offline
    setInterval(() => {
      this.cleanupOfflineUsers();
    }, 10000); // Verifica a cada 10 segundos
  }

  addUser(userId, userData, ws) {
    this.onlineUsers.set(userId, {
      user: userData,
      ws,
      lastHeartbeat: Date.now()
    });
    
    console.log(`Usuário ${userData.name} (${userId}) conectou`);
    this.broadcastOnlineUsers();
  }

  removeUser(userId) {
    const userData = this.onlineUsers.get(userId);
    if (userData) {
      this.onlineUsers.delete(userId);
      console.log(`Usuário ${userData.user.name} (${userId}) desconectou`);
      this.broadcastOnlineUsers();
    }
  }

  updateHeartbeat(userId) {
    const userData = this.onlineUsers.get(userId);
    if (userData) {
      userData.lastHeartbeat = Date.now();
    }
  }

  cleanupOfflineUsers() {
    const now = Date.now();
    const usersToRemove = [];

    for (const [userId, userData] of this.onlineUsers) {
      if (now - userData.lastHeartbeat > this.offlineThreshold) {
        // Verifica se a conexão WebSocket ainda está ativa
        if (userData.ws.readyState !== WebSocket.OPEN) {
          usersToRemove.push(userId);
        }
      }
    }

    usersToRemove.forEach(userId => {
      this.removeUser(userId);
    });
  }

  getOnlineUsers() {
    const now = Date.now();
    return Array.from(this.onlineUsers.entries())
      .filter(([_, userData]) => {
        return (now - userData.lastHeartbeat) <= this.offlineThreshold;
      })
      .map(([userId, userData]) => ({
        id: userId,
        name: userData.user.name,
        email: userData.user.email,
        role: userData.user.role,
        photo: userData.user.photo,
        lastActivity: new Date(userData.lastHeartbeat),
        isOnline: true
      }));
  }

  broadcastOnlineUsers() {
    const onlineUsers = this.getOnlineUsers();
    const message = JSON.stringify({
      type: 'onlineUsers',
      data: onlineUsers
    });

    // Envia para todos os usuários conectados
    for (const [_, userData] of this.onlineUsers) {
      if (userData.ws.readyState === WebSocket.OPEN) {
        userData.ws.send(message);
      }
    }
  }

  broadcastToUser(userId, message) {
    const userData = this.onlineUsers.get(userId);
    if (userData && userData.ws.readyState === WebSocket.OPEN) {
      userData.ws.send(JSON.stringify(message));
    }
  }

  broadcastToAll(message) {
    const messageStr = JSON.stringify(message);
    for (const [_, userData] of this.onlineUsers) {
      if (userData.ws.readyState === WebSocket.OPEN) {
        userData.ws.send(messageStr);
      }
    }
  }
}

function setupWebSocketServer(server) {
  const wss = new WebSocket.Server({ server });
  const onlineManager = new OnlineUsersManager();

  wss.on('connection', (ws, req) => {
    console.log('Nova conexão WebSocket estabelecida');
    
    let currentUserId = null;

    ws.on('message', async (message) => {
      try {
        const data = JSON.parse(message);

        switch (data.type) {
          case 'auth':
            try {
              const decoded = jwt.verify(data.token, process.env.JWT_SECRET || 'secret');
              currentUserId = decoded.id;
              
              // Adiciona o usuário online
              onlineManager.addUser(currentUserId, {
                id: decoded.id,
                name: data.userData.name,
                email: data.userData.email,
                role: data.userData.role,
                photo: data.userData.photo
              }, ws);

              // Confirma autenticação
              ws.send(JSON.stringify({
                type: 'authSuccess',
                message: 'Autenticado com sucesso'
              }));

            } catch (error) {
              console.error('Erro na autenticação WebSocket:', error);
              ws.send(JSON.stringify({
                type: 'authError',
                message: 'Token inválido'
              }));
              ws.close();
            }
            break;

          case 'heartbeat':
            if (currentUserId) {
              onlineManager.updateHeartbeat(currentUserId);
              ws.send(JSON.stringify({
                type: 'heartbeatAck',
                timestamp: Date.now()
              }));
            }
            break;

          case 'getOnlineUsers':
            if (currentUserId) {
              const onlineUsers = onlineManager.getOnlineUsers();
              ws.send(JSON.stringify({
                type: 'onlineUsers',
                data: onlineUsers
              }));
            }
            break;

          case 'userTyping':
            // Para futuras funcionalidades de chat
            if (currentUserId) {
              onlineManager.broadcastToAll({
                type: 'userTyping',
                userId: currentUserId,
                isTyping: data.isTyping
              });
            }
            break;

          default:
            console.log('Tipo de mensagem não reconhecido:', data.type);
        }
      } catch (error) {
        console.error('Erro ao processar mensagem WebSocket:', error);
      }
    });

    ws.on('close', () => {
      console.log('Conexão WebSocket fechada');
      if (currentUserId) {
        onlineManager.removeUser(currentUserId);
      }
    });

    ws.on('error', (error) => {
      console.error('Erro na conexão WebSocket:', error);
      if (currentUserId) {
        onlineManager.removeUser(currentUserId);
      }
    });

    // Ping periódico para manter conexão viva
    const pingInterval = setInterval(() => {
      if (ws.readyState === WebSocket.OPEN) {
        ws.ping();
      } else {
        clearInterval(pingInterval);
      }
    }, 30000);
  });

  return { wss, onlineManager };
}

module.exports = { setupWebSocketServer, OnlineUsersManager };