const _protocolTypes = {
  'ss',
  'ssr',
  'vmess',
  'vless',
  'trojan',
  'hysteria',
  'hysteria2',
  'tuic',
  'wireguard',
  'snell',
  'shadowsocks',
  'shadowsocksr',
  'socks5',
  'http',
  'ssh',
};

String? _parseEmojiFlag(String name) {
  for (int i = 0; i < name.length - 1; i++) {
    final c1 = name.codeUnitAt(i);
    final c2 = name.codeUnitAt(i + 1);
    if (c1 >= 0x1F1E6 &&
        c1 <= 0x1F1FF &&
        c2 >= 0x1F1E6 &&
        c2 <= 0x1F1FF) {
      return String.fromCharCode(c1 - 0x1F1E6 + 0x41) +
          String.fromCharCode(c2 - 0x1F1E6 + 0x41);
    }
  }
  return null;
}

String? _parseExplicitCode(String name) {
  final patterns = [
    RegExp(r'\[([A-Z]{2})\]'),
    RegExp(r'\(([A-Z]{2})\)'),
    RegExp(r'-([A-Z]{2})-'),
    RegExp(r' ([A-Z]{2}) '),
    RegExp(r'^([A-Z]{2})\s'),
    RegExp(r'\s([A-Z]{2})$'),
    RegExp(r'\|([A-Z]{2})\|'),
    RegExp(r'/([A-Z]{2})/'),
  ];
  for (final p in patterns) {
    final match = p.firstMatch(name);
    if (match != null) {
      final code = match.group(1)!;
      if (_isValidCountryCode(code)) return code;
    }
  }
  return null;
}

const _knownCodes = {
  'AD', 'AE', 'AF', 'AG', 'AI', 'AL', 'AM', 'AO', 'AQ', 'AR', 'AS', 'AT',
  'AU', 'AW', 'AX', 'AZ', 'BA', 'BB', 'BD', 'BE', 'BF', 'BG', 'BH', 'BI',
  'BJ', 'BL', 'BM', 'BN', 'BO', 'BQ', 'BR', 'BS', 'BT', 'BV', 'BW', 'BY',
  'BZ', 'CA', 'CC', 'CD', 'CF', 'CG', 'CH', 'CI', 'CK', 'CL', 'CM', 'CN',
  'CO', 'CR', 'CU', 'CV', 'CW', 'CX', 'CY', 'CZ', 'DE', 'DJ', 'DK', 'DM',
  'DO', 'DZ', 'EC', 'EE', 'EG', 'EH', 'ER', 'ES', 'ET', 'FI', 'FJ', 'FK',
  'FM', 'FO', 'FR', 'GA', 'GB', 'GD', 'GE', 'GF', 'GG', 'GH', 'GI', 'GL',
  'GM', 'GN', 'GP', 'GQ', 'GR', 'GS', 'GT', 'GU', 'GW', 'GY', 'HK', 'HM',
  'HN', 'HR', 'HT', 'HU', 'ID', 'IE', 'IL', 'IM', 'IN', 'IO', 'IQ', 'IR',
  'IS', 'IT', 'JE', 'JM', 'JO', 'JP', 'KE', 'KG', 'KH', 'KI', 'KM', 'KN',
  'KP', 'KR', 'KW', 'KY', 'KZ', 'LA', 'LB', 'LC', 'LI', 'LK', 'LR', 'LS',
  'LT', 'LU', 'LV', 'LY', 'MA', 'MC', 'MD', 'ME', 'MF', 'MG', 'MH', 'MK',
  'ML', 'MM', 'MN', 'MO', 'MP', 'MQ', 'MR', 'MS', 'MT', 'MU', 'MV', 'MW',
  'MX', 'MY', 'MZ', 'NA', 'NC', 'NE', 'NF', 'NG', 'NI', 'NL', 'NO', 'NP',
  'NR', 'NU', 'NZ', 'OM', 'PA', 'PE', 'PF', 'PG', 'PH', 'PK', 'PL', 'PM',
  'PN', 'PR', 'PS', 'PT', 'PW', 'PY', 'QA', 'RE', 'RO', 'RS', 'RU', 'RW',
  'SA', 'SB', 'SC', 'SD', 'SE', 'SG', 'SH', 'SI', 'SJ', 'SK', 'SL', 'SM',
  'SN', 'SO', 'SR', 'SS', 'ST', 'SV', 'SX', 'SY', 'SZ', 'TC', 'TD', 'TF',
  'TG', 'TH', 'TJ', 'TK', 'TL', 'TM', 'TN', 'TO', 'TR', 'TT', 'TV', 'TW',
  'TZ', 'UA', 'UG', 'UM', 'US', 'UY', 'UZ', 'VA', 'VC', 'VE', 'VG', 'VI',
  'VN', 'VU', 'WF', 'WS', 'YE', 'YT', 'ZA', 'ZM', 'ZW',
};

bool _isValidCountryCode(String code) => _knownCodes.contains(code);

const _keywordMap = <String, String>{
  '美国': 'US',
  '美西': 'US',
  '美东': 'US',
  '美中': 'US',
  '洛杉矶': 'US',
  '硅谷': 'US',
  '圣何塞': 'US',
  '旧金山': 'US',
  '西雅图': 'US',
  '纽约': 'US',
  '芝加哥': 'US',
  '达拉斯': 'US',
  '凤凰城': 'US',
  '拉斯维加斯': 'US',
  '波特兰': 'US',
  '丹佛': 'US',
  '亚特兰大': 'US',
  '迈阿密': 'US',
  '华盛顿': 'US',
  '圣克拉拉': 'US',
  '日本': 'JP',
  '东京': 'JP',
  '大阪': 'JP',
  '名古屋': 'JP',
  '埼玉': 'JP',
  '千叶': 'JP',
  '横滨': 'JP',
  '福冈': 'JP',
  '京都': 'JP',
  '北海道': 'JP',
  '新加坡': 'SG',
  '香港': 'HK',
  '台湾': 'TW',
  '台北': 'TW',
  '高雄': 'TW',
  '韩国': 'KR',
  '首尔': 'KR',
  '釜山': 'KR',
  '英国': 'GB',
  '伦敦': 'GB',
  '德国': 'DE',
  '法兰克福': 'DE',
  '法国': 'FR',
  '巴黎': 'FR',
  '加拿大': 'CA',
  '多伦多': 'CA',
  '温哥华': 'CA',
  '澳大利亚': 'AU',
  '悉尼': 'AU',
  '墨尔本': 'AU',
  '印度': 'IN',
  '孟买': 'IN',
  '巴西': 'BR',
  '荷兰': 'NL',
  '阿姆斯特丹': 'NL',
  '俄罗斯': 'RU',
  '莫斯科': 'RU',
  '土耳其': 'TR',
  '伊斯坦布尔': 'TR',
  '泰国': 'TH',
  '曼谷': 'TH',
  '越南': 'VN',
  '马来西亚': 'MY',
  '吉隆坡': 'MY',
  '印尼': 'ID',
  '菲律宾': 'PH',
  '以色列': 'IL',
  '迪拜': 'AE',
  '阿联酋': 'AE',
  '瑞士': 'CH',
  '苏黎世': 'CH',
  '瑞典': 'SE',
  '芬兰': 'FI',
  '挪威': 'NO',
  '丹麦': 'DK',
  '波兰': 'PL',
  '捷克': 'CZ',
  '意大利': 'IT',
  '米兰': 'IT',
  '西班牙': 'ES',
  '马德里': 'ES',
  '葡萄牙': 'PT',
  '阿根廷': 'AR',
  '智利': 'CL',
  '墨西哥': 'MX',
  '南非': 'ZA',
  '埃及': 'EG',
  '尼日利亚': 'NG',
  '肯尼亚': 'KE',
  '澳门': 'MO',
  '纽西兰': 'NZ',
  '新西兰': 'NZ',
  'japan': 'JP',
  'tokyo': 'JP',
  'osaka': 'JP',
  'singapore': 'SG',
  'hong kong': 'HK',
  'hongkong': 'HK',
  'taiwan': 'TW',
  'taipei': 'TW',
  'korea': 'KR',
  'seoul': 'KR',
  'london': 'GB',
  'uk': 'GB',
  'germany': 'DE',
  'frankfurt': 'DE',
  'france': 'FR',
  'paris': 'FR',
  'canada': 'CA',
  'toronto': 'CA',
  'vancouver': 'CA',
  'australia': 'AU',
  'sydney': 'AU',
  'melbourne': 'AU',
  'india': 'IN',
  'mumbai': 'IN',
  'brazil': 'BR',
  'netherlands': 'NL',
  'amsterdam': 'NL',
  'russia': 'RU',
  'moscow': 'RU',
  'turkey': 'TR',
  'istanbul': 'TR',
  'thailand': 'TH',
  'bangkok': 'TH',
  'vietnam': 'VN',
  'malaysia': 'MY',
  'kuala lumpur': 'MY',
  'indonesia': 'ID',
  'philippines': 'PH',
  'israel': 'IL',
  'dubai': 'AE',
  'switzerland': 'CH',
  'zurich': 'CH',
  'sweden': 'SE',
  'finland': 'FI',
  'norway': 'NO',
  'denmark': 'DK',
  'poland': 'PL',
  'czech': 'CZ',
  'italy': 'IT',
  'milan': 'IT',
  'spain': 'ES',
  'madrid': 'ES',
  'portugal': 'PT',
  'argentina': 'AR',
  'chile': 'CL',
  'mexico': 'MX',
  'south africa': 'ZA',
  'egypt': 'EG',
  'nigeria': 'NG',
  'kenya': 'KE',
  'macau': 'MO',
  'new zealand': 'NZ',
  'los angeles': 'US',
  'san jose': 'US',
  'san francisco': 'US',
  'seattle': 'US',
  'new york': 'US',
  'chicago': 'US',
  'dallas': 'US',
  'phoenix': 'US',
  'las vegas': 'US',
  'portland': 'US',
  'denver': 'US',
  'atlanta': 'US',
  'miami': 'US',
  'washington': 'US',
};

String? _parseKeywords(String name) {
  final lower = name.toLowerCase();
  for (final entry in _keywordMap.entries) {
    if (lower.contains(entry.key.toLowerCase())) {
      return entry.value;
    }
  }
  return null;
}

String? parseNodeRegion(String name) {
  return _parseEmojiFlag(name) ?? _parseExplicitCode(name) ?? _parseKeywords(name);
}

Map<String, List<String>> parseRegions(List<Map<String, dynamic>> allProxies) {
  final result = <String, List<String>>{};
  for (final proxy in allProxies) {
    final name = proxy['name'] as String?;
    final type = proxy['type'] as String?;
    if (name == null || type == null) continue;
    if (!_protocolTypes.contains(type.toLowerCase())) continue;
    final code = parseNodeRegion(name);
    if (code != null) {
      result.putIfAbsent(code, () => []).add(name);
    }
  }
  return result;
}

String countryCodeToEmoji(String code) {
  final upper = code.toUpperCase();
  if (upper.length != 2) return code;
  return String.fromCharCode(upper.codeUnitAt(0) - 0x41 + 0x1F1E6) +
      String.fromCharCode(upper.codeUnitAt(1) - 0x41 + 0x1F1E6);
}

const _countryNames = <String, String>{
  'US': 'United States',
  'JP': 'Japan',
  'HK': 'Hong Kong',
  'SG': 'Singapore',
  'TW': 'Taiwan',
  'KR': 'South Korea',
  'GB': 'United Kingdom',
  'DE': 'Germany',
  'FR': 'France',
  'CA': 'Canada',
  'AU': 'Australia',
  'IN': 'India',
  'BR': 'Brazil',
  'NL': 'Netherlands',
  'RU': 'Russia',
  'TR': 'Turkey',
  'TH': 'Thailand',
  'VN': 'Vietnam',
  'MY': 'Malaysia',
  'ID': 'Indonesia',
  'PH': 'Philippines',
  'IL': 'Israel',
  'AE': 'United Arab Emirates',
  'CH': 'Switzerland',
  'SE': 'Sweden',
  'FI': 'Finland',
  'NO': 'Norway',
  'DK': 'Denmark',
  'PL': 'Poland',
  'CZ': 'Czech Republic',
  'IT': 'Italy',
  'ES': 'Spain',
  'PT': 'Portugal',
  'AR': 'Argentina',
  'CL': 'Chile',
  'MX': 'Mexico',
  'ZA': 'South Africa',
  'EG': 'Egypt',
  'NG': 'Nigeria',
  'KE': 'Kenya',
  'MO': 'Macau',
  'NZ': 'New Zealand',
};

String countryCodeToName(String code) {
  return _countryNames[code.toUpperCase()] ?? code;
}
