import 'package:app/features/knowledge/domain/models/knowledge_item.dart';

abstract class KnowledgeRepository {
  Future<void> importPdf();

  Future<List<KnowledgeItem>> getKnowledgeItems();
}