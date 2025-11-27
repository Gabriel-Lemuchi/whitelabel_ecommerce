import { Controller, Post, Body, Req, UnauthorizedException } from '@nestjs/common';
import { AuthService } from './auth.service';

@Controller('auth')
export class AuthController {
  constructor(private readonly authService: AuthService) {}

  @Post('login')
  async login(@Req() req: any, @Body() body: { email: string; password: string }) {
    const clientId = req.client?.id;

    if (!clientId) {
      throw new UnauthorizedException('Client not detected');
    }

    const user = await this.authService.validateUser(
      body.email,
      body.password,
      clientId,
    );

    if (!user) {
      throw new UnauthorizedException('Invalid credentials');
    }

    return this.authService.login(user);
  }
}
