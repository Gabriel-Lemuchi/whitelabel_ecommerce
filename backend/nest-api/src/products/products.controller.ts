import { Controller, Get, Param } from '@nestjs/common';
import { ProductsService } from './products.service';

@Controller('products')
export class ProductsController {
  constructor(private readonly productsService: ProductsService) {}

  @Get()
  async getAll() {
    return this.productsService.getProducts();
  }

  // Rota dedicada: busca por providerId simples (ex: /products/id/1)
  @Get('id/:id')
  async getByProviderId(@Param('id') id: string) {
    return this.productsService.getProductByProviderId(id);
  }

  // rota principal: /products/:id  (ex: brazil-12)
  @Get(':id')
  async getByGlobalId(@Param('id') id: string) {
    return this.productsService.getProductByGlobalId(id);
  }

  // rota alternativa: /products/provider/id
  @Get(':provider/:id')
  async getByProvider(
    @Param('provider') provider: string,
    @Param('id') id: string,
  ) {
    return this.productsService.getProductByProvider(provider, id);
  }
}
