import { Module } from '@nestjs/common';
import { ProductsService } from './products.service';
import { ProductsController } from './products.controller';
import { HttpModule } from '@nestjs/axios';
import { ClientsModule } from '../clients/clients.module';

@Module({
  imports: [HttpModule, ClientsModule],
  providers: [ProductsService],
  controllers: [ProductsController],
})
export class ProductsModule {}
