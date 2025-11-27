import { Injectable } from '@nestjs/common';
import { JwtService } from '@nestjs/jwt';
import { UsersService } from '../users/users.service';

@Injectable()
export class AuthService {
  constructor(
    private usersService: UsersService,
    private jwtService: JwtService,
  ) {}

  async validateUser(email: string, password: string, clientId: string) {
    const user = await this.usersService.findByEmailAndClient(email, clientId);
    if (!user) return null;

    const valid = await this.usersService.validatePassword(user, password);
    if (!valid) return null;

    return user;
  }

  login(user: any) {
    const payload = {
      sub: user.id,
      email: user.email,
      clientId: user.clientId,
    };

    return {
      access_token: this.jwtService.sign(payload),
      user,
    };
  }
}
