# Linux Persistence Investigation

## Summary

Multiple controlled persistence techniques were simulated on the monitored Ubuntu endpoint. Wazuh detected protected-file changes, cron persistence and modifications to SSH `authorized_keys`.

## Endpoint

| Field | Value |
|---|---|
| Agent | ubuntu-lab-endpoint |
| IP address | 192.168.1.13 |
| Platform | Ubuntu Linux |
| Status | Authorized simulation |
| Impact | None |

## Detected Activity

| Rule ID | Level | Activity | MITRE ATT&CK |
|---|---:|---|---|
| 100110 | 12 | Protected-directory file activity | T1565.001 |
| 100130 | 12 | Cron persistence | T1053.003 |
| 100150 | 12 | SSH `authorized_keys` modification | T1098.004 |

## Investigation Timeline

1. A file was created inside a protected directory.
2. Its contents and permissions were modified.
3. The file was deleted.
4. A scheduled task was placed under `/etc/cron.d`.
5. The cron entry executed a harmless logger command.
6. The scheduled task was modified and removed.
7. A harmless comment was added to `authorized_keys`.
8. The original `authorized_keys` file was restored from backup.

## Evidence Reviewed

- Wazuh FIM alerts
- File paths and checksum changes
- File ownership and permissions
- Cron configuration
- System journal entries
- SSH configuration
- Agent and event timestamps

## Analyst Assessment

Unexpected changes to cron directories or `authorized_keys` can indicate persistence after initial access. Both locations should be treated as high-value monitoring targets. The observed activity was confirmed as an authorized simulation.

## Recommended Response

- Validate the owner and business purpose of the change.
- Remove unauthorized cron entries or SSH keys.
- Review the creating user and parent activity.
- Hunt for associated account, sudo and command-execution events.
- Rotate credentials if an unauthorized SSH key was installed.
- Isolate the endpoint when compromise is suspected.
- Preserve affected files and relevant logs.

## Tuning Considerations

- Approved configuration-management tools
- Authorized administrator key rotation
- Package-maintenance cron entries
- Backup and monitoring agents
- Expected application deployments

## Conclusion

Wazuh successfully detected multiple Linux persistence techniques through real-time FIM and custom high-severity rules. All test artifacts were removed or restored.
