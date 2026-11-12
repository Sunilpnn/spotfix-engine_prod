import type { RecentTicket, WardDashboardDTO } from "./types";

export const wardDashboards: WardDashboardDTO[] = [
  {
    wardId: 1, wardNumber: 1, wardName: "Kottakkal Central",
    totalTickets: 248, openTickets: 18, underReviewTickets: 12,
    approvedTickets: 9, assignedTickets: 21, inProgressTickets: 34,
    resolvedTickets: 137, rejectedTickets: 7, closedTickets: 10,
    resolutionRate: 59.3,
  },
  {
    wardId: 2, wardNumber: 2, wardName: "Market Road",
    totalTickets: 186, openTickets: 11, underReviewTickets: 8,
    approvedTickets: 6, assignedTickets: 17, inProgressTickets: 25,
    resolvedTickets: 108, rejectedTickets: 5, closedTickets: 6,
    resolutionRate: 61.3,
  },
  {
    wardId: 3, wardNumber: 3, wardName: "Puthur",
    totalTickets: 212, openTickets: 24, underReviewTickets: 15,
    approvedTickets: 8, assignedTickets: 19, inProgressTickets: 31,
    resolvedTickets: 103, rejectedTickets: 6, closedTickets: 6,
    resolutionRate: 48.6,
  },
];

export const recentTickets: RecentTicket[] = [
  { id: 1048, title: "Streetlight not working near bus stop", category: "Streetlight", status: "IN_PROGRESS", priority: "High", reportedAt: "Today, 10:42 AM", location: "Main Road, Ward 1" },
  { id: 1047, title: "Waste collection missed for two days", category: "Waste management", status: "OPEN", priority: "Urgent", reportedAt: "Today, 09:18 AM", location: "Market Junction, Ward 1" },
  { id: 1045, title: "Water leakage from public pipeline", category: "Water supply", status: "UNDER_REVIEW", priority: "Medium", reportedAt: "Yesterday, 04:35 PM", location: "Canal Street, Ward 1" },
  { id: 1041, title: "Pothole creating traffic risk", category: "Road damage", status: "RESOLVED", priority: "High", reportedAt: "Yesterday, 11:12 AM", location: "School Road, Ward 1" },
  { id: 1039, title: "Blocked drainage beside the park", category: "Drainage", status: "ASSIGNED", priority: "Medium", reportedAt: "Nov 9, 02:20 PM", location: "Green Park, Ward 1" },
];

export const monthlyTrend = [
  { month: "Jun", raised: 34, resolved: 25 },
  { month: "Jul", raised: 42, resolved: 31 },
  { month: "Aug", raised: 38, resolved: 32 },
  { month: "Sep", raised: 51, resolved: 39 },
  { month: "Oct", raised: 46, resolved: 41 },
  { month: "Nov", raised: 37, resolved: 29 },
];
