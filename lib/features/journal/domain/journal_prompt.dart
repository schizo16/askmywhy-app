/// Gentle reflection prompts for journal entries.
class JournalPrompt {
  final String text;

  const JournalPrompt(this.text);

  static const List<JournalPrompt> prompts = [
    JournalPrompt('Điều mình đang cảm thấy rõ nhất là gì?'),
    JournalPrompt('Có điều gì mình muốn nói với bản thân lúc này?'),
    JournalPrompt('Một việc nhỏ mình có thể làm hôm nay là gì?'),
    JournalPrompt('Thông điệp nào mình muốn giữ lại?'),
  ];
}
