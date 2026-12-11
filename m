Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009188;
	b=ksEtac6PKxd4SwEVXR5s7w+TOVYqSNClyEkPzkookA068eh7u1UKKuDfXN36Tn4kQcvO
	 juvurClY8DpHR5AuOPXIJZ/TXt3eFhi0yKykR7XzSF3ATtNhjVTxpWiftPxFfnYSdCKFr
	 uqXlEnnsTAi8kbiAWRfy9PEVwbjWGSYdBXN4XE+XEbMUZo8Qfc76lfdEvgsjLmajG78pi
	 4YnwfdXFl8dbyjj/tIn45uN65I6/CobKv/vtNYjwgDo/layeSwvvizx6EnRLfElDolOQz
	 pkpn0lpvaWKDJV7j0tE+tW7W4cNRpvK4+wGsrWJGV2vGqPvDLR0/MWBmntl7QL4wARQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009188;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=I4c4+kebVB6KL+Y41D/FlT8Xh4R9GVos1mOnUqyBDW4=;
	b=p7OZl96W7ThkpnStNLRksr9mCBFxmJVOCJ+I34sa3UrzNJdPR6QKpL9XAgJvSwQOPaIu
	 wC8ghDs4vZvgOFnItZ8aUrG9f24tQDOGvFsAlpI1oVyFUMx0fCCbVM9Cah8n8bT3VqXvg
	 jkxXABB6lXb3W9gTR14yce0r51NtCwZ6t6GGiLZ2fQhGDSG+Qa0U+q6WjdFHFba+Tb5UA
	 UlczkXVigPIOtqhrnEB/BPRvk3X/ckgMtQTGsmMgQO4TGB5hHDjLZCKsPysEx3EPE3/tg
	 oWUr4FxL5ZewjeSHM95eYDgGzxM4AcO8JtPrpdVvFSIZeCqA1dDsMrwnnh3KndqmRnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JkWU9InW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0566606A31D
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 17:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0566606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JkWU9InW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797009188; x=1828545188;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=I4c4+kebVB6KL+Y41D/FlT8Xh4R9GVos1mOnUqyBDW4=;
  b=JkWU9InWqqcRX7r9Gv0gb7N4IEdA29bGfcixKwli/uKxairTVZTJrA+a
   U18V8/m4CpnEhHHheZV+bgx2XXZYuLrhmSr9G0E/TPPVis+aJ05DgRtiV
   UCT/0Vddw9JttZ4J33v58iko0Rv75DOQtZAiHVZQKTuXZKU7jgDWMb4OA
   R1yzMM0+UYp3g7YJaHiubRFOEcf5v1aShXzyWLrvDSlWwlxeQ50Cfh+wE
   iUtb+viJ79ZxmPhycbdnFS1a0qRISAWWaoRL+9gshkzsyIkBDd+5U3UvK
   jkyOSciUvVX0SdJQFo3stQVDCQE1nYQHGDpYPlk+gU8rgumwEkpluMlJn
   Q==;
X-CSE-ConnectionGUID: 4Ut5Av1+S0Gw76TLUXDMQw==
X-CSE-MsgGUID: Cb7yEgyhTiytDdSPm0Dg7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5943588"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5943588"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:12:57 -0800
X-CSE-ConnectionGUID: lr5S8DmZRBC3usqZfkDBPw==
X-CSE-MsgGUID: lmLGA83ZSEyx7ZpG4IFpGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16327473"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:12:56 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 09:12:55 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 09:12:55 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.58) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 09:12:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xn1aR4e22PQJCxJK+toygEuNzTTdvtY5h9t0ZJJfiiVgxcxT2bnTBm2YbTfyFV67T555eOMu1wJMb+c1q03+6HhAXbtOEOdCu+hUAURXtlJoXISlyxE2uz1jHaCAYYSe7BUA8o6midH2lPhhDi1yVJpHcUQhO+Nur8Sz/52XSosX/UfVV5skVzFGG9vFAMRcgc4cpq/2Zt2R7tfuPeyPmqtVMpSZUfyT1t8bm9hb1xEULLtvWHOCpAV2c2OyL7yFz7t1aRZgrQH7H8me0qLHJLWhgWDCphnbnrNJBAA7oQys+C71hRm7T58AoTIUAnUMvARGMzJJ3GFetJHjMSxrtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I4c4+kebVB6KL+Y41D/FlT8Xh4R9GVos1mOnUqyBDW4=;
 b=o5J+irRQF35/D/gIS5nJmw8txGjwHpyA2BNYS5TI3xVa1e/Jv0aAw5a0c7bGD4p5yt9XujLgzkr7xRAH6XiS0OwChOHyZ09eEXhRXtJoCnLJuinboBlDvwl5/QoamE6GivomH4zSDgzwt1vHa1HiyhscO/MCDsdit4t/KN1m5RCkByzUOr6EmyZ+OmHIH5zWTi8XGqBLaregSRSA3FUPR1VK8GoJMwybdeF6ljXDL3d2gxmfP4Aa29Nm12ERvSJwmZ3DauhyzmceuT39SeNIZ9We9KfY3gexCIoF2VFa+OoU7fGUIjsJKixxxVpDBtvGw5FAIvzLnIAC5R2vvwBwCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by IA1PR11MB8863.namprd11.prod.outlook.com (2603:10b6:208:598::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Fri, 11 Dec
 2026 17:12:44 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 17:12:44 +0000
Message-ID: <60f1fa63-6de3-475e-b4fa-cc6dc47d79b1@intel.com>
Date: Fri, 11 Dec 2026 09:12:42 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 03/24] x86/resctrl: Centralize monitoring feature
 enumeration
To: Tony Luck <tony.luck@intel.com>, Fenghua Yu <fenghuay@nvidia.com>, "Maciej
 Wieczor-Retman" <maciej.wieczor-retman@intel.com>, Peter Newman
	<peternewman@google.com>, James Morse <james.morse@arm.com>, Babu Moger
	<babu.moger@amd.com>, Drew Fustini <dfustini@baylibre.com>, Dave Martin
	<Dave.Martin@arm.com>, Chen Yu <yu.c.chen@intel.com>, David E Box
	<david.e.box@intel.com>, <x86@kernel.org>
CC: Christoph Hellwig <hch@infradead.org>, <linux-kernel@vger.kernel.org>,
	<patches@lists.linux.dev>
References: <20261019205031.16977-1-tony.luck@intel.com>
 <20261019205031.16977-4-tony.luck@intel.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <20261019205031.16977-4-tony.luck@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0299.namprd04.prod.outlook.com
 (2603:10b6:303:89::34) To SJ2PR11MB8370.namprd11.prod.outlook.com
 (2603:10b6:a03:540::20)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|IA1PR11MB8863:EE_
X-MS-Office365-Filtering-Correlation-Id: f489acd8-476d-4c36-03e4-08df57a9f882
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|22082099003|18002099003|921020|261022105027099003|261026140227099003|10067099003|261028144727099003|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: dCs7jxAyXvtblu2xyGjeB6GAB3/lvmdMUL83U9IcFYW7/fJiN5Qsu788iH/p5wkQOEcWq+gA8Zr54gyVjaKdhbvqfJi4H/ggubefL2lrVOEQc9N9y0MDIQx56Z1RgmYSslI+U6cF3Vuhz9krCbF4rn+KsjUVNi9ejt8nBKr7OuhXdKQgXe53lxc/39GtjYvWXq1m3ZB2E5ouojIMX9zf+8td0AbqXt2HG+vfQ/Arfl2381RM+tCp74FeatHJS8BH/KvJSEttsGYGfW4DJL97905nC7WdOLTALi93qx1Mw1mu/jDKKSaYOu6rdow3hp7mliZZm6owntxxiahg6G0/GN2RtfXkRSr3Fq5lhFUyYIaAa41wTD8lJGmkjSlqIPWRu+yxDmhEY9VcVIF5h+qLfmzTG3s6zPTz2PynxUmZbyvYbFhq4eVuLwWCtYoaWmSTK3pQSg3AqWfc8dCnLL6Hg0zhJuCZdrdI7TrPlFiqSefWcthojxChnjzrZtTaO/7xSYtKE37f/LDilP4wGpizA8bF8GmV+RpF7Nw1rlSE3C3hIdnV/NwqQDN/3c4dsO4QxE5K60OcBPFKUmtxIm95uh9WiwlU1O4w9IF4U1nI7wqiLlQ0L4endFQ1b41oe08/G/rytaH9aFo9R2VgwvTjjd5vAWuMcKsNs3ZvfuWSRpwAGAvd3l3lZsZyGZAqVc2k7QrWTTEU0ft2Elw8gVWkAQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(921020)(261022105027099003)(261026140227099003)(10067099003)(261028144727099003)(4143699003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Nm11WVdmRzgvdk1OUGYyM2dFaVk5L0RYckNLTXZybWVhK3dzT094RU1KNEJS?=
 =?utf-8?B?Z3hLUzZGbldLS2VQdE1HdlcyOGhEeG4yRVNWd1NXeUIwSUxZY2UwQWw3VHVY?=
 =?utf-8?B?bEpabXZyc1VqbGFNUWZ1L3FLTEdlS2ZZVXBGZnJmTGt1d3ZYS0xIVEpKNlYv?=
 =?utf-8?B?clFmajJ1bkYvdFRFVWVQRlc1SGc1UFhSZlNwdHE4dGhxbnFCZm5JKzR1bWxr?=
 =?utf-8?B?SlJ2ZFY3VzRlUmVscndKSDM5bWNEbVg3aGFDM1Z0UmUxS3NEMW1VRXVpMHFM?=
 =?utf-8?B?K2daTmR0QzlUdDZZZGJ5NU5EUFhvL2NKcENvanozamI1M01qUkcvZTJSYUd5?=
 =?utf-8?B?a0Y1YUJXZXVlaHpoeVNGMUFxZE9ZeCtmV01ReHVUL3E5S29RUHE3NHBTcWda?=
 =?utf-8?B?ZjFiVzdoWUdjeFZGSUxFRkUwcmpac2RDZlJOSjRNVU9pR1FVZUphcENha2M3?=
 =?utf-8?B?dnltaUdJamhkWXQ0dFd6NEljZUw3b2ZnTjh2cWJCVktjT3VmbXc4aTJTMnFU?=
 =?utf-8?B?M1N6cVlEVkJva0xnQkZxclVjaWliZCsyNVdzakRJdXNhVWlkN2U4bWt4RHN1?=
 =?utf-8?B?cXhTMDVlTVdqZG9Femd3T2h3R3FxK1JQN0pJVWwyUmlDZVJxVHprQk9BYk1C?=
 =?utf-8?B?Ui9wTkZGT0VwcmYrVVJaZm1PeGRZclRnTXhwdDdQODFMRWZDSmJyenRaNGR2?=
 =?utf-8?B?Q3FpT1ZZSXhPWU5YdmJISTh0ZTB3aGFiWjcwTnd0NDV2SzdrTEJCMTFnb2t3?=
 =?utf-8?B?UHpQQ0d6V2x2UFV2MmVya0V1WFZxc2FJUkJqNGJmbnVONmtIeUdOR203eVkx?=
 =?utf-8?B?TEtiK2o3eXVFOGpoeUV5ZDFJUHhDVnRFNFo2L20rc2tsamMzbndyTjE3NXFD?=
 =?utf-8?B?OFUrMUtIMkI3ckVrOHhXU1VkcTUyaG04eHVhdHVHalBwVFEzZ0F0WmlJK0Ni?=
 =?utf-8?B?Z0FkODhkdnI2MkQ1dW9yTC9TSEpyMXhmbWhmQ1dhUGxFVWpZdE9laUpYd1Zu?=
 =?utf-8?B?Vks3ajVFdnVXUk43R3hkTUZhTWdKTGFWWGN5T2tpcmNmWWJyUHRrSnRwS3RR?=
 =?utf-8?B?RURFTGRCMmU1UEw4UzdPQzh1eStNdHFWbGRQbExIZUJMbXlsNVhVa05VSW9j?=
 =?utf-8?B?ZDdyek9tbHdlNGY4em1rdDdLQ25Cdzl0TVN1azM0YlJtaitOSWI5Q1FSUm4y?=
 =?utf-8?B?WG55SjJsUnZZc2J6R0NjZGRRUHplRnI0c2pGclpmTFNsN2dPQlBLTzBJWXlj?=
 =?utf-8?B?WnczMHNwOVBBelppRFU3N3ExWC81Vm5GYTlIaDB2QnVzT3FSQW5rcWZ0TXY3?=
 =?utf-8?B?RUhreis4anF0ZHZNTEJQRXJNV1dRNmpWOVVaZHFGOHoyc3hKNys3b0E2RGEy?=
 =?utf-8?B?VmhqbXRsblhVMWN2d0ZMQ0FMOUcxTExPc1dMZVZjY1JqNEFZV3RvdG5HTTlI?=
 =?utf-8?B?MnQ0eldMVlk3K2d0QmNyQ1VtWVFacEtIVGdlUWhkemdJMWRGc1dVZ1J0UWh3?=
 =?utf-8?B?UEYzNmFSblcxSnQrY09oMXAwYTZ5UHBkL1FEMXZFV25SQTVVOHFaYnBEaVh5?=
 =?utf-8?B?UkZWOFJPaVpDYnFzTi9DbUdDRFVBRDhWTDdIaWVvNFR2bEtOcE42dS9wWnRY?=
 =?utf-8?B?bE11amR0NC9DL1hVS2VyUFpqdll6VU0rTGR1dktmeHp6TDlNMURXTnNqdWZW?=
 =?utf-8?B?OTVGcEE3bmhKbVlDUFJmMXVFYlJvZFdoSUNlNzlRSGxtVzhjRzdFR2pxaTVs?=
 =?utf-8?B?UlNTaTFtUStnMENvRjZML3J6R055UDY3Z3YxMnJybDJxaW83Y3dUMXBLRHlM?=
 =?utf-8?B?cmh2NUk1bEdTMEFtRG9OU0dNR2xGNmt2a255YU0rSnZkKzF5UjJUYTVsUi9H?=
 =?utf-8?B?TE44NnpNM1lIVUNGbWd5OWtRS01uNE52MXkxOW1PcWZXNWZocVVnZnZVYUFG?=
 =?utf-8?B?b0UyKzlja2I3ME9SZWo1L3VXS1NJS0s1RXVsSW4vUHgyMk9zQ1ZzYWNjQzd0?=
 =?utf-8?B?aUhsZ3FDbitoNmhlQ3krY3ZuOHVrZi90MGlqTFlqTVRqcGVlT09WVFRXSCtQ?=
 =?utf-8?B?TXdpZDEzZ1ByS0M1TVZaOGVzdlB0VWVLMzhyMFMvSnNCbEFPZ2tXSzNqUnR1?=
 =?utf-8?B?QlJONGl6ZTN4cXYrbzJ3YlRBUnZUaG9BTktpWGt2MjBXTkJxeGJFOTc4bkFx?=
 =?utf-8?B?d1RRWEZVblhHQzhwQXVMdCtLODA2OFEyelNueDNTbG5FU0h0dUtYTU9KbWIx?=
 =?utf-8?B?VC9SRklqUUlBaDQyMFhDaE5sRDVYNTB3cDYwSWYvaUx5M29DRUZyM0hzS0xl?=
 =?utf-8?B?VUtRb0YwaFgzTEE0anQ2cEFHeFNkZGZ3NUZscVViUFg2Vk1JSGxVM1J6Q2Fv?=
 =?utf-8?Q?Wgw3gp9UZeTiRc1I=3D?=
X-Exchange-RoutingPolicyChecked: fDZ2TmQ69z9CgACgiIeh/jUxobsm4W6ZJbNvUtmq8vDdqoDBFCzJSvxVMmBSJn94xDIeIY3YU/fC2gMKw4ilY4OgDSc8r++RDiFtL8QRxTQKWrxMgrC7o3VDxtyPGP5NI/HGAmk7MmY2s585O+v+qwMJNPVOtFrGUSawIVf6vC6MCQEVT32Hqg0SU+uouFjxWLGSlC63kdwGUBokZjn06KsE8DCkvyL2PGdYy5mSFZyXIBibWuY/wJ6i3I82Ab63hjVaAbYSwOkTFc6FOqtqKy21VYMgDm2Is//3qnszi06WI1Tf9PoN6FIif7aNyeAzI3TSrqG2k/XDOJi9s1OWhA==
X-MS-Exchange-CrossTenant-Network-Message-Id: f489acd8-476d-4c36-03e4-08df57a9f882
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:12:44.2964
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VtHGv59cdSQWi0KTeE1NdPmDCDR852Os+1ShY0x1m4ArV547SeseZA2b7OqtR8swKY/ldFCNxw9Gvw3a6jNVe/kenpQI75VsHRlmCKviGY0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB8863
X-OriginatorOrg: intel.com

Hi Tony,

On 10/19/26 1:50 PM, Tony Luck wrote:
> The original "perf" implementation of Intel Cache QoS Monitoring (CQM)
> put parameters from CPUID into fields of the cpuinfo_x86 structure. The
> perf implementation was reverted and replaced by resctrl. The enumerated
> parameters remained in the boot_cpu_data structure.
> 
> resctrl is the only consumer of these values, yet it depends on generic
> x86 CPU setup to enumerate them.
> 
> Centralize all L3 monitoring enumeration within resctrl in preparation for
> removal of resctrl fields from struct cpuinfo_x86. The Intel MBM correction
> factor quirk remains the only reader of the cached values.
> 
> Signed-off-by: Tony Luck <tony.luck@intel.com>
> ---

Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>

Reinette

