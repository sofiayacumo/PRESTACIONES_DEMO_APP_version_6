export enum UserRole {
  ADMIN = 'Admin',
  VENTAS = 'Ventas',
  POSVENTA = 'Posventa',
}

export interface User {
  id: number;
  username: string;
  password_dont_display: string;
  role: UserRole;
}

export enum CarStatus {
  DISPONIBLE = 'Disponible',
  PRESTADO = 'Prestado',
  VENDIDO = 'Vendido',
}

export enum Sector {
  VENTAS = 'Ventas',
  SERVICIOS = 'Servicios',
  TALLER = 'Taller',
}

export enum Category {
  SUSTITUTO = 'Sustituto',
  DUENO = 'Dueño',
  DEMO = 'Demo',
}

export interface Car {
  id: number;
  marca: string;
  modelo: string;
  version: string;
  ano: number;
  kilometraje: number;
  estado: CarStatus;
  patente: string;
  chasis: string;
  motor: string;
  garantia: boolean;
  sector: Sector;
  categoria: Category;
  sucursal: string;
  fotos: string[];
  qr_code_url?: string;
}

export enum CivilStatus {
  SOLTERO = 'Soltero/a',
  CASADO = 'Casado/a',
  DIVORCIADO = 'Divorciado/a',
  VIUDO = 'Viudo/a',
  OTRO = 'Otro',
}

export interface Client {
  id: number;
  nombreCompleto: string;
  fechaNacimiento: string;
  dni: string;
  carnetManejo: string;
  direccion: string;
  celular: string;
  email: string;
  cuil: string;
  estadoCivil: CivilStatus;
  fotoCarnetFrente: string;
  fotoCarnetDorso: string;
}

export enum PrestacionStatus {
  ACTIVA = 'Activa',
  FINALIZADA = 'Finalizada',
  FIRMADA_Y_FINALIZADA = 'Firmada y Finalizada',
}

export interface Prestacion {
  id: number;
  car: Car;
  client: Client;
  loanDate: string;
  returnDate?: string;
  status: PrestacionStatus;
  gestionadoPor?: string;
  autorizadoPor?: string;
  fotosDevolucion?: string[];
  ficha_firmada_path?: string;
  // Checklist de Salida
  kilometraje_salida?: number;
  combustible_salida?: '1/4' | '1/2' | '3/4' | 'Lleno';
  rueda_auxilio_salida?: boolean;
  observaciones_salida?: string;
  // Checklist de Devolución
  kilometraje_devolucion?: number;
  combustible_devolucion?: '1/4' | '1/2' | '3/4' | 'Lleno';
  rueda_auxilio_devolucion?: boolean;
  observaciones_devolucion?: string;
}