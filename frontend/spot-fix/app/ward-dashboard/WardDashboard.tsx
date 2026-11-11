"use client";

import { useMemo, useState } from "react";
import Link from "next/link";
import { Activity, ArrowLeft, Bell, Building2, CheckCircle2, ChevronDown, ClipboardList, Download, RefreshCw, ShieldCheck, Users } from "lucide-react";
import StatCard from "./components/StatCard";
import StatusBreakdown from "./components/StatusBreakdown";
import PerformanceHighlights from "./components/PerformanceHighlights";
import RecentTickets from "./components/RecentTickets";
import { monthlyTrend, recentTickets, wardDashboards } from "./mock-data";

// Replace this mock selector with WardDashboardResourceApi after regenerating OpenAPI.
export default function WardDashboard() {
  const [wardId, setWardId] = useState(1);
  const [lastUpdated, setLastUpdated] = useState("Just now");
  const [activeView, setActiveView] = useState<"overview" | "performance">("overview");
  const ward = useMemo(() => wardDashboards.find((item) => item.wardId === wardId) ?? wardDashboards[0], [wardId]);
  const tickets = useMemo(() => recentTickets.map((ticket) => ({ ...ticket, location: ticket.location.replace("Ward 1", `Ward ${ward.wardNumber}`) })), [ward]);

  const refreshDemo = () => setLastUpdated(new Date().toLocaleTimeString([], { hour: "2-digit", minute: "2-digit" }));

  return (
    <main className="min-h-screen bg-[#f5f7fb] text-slate-800">
      <header className="border-b border-slate-200 bg-white">
        <div className="mx-auto flex max-w-7xl items-center justify-between gap-4 px-4 py-4 sm:px-6 lg:px-8">
          <div className="flex items-center gap-3"><div className="flex h-10 w-10 items-center justify-center rounded-xl bg-indigo-600 text-white"><Building2 size={21} /></div><div><p className="text-lg font-extrabold tracking-tight text-slate-900">SpotFix <span className="font-medium text-slate-400">/ Ward Console</span></p><p className="text-xs text-slate-500">Local governance intelligence</p></div></div>
          <div className="flex items-center gap-2"><span className="hidden rounded-full bg-amber-50 px-3 py-1.5 text-xs font-semibold text-amber-700 sm:inline-flex">DEMO MODE · MOCK DATA</span><button aria-label="Notifications" className="rounded-xl border border-slate-200 p-2.5 text-slate-500 hover:bg-slate-50"><Bell size={18} /></button><Link href="/admin-dashboard" className="hidden items-center gap-2 rounded-xl border border-slate-200 px-3 py-2 text-sm font-semibold text-slate-600 hover:bg-slate-50 sm:inline-flex"><ArrowLeft size={15} /> Admin</Link></div>
        </div>
      </header>

      <div className="mx-auto max-w-7xl px-4 py-7 sm:px-6 lg:px-8">
        <div className="mb-7 flex flex-col justify-between gap-5 md:flex-row md:items-end">
          <div><div className="mb-2 flex items-center gap-2 text-xs font-semibold uppercase tracking-[0.16em] text-indigo-600"><ShieldCheck size={14} /> Ward administration</div><h1 className="text-3xl font-bold tracking-tight text-slate-950">Ward dashboard</h1><p className="mt-1.5 text-sm text-slate-500">Monitor complaints, track resolutions and understand ward performance.</p></div>
          <div className="flex flex-wrap items-center gap-2"><label className="relative"><span className="sr-only">Select ward</span><select value={wardId} onChange={(e) => setWardId(Number(e.target.value))} className="min-w-48 appearance-none rounded-xl border border-slate-200 bg-white py-2.5 pl-3 pr-9 text-sm font-semibold text-slate-700 outline-none focus:border-indigo-400 focus:ring-2 focus:ring-indigo-100">{wardDashboards.map((item) => <option key={item.wardId} value={item.wardId}>Ward {item.wardNumber} · {item.wardName}</option>)}</select><ChevronDown size={15} className="pointer-events-none absolute right-3 top-3 text-slate-400" /></label><button onClick={refreshDemo} className="inline-flex items-center gap-2 rounded-xl border border-slate-200 bg-white px-3 py-2.5 text-sm font-semibold text-slate-600 hover:bg-slate-50"><RefreshCw size={15} /> Refresh</button></div>
        </div>

        <section className="mb-6 rounded-2xl bg-gradient-to-r from-indigo-700 via-indigo-600 to-violet-600 p-6 text-white shadow-lg shadow-indigo-900/10 sm:p-7">
          <div className="flex flex-col justify-between gap-5 sm:flex-row sm:items-center"><div><p className="text-sm font-medium text-indigo-100">Selected ward</p><h2 className="mt-1 text-2xl font-bold">Ward {ward.wardNumber} — {ward.wardName}</h2><p className="mt-2 text-sm text-indigo-100">Ward ID: {ward.wardId} <span className="mx-2">·</span> Municipal service overview</p></div><div className="flex items-center gap-3 rounded-xl border border-white/20 bg-white/10 px-4 py-3"><Users size={21} className="text-indigo-100" /><div><p className="text-2xl font-bold">{ward.totalTickets}</p><p className="text-xs text-indigo-100">Total complaints recorded</p></div></div></div>
        </section>

        <nav className="mb-5 flex gap-1 border-b border-slate-200"><button onClick={() => setActiveView("overview")} className={`border-b-2 px-4 py-3 text-sm font-semibold ${activeView === "overview" ? "border-indigo-600 text-indigo-700" : "border-transparent text-slate-500 hover:text-slate-800"}`}>Overview</button><button onClick={() => setActiveView("performance")} className={`border-b-2 px-4 py-3 text-sm font-semibold ${activeView === "performance" ? "border-indigo-600 text-indigo-700" : "border-transparent text-slate-500 hover:text-slate-800"}`}>Performance</button></nav>

        {activeView === "overview" ? <>
          <section className="mb-6 grid grid-cols-1 gap-4 sm:grid-cols-2 xl:grid-cols-4">
            <StatCard label="Total complaints" value={ward.totalTickets} helper="All reports registered in this ward" icon={ClipboardList} tone="blue" />
            <StatCard label="Open & pending" value={ward.openTickets + ward.underReviewTickets} helper="Awaiting review or further action" icon={Activity} tone="amber" />
            <StatCard label="In progress" value={ward.inProgressTickets + ward.assignedTickets} helper="Assigned to departments or teams" icon={RefreshCw} tone="violet" />
            <StatCard label="Resolved" value={ward.resolvedTickets + ward.closedTickets} helper="Resolved and closed complaints" icon={CheckCircle2} tone="green" />
          </section>
          <section className="mb-6 grid grid-cols-1 gap-6 lg:grid-cols-[1.15fr_0.85fr]"><StatusBreakdown data={ward} /><PerformanceHighlights data={ward} /></section>
          <RecentTickets tickets={tickets} />
        </> : <>
          <section className="grid grid-cols-1 gap-6 lg:grid-cols-2"><PerformanceHighlights data={ward} /><section className="rounded-2xl border border-slate-200 bg-white p-6 shadow-sm"><h2 className="font-semibold text-slate-900">Monthly activity</h2><p className="mt-1 text-xs text-slate-500">Illustrative demo figures · complaints raised vs resolved</p><div className="mt-7 flex h-56 items-end justify-between gap-3">{monthlyTrend.map((item) => <div key={item.month} className="flex h-full flex-1 flex-col items-center justify-end gap-2"><div className="flex h-44 w-full items-end justify-center gap-1"><div title={`${item.raised} raised`} className="w-1/2 rounded-t-md bg-indigo-500" style={{ height: `${item.raised / 55 * 100}%` }} /><div title={`${item.resolved} resolved`} className="w-1/2 rounded-t-md bg-emerald-400" style={{ height: `${item.resolved / 55 * 100}%` }} /></div><span className="text-[11px] text-slate-500">{item.month}</span></div>)}</div><div className="mt-5 flex justify-center gap-5 text-xs text-slate-500"><span className="flex items-center gap-2"><i className="h-2.5 w-2.5 rounded-sm bg-indigo-500" /> Raised</span><span className="flex items-center gap-2"><i className="h-2.5 w-2.5 rounded-sm bg-emerald-400" /> Resolved</span></div></section></section>
          <div className="mt-6"><StatusBreakdown data={ward} /></div>
        </>}
        <footer className="mt-8 flex flex-col justify-between gap-2 border-t border-slate-200 py-5 text-xs text-slate-400 sm:flex-row"><span>SpotFix Ward Governance Intelligence</span><span>Demo data · Last refreshed {lastUpdated}</span></footer>
      </div>
    </main>
  );
}
