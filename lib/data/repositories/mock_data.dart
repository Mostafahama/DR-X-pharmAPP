import '../../data/models/models.dart';

/// Mock data service — simulates backend responses for MVP
abstract final class MockData {
  // ── Current User ───────────────────────────────────────────────────────
  static const PharmacyProfile currentPharmacist = PharmacyProfile(
    id: 'ph-001',
    name: 'Clinical Pharmacy',
    licenseNumber: 'PH-44920-EG',
    address: 'Station Alpha-1, Cairo Medical District',
    phone: '+20 100 123 4567',
    email: 'sarah.chen@drxpharm.com',
    pharmacistName: 'dr_sarah_chen',
    pharmacistTitle: 'Lead Pharmacist',
    shift: 'Day',
  );

  // ── Prescriptions ──────────────────────────────────────────────────────
  static List<Prescription> get prescriptions => [
    Prescription(
      id: 'RX-221110',
      doctorName: 'dr_ahmed_mansour',
      doctorSpecialty: 'internal_medicine',
      patientName: 'yasser_arafat',
      patientAge: 45,
      patientPhone: '+20 111 987 6543',
      patientId: 'PX-882910',
      drugs: const [
        PrescribedDrug(name: 'Amoxicillin 500mg', quantity: 21, unit: 'capsules', unitPrice: 3.5),
        PrescribedDrug(name: 'Ibuprofen 400mg', quantity: 10, unit: 'tablets', unitPrice: 2.0),
        PrescribedDrug(name: 'Omeprazole 20mg', quantity: 30, unit: 'capsules', unitPrice: 4.0, isAvailable: false),
      ],
      issuedAt: DateTime.now().subtract(const Duration(minutes: 2)),
      expiresAt: DateTime.now().add(const Duration(minutes: 8)),
      status: PrescriptionStatus.pending,
      isUrgent: true,
    ),
    Prescription(
      id: 'RX-221111',
      doctorName: 'dr_layla_hassan',
      doctorSpecialty: 'cardiology',
      patientName: 'amira_haddad',
      patientAge: 62,
      patientPhone: '+20 122 456 7890',
      patientId: 'PX-991204',
      drugs: const [
        PrescribedDrug(name: 'Atorvastatin 40mg', quantity: 30, unit: 'tablets', unitPrice: 5.5),
        PrescribedDrug(name: 'Aspirin 100mg', quantity: 30, unit: 'tablets', unitPrice: 1.5),
      ],
      issuedAt: DateTime.now().subtract(const Duration(minutes: 15)),
      expiresAt: DateTime.now().add(const Duration(minutes: 5)),
      status: PrescriptionStatus.pending,
      isUrgent: false,
    ),
    Prescription(
      id: 'RX-221112',
      doctorName: 'dr_karim_youssef',
      doctorSpecialty: 'orthopedics',
      patientName: 'mahmoud_tareq',
      patientAge: 38,
      patientPhone: '+20 100 333 2211',
      patientId: 'PX-772391',
      drugs: const [
        PrescribedDrug(name: 'Diclofenac Sodium 75mg', quantity: 20, unit: 'tablets', unitPrice: 3.0),
        PrescribedDrug(name: 'Calcium Carbonate 500mg', quantity: 60, unit: 'tablets', unitPrice: 2.5),
        PrescribedDrug(name: 'Vitamin D3 1000IU', quantity: 30, unit: 'capsules', unitPrice: 6.0),
      ],
      issuedAt: DateTime.now().subtract(const Duration(minutes: 45)),
      expiresAt: DateTime.now().add(const Duration(minutes: 3)),
      status: PrescriptionStatus.pending,
      isUrgent: false,
    ),
    Prescription(
      id: 'RX-221113',
      doctorName: 'dr_nadia_saleh',
      doctorSpecialty: 'dermatology',
      patientName: 'esraa_nasser',
      patientAge: 29,
      patientPhone: '+20 115 678 9012',
      patientId: 'PX-554210',
      drugs: const [
        PrescribedDrug(name: 'Metronidazole Cream 0.75%', quantity: 1, unit: 'tube', unitPrice: 45.0),
        PrescribedDrug(name: 'Clindamycin Gel 1%', quantity: 1, unit: 'tube', unitPrice: 55.0),
      ],
      issuedAt: DateTime.now().subtract(const Duration(hours: 1)),
      expiresAt: DateTime.now().subtract(const Duration(minutes: 5)),
      status: PrescriptionStatus.expired,
      isUrgent: false,
    ),
  ];

  // ── Activity Log ────────────────────────────────────────────────────────
  static List<ActivityEntry> get activityLog => [
    ActivityEntry(
      id: 'act-001',
      prescriptionId: 'RX-221094',
      patientName: 'layla_saeed',
      status: ActivityStatus.dispensed,
      timestamp: DateTime.now().subtract(const Duration(hours: 1, minutes: 15)),
    ),
    ActivityEntry(
      id: 'act-002',
      prescriptionId: 'RX-221088',
      patientName: 'tareq_abdullah',
      status: ActivityStatus.accepted,
      timestamp: DateTime.now().subtract(const Duration(hours: 2, minutes: 30)),
    ),
    ActivityEntry(
      id: 'act-003',
      prescriptionId: 'RX-221102',
      patientName: 'sara_mohamed',
      status: ActivityStatus.pending,
      timestamp: DateTime.now().subtract(const Duration(hours: 3, minutes: 45)),
    ),
    ActivityEntry(
      id: 'act-004',
      prescriptionId: 'RX-221055',
      patientName: "omar_al_farouq",
      status: ActivityStatus.canceled,
      timestamp: DateTime.now().subtract(const Duration(hours: 21, minutes: 10)),
      notes: 'Patient cancelled due to insurance issue',
    ),
    ActivityEntry(
      id: 'act-005',
      prescriptionId: 'RX-221041',
      patientName: 'nour_hassan',
      status: ActivityStatus.dispensed,
      timestamp: DateTime.now().subtract(const Duration(hours: 21, minutes: 45)),
    ),
    ActivityEntry(
      id: 'act-006',
      prescriptionId: 'RX-221030',
      patientName: 'karim_mostafa',
      status: ActivityStatus.dispensed,
      timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
    ),
  ];

  // ── Chat Conversations ───────────────────────────────────────────────────
  static List<ChatConversation> get conversations => [
    ChatConversation(
      id: 'chat-001',
      doctorName: 'dr_ahmed_mansour',
      doctorSpecialty: 'internal_medicine',
      lastMessage: 'Please confirm availability of Amoxicillin 500mg for patient Miller.',
      lastMessageTime: DateTime.now().subtract(const Duration(minutes: 5)),
      unreadCount: 2,
    ),
    ChatConversation(
      id: 'chat-002',
      doctorName: 'dr_layla_hassan',
      doctorSpecialty: 'cardiology',
      lastMessage: 'Can you substitute with Rosuvastatin 20mg?',
      lastMessageTime: DateTime.now().subtract(const Duration(minutes: 30)),
      unreadCount: 1,
    ),
    ChatConversation(
      id: 'chat-003',
      doctorName: 'dr_karim_youssef',
      doctorSpecialty: 'orthopedics',
      lastMessage: 'Thank you for the quick response.',
      lastMessageTime: DateTime.now().subtract(const Duration(hours: 2)),
      unreadCount: 0,
    ),
    ChatConversation(
      id: 'chat-004',
      doctorName: 'dr_nadia_saleh',
      doctorSpecialty: 'dermatology',
      lastMessage: 'Patient is coming in at 3 PM.',
      lastMessageTime: DateTime.now().subtract(const Duration(hours: 4)),
      unreadCount: 0,
    ),
  ];

  // ── Chat Messages for a specific conversation ─────────────────────────
  static List<ChatMessage> getMessages(String chatId) {
    if (chatId == 'chat-001') {
      return [
        ChatMessage(
          id: 'm1',
          text: 'Hello, I have sent a prescription for patient Jonathan Miller (PX-882910).',
          sender: MessageSender.doctor,
          timestamp: DateTime.now().subtract(const Duration(minutes: 12)),
          isRead: true,
        ),
        ChatMessage(
          id: 'm2',
          text: 'We received it. Checking stock now.',
          sender: MessageSender.pharmacist,
          timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
          isRead: true,
        ),
        ChatMessage(
          id: 'm3',
          text: 'Please confirm availability of Amoxicillin 500mg for patient Miller.',
          sender: MessageSender.doctor,
          timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
          isRead: false,
        ),
      ];
    }
    return [
      ChatMessage(
        id: 'm1',
        text: 'Hello, can you help me with this prescription?',
        sender: MessageSender.doctor,
        timestamp: DateTime.now().subtract(const Duration(hours: 3)),
        isRead: true,
      ),
      ChatMessage(
        id: 'm2',
        text: 'Of course, Doctor. We are ready.',
        sender: MessageSender.pharmacist,
        timestamp: DateTime.now().subtract(const Duration(hours: 2, minutes: 55)),
        isRead: true,
      ),
    ];
  }
}
