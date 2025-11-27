import axios from "axios";

export interface Product {
  id: string;            // ID global (provider-providerId) — usado apenas na listagem
  provider: "brazil" | "europe";
  providerId: string;    // ID real do provider
  name: string;
  description: string;
  price: number | string | null;
  images: string[];
  raw: any;
}

export class ProductsService {
  private brazilListUrl =
    "https://616d6bdb6dacbb001794ca17.mockapi.io/devnology/brazilian_provider";

  private europeListUrl =
    "https://616d6bdb6dacbb001794ca17.mockapi.io/devnology/european_provider";

  private brazilDetailUrl =
    "https://616d6bdb6dacbb001794ca17.mockapi.io/devnology/brazilian_provider/";

  private europeDetailUrl =
    "https://616d6bdb6dacbb001794ca17.mockapi.io/devnology/european_provider/";

  async getProducts(): Promise<Product[]> {
    try {
      const [brRes, euRes] = await Promise.all([
        axios.get(this.brazilListUrl),
        axios.get(this.europeListUrl),
      ]);

      const brProducts = brRes.data.map((p: any) => this.normalizeBrazil(p));
      const euProducts = euRes.data.map((p: any) => this.normalizeEuropean(p));

      const merged = [
        ...brProducts.map((p: { providerId: any; }) => ({ ...p, id: `brazil-${p.providerId}` })),
        ...euProducts.map((p: { providerId: any; }) => ({ ...p, id: `europe-${p.providerId}` })),
      ];

      return merged;
    } catch (err) {
      console.error("❌ Erro ao carregar produtos:", err);
      return [];
    }
  }

  async getProductByProvider(provider: string, providerId: string): Promise<Product | null> {
    try {
      if (provider === "brazil") {
        const res = await axios.get(this.brazilDetailUrl + providerId);
        return this.normalizeBrazil(res.data);
      }

      if (provider === "europe") {
        const res = await axios.get(this.europeDetailUrl + providerId);
        return this.normalizeEuropean(res.data);
      }

      return null;
    } catch (err: any) {
      console.error("❌ Erro ao buscar produto por provider:", provider, providerId, err?.message ?? err);
      return null;
    }
  }

  // Novo: busca pelo providerId simples (ex: /products/id/1) — tenta Brasil primeiro, depois Europa
  async getProductByProviderId(providerId: string): Promise<Product | null> {
    try {
      // tenta Brasil
      try {
        const brRes = await axios.get(this.brazilDetailUrl + providerId);
        if (brRes && brRes.data) {
          return this.normalizeBrazil(brRes.data);
        }
      } catch (e) {
        // ignora e tenta próxima
      }

      // tenta Europa
      try {
        const euRes = await axios.get(this.europeDetailUrl + providerId);
        if (euRes && euRes.data) {
          return this.normalizeEuropean(euRes.data);
        }
      } catch (e) {
        // ignora
      }

      return null;
    } catch (err) {
      console.error("❌ Erro em getProductByProviderId:", err);
      return null;
    }
  }

  // Mantém para ids globais do tipo "brazil-12"
  async getProductByGlobalId(globalId: string): Promise<Product | null> {
    try {
      const [provider, ...rest] = globalId.split("-");
      const providerId = rest.join("-");
      if (!provider || !providerId) return null;
      return this.getProductByProvider(provider, providerId);
    } catch (err) {
      console.error("❌ Erro em getProductByGlobalId:", err);
      return null;
    }
  }

  private normalizeBrazil(item: any): Product {
    return {
      id: "", // preenchido na listagem
      provider: "brazil",
      providerId: String(item.id),
      name: item.nome ?? item.name ?? "Sem nome",
      description: item.descricao ?? item.description ?? "",
      price: item.preco ?? item.price ?? null,
      images: item.imagem ? [item.imagem] : (Array.isArray(item.images) ? item.images : []),
      raw: item,
    };
  }

  private normalizeEuropean(item: any): Product {
    return {
      id: "",
      provider: "europe",
      providerId: String(item.id),
      name: item.name ?? item.nome ?? "Sem nome",
      description: item.description ?? item.descricao ?? "",
      price: item.price ?? item.preco ?? null,
      images: Array.isArray(item.gallery) ? item.gallery : (item.image ? [item.image] : []),
      raw: item,
    };
  }
}

export const productsService = new ProductsService();
