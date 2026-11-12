import { ArrowUpRight, MapPin } from "lucide-react";
import type { RecentTicket } from "../types";

const statusStyles: Record<string, string> = {
  OPEN: "bg-blue-50 text-blue-700",
  UNDER_REVIEW: "bg-violet-50 text-violet-700",
  IN_PROGRESS: "bg-amber-50 text-amber-700",
  ASSIGNED: "bg-indigo-50 text-indigo-700",
  RESOLVED: "bg-emerald-50 text-emerald-700",
};
const priorityStyles: Record<string, string> = {
  Urgent: "text-rose-600", High: "text-orange-600", Medium: "text-amber-600", Low: "text-slate-500",
};

export default function RecentTickets({ tickets }: { tickets: RecentTicket[] }) {
  return (
    <section className="overflow-hidden rounded-2xl border border-slate-200 bg-white shadow-sm">
      <div className="flex items-center justify-between border-b border-slate-100 px-6 py-5"><div><h2 className="font-semibold text-slate-900">Recent complaints</h2><p className="mt-1 text-xs text-slate-500">Latest reports submitted in this ward</p></div><span className="text-xs font-medium text-slate-500">Demo data</span></div>
      <div className="divide-y divide-slate-100">
        {tickets.map((ticket) => <article key={ticket.id} className="flex flex-col gap-3 px-6 py-4 sm:flex-row sm:items-center sm:justify-between">
          <div className="min-w-0"><div className="flex flex-wrap items-center gap-2"><span className="text-xs font-semibold text-slate-400">#{ticket.id}</span><span className="text-xs text-slate-400">{ticket.category}</span><span className={`rounded-full px-2.5 py-1 text-[10px] font-bold ${statusStyles[ticket.status] || "bg-slate-100 text-slate-600"}`}>{ticket.status.replaceAll("_", " ")}</span></div><h3 className="mt-1.5 truncate text-sm font-semibold text-slate-800">{ticket.title}</h3><p className="mt-1 flex items-center gap-1 text-xs text-slate-500"><MapPin size={12} />{ticket.location}<span className="mx-1">·</span>{ticket.reportedAt}</p></div>
          <div className="flex shrink-0 items-center justify-between gap-5 sm:justify-end"><span className={`text-xs font-semibold ${priorityStyles[ticket.priority]}`}>{ticket.priority} priority</span><button type="button" aria-label={`View complaint ${ticket.id}`} className="rounded-lg border border-slate-200 p-2 text-slate-500 hover:bg-slate-50"><ArrowUpRight size={16} /></button></div>
        </article>)}
      </div>
    </section>
  );
}
