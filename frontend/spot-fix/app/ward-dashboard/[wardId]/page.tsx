import WardDashboard from "../WardDashboard";

export default async function WardDashboardByIdPage({ params }: { params: Promise<{ wardId: string }> }) {
  const { wardId } = await params;
  const parsedWardId = Number(wardId);
  return <WardDashboard initialWardId={Number.isFinite(parsedWardId) && parsedWardId > 0 ? parsedWardId : 1} />;
}
