import type { WardDashboardDTO } from "../types";

const rows: { label: string; key: keyof WardDashboardDTO; color: string }[] = [
  { label: "Open", key: "openTickets", color: "bg-blue-500" },
  { label: "Under review", key: "underReviewTickets", color: "bg-violet-500" },
  { label: "Approved", key: "approvedTickets", color: "bg-cyan-500" },
  { label: "Assigned", key: "assignedTickets", color: "bg-indigo-500" },
  { label: "In progress", key: "inProgressTickets", color: "bg-amber-500" },
  { label: "Resolved", key: "resolvedTickets", color: "bg-emerald-500" },
  { label: "Rejected", key: "rejectedTickets", color: "bg-rose-500" },
  { label: "Closed", key: "closedTickets", color: "bg-slate-400" },
];

export default function StatusBreakdown({ data }: { data: WardDashboardDTO }) {
  return (
    <section className="rounded-2xl border border-slate-200 bg-white p-6 shadow-sm">
      <div className="mb-5 flex items-center justify-between">
        <div><h2 className="font-semibold text-slate-900">Complaint status</h2><p className="mt-1 text-xs text-slate-500">Current distribution across this ward</p></div>
        <span className="rounded-lg bg-slate-100 px-2.5 py-1 text-xs font-semibold text-slate-600">{data.totalTickets} total</span>
      </div>
      <div className="space-y-4">
        {rows.map((row) => {
          const value = Number(data[row.key]);
          const percent = data.totalTickets ? Math.min(100, value / data.totalTickets * 100) : 0;
          return <div key={row.key}>
            <div className="mb-1.5 flex items-center justify-between text-sm"><span className="text-slate-600">{row.label}</span><span className="font-semibold text-slate-800">{value}<span className="ml-2 text-xs font-normal text-slate-400">{percent.toFixed(0)}%</span></span></div>
            <div className="h-2 overflow-hidden rounded-full bg-slate-100"><div className={`h-full rounded-full ${row.color}`} style={{ width: `${percent}%` }} /></div>
          </div>;
        })}
      </div>
    </section>
  );
}
