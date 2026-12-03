/// USSD codes for carriers. Tapping one only opens the dialer with the code
/// filled in; the user presses call, so no call permission is needed.
///
/// Every code here is confirmed by the operator's own site or by at least
/// two independent public lists that agree (Bangladesh checked October 2026,
/// other countries December 2026). Codes the lists disagree on are left out
/// rather than guessed: a wrong code can buy a pack or start a paid service.
/// Countries are added only where codes could be confirmed this way.
enum CodeKind { balance, internet, minutes, sms, ownNumber, menu, emergency, care, imei, sos }

class UssdCode {
  const UssdCode(this.kind, this.code);
  final CodeKind kind;
  final String code;
}

class Carrier {
  const Carrier(this.name, this.codes, {this.mcc, this.nameKeys = const []});
  final String name;
  final List<UssdCode> codes;

  /// Country code (MCC) for carriers matched by SIM name within a country,
  /// where one operator uses many network codes (India).
  final String? mcc;

  /// Lowercase words that identify the carrier in the SIM's name.
  final List<String> nameKeys;

  /// The balance code, or the self-service menu where that is how balance
  /// is reached.
  String get balanceCode =>
      codes.firstWhere((c) => c.kind == CodeKind.balance, orElse: () => codes.first).code;
}

const _gp = Carrier('Grameenphone', [
  UssdCode(CodeKind.balance, '*566#'),
  UssdCode(CodeKind.internet, '*121*1*4#'),
  UssdCode(CodeKind.ownNumber, '*2#'),
  UssdCode(CodeKind.menu, '*121#'),
  UssdCode(CodeKind.care, '121'),
]);

const _robi = Carrier('Robi', [
  UssdCode(CodeKind.balance, '*222#'),
  UssdCode(CodeKind.internet, '*8444*88#'),
  UssdCode(CodeKind.sms, '*222*11#'),
  UssdCode(CodeKind.ownNumber, '*2#'),
  UssdCode(CodeKind.care, '121'),
]);

const _banglalink = Carrier('Banglalink', [
  UssdCode(CodeKind.balance, '*124#'),
  UssdCode(CodeKind.internet, '*5000*500#'),
  UssdCode(CodeKind.minutes, '*124*2#'),
  UssdCode(CodeKind.sms, '*124*3#'),
  UssdCode(CodeKind.ownNumber, '*511#'),
  UssdCode(CodeKind.emergency, '*874#'),
  UssdCode(CodeKind.care, '121'),
]);

const _teletalk = Carrier('Teletalk', [
  // One code shows main balance, internet, minutes and SMS together.
  UssdCode(CodeKind.balance, '*152#'),
  UssdCode(CodeKind.ownNumber, '*551#'),
  UssdCode(CodeKind.care, '121'),
]);

const _airtel = Carrier('Airtel', [
  UssdCode(CodeKind.balance, '*778#'),
  UssdCode(CodeKind.internet, '*3#'),
  UssdCode(CodeKind.minutes, '*778*5#'),
  UssdCode(CodeKind.sms, '*778*2#'),
  UssdCode(CodeKind.ownNumber, '*2#'),
  UssdCode(CodeKind.care, '121'),
]);

// ---- Saudi Arabia ----
const _stcSa = Carrier('stc', [UssdCode(CodeKind.balance, '*166#')]);
const _mobily = Carrier('Mobily', [UssdCode(CodeKind.balance, '*1411#')]);
const _zainSa = Carrier('Zain', [UssdCode(CodeKind.balance, '*142#')]);

// ---- United Arab Emirates ----
const _etisalat = Carrier('e&', [UssdCode(CodeKind.balance, '*121#')]);
const _du = Carrier('du', [UssdCode(CodeKind.balance, '*135#')]);

// ---- Qatar, Oman, Kuwait ----
// Vodafone Qatar: *100# opens My Account, which has Check balance.
const _vodafoneQa = Carrier('Vodafone', [UssdCode(CodeKind.menu, '*100#')]);
const _ooredooOm = Carrier('Ooredoo', [UssdCode(CodeKind.balance, '*102#')]);
const _zainKw = Carrier('Zain', [UssdCode(CodeKind.balance, '*142#')]);

// ---- India (many network codes per operator: matched by name) ----
const _jio = Carrier('Jio', [UssdCode(CodeKind.balance, '*333#')], mcc: '405', nameKeys: ['jio']);
const _bsnl = Carrier('BSNL', [UssdCode(CodeKind.balance, '*123#')], mcc: '404', nameKeys: ['bsnl', 'cellone']);

// ---- Singapore, Malaysia ----
const _starhub = Carrier('StarHub', [UssdCode(CodeKind.balance, '*123#')]);
const _unifi = Carrier('unifi', [UssdCode(CodeKind.menu, '*123#')], mcc: '502', nameKeys: ['unifi']);

const _byMccMnc = <String, Carrier>{
  '47001': _gp,
  '47002': _robi,
  '47003': _banglalink,
  '47004': _teletalk,
  '47007': _airtel,
  '42001': _stcSa,
  '42003': _mobily,
  '42004': _zainSa,
  '42402': _etisalat,
  '42403': _du,
  '42702': _vodafoneQa,
  '42203': _ooredooOm,
  '41902': _zainKw,
  '52505': _starhub,
  '52506': _starhub,
};

/// Carriers matched by name within a country instead of by network code.
const _byName = [_jio, _bsnl, _unifi];

/// Virtual operators that use a big carrier's network code but have their
/// own codes (Virgin Mobile uses du's network, for example). A SIM whose
/// name contains one of these gets no carrier codes rather than wrong ones.
const _mvnoKeys = ['virgin', 'lebara', 'friendi', 'salam', 'redbull', 'swyp', 'lycamobile', 'giffgaff'];

/// Codes that work on any phone, shown when the SIM's carrier isn't listed:
/// *#06# shows the IMEI on screen without calling anyone, and 112 is the
/// GSM emergency number in every country.
const universalCodes = [
  UssdCode(CodeKind.imei, '*#06#'),
  UssdCode(CodeKind.sos, '112'),
];

/// Finds the carrier from the SIM's MCC+MNC ("47001"), falling back to the
/// carrier name the SIM reports.
Carrier? carrierFor({String? mccMnc, String? name}) {
  final n = name?.toLowerCase().replaceAll(' ', '') ?? '';
  if (_mvnoKeys.any(n.contains)) return null;
  final byCode = mccMnc == null ? null : _byMccMnc[mccMnc];
  if (byCode != null) return byCode;
  if (n.isEmpty) return null;
  final mcc = mccMnc != null && mccMnc.length >= 3 ? mccMnc.substring(0, 3) : null;
  for (final c in _byName) {
    // India uses both 404 and 405 for every operator.
    final sameCountry = mcc == null ||
        c.mcc == mcc ||
        (c.mcc!.startsWith('40') && (mcc == '404' || mcc == '405'));
    if (sameCountry && c.nameKeys.any(n.contains)) return c;
  }
  // Bangladesh: match by name when the network code is missing.
  if (mcc == null || mcc == '470') {
    for (final c in const [_gp, _robi, _banglalink, _teletalk, _airtel]) {
      final key = c.name.toLowerCase();
      if (n.contains(key) || (key == 'grameenphone' && n.startsWith('gp'))) {
        return c;
      }
    }
  }
  return null;
}
