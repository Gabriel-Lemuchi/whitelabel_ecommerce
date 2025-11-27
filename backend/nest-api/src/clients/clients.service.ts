import { Injectable } from '@nestjs/common';

@Injectable()
export class ClientsService {
  private clients = [
    {
      id: 'c-devnology',
      name: 'Devnology',
      hostMatches: ['localhost', '127.0.0.1', 'dev', 'devnology', 'devnology.com', 'dev.com'],
    },
    {
      id: 'c-in8',
      name: 'IN8',
      hostMatches: ['localhost', '127.0.0.1', 'in8', 'in8.com', 'in8.local'],
    },
  ];

  findByHost(host: string | undefined) {
    if (!host) return null;
    const h = String(host).toLowerCase().trim();
    return this.clients.find(c => c.hostMatches.some(m => m.toLowerCase().trim() === h)) || null;
  }

  getAll() {
    return this.clients;
  }
}
