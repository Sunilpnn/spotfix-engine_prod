export interface WardDashboardDTO {
  wardId: number;
  wardNumber: number;
  wardName: string;
  totalTickets: number;
  openTickets: number;
  underReviewTickets: number;
  approvedTickets: number;
  assignedTickets: number;
  inProgressTickets: number;
  resolvedTickets: number;
  rejectedTickets: number;
  closedTickets: number;
  resolutionRate: number;
}

export interface RecentTicket {
  id: number;
  title: string;
  category: string;
  status: string;
  priority: "Low" | "Medium" | "High" | "Urgent";
  reportedAt: string;
  location: string;
}
