import { Injectable } from '@nestjs/common';
import * as bcrypt from 'bcrypt';

@Injectable()
export class UsersService {
  private users = [
    {
      id: 'u-1',
      email: 'user@dev.com',
      password_hash: bcrypt.hashSync('password', 10),
      clientId: 'c-devnology',
    },
    {
      id: 'u-2',
      email: 'user@in8.com',
      password_hash: bcrypt.hashSync('password', 10),
      clientId: 'c-in8',
    },
  ];

  async findByEmailAndClient(email: string, clientId: string) {
    return this.users.find(
      u => u.email === email && u.clientId === clientId,
    ) || null;
  }

  async validatePassword(user: any, password: string) {
    return bcrypt.compare(password, user.password_hash);
  }
}
