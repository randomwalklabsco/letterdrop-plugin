{
"workspace_id": "64b7f0c2e9b1d40012ab34cd",
"workspace_name": "Acme",
"complete": false,
"ready_to_finish": false,
"finish_blockers": ["competitors", "lead_destination"],
"steps": [
{
"step": "crm",
"status": "todo",
"required": true,
"needs_person": true,
"details": { "provider": null },
"next_step": "Ask a workspace admin to open https://app.letterdrop.com/64b7f0c2e9b1d40012ab34cd/settings/integrations, find HubSpot or Salesforce and click Connect, then check this status again.",
"connect_url": "https://app.letterdrop.com/64b7f0c2e9b1d40012ab34cd/settings/integrations",
"sign_in_tool": "create_sign_in_link",
"sign_in_integrations": ["hubspot", "salesforce"]
},
{ "step": "buyer_filters", "status": "done", "required": true, "needs_person": false, "next_step": "", "connect_url": "" },
{ "step": "who_we_sell_to", "status": "done", "required": true, "needs_person": false, "next_step": "", "connect_url": "" },
{
"step": "competitors",
"status": "todo",
"required": true,
"needs_person": false,
"details": { "competitor_count": 0 },
"next_step": "Ask the user which competitors to track and save their website domains (competitor_domains).",
"connect_url": "",
"tool": "update_setup"
},
{
"step": "lead_destination",
"status": "todo",
"required": true,
"needs_person": false,
"details": { "destination": null },
"next_step": "Ask the user where leads should go (slack, hubspot, salesforce, or a webhook such as Clay) and save it (lead_destination).",
"connect_url": "",
"tool": "update_setup"
},
{ "step": "slack", "status": "todo", "required": false, "needs_person": true, "details": { "workspace_name": "" }, "next_step": "Ask a workspace admin to open https://app.letterdrop.com/64b7f0c2e9b1d40012ab34cd/settings/integrations, find Slack and click Connect, then check this status again.", "connect_url": "https://app.letterdrop.com/64b7f0c2e9b1d40012ab34cd/settings/integrations", "sign_in_tool": "create_sign_in_link", "sign_in_integrations": ["slack"] },
{
"step": "monitoring",
"status": "todo",
"required": true,
"needs_person": false,
"next_step": "Finish these steps first: competitors, lead_destination. Then finish setup to turn monitoring on.",
"connect_url": "",
"tool": "finish_setup"
}
],
"saved": {
"competitor_domains": [],
"tracked_job_titles": [],
"tracks_all_standard_roles": true,
"lead_destination": null,
"webhook_host": null,
"slack_channel": null,
"crm_delivery": null,
"monitoring_on": false
}
}
