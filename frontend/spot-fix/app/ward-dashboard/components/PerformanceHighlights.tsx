import { CheckCircle2, Clock3, Target, TrendingUp } from "lucide-react";
import type { WardDashboardDTO } from "../types";

export default function PerformanceHighlights({ data }: { data: WardDashboardDTO }) {
  const active = data.openTickets + data.underReviewTickets + data.approvedTickets + data.assignedTickets + data.inProgressTickets;
  return (
    <section className="rounded-2xl border border-slate-200 bg-white p-6 shadow-sm">
      <div className="mb-5"><h2 className="font-semibold text-slate-900">Ward performance</h2><p className="mt-1 text-xs text-slate-500">A quick view of service delivery</p></div>
      <div className="rounded-xl bg-emerald-50 p-4">
        <div className="flex items-center justify-between"><span className="text-sm font-medium text-emerald-800">Resolution rate</span><Target size={18} className="text-emerald-700" /></div>
        <div className="mt-2 flex items-end gap-2"><strong className="text-4xl tracking-tight text-emerald-900">{data.resolutionRate.toFixed(1)}%</strong><span className="mb-1 flex items-center gap-1 text-xs font-semibold text-emerald-700"><TrendingUp size={13} /> Resolved</span></div>
        <div className="mt-4 h-2 rounded-full bg-emerald-100"><div className="h-2 rounded-full bg-emerald-500" style={{ width: `${Math.min(100, data.resolutionRate)}%` }} /></div>
      </div>
      <div className="mt-5 grid grid-cols-2 gap-3">
        <div className="rounded-xl border border-slate-100 p-3"><div className="flex items-center gap-2 text-xs text-slate-500"><CheckCircle2 size={15} className="text-emerald-600" /> Completed</div><p className="mt-2 text-2xl font-bold text-slate-900">{data.resolvedTickets + data.closedTickets}</p></div>
        <div className="rounded-xl border border-slate-100 p-3"><div className="flex items-center gap-2 text-xs text-slate-500"><Clock3 size={15} className="text-amber-600" /> Active queue</div><p className="mt-2 text-2xl font-bold text-slate-900">{active}</p></div>
      </div>
      <p className="mt-4 text-xs leading-5 text-slate-500">Resolution rate is supplied by the ward dashboard API. Active queue includes open, review, approved, assigned and in-progress complaints.</p>
    </section>
  );
}
