{
"workspace_id": "64b7f0c2e9b1d40012ab34cd",
"workspace_name": "Acme",
"complete": false,
"ready_to_finish": false,
"finish_blockers": ["lead_destination"],
"steps": [
{ "step": "competitors", "status": "done", "required": true, "needs_person": false, "details": { "competitor_count": 2 }, "next_step": "", "connect_url": "" },
{
"step": "lead_destination",
"status": "todo",
"required": true,
"needs_person": false,
"details": { "destination": "webhook" },
"next_step": "Save the webhook URL leads are sent to (webhook_url).",
"connect_url": "",
"tool": "update_setup"
}
],
"saved": {
"competitor_domains": ["gong.io", "clari.com"],
"tracked_job_titles": ["Account Executive"],
"tracks_all_standard_roles": false,
"lead_destination": "webhook",
"webhook_host": null,
"slack_channel": null,
"crm_delivery": null,
"monitoring_on": false
}
}
