/// Shared data models for Doctor X Pharmacy
library;

// ── Prescription / Order Status ───────────────────────────────────────────

enum PrescriptionStatus { pending, accepted, expired, rejected }

enum OrderStatus { pending, readyForDelivery, inTransit, delivered, cancelled }

enum ActivityStatus { dispensed, accepted, pending, canceled }

// ── Prescription ──────────────────────────────────────────────────────────

class PrescribedDrug {
  const PrescribedDrug({
    required this.name,
    required this.quantity,
    required this.unit,
    required this.unitPrice,
    this.isAvailable = true,
  });

  final String name;
  final double quantity;
  final String unit;
  final double unitPrice;
  final bool isAvailable;

  PrescribedDrug copyWith({bool? isAvailable}) => PrescribedDrug(
    name: name,
    quantity: quantity,
    unit: unit,
    unitPrice: unitPrice,
    isAvailable: isAvailable ?? this.isAvailable,
  );
}

class Prescription {
  const Prescription({
    required this.id,
    required this.doctorName,
    required this.doctorSpecialty,
    required this.patientName,
    required this.patientAge,
    required this.patientPhone,
    required this.patientId,
    required this.drugs,
    required this.issuedAt,
    required this.expiresAt,
    required this.status,
    this.isUrgent = false,
  });

  final String id;
  final String doctorName;
  final String doctorSpecialty;
  final String patientName;
  final int patientAge;
  final String patientPhone;
  final String patientId;
  final List<PrescribedDrug> drugs;
  final DateTime issuedAt;
  final DateTime expiresAt;
  final PrescriptionStatus status;
  final bool isUrgent;

  Duration get timeRemaining => expiresAt.difference(DateTime.now());
  bool get isExpired => timeRemaining.isNegative;
  double get totalPrice => drugs.fold(0, (sum, d) => sum + d.quantity * d.unitPrice);
}

// ── Order ─────────────────────────────────────────────────────────────────

class Order {
  const Order({
    required this.id,
    required this.prescriptionId,
    required this.patientName,
    required this.patientPhone,
    required this.deliveryAddress,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.createdAt,
    this.deliveredAt,
    this.deliveryCode,
  });

  final String id;
  final String prescriptionId;
  final String patientName;
  final String patientPhone;
  final String deliveryAddress;
  final List<PrescribedDrug> items;
  final double totalAmount;
  final OrderStatus status;
  final DateTime createdAt;
  final DateTime? deliveredAt;
  final String? deliveryCode;
}

// ── Activity Log Entry ────────────────────────────────────────────────────

class ActivityEntry {
  const ActivityEntry({
    required this.id,
    required this.prescriptionId,
    required this.patientName,
    required this.status,
    required this.timestamp,
    this.notes,
  });

  final String id;
  final String prescriptionId;
  final String patientName;
  final ActivityStatus status;
  final DateTime timestamp;
  final String? notes;
}

// ── Chat ──────────────────────────────────────────────────────────────────

enum MessageSender { pharmacist, doctor }

class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.text,
    required this.sender,
    required this.timestamp,
    this.isRead = false,
  });

  final String id;
  final String text;
  final MessageSender sender;
  final DateTime timestamp;
  final bool isRead;
}

class ChatConversation {
  const ChatConversation({
    required this.id,
    required this.doctorName,
    required this.doctorSpecialty,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCount = 0,
    this.avatarUrl,
  });

  final String id;
  final String doctorName;
  final String doctorSpecialty;
  final String lastMessage;
  final DateTime lastMessageTime;
  final int unreadCount;
  final String? avatarUrl;
}

// ── Pharmacy Profile ──────────────────────────────────────────────────────

class PharmacyProfile {
  const PharmacyProfile({
    required this.id,
    required this.name,
    required this.licenseNumber,
    required this.address,
    required this.phone,
    required this.email,
    required this.pharmacistName,
    required this.pharmacistTitle,
    this.shift = 'Day',
    this.avatarUrl,
  });

  final String id;
  final String name;
  final String licenseNumber;
  final String address;
  final String phone;
  final String email;
  final String pharmacistName;
  final String pharmacistTitle;
  final String shift;
  final String? avatarUrl;
}
