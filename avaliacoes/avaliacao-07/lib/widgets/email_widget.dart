import 'package:material_ui/material_ui.dart';
import '../models/models.dart';

class EmailWidget extends StatelessWidget {
  const EmailWidget({
    super.key,
    required this.email,
    this.onTap,
  });

  final Email email;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundImage: AssetImage(
                      email.sender.avatarUrl,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      email.sender.name.fullName,
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  Icon(
                    email.isStarred
                        ? Icons.star
                        : Icons.star_border,
                    color: email.isStarred
                        ? Colors.amber
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                email.subject,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: email.isRead
                      ? FontWeight.normal
                      : FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                email.body,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium,
              ),
              if (email.attachments.isNotEmpty) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: email.attachments.map((attachment) {
                    return Chip(
                      avatar: const Icon(Icons.attach_file),
                      label: Text(attachment.name),
                    );
                  }).toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}