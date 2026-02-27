import { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = { title: "Iniciar Sesion" };

export default function LoginPage() {
  return (
    <div className="min-h-screen bg-bg bg-grid flex items-center justify-center p-4">
      <div className="absolute top-1/3 left-1/2 -translate-x-1/2 -translate-y-1/2 w-96 h-96 rounded-full blur-3xl pointer-events-none"
        style={{ background: "radial-gradient(circle, rgba(245,158,11,0.06) 0%, transparent 70%)" }} />
      <div className="w-full max-w-sm relative animate-slide-up">
        <div className="text-center mb-8">
          <div className="w-14 h-14 rounded-2xl bg-accent-dim flex items-center justify-center text-accent font-black text-3xl mx-auto mb-4">P</div>
          <h1 className="text-2xl font-black tracking-tight">PrestaTrack</h1>
          <p className="text-foreground-muted text-sm mt-1">Inicia sesion en tu cuenta</p>
        </div>
        <div className="card">
          <div className="mb-4">
            <label className="field-label">Correo Electronico</label>
            <input type="email" className="field-input" placeholder="tu@correo.com" />
          </div>
          <div className="mb-6">
            <label className="field-label">Contrasena</label>
            <input type="password" className="field-input" placeholder="••••••••" />
          </div>
          <Link href="/dashboard">
            <button className="btn-primary w-full justify-center">Entrar al Sistema</button>
          </Link>
        </div>
        <p className="text-center text-xs text-foreground-muted mt-4">PrestaTrack v0.1.0</p>
      </div>
    </div>
  );
}
