Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797198557;
	b=hq22CzlhnspEJb2JayZ6aC4L/6UV9ig97pZ5uGNU/rAVv+DgfLMRJSRHFzUG0uT7hu8V
	 hmCOXPa2ZVq/d666DAz35VQ0IzI/wzksMRHWnFUn+ghCQx87+rhE05m5QLXGc80eode4L
	 is+9+TfZkJFWJr++OHzhYcsL4XkcKiZz0Toi6q4OIJI99fF+FfyPOJXEcspSQUq6PLF/H
	 9IjQJ0I+sFlDQCGkc6hz3JImQFrsdNlsK1sTTL3gGMXW+/V1B1ZOBpPX5Hs6qK3j+kP3c
	 Ib4TLgIn6uLAlu2+Q+nx2z/NyBgLFzHaZOTXuZm54SZAiOaMASslX0bZ5+8pFhr7B1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198557;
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
	bh=HxOlQdhIspXxvJgRTNHPw0MXr+WBD6++9WkJkXNxp8M=;
	b=lNyNIMqtXI+8xuaabL/n74mT4K1Q6Ys122hqJC0rvbokIcdpovskE8KVm9kst4/OecqQ
	 vevChW8UucUYtIrxfThN3Ir4nT/UgaP6pCAYyM9nDByFpq9qkAynaUO4KAp15htifmFfg
	 Dhwn0/tI6PHDRF6lr2D58D3LG1Mmt7xi59cqyB/ayqmUo1S2EaHhd5323w9szaLY+lALO
	 gvM0Vac3tc/qqmh+uU3YY7NI5ep447O93mFXmN8IWERKLiO0Cb6R4xyIteggfAmPeeWR9
	 pJj7jaYRSldOCD+/YbSh0Kye4q3OI3A6e81IuN919np1XS4pFw4N99Bi8M0ssfKQ7bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CiWogIIf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C6B606A31D
	for <patches@lists.linux.dev>; Sun, 13 Dec 2026 21:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CiWogIIf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797198551; x=1828734551;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=HxOlQdhIspXxvJgRTNHPw0MXr+WBD6++9WkJkXNxp8M=;
  b=CiWogIIfQczL8D20vRLqm9/OmFX+up0IPjC64H8zvfaIc+ldF2x2RdCO
   z/dBUQ1Gzkj7f0Szi7IPKMH8/RqHuDNegpPwFu4hauvS8VvldNU6fFLxP
   hzLlRdtdsB7kw0AWVdQvlHKIq/IjfeHq4fyyzd/Zp4FVJMjguGOSogqIB
   fxaqAJcOc+pxsuYu5iBeX3JCIwh/+LM4Sb9vUN26BPWpAvEU8MiPM0gvG
   xBmHbvwAtdfP1sM23varcSUjNaunVvSxUyX1/5oryrjGaEcCPx2647pP8
   npbS2RNmxSKNMo+79Pup8yJz1RN26YgixeT0T2E3Ei/gdfgorjO0XZx2O
   w==;
X-CSE-ConnectionGUID: g5ABRPc/RpGQO395jPdrQQ==
X-CSE-MsgGUID: ihgqANHVQpq3YR9aGf4akQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6238822"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6238822"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 13:49:10 -0800
X-CSE-ConnectionGUID: uSDqIyQ+TKKqpaQVApymVA==
X-CSE-MsgGUID: /86sx1w/ToiGolMLsA9FNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16637375"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 13:49:10 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 13:49:09 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 13 Dec 2026 13:49:09 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.10) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 13:49:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eds9QqWDqtFj6gJCwg7H89YJTXZgZgy6JStG/CiNdws5nSsVvuiZ7oS5diCQMG7IG47rpeSPX4sHpiW2RD2x8py3Bdj9PxYgri33Jvcas+ucMX0+31OpVAb5t6GzIRRo1nzYDFJB0wNMTLOqhG0Rl6M3Q4rRMVncYK9GrczPRDJQ9Y4W5WVqTWU9t/bbP+/gN6WhwVduxl1M3PjEtYxD6ZUnsbACHmkKHChAinyavjvmzdKhDv7Cnz6hP2y+kSQnGpuzahhbwE4vZ5Ul0ORMyYBA+rQmwWjsCZDDuiB79l7FvvOIoGsy5K7x0AaMG0LQ7byY7sgW2GA35beOTdNmrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HxOlQdhIspXxvJgRTNHPw0MXr+WBD6++9WkJkXNxp8M=;
 b=rbyCCn4T0KmvyxskOFG9TAey8nIMeJqIY8PwBLGF0H7oyQWge3aVYS6I6K4dtoA9YRbSGFI1/jZJfEVB4OTDD/H9h4FAmlJiMK1gRkqvITC577wYiIK+pcwCNzm5aJLjY/2paELyyGzX2p9C/aLh9b+ID4VTKC8PUxhmylYpnj2sqiCz+O2zSI5dvHzkZ41W+EG+uek+ROvFLlteZMMUZvTem66jEjg+IGNK8dXLe8S3vLkSFYJPjj5jhGw+peFIDt0R42gbr33aikpARIj792xw9LfbY0gexGcwMu51nFQ9QFb+lfKNrLjjDO3XR1EMYVeTZVXZeydHrFayghHG9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by DS0PR11MB644635.namprd11.prod.outlook.com (2603:10b6:8:4ee::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Sun, 13 Dec
 2026 21:49:07 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 21:49:07 +0000
Message-ID: <d60c97ba-5089-471a-943f-997a07f99dd0@intel.com>
Date: Sun, 13 Dec 2026 13:49:04 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 04/24] x86/resctrl: Apply Intel MBM quirk from
 rdt_get_l3_mon_config()
To: Borislav Petkov <bp@alien8.de>
CC: Tony Luck <tony.luck@intel.com>, Fenghua Yu <fenghuay@nvidia.com>, "Maciej
 Wieczor-Retman" <maciej.wieczor-retman@intel.com>, Peter Newman
	<peternewman@google.com>, James Morse <james.morse@arm.com>, Babu Moger
	<babu.moger@amd.com>, Drew Fustini <dfustini@baylibre.com>, Dave Martin
	<Dave.Martin@arm.com>, Chen Yu <yu.c.chen@intel.com>, David E Box
	<david.e.box@intel.com>, <x86@kernel.org>, Christoph Hellwig
	<hch@infradead.org>, <linux-kernel@vger.kernel.org>,
	<patches@lists.linux.dev>
References: <20261019205031.16977-1-tony.luck@intel.com>
 <20261019205031.16977-5-tony.luck@intel.com>
 <4fd631e9-e02a-4494-a331-fce056a20bc2@intel.com>
 <20261212033246.GJaxzAXlK2zab1slYg@fat_crate.local>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <20261212033246.GJaxzAXlK2zab1slYg@fat_crate.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0149.namprd04.prod.outlook.com
 (2603:10b6:303:84::34) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|DS0PR11MB644635:EE_
X-MS-Office365-Filtering-Correlation-Id: c69ad67c-90a0-4420-f0be-08df5962e97f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|56012099006|4143699003|11063799006|22082099003|18002099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: WVLpT198gMntovTWvW82rZNawe/BWMWzmd28m0ad4wj8jRHCmwB11dmbNgMX2CyW9WQOd7XqXdxpgv3/kdtZPdvMdwxxY65OlA+ETowv7NzxwVYwVjfzTdKUNN0wiHKUV2W5b93tAbi9OZCYZDtYdkiC5Bh0sQdDspcv4mivphsvS75rTdc44H99Uh1FztyhzBMorf2BLcP1DMA/eU7d2SneCAkMFwetkOzQEKihvepxvoBVuUTnIvnY1YKqQRNGxaKgotr+dkVyc/9n3gIc0mxjaBbBDBEqZw9uba9pt/1bDeq/etArFcNFnrDR2fpgHLtseKDem0OyZhqC4nR6hKjnFx9s2MP3RlXE8jaqrYLneR+9cA7KAKGxA5XXl1Bnv7buOZCSdgjvQHDhTf9BIZk/74adXwarh2V9FIOXOO4ZoFClY4RdNiVrT1QdUq60IwRFt62Ljiu5cuEf07PEQ3DNm6M68BmY1kSKhFWo5Wfd1+nAsydJ/PJD2yVrvxxW5Mk2IfDFkDe3ZcJULbJp58qmTchKAgII0gu4KWtNnQyWDq5SiSp8Idpwdi9YTX3KBddlym5IcznpBX5DT1NLpb4u6kQuvOXYXKqoAwE86DaQHU0PE7BU4HxiPZPuKYb66JghwV/9mfzsUPTtTRjD2zukzGctgtsFOSae6+O/V+o=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(22082099003)(18002099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N3V6bE1KVXhORkx5YytyWVFkbldiR2R6UjB2b3VhYUVCRUljNlNYYVRQQnJ4?=
 =?utf-8?B?NVBLYjNoNi9STE4xY3luNFAzazJnZXZJYUxDbUVENDVZMmJQMkMvdHhpc1Bq?=
 =?utf-8?B?VkE0ZjRSRXo1VGh6Nmp4UitZeGJJazNmNzF0N0F1UXVDNHZCT295eUtEejYy?=
 =?utf-8?B?K3h3QlFuYVNidWVUZUIvMys5NWlORmQzcUFra1o4YzE0MkJXYVIyc25IMk5U?=
 =?utf-8?B?OGJ1bGl1SnpFWW5ybVRDbkJ4dGliVXFydXRLbklJNHNTMkFVd2ZvWVR0cmxC?=
 =?utf-8?B?cXExK2hkSzZYMzZmMXd3WTczemVqSHlRUmVIbkdncHBPa05LR08wc3hmcWhs?=
 =?utf-8?B?WlpUdVhLQkRtZzN3d0plS1R1OEkvcW04MVdKZVU3NmtDM3NSWWhVdzI5WGlP?=
 =?utf-8?B?NDJuSzFod0Y3a1NrUGZpdlB1QXVEMEV4UnBJTm1jM1FxZURaQ3o4SUx5b1R5?=
 =?utf-8?B?ZC90dVRaRXNrc3ZsbnpIcUlPWmQ0a3lhWU5rY0ltcThtVUdqbmROY2NjV0sw?=
 =?utf-8?B?UEVxVEhMbTZzd2RqVVZmczJTTFdKQzNuWU9UdHQ1YWUvT0ltSXJHamN0Ni9v?=
 =?utf-8?B?L0I1Q3kvVVNYK0Q3eGNUUFlob3hZV1o0ODVHSTBnZzdYYnpoR2FlL2hJRDRE?=
 =?utf-8?B?Zmxaa210RVFPdXJpaU1VUmhGQzRrcVhibU1JYSt4WEpIeVNIY01WVGFBSGdB?=
 =?utf-8?B?TkdQelFMTmZaeU5PY1dsNnpsUkRIak9qTlV6TFV5eHFIMjFJMVFOcWpyV25n?=
 =?utf-8?B?bExLanpRdElCYkt6VUZ0T1RTUjliSjAyNnJocmJGRC9VK1RXZW1JbTNTQWJ1?=
 =?utf-8?B?UDBFUGhYTnVIOUJNZUlTekpyN1BtMkZKdEozKzJUQStFRDRjcnNGN052aG5m?=
 =?utf-8?B?SmtaaldYMklqcEhHYWpoTnJEYXVkOXhvcGd4OThvY29SVFh1TUZTOGNBZzBL?=
 =?utf-8?B?eHJnTzc3SHBzM3dkajB4UWJKdGRvU3p0OFhXelc4OE5xV3Z3SkZCclRqdnBx?=
 =?utf-8?B?K3F3NUNtQlkvK3YraGpnb1V6NG92SWcycktMUDMzZG1LaTRGNnhQMTYyVHNC?=
 =?utf-8?B?UzBoUGhDRGNwMXRYMTI2UndFbDF2OGRmMjJPQ0VzcUw0MksweGNGdWl1MGRl?=
 =?utf-8?B?Y0RkNXlqTit3dEUyMDZQMHplVWZ5VTNMbTZvZGtRYzdrdlF2ZlVRSG5hbkpH?=
 =?utf-8?B?NFh2KzVOOGtJekJiUk0vSGV2YjFvYy9WOTJ4d3hFV0l3eWMwbHZQSmFmNCtM?=
 =?utf-8?B?TkplRkdmUERhMmJPSDhGN2luVmVtK0FFellJaWsybCthY0xTQUpNeE50NE9w?=
 =?utf-8?B?YXl1NzhxdzQ1cnVQNFZyY3hCaGFYWDNHL05mNkJlT0RxZ2k3OWdRL0x0RzFl?=
 =?utf-8?B?b01WbmpsWUNvS2N3d1dmbjFuSUJ1Q2UvaHd0cHU2dnU2QlhrRXBtUytrVXJP?=
 =?utf-8?B?ekI4bEdvaXEvSTdvb1VSckVManhORUtHN1pwdGhxQ0MwZThaa2Vjb1dFVWI5?=
 =?utf-8?B?WXF6SHIzSGNrUGV2YU56cHhlM1ovK3NSV3FrbWZYbzhoN3VySkQ2RHBBQ25y?=
 =?utf-8?B?eGxNd3c3TGJKVnpRYm4zMC9sZmFUb3l4aFZzKzgvK2pVSEJmSmczZGhtZVBX?=
 =?utf-8?B?NHArZ3JWSFNEd2V5V2FhMHBvMnhyOVZUYnNXTzFlMDVaMnNRZzJad3RRTGRO?=
 =?utf-8?B?UDVLWE1HVStkeEo3M2hsSzZmY01yTmZYSHd0YVBBcm1Ib29JT253UDI1Sklu?=
 =?utf-8?B?YVltUUo0NFdMRzU3NXNTeHFOWnlHekV3WExUa09TYkxGcGhCaklzSHJsWlJC?=
 =?utf-8?B?ckZqdFkvOVZLOXh5elFFVEFISWFpejlPeGhCZGtSNU1Kd0IwamJjUzRGd25y?=
 =?utf-8?B?QVNZV0FodE1ZM3Z3RmhqemZ2L0VCeSt0b25tczdWb3orM05wSXFOcGJtN3NQ?=
 =?utf-8?B?and2NjJ6MGRrYm81UnZQbnFLY3loSlBYVHlqNm9STWFLRnNCODkzanBNTE5F?=
 =?utf-8?B?LzZPVFdJRURNM1dXa2NQOGZEbkdYczJRLzFEanRDVkNqeEV1Tzg1WXBvZjh0?=
 =?utf-8?B?SDdIUlJqSUxlRVQzZVZSUFprZFFCUTN2aTJoMW82OE5ZNlkwWlJEamtsaWRD?=
 =?utf-8?B?UDhnT21jSlI5TStlUUpBemxya2tmZzRQZ3dRTml2d2pJWFI0TFRTZWxqdjV2?=
 =?utf-8?B?ZysxWXpYOUxtc3BvNjFmcTZuemdTcElodXM3bkdQVjVoVXJ5eE1rSjdUUTMx?=
 =?utf-8?B?R28rYVVLWEwzcDZIRi8rbmdMbzNkajFTK2xhYlRXVk5pV2twWmpFbnM1M0hD?=
 =?utf-8?B?RCtBZzU4NHNTUUoxaERUejZZcmZvTnFwZjloOEtoT2RMVWttZ3hnd2V5Q255?=
 =?utf-8?Q?S1W8WotY4dbZE6NE=3D?=
X-Exchange-RoutingPolicyChecked: oMYq47vP42/s1ZzzJ0ZaP2Q/WtTOTBS+hujoo1ph0Lqu8KS1C6i8WGIkYLt+ulW5xYEsxXHGqI+wk95vgBb+8hLLovU+5G1MnGhBTAoEBNTLXbxyi+odRjSczXNrdKjiWRSeNUszjkV3Pe6Sb0NujoSSPB20I6U1kOc1iI2AIfMa1qJcZGLPEFvutrN1g46YUfx2rlMqS65WxMcb+5TvXZlRUr2j4BaYFmztKyCRuOVLnU/N6VEZ715aQ5ePjBMcPUOTcumxIp8Yc10fGquYwX5kXqziIyCpmxVV23UcUaDdnyq69hezV/TX0jbzhZpeuz456woi3TChB3LTDFLUeQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: c69ad67c-90a0-4420-f0be-08df5962e97f
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 21:49:07.1869
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nLnL6dFwmuDIKPkN79i1Ar2DwB4lxxi8716UzXdAPiOIgmjV+IzRzLEnLYti1VQlIrSY/jwpRSrroZHyAsztwkNY+2dARFSbDNo+oZ5usAg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB644635
X-OriginatorOrg: intel.com

Hi Boris,

On 12/11/26 7:32 PM, Borislav Petkov wrote:
> On Fri, Dec 11, 2026 at 09:15:07AM -0800, Reinette Chatre wrote:
>> Hi Tony,
>>
>> nit: Same comment as v12. To avoid narrating code the subject can be:
>> 	x86/resctrl: Apply MBM quirk during feature enumeration
> 
> ...
> 
> I think I got all your review comments:
Looks good to me. Thank you very much.

Reinette

