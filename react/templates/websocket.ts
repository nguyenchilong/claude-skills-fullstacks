import { io, Socket } from 'socket.io-client';
export class WebSocketClient {
  private socket: Socket;

  constructor(url: string) {
    this.socket = io(url, {
      transports: ['websocket'],
    });
  }

  on(event: string, callback: (data: any) => void) {
    this.socket.on(event, callback);
  }

  emit(event: string, data: any) {
    this.socket.emit(event, data);
  }

  disconnect() {
    this.socket.disconnect();
  }
}
