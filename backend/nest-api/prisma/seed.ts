import { PrismaClient } from '@prisma/client';
import * as bcrypt from 'bcrypt';

const prisma = new PrismaClient();

async function main() {
  const passwordHash = await bcrypt.hash("admin123", 10);

  // Cria o client padrão
  const client = await prisma.client.create({
    data: {
      name: "Default Client",
      domain: "http://localhost:3000",
    }
  });


  await prisma.user.create({
    data: {
      email: "admin@admin.com",
      password: passwordHash,
      name: "Administrador",
      role: "admin",
      client: {
        connect: { id: client.id }
      }
    }
  });
}

main()
  .catch(e => console.error(e))
  .finally(() => prisma.$disconnect());
