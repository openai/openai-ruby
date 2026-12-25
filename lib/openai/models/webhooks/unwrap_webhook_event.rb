# frozen_string_literal: true

module OpenAI
  module Models
    module Webhooks
      # Sent when an agent environment expires and can no longer resume from a snapshot.
      module UnwrapWebhookEvent
        extend OpenAI::Internal::Type::Union

        discriminator :type

        # Sent when an agent environment expires and can no longer resume from a snapshot.
        variant :"agent.environment.expired", -> { OpenAI::Webhooks::AgentEnvironmentExpiredWebhookEvent }

        # Sent when setup fails for a prewarmed OpenAI-hosted environment before it is attached to a session.
        variant :"agent.environment.failed", -> { OpenAI::Webhooks::AgentEnvironmentFailedWebhookEvent }

        # Sent when a prewarmed OpenAI-hosted environment finishes setup before being attached to a session.
        variant :"agent.environment.ready", -> { OpenAI::Webhooks::AgentEnvironmentReadyWebhookEvent }

        # Sent when an agent environment is suspended and can resume from a snapshot.
        variant :"agent.environment.suspended", -> { OpenAI::Webhooks::AgentEnvironmentSuspendedWebhookEvent }

        # Sent when an agent session requires an action. Retrieve the session for action details.
        variant :"agent.session.action_required", -> { OpenAI::Webhooks::AgentSessionActionRequiredWebhookEvent }

        # Sent when an agent session is created.
        variant :"agent.session.created", -> { OpenAI::Webhooks::AgentSessionCreatedWebhookEvent }

        # Sent when an agent session fails.
        variant :"agent.session.failed", -> { OpenAI::Webhooks::AgentSessionFailedWebhookEvent }

        # Sent when an agent session becomes idle.
        variant :"agent.session.idle", -> { OpenAI::Webhooks::AgentSessionIdleWebhookEvent }

        # Sent when an agent session enters the in-progress state.
        variant :"agent.session.in_progress", -> { OpenAI::Webhooks::AgentSessionInProgressWebhookEvent }

        # Sent when a batch API request has been cancelled.
        variant :"batch.cancelled", -> { OpenAI::Webhooks::BatchCancelledWebhookEvent }

        # Sent when a batch API request has been completed.
        variant :"batch.completed", -> { OpenAI::Webhooks::BatchCompletedWebhookEvent }

        # Sent when a batch API request has expired.
        variant :"batch.expired", -> { OpenAI::Webhooks::BatchExpiredWebhookEvent }

        # Sent when a batch API request has failed.
        variant :"batch.failed", -> { OpenAI::Webhooks::BatchFailedWebhookEvent }

        # Sent when an eval run has been canceled.
        variant :"eval.run.canceled", -> { OpenAI::Webhooks::EvalRunCanceledWebhookEvent }

        # Sent when an eval run has failed.
        variant :"eval.run.failed", -> { OpenAI::Webhooks::EvalRunFailedWebhookEvent }

        # Sent when an eval run has succeeded.
        variant :"eval.run.succeeded", -> { OpenAI::Webhooks::EvalRunSucceededWebhookEvent }

        # Sent when a fine-tuning job has been cancelled.
        variant :"fine_tuning.job.cancelled", -> { OpenAI::Webhooks::FineTuningJobCancelledWebhookEvent }

        # Sent when a fine-tuning job has failed.
        variant :"fine_tuning.job.failed", -> { OpenAI::Webhooks::FineTuningJobFailedWebhookEvent }

        # Sent when a fine-tuning job has succeeded.
        variant :"fine_tuning.job.succeeded", -> { OpenAI::Webhooks::FineTuningJobSucceededWebhookEvent }

        # Deprecated: use `live.transport.incoming`. Retained for existing subscriptions
        # during migration; new subscriptions to this event are not allowed.
        # Sent when an incoming API SIP session is available for Live acceptance. The
        # same pending session can also emit `realtime.call.incoming`; the first
        # successful Realtime or Live accept endpoint selects the runtime surface.
        variant :"live.call.incoming", -> { OpenAI::Webhooks::LiveCallIncomingWebhookEvent }

        # Sent when a direct Live WebRTC session is created or an Instant Connect session activates. Use its session ID to attach a sideband observer.
        variant :"live.transport.connected", -> { OpenAI::Webhooks::LiveTransportConnectedWebhookEvent }

        # Sent when an incoming API SIP session is available for Live acceptance. The
        # same pending session can also emit `realtime.call.incoming`; the first
        # successful Realtime or Live accept endpoint selects the runtime surface.
        variant :"live.transport.incoming", -> { OpenAI::Webhooks::LiveTransportIncomingWebhookEvent }

        # Sent when an incoming API SIP session is available for Realtime acceptance.
        # The same pending session can also emit `live.transport.incoming`; the first
        # successful Realtime or Live accept endpoint selects the runtime surface.
        variant :"realtime.call.incoming", -> { OpenAI::Webhooks::RealtimeCallIncomingWebhookEvent }

        # Sent when a background response has been cancelled.
        variant :"response.cancelled", -> { OpenAI::Webhooks::ResponseCancelledWebhookEvent }

        # Sent when a background response has been completed.
        variant :"response.completed", -> { OpenAI::Webhooks::ResponseCompletedWebhookEvent }

        # Sent when a background response has failed.
        variant :"response.failed", -> { OpenAI::Webhooks::ResponseFailedWebhookEvent }

        # Sent when a background response has been interrupted.
        variant :"response.incomplete", -> { OpenAI::Webhooks::ResponseIncompleteWebhookEvent }

        # Sent when an approved safety alert is available for an API project.
        variant :"safety.alert.created", -> { OpenAI::Webhooks::SafetyAlertCreatedWebhookEvent }

        # Sent when a deactivation is issued for a safety identifier in your organization.
        variant :"safety.deactivation_issued", -> { OpenAI::Webhooks::SafetyDeactivationIssuedWebhookEvent }

        # Sent when an approved safety alert is available for an enterprise workspace.
        variant :"safety.org_alert.created", -> { OpenAI::Webhooks::SafetyOrgAlertCreatedWebhookEvent }

        # Sent when a warning is issued for a safety identifier in your organization.
        variant :"safety.warning_issued", -> { OpenAI::Webhooks::SafetyWarningIssuedWebhookEvent }

        # Sent when a health alert is resolved. Retrieve the notification using `data.id` and an organization Admin API key.
        variant :"health.alert.resolved", -> { OpenAI::Webhooks::HealthAlertResolvedWebhookEvent }

        # Sent when a health alert is triggered. Retrieve the notification using `data.id` and an organization Admin API key.
        variant :"health.alert.triggered", -> { OpenAI::Webhooks::HealthAlertTriggeredWebhookEvent }

        # Sent when an agent requests an asynchronous action. The session continues running. For a function call, use the turn and call IDs in `data.requested_action` to retrieve the function name and arguments.
        variant(
          :"agent.session.async_action_requested",
          -> { OpenAI::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent }
        )

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Webhooks::AgentEnvironmentExpiredWebhookEvent, OpenAI::Models::Webhooks::AgentEnvironmentFailedWebhookEvent, OpenAI::Models::Webhooks::AgentEnvironmentReadyWebhookEvent, OpenAI::Models::Webhooks::AgentEnvironmentSuspendedWebhookEvent, OpenAI::Models::Webhooks::AgentSessionActionRequiredWebhookEvent, OpenAI::Models::Webhooks::AgentSessionCreatedWebhookEvent, OpenAI::Models::Webhooks::AgentSessionFailedWebhookEvent, OpenAI::Models::Webhooks::AgentSessionIdleWebhookEvent, OpenAI::Models::Webhooks::AgentSessionInProgressWebhookEvent, OpenAI::Models::Webhooks::BatchCancelledWebhookEvent, OpenAI::Models::Webhooks::BatchCompletedWebhookEvent, OpenAI::Models::Webhooks::BatchExpiredWebhookEvent, OpenAI::Models::Webhooks::BatchFailedWebhookEvent, OpenAI::Models::Webhooks::EvalRunCanceledWebhookEvent, OpenAI::Models::Webhooks::EvalRunFailedWebhookEvent, OpenAI::Models::Webhooks::EvalRunSucceededWebhookEvent, OpenAI::Models::Webhooks::FineTuningJobCancelledWebhookEvent, OpenAI::Models::Webhooks::FineTuningJobFailedWebhookEvent, OpenAI::Models::Webhooks::FineTuningJobSucceededWebhookEvent, OpenAI::Models::Webhooks::LiveCallIncomingWebhookEvent, OpenAI::Models::Webhooks::LiveTransportConnectedWebhookEvent, OpenAI::Models::Webhooks::LiveTransportIncomingWebhookEvent, OpenAI::Models::Webhooks::RealtimeCallIncomingWebhookEvent, OpenAI::Models::Webhooks::ResponseCancelledWebhookEvent, OpenAI::Models::Webhooks::ResponseCompletedWebhookEvent, OpenAI::Models::Webhooks::ResponseFailedWebhookEvent, OpenAI::Models::Webhooks::ResponseIncompleteWebhookEvent, OpenAI::Models::Webhooks::SafetyAlertCreatedWebhookEvent, OpenAI::Models::Webhooks::SafetyDeactivationIssuedWebhookEvent, OpenAI::Models::Webhooks::SafetyOrgAlertCreatedWebhookEvent, OpenAI::Models::Webhooks::SafetyWarningIssuedWebhookEvent, OpenAI::Models::Webhooks::HealthAlertResolvedWebhookEvent, OpenAI::Models::Webhooks::HealthAlertTriggeredWebhookEvent, OpenAI::Models::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent)]
      end
    end
  end
end
