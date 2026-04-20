import 'package:synchronized/synchronized.dart';

/// Serializes Drift work that must not interleave across `await` points: the sync service
/// and repository [`transaction`] blocks. Prevents "transaction was used after being closed"
/// when a sync pass resumes after network I/O while another writer holds the DB.
final databaseMutationLock = Lock();
