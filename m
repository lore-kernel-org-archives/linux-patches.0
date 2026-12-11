Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009321;
	b=TVWYfNxtQyeACT5GwS/UQnfxSe9YXmU3K2itJH4dX6DqLs3pxYbTYcrcPjM0O16t1WEE
	 Br4tMvZzy8wrq2GV7k4HNB+4F18YFYVEFRoz2qy8rcybOhUfOFvxtZECTEd+LouMEtO5L
	 KVo4t9Al6uROCqcQf9HKOi1ZXoTEpHGjR1P7XuQu4gbiFU3WyJc4nLl0srj8lDjQ00ZpV
	 tXMnMKXRig4zpmuRxT1MuTC6hUT5OHA/tG87tZucCJdyvRvruld35pLHHhyhlOr5bcwBJ
	 5a/Ei5iMUdVk7wswMhOqcr0YRDVK+wNWxy5+7a0t11s86dW1O6DJ/TmoDM0ZlfNCFJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009321;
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
	bh=59IJjxnx18Aqn7N/FV8pKIijOQKZQ9t9P0KnE3wIgrU=;
	b=blvxOO+DFObx3/UgYjpaVbecNkopikom/oxfGHtQ/RvSjoHVEbjvJbXvPxIl6DrSbwWd
	 wVDyYIVEaRva5EI4+d5ZU8OHEdh+q+uvNrZ0fzymIvLR2g8Ko4V/HqIcDO5ADmo8Q7B2c
	 aJXilMl+voz2801DWV2AEW0egIUDP9WwRxo3DJULjZkUbzSGrSanLpX58FoWtoKCl1Meu
	 fZlZsxTJpAL/3GNmsK0RED61KmLC1fPzWkk8UKRVlWtmClDNkvhvUN1O7IciFV971w6zk
	 812lGyK5X12aBq8eDgv1agiMTKvb6bTVWJ+qE8XaeHfeojpCw19GBgGmNuun7AShxcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CD3yEBpm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA3F606A331
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 17:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA3F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CD3yEBpm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797009320; x=1828545320;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=59IJjxnx18Aqn7N/FV8pKIijOQKZQ9t9P0KnE3wIgrU=;
  b=CD3yEBpmvGPljt20tMd70yo87TolPIaOFkBAPJbiLMyplYf1wmc1VGAm
   9dUERmqYlFDkiMDSwhKE+1Sqa9jLJOG86fxX6JyOhASjA1ir0qxSapSFS
   UM7pCAjVqQLpb33t8VGfQRxRRlSk23TosIMSmBmJNGu1jhiMqX0TxfyUT
   YzlguPwUmmfXoi1kGEehTz9NQX1mQ9QAWMf9Zy//NknFtv3O56tObz69s
   Ost7izS+7mOLnqzXp8TPmXe/yvB6YS0ZDRuoDiUX84ILZrH+5k1QN4KQz
   L/NqU8BSDPwDEaXhOavYVnAmqlX9eqvhmMvNAVBlzrKfCGoKtKP3BMJ6x
   g==;
X-CSE-ConnectionGUID: WG9t3slwT0WOBoz1ALQnDA==
X-CSE-MsgGUID: G7ecmlNFSiKfeEzzzuS8Xg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5943975"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5943975"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:15:20 -0800
X-CSE-ConnectionGUID: KFM3urJPRd6dkDqewBK27w==
X-CSE-MsgGUID: a/s5q7SISHat7ZrS3O2lfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15821043"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:15:18 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 09:15:17 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 09:15:17 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.10) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 09:15:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fgRpGqJhyYTXKRSfpNrUFsclHiR84n7hq+5on/QQ82o0ohZ/Fh1xNQyWIaIgyll+fH9uMCutmbpgnVNg21K00no2HtooqGljbt32okNRtWpEPa/3/dNZrt5rXLoyqW+JkE0nbdh2BrZLR/yUslQtX8HVXN+THJBOw4x6r1+MBadRan8OZP/TQws9K9vYhbL98BJNyeybgusfqNz/c35mnbyp1n4smbKJ+sR1lG/vxYLM0ef0ifzXkuQJx3zl0wjPOiAG+XuHqrvSSTRX871HPWmFih5saCNIRd1yILxp+x4Elgoz28ZHGtTuc2j3aAFsYmmi/Sx++5lpA4ViTsk35A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=59IJjxnx18Aqn7N/FV8pKIijOQKZQ9t9P0KnE3wIgrU=;
 b=nPs67XOM/Z8UU7ZsgdU+TE6HTsvUdi2rRyqO5VGtM8Nv8s6MnECfitRvuZz6D6Xnhsnz/eDqSp4YmhbyLtqjVJY6KL9Yu474hK98DZew1GJzl7uj8ctTA49z1O0vQtRbuufDr2bqwqgpDS96cY3kZoNHFUfeyXm3DLsrwKBQ76jvcdqVswwL6YhB14LUTHT0fZsBqkdd7iXvw2kUKewEG9+4HuUWGaIzbhgr1FGJSSuDYvODYWzfvzM7GyZqsi92kB4uYzUYMy51wTvOgShBkpED8BfswrZivX1L0oFyhg6Suv0/ceRPW+i4ONtFNwwbonSeF5jUJHG1N4we9Uv+Ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by SJ0PR11MB5920.namprd11.prod.outlook.com (2603:10b6:a03:42e::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Fri, 11 Dec
 2026 17:15:10 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 17:15:10 +0000
Message-ID: <4fd631e9-e02a-4494-a331-fce056a20bc2@intel.com>
Date: Fri, 11 Dec 2026 09:15:07 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 04/24] x86/resctrl: Apply Intel MBM quirk from
 rdt_get_l3_mon_config()
To: Tony Luck <tony.luck@intel.com>, Fenghua Yu <fenghuay@nvidia.com>, "Maciej
 Wieczor-Retman" <maciej.wieczor-retman@intel.com>, Peter Newman
	<peternewman@google.com>, James Morse <james.morse@arm.com>, Babu Moger
	<babu.moger@amd.com>, Drew Fustini <dfustini@baylibre.com>, Dave Martin
	<Dave.Martin@arm.com>, Chen Yu <yu.c.chen@intel.com>, David E Box
	<david.e.box@intel.com>, <x86@kernel.org>
CC: Christoph Hellwig <hch@infradead.org>, <linux-kernel@vger.kernel.org>,
	<patches@lists.linux.dev>
References: <20261019205031.16977-1-tony.luck@intel.com>
 <20261019205031.16977-5-tony.luck@intel.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <20261019205031.16977-5-tony.luck@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0283.namprd04.prod.outlook.com
 (2603:10b6:303:89::18) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|SJ0PR11MB5920:EE_
X-MS-Office365-Filtering-Correlation-Id: a2b17b41-60a2-4cf0-607d-08df57aa4f70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|56012099006|4143699003|5023799004|3023799007|921020|18002099003|22082099003|10067099003|261022075727099003|261026121527099003|261021123027099003|261022105027099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: QUolO7ERJEZB8uj5phWuqWYRAbCG+kmK5G0MGRwloAj5WgI8JpsnJrxV7E0rHIS4wK83HvLxSuRwZm6NPwqQWuG21d/J/CrXWM8dsj9vMlT1iDMwG3fSyBcxZeHprWUyiiPCcdDaVHbwRuzw6ZiBpep/fVtFE+kaeLTjWZf/uisdMW1WIBSp7yxoIIT7hZUdx6iiwEvNJaaZaSGzfy8V26rkbFZNm+vf4w8rl/LIVs0uwNYhvuFdPUntmJ+ati4guVcM1mcSlQlG0ce3iXyMWDWh3CcJD1h7MZARtqAtEndKkXcGKLzDoJOQI85LRs5Mcg+K5XOaWsL1LheON+TBIemkgnTFQSAwFmzc1mJ1ZN3tS/1qqtHFWdU0h4Ax5tGSr4cxEaS5zTNGZUTdStS6A3ETye8TqegzWVatwvHqaQLrGFqiFYZv7q9DbZXjBWtIsGTqiwB+kutZt6GHIbh/RXIY/LHuLaw5NeZvtaQYP3itVqkqpVHs7Y9oQvhqhYHhDSytcqq1gNZf3x+VwGk1LMLx0n67MMjKx8vL3svSbegoEZkfo9MrF51x3uKtRC3FW266G+aZFY+fuTa74VGzZsHsuA1NRklUWOa+jLON/MgANHuJ1GcVEjv/wRAzXdtxD83+UB3SLKvMxml/EQLrTcVPBZIVTMZ/k4taKKMLxT246xHaPtqbov8mlS9+jdbjbSBYeUcxS2m8oITXkaT4LQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(56012099006)(4143699003)(5023799004)(3023799007)(921020)(18002099003)(22082099003)(10067099003)(261022075727099003)(261026121527099003)(261021123027099003)(261022105027099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V043ZjNYcEp4dS9GOUs1a1BENGI5dGxPTTN1eCtxbXkyVlp0cDBucXFiYVNx?=
 =?utf-8?B?VkNzSzcvWFJEbjBWS1NJYjB6K0UxMklSVDM5YS9YR1IxMmpLYiswVXRIZCti?=
 =?utf-8?B?VlhRQ0pjY3dyZmJ2a2pwUHdERXl1U3owLzVTS3FYa2tFZU1wYjN4OFFJNSsv?=
 =?utf-8?B?bGN6djRpdHhwY2dYWlk2S3NORWNoT1RuUVNqNkgrUk9GbU5VOU9pVXpRQW9j?=
 =?utf-8?B?c1RtNTBSMTQ1d3czL0pPaTdhWFlocERTNDNtcVZLV1ZDK2VvSWFkdEYrMkJI?=
 =?utf-8?B?TjV4M3FMbkZlMHo3QlBmM1RTRVB5b3JjWWJ3NlpPYU5tRk4wRnVONk9ldG1m?=
 =?utf-8?B?UWFaZ2xoVm5ZN3lwN1R4bGZTNEtieUpDRi92Z3pHeCtFbEZSZ2s4SGxVa2FX?=
 =?utf-8?B?a0ZlT1JlYnJlamxmZ3ZNYlY1UzU4UHRUZ3JtT1ROdmpvdVhBL2Y2dGQxMWRX?=
 =?utf-8?B?SFVSak55ekVHVDNLSmFYdDZtOWdEMWo4ZmJsakVQWmxXY3hXMWU0bVBWUVRO?=
 =?utf-8?B?Mkp1T1NNVmRlYmxsMXc3dlZ5OEhWcTRHMVdxWkh5ZG5uWW5uOXJXQW5YSTRW?=
 =?utf-8?B?d0ZrOGNTR3BWU3hMWnJJd1pSMkpHVnVIY0xHd0R4YmlhY00rOEtXZ3lkaXFD?=
 =?utf-8?B?OGFiVUZBbUVHbDdkcWRUdUl6TmR5RXEwUjhGOVZWemYxbW4rMVNSVTJscWk5?=
 =?utf-8?B?Y0tmM2VXQmFzcUZDUmpUTWRIUWhWTWtXVUorZFcvcTllRzM5TC9KRWlEaU10?=
 =?utf-8?B?ZUNiWFZJM3U3TWJPNUFEa0hVV0V5SDFOTkEvQzlsdGRXcVI2R0hEOFMwUm0z?=
 =?utf-8?B?RGdVcldtTW9QanJBRFYySklVTDM5bDlYYlpQbjBCMlBVMWF5QzJtdmlMVXpm?=
 =?utf-8?B?SlFHUjhSQjlKSTFpdzlvSGh5elB5WHM3dnRDRVVnZDVxQjVEU1h5bFJNSGNs?=
 =?utf-8?B?L1hLZzNZZStrV0ROcWJpNUxydkdJWG1JZWpvaHdGcmFyZE02QzA4UWhVaVNp?=
 =?utf-8?B?QkJOY1VldkhpY1dreHpoR1d2ejY2WUxBUE5OY0NUNnl2MitBM0RSNmF0OWJP?=
 =?utf-8?B?a2VHYUhZNWlVdDlFWm9mYlBXRG1FTytLU2MvRTNmT3dac0VqVWViZTZwR3Fj?=
 =?utf-8?B?cEhESDdoMkxNZzRrVWgzMFI3MkoybzhBejdzMUVBZHpldFhUck8zRjZMNWtT?=
 =?utf-8?B?OUJCdXBXTThSeU4rSWZSRmNKYkQwZDhqZzB1YVVrSXJQWGhpR3FTL0F5ZmIw?=
 =?utf-8?B?YndIYk9oaHo2SGovaVR4WDludGI3Q3JYKzArUTdGbTdCMWplaTgxMCtLbHhM?=
 =?utf-8?B?ZDhUZWdxWUZLUTNtM1UwOHNLdmMwWHYwWjhsZWhFdWdUeTU1NHdVYTliUGFW?=
 =?utf-8?B?ZGR2NExxSXlsbGNCVmNNaFVHektvdERGZ2hNNEVZTUZBTFNwWXlkOERpeEll?=
 =?utf-8?B?QUdJU1RWQWt6VG5raDl6L0VUOVdPbnpMYUxqQTVKc1hlSHQyaHFUMWt4MXBx?=
 =?utf-8?B?NHZvNHZsLzRkQUNSYVhBSWdHMnB4UlhuUFR6YTdBZ3N5UWY2b1NSbThQalZa?=
 =?utf-8?B?NE5QSlR2YUlCUUIyem1la2k1TnlUZ3pqMllUZkZXWUM4eW16cmF6Q2VpT3N5?=
 =?utf-8?B?RytTSW1HQWdtRVh1OXZQQy9mTUhxYU84TnRXYWZPdE1Ha0lUdUNQZmhNd3d0?=
 =?utf-8?B?SXRwZ0lEV0xpVTJiYmlmaWlmMEVIclRKNVMwYTIzZjVWMjA0Vm11bGZPMmhm?=
 =?utf-8?B?Nkh5aThiL0o4dFkxOCtMdVRwMHY1SkdOOE90d1lLQ3dmdm5yWS9YZUlwVDM5?=
 =?utf-8?B?dGhGbTgySzJvYU40bDJ5WTFiYktJZU5Zb2dIYy9LMU1kQWhuK2cxTmg3akZm?=
 =?utf-8?B?YXF4ZGsya0gvSEMyZk14M05menZtUTl2K1FRZVlxWnlMY2pQZEdnY3dLUk5J?=
 =?utf-8?B?MWVkWjcyMFF1MjZyMndMU1E0Tmg5ejVQeU8wdXVVQXRVd3ZJbmlldGdReWg2?=
 =?utf-8?B?SmlUeGRpTDNIMHJrU2FsN1Eza2JGWkRNR2tqQnh6dEI0T1ZjeEtIUE5lRzNp?=
 =?utf-8?B?eHRoMVVycnRHOGlyOGxFVkpta2xBbDBpWFNWK3cxU3AwdVNjZWRYUGhpRFg2?=
 =?utf-8?B?R0lwcVJDZnhQeVJtRGlBSXZWaURsNEZINTdKdFZISG5FVWpYWERaVHVCQmp4?=
 =?utf-8?B?eXExK1hWTWl6Vm5HKzJRZUN2clM5d1R2UjRpNTd5MjdCaDY5RXN5RUVtcGhu?=
 =?utf-8?B?MnlXUElOR3JzKzNiL2FST1oxaXlleHJLVHNLTm9Vb2tLRDFNY0JMcFNaa3BB?=
 =?utf-8?B?YjVjSDA4K1M2TzI2VWNFZjcxNDZRZkdPZmh0OUlGcnRPNWh6RG5sVzdqYzIz?=
 =?utf-8?Q?mcTUmK3HpqPUzybs=3D?=
X-Exchange-RoutingPolicyChecked: nVbuLvR9ERTIuP8uAj/dyKEg91p1oZc9xeVJr3MnTqfT2wwb8r69VH9HuZrWLJ7be64PqgifOt0u+ZX08NwBy6A7rAng2Cw4k97Tf0tbLqhrpuw8AjD5EKrPKg6owCCnIZFixnw4Cslath4XyNdiL/dL7FinPnP5E6bUw/fclUGe717cdayNezxlV+l3llKpGO034FmG7ktlqjWjLtR13bMCS2UB4MGT68F/p3TuCEkY93+QAxbAQuN1WaeVfKgxctJgY+xxFG10buKq0r/tAL/ibdhxUaijDp59+8PyzW+p4bf1qnrqoNO0v6Z0G++lTJ/ubSXZuZS3exuDK/BWyA==
X-MS-Exchange-CrossTenant-Network-Message-Id: a2b17b41-60a2-4cf0-607d-08df57aa4f70
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:15:10.0195
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8QhpVhLBthR4+GF30Mqu6Zs1g6NaYc5M2r0Qrz0JUcyLtwVP/KcCnV/wSThE9Y1C5+egCuUlG1kHaEMA0AVc7np22XVyhsL9X4QpeFWAtNE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5920
X-OriginatorOrg: intel.com

Hi Tony,

nit: Same comment as v12. To avoid narrating code the subject can be:
	x86/resctrl: Apply MBM quirk during feature enumeration

On 10/19/26 1:50 PM, Tony Luck wrote:

...

> @@ -421,6 +423,20 @@ static __init int snc_get_config(void)
>  	return ret;
>  }
>  
> +static void __init intel_rdt_mbm_apply_quirk(u32 num_rmid)

nit:
Per Documentation/process/coding-style.rst the storage class attribute
should be before the return type. I acknowledge that resctrl is not
consistent in this regard, as is clear in rdt_get_l3_mon_config() that can
be seen in this hunk. This is something I would prefer to not proliferate
though so preference here is for it to match snc_get_config() (also visible in
this hunk) that precedes it (and Documentation/process/coding-style.rst).

> +{
> +	unsigned int cf_index;
> +
> +	cf_index = num_rmid / 8 - 1;
> +	if (cf_index >= ARRAY_SIZE(mbm_cf_table)) {
> +		pr_info("No MBM correction factor available\n");
> +		return;
> +	}
> +
> +	mbm_cf_rmidthreshold = mbm_cf_table[cf_index].rmidthreshold;
> +	mbm_cf = mbm_cf_table[cf_index].cf;
> +}
> +
>  int __init rdt_get_l3_mon_config(struct rdt_resource *r)
>  {
>  	struct rdt_hw_resource *hw_res = resctrl_to_arch_res(r);
> @@ -500,25 +516,19 @@ int __init rdt_get_l3_mon_config(struct rdt_resource *r)
>  		hw_res->mbm_cntr_assign_enabled = true;
>  	}
>  
> +	/*
> +	 * This quirk only applies to Intel Skylake and Broadwell
> +	 * CPUs. These don't support Sub-NUMA Cluster. Pass the

Skylake *does* support SNC, no? resctrl does not consider it as part of
the SNC detection because it does not support the model specific
MSR_RMID_SNC_CONFIG, not because it does not support SNC?

Perhaps 
	"These don't support Sub-NUMA Cluster." 
should instead be
	"These do not support MSR_RMID_SNC_CONFIG." ?

> +	 * raw number of RMIDs enumerated by CPUID(0xF,0x1).ECX.
> +	 */
> +	if (intel_rdt_mbm_need_quirk)
> +		intel_rdt_mbm_apply_quirk(num_rmid);
> +
>  	r->mon_capable = true;
>  
>  	return 0;
>  }
>  
> -void __init intel_rdt_mbm_apply_quirk(void)
> -{
> -	int cf_index;
> -
> -	cf_index = (boot_cpu_data.x86_cache_max_rmid + 1) / 8 - 1;
> -	if (cf_index >= ARRAY_SIZE(mbm_cf_table)) {
> -		pr_info("No MBM correction factor available\n");
> -		return;
> -	}
> -
> -	mbm_cf_rmidthreshold = mbm_cf_table[cf_index].rmidthreshold;
> -	mbm_cf = mbm_cf_table[cf_index].cf;
> -}
> -
>  static void resctrl_abmc_set_one_amd(void *arg)
>  {
>  	bool *enable = arg;

| Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>

Reinette

