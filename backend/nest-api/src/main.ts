import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);

  app.enableCors({
    origin: true,
    credentials: true,
    methods: ['GET', 'POST', 'PUT', 'PATCH', 'DELETE', 'OPTIONS'],
    allowedHeaders: [
      'Content-Type',
      'Authorization',
      'x-client-host',
      'client',
      'Accept',
      'Origin',
      'X-Requested-With'
    ],
    exposedHeaders: ['Authorization'],
  });

  await app.listen(process.env.PORT || 3000);
}
bootstrap();
