{
  "schema": "wpa-academic-quality-standard/1.0",
  "version": "1.0.0",
  "updated": "2026-08-22",
  "name": "WPA Academic Quality & Evidence Standard",
  "institution": "World Protocol Academy — Institute for Protocol, Diplomacy, Public Communication & Security Studies",
  "purpose": "Internal quality-control, transparency and evidence discipline for WPA research, publications, AI-supported workflows and public institutional claims.",
  "boundary": "This is an internal WPA quality standard. It is not an accreditation, external ranking, certification of institutional status or third-party endorsement.",
  "quality_target": "academic_10_plus_plus_plus",
  "quality_target_note": "Academic 10+++ is an internal aspirational shorthand for maximum rigor. It is not presented as an externally awarded score.",
  "principles": [
    "Truth before prestige",
    "Evidence before assertion",
    "Status before marketing",
    "Human authority before consequential automation",
    "Correction before concealment",
    "Versioned change before silent drift"
  ],
  "dimensions": [
    {
      "id": "AQ01",
      "name": "Institutional identity and scope",
      "requirement": "Public descriptions must distinguish research, authorial, analytical, professional, educational and development functions without implying legal, governmental or accreditation status that is not held.",
      "gate": "required"
    },
    {
      "id": "AQ02",
      "name": "Evidence and provenance",
      "requirement": "Material factual claims must be traceable to identifiable public, licensed, WPA-owned or otherwise authorised sources. Unverified material must remain labelled as candidate, provisional or pending verification.",
      "gate": "required"
    },
    {
      "id": "AQ03",
      "name": "Capability status truthfulness",
      "requirement": "Every material capability must be labelled using a controlled status such as LIVE, LIMITED_PRODUCTION, STAGING, BETA, PROTOTYPE, IMPLEMENTED_MVP, PLANNED or UNAVAILABLE_FOR_AUTOMATED_ACTIVATION.",
      "gate": "required"
    },
    {
      "id": "AQ04",
      "name": "Version hygiene",
      "requirement": "A canonical version must be declared for each active public or operational component. Legacy labels may remain only when explicitly identified as historical or compatibility records.",
      "gate": "required"
    },
    {
      "id": "AQ05",
      "name": "Human authority and AI governance",
      "requirement": "AI output, agent consensus or automation must not create institutional authority. Consequential actions require the applicable Human Gate and auditable authorisation.",
      "gate": "required"
    },
    {
      "id": "AQ06",
      "name": "Agent mandate discipline",
      "requirement": "Executive, tactical-operational and external candidate-agent layers must be distinguished. Agent mandates may not self-expand, infer consent as authority or self-authorise AC3 actions.",
      "gate": "required"
    },
    {
      "id": "AQ07",
      "name": "Academic and publication integrity",
      "requirement": "Research and publication workflows must preserve authorship, source fidelity, citation discipline, editorial review, correction rights and clear separation between candidate material and published or DOI-locked outputs.",
      "gate": "required"
    },
    {
      "id": "AQ08",
      "name": "Source and rights compliance",
      "requirement": "No credential bypass, paywall or DRM bypass, restricted scraping, silent download, or unverified RAG ingestion is permitted. Unknown rights status must fail closed.",
      "gate": "required"
    },
    {
      "id": "AQ09",
      "name": "Auditability and correction",
      "requirement": "Material outputs, public metrics, deployment states and governance decisions should be versioned, reviewable and open to documented correction or rollback.",
      "gate": "required"
    },
    {
      "id": "AQ10",
      "name": "Deployment and external-impact honesty",
      "requirement": "Internal, pilot, limited-production and external customer deployments must never be conflated. External impact is claimed only when supported by verifiable delivery evidence.",
      "gate": "required"
    }
  ],
  "controlled_status_vocabulary": [
    "LIVE",
    "LIMITED_PRODUCTION",
    "IMPLEMENTED_MVP",
    "STAGING",
    "BETA",
    "PROTOTYPE",
    "PLANNED",
    "CANDIDATE_REGISTRY",
    "PENDING_CANONICAL_VERIFICATION",
    "UNAVAILABLE_FOR_AUTOMATED_ACTIVATION"
  ],
  "publication_metrics_2026": {
    "total_publications": [[WPA:academic]],
    "monographs_and_manuals": [[WPA:books]],
    "doctoral_dissertations": [[WPA:dissertation]],
    "scientific_papers_and_contributions": [[WPA:papers]],
    "status": "current_WPA_public_metric"
  },
  "governance_requirements": {
    "source_compliance_gate": true,
    "evidence_gate": true,
    "safety_gate": true,
    "human_review_required": true,
    "automatic_publication": false,
    "automatic_doctrine_change": false,
    "consequential_action_requires_human_authorisation": true
  },
  "review_cycle": {
    "cadence": "weekly",
    "scope": [
      "architecture consistency",
      "version labels",
      "capability status accuracy",
      "publication and evidence metrics",
      "source and rights boundaries",
      "human-gate integrity",
      "OPN evidence readiness"
    ]
  }
}