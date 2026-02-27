import { Sidebar } from "@/components/layout/Sidebar";
import { Header } from "@/components/layout/Header";
import { ToastContainer } from "@/components/ui/Toast";

export default function DashboardLayout({ children }: { children: React.ReactNode }) {
  return (
    <div className="min-h-screen bg-bg bg-grid">
      <Sidebar />
      <Header />
      <main className="min-h-screen" style={{ marginLeft: "var(--sidebar-width)", paddingTop: "var(--header-height)" }}>
        <div className="px-8 py-8 max-w-7xl">{children}</div>
      </main>
      <ToastContainer />
    </div>
  );
}
