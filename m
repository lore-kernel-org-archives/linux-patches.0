Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796411297;
	b=k3IB0DhKpPf6ot2TCOMtsSgeSbkv9IYL3NW9GNdKnFuvAIOApwnm21RKVzWMYx4Hgz1v
	 PoHZU/KPtzXZsWnOuCS3yChNTrmNK3P8gJf48IPc/bDXxukhS62Xch+IurDgKskIzJxk/
	 SqsHzpH3qqz8/5AzET/fLgwb2/k7+OiUS+X4si8Pak/4bMU2vXfgGnQeRKFyj8CL+dRR2
	 g0bBCE+yTl4dysC8X6WdMglKvKgWYdNKIInSxvhan7NYPFgS3NRSSLdLJPKjnICSMjcFl
	 rqrjyR9INQ8gQDq5CmiPZfXW5mUT6U7GLC1N2PgDElW9TwCNil7Bgf+56+O0Z6hDipQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411297;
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
	bh=95PtJLOzdZYWYQDkzuukvcNMam0TPzAkkFxo6A5IUh4=;
	b=nHuUZvkll00aTJUTLANsiRTdCEWKD0OcHOZbBxaDfOZaJzFFevhSWNxX4rARvwHmLN1f
	 cK1WCglfFlXkSfn8eO3Fdp1hBk4qRhOXvwYhCg+ZaheoxiFALg2m/AW8onoU2UTeK1FbC
	 L8r+sYfmlLq7YPrHjU1Ty+EpYWg4sRmfVlicvTx38zx4CzQpaMs6+QdLiM/W4eJt4+L4P
	 OBG8vNXFP68sAaHX4MsNn7gGu90Fvw3IlNYO5LzUNAhC7MjYhpMxWj29ovSfibfcJXuoj
	 NgPmJ6cQKRjD3RDStDYgvfeFpV4EikyyhbtdLbhNnNciZxtrqEho8ncoQsLP+3mlnNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QYCY+9CP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607A4606A32C
	for <patches@lists.linux.dev>; Fri,  4 Dec 2026 19:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 607A4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QYCY+9CP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796411297; x=1827947297;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=95PtJLOzdZYWYQDkzuukvcNMam0TPzAkkFxo6A5IUh4=;
  b=QYCY+9CPecLCu2lxZF02CwiioX+DceJ9WV+QEo+mBLRJuMM3534mgFLL
   OJSUgq8eeaqTdxpcqtAIE/qaR4QOTkV3JoF2HWCXn6COtYV9s2YOmciMJ
   ZIj0pDJLDHk7gHKZ6ZKTj99zuQzd2HJecg4+wuiHXwR1+8SvKSctqjpbi
   uGo3ZPNnOP/Cj0WKscq6p8gzpgj29RYIDgxDTs1C/AL9/BmaVU7ed3Mxp
   p9+o8M9mzadKoTmXM3Lz/cvMVpZNY7p6L7si/QfhR2xh6cb7+wYr8oPR0
   M8S6MuJltF2YvvN/fNAx+MeYU0UHQ7VelKsDxKf0OF6Oz6aKHWSFHTpkg
   A==;
X-CSE-ConnectionGUID: DvjAXfuJSvml8KKm2N9pEg==
X-CSE-MsgGUID: kv28GbOtQ++0FXA46s0vAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5408950"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5408950"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:07:37 -0800
X-CSE-ConnectionGUID: 1Oog4D7bRQif02AvSLia3Q==
X-CSE-MsgGUID: jxSPWMorTsqca3CZJc2TnA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14474793"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:07:37 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 11:07:36 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 11:07:36 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.12) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 11:07:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fAckMI4PiFRH0dA48U/l/vJXCY6QhxZdrXeCv/6kxqKn9Fm7WIZ5GK0APtCIQObSO6FSapjBZ8bmgVKyCNgnFGeZympGJc4WLkSYQ0Q6d4HXxWX0SLgBDYUDxnkVczzWzXujLzOVvoGNrnpykWX9O4EpC/u90A810jY0f3FgYEqsY2rz5aoSH2PVYfOA8o3zkZR8/ne+RVH9iw8otZorUrTrU1LgvwskU7+P1D6UCfmboZkKDyksxpFbXx3/C7ZwhqJGNj/MsBrDjVcd1bOji1bmmdrYC8+k+qQxjNT2D+Rk9nY4ZCVVrtlCpEGvop0ZxrYeX0DzaBmizVssf6+rOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=95PtJLOzdZYWYQDkzuukvcNMam0TPzAkkFxo6A5IUh4=;
 b=j77ytjK7DHsJXrcCqJo2Si/cAgOYPXXSJFHYq4O36R/+c/usI/SiPJNjsFTqjV7HZci+VetwFluRKyrcTeaR6Sso/yFlWQCXEagild+9inxhiGu9T7kBnBwN0pEFr/7Q2GrHhpN6NPnjWAMTOCMkBnyW56QBgn2X1iZOEQtaJNmq2bp5DLIYnouSIvZK0MOjVzbNIbSUezLdOyRN38GfaKkf2sUxH3q+tOPY7RaICua7GBvtu+tyPtnVq1FSL9mAbmiqJXDEc3Y5hRETtEvllVmLtgaFdRfPDzVqGPUN9uk5uq7ixvT9A9AyZHUX0n5aY3Q77euetcuj/Rtud/8dvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by CO1PR11MB5169.namprd11.prod.outlook.com (2603:10b6:303:95::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 19:07:31 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 19:07:31 +0000
Message-ID: <d4c4f4f1-b7a0-4ddf-978c-35bd7ff7f7e7@intel.com>
Date: Fri, 4 Dec 2026 11:07:27 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 1/3] fork,arm,x86,fs/resctrl: Fix stale resource group
 assignment vs copy_process()
To: Chen Yu <yu.c.chen@intel.com>
CC: <kees@kernel.org>, <mingo@redhat.com>, <peterz@infradead.org>,
	<juri.lelli@redhat.com>, <vincent.guittot@linaro.org>,
	<dietmar.eggemann@arm.com>, <rostedt@goodmis.org>, <bsegall@google.com>,
	<mgorman@suse.de>, <vschneid@redhat.com>, <kprateek.nayak@amd.com>,
	<david@kernel.org>, <ljs@kernel.org>, <liam@infradead.org>,
	<vbabka@kernel.org>, <rppt@kernel.org>, <surenb@google.com>,
	<mhocko@suse.com>, <bp@alien8.de>, <tglx@linutronix.de>,
	<dave.hansen@linux.intel.com>, <tony.luck@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <jedrzej.wasiukiewicz@intel.com>,
	<fenghuay@nvidia.com>, <peternewman@google.com>, <x86@kernel.org>,
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
	<patches@lists.linux.dev>
References: <cover.1795197419.git.reinette.chatre@intel.com>
 <b2e13da64ca3e41207b5d46fb060bccefaf9fecd.1795197419.git.reinette.chatre@intel.com>
 <awO3nYazk97csbpO@chenyu-dev>
 <22918abf-7487-4662-a87b-34c579783e51@intel.com>
 <awhZ2UGIpFDNgcCs@chenyu-dev>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <awhZ2UGIpFDNgcCs@chenyu-dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0377.namprd04.prod.outlook.com
 (2603:10b6:303:81::22) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|CO1PR11MB5169:EE_
X-MS-Office365-Filtering-Correlation-Id: c4acadbe-013e-476d-142d-08df5239d8b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|22082099003|18002099003|10067099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|56012099006;
X-Microsoft-Antispam-Message-Info: AGZgF7G7BND59Qqeuujaj6IQi3br3SP4uTmvEFUQQ5b5BIdD2uj/MTU6NpKbr09loMUcea4/WGPecQLgKJ5nln2m9rN2EMlX1Rc8h6dFb3Chwhl0udDlMfqElQEtPgCvKxvBYAHsjt7V4MUP4X/HkihG90QGaIh30dpDqNqkpYVuXAGQYhKmn2YQdinP5Oqcs9hjFAh3TVcyDTEULZHND3J0qGE2jRtShzLXOED6v9UJ1241GvQp13xI8bPDRWoVKAl6PDdZd987Ffz5vQww+BwdS8ti8/k/+xdt+3t8qeCkbM/LWNXmMucEvREHkeJlAp5CmkmeJyGzQL1bRcMektXc+RBJ3FtLovJlB0H2g9tTgB5jltOA0E9RYkIgeDHTZ1Fumx5tPDD9TcOYicVEXrF7Wp8xXQVZhjRZusoYwVEoI/ltBFQAwIjS/V2BBhOi5FvSNrtQi8YZuHyMxtiGXPEWnw+KH4jlAX0O4Q3Oa/DbNSDtuJEZJ9hCrCAVSbnKYmx39b5NqsZCAmXS4ZmdeygBZi+2Q/B2HoxEzjdgoQ42S6hKpeZouppw0/BupUo6TKyM02UmUjJDUi3a2a57NXiB8IjvRMo+bB+jdqq21UWUYJbHReO83tM5f2+rbHGpGUwkqZSzNCWJ9f2wyt/sYkrjT9zbZlLcr0IjquzWUcc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZU5BMmFMSmdPdTFVSEtjaHhMQW9HYmtIME5VQkxQYTAwN2hPNUFLbVhXamVo?=
 =?utf-8?B?cW9wQnlQQlZKU1NwcU5KSjBsUVJQTDAzT0l2STZCYlZSaDRkSXZNWWJOcHNs?=
 =?utf-8?B?aVkxSVdUQjBNS0o4MWU3WUdzNnNkZDhPZDdRblNkWE1OTTJPRVczOW44eC9u?=
 =?utf-8?B?cG5hWmx6dllzZ2RmQ3laQWs2eER3NW0zem9LUmxoUlBraFJ4OUQzcWxtLzNj?=
 =?utf-8?B?ZlRRMkRSTmd0WHRoNk92NGFXa0MrbGVRSU1JOXdXUUFlcnZ6OUI3Q2NzL3pT?=
 =?utf-8?B?a3ZWbzB3ekw2eCsyQnpnSG8zM3RJcmQ5cVpCSnNsQk5qbjI0a0I2SDFBbmlB?=
 =?utf-8?B?ay9EZ3h5ZWNtNm83bmwwSUI5LzB3cTFqRGlaUUxLa2J6Rm9LdjdITC9VdEZR?=
 =?utf-8?B?OWg5aEVEZHpLVVBBdkpjdkYvcEZqNkVqVnhwMkNlTk1qa052NkdBQ3E4OFZq?=
 =?utf-8?B?WGE5R2FHTGVuK09kYnZ5alNLeWZNQU5FN0NSUExKYWxTSEk5aElRUEVhSUhp?=
 =?utf-8?B?cUtyUmlZUWI0b0JqR3FheDM1Y2g0TUExYUdRS01NODJ4NjFSSUNHV0VYdXJS?=
 =?utf-8?B?ZUk0c1Y1Y2d4Q1ErajdPNmNSbzMzR1dtQUVmUWV2NFJNUUZaKzgwYStMcXRF?=
 =?utf-8?B?WFpnQ2FpZGxXMVN3QVc0dU5zQWRhV05JRldwN09QblZNSisrSWhQWldJOEZm?=
 =?utf-8?B?b3B6SkR4UDBReENUWi8rRWFaYzBjaWZ5ajQrTG5GWG9XVkc0SUtpMno1OFpp?=
 =?utf-8?B?VHpJN2pvOXdtdEh2NEJEbkluNk55akhqeG5RTGNYSjBkN2dpS3RwTDlweXox?=
 =?utf-8?B?ZjJMekxjVU5DRG9UM1kveUZnWHFwNzlJdEdHa2tPWW9FS0FMMm1ucmZweDNX?=
 =?utf-8?B?WWQwbVBidlNhdEViSEFsL05GU25rM0t1RVhrUmRGNVBleDhXOURabUM2Rk9S?=
 =?utf-8?B?andmY0Z0eWZlaXdlYm95K3FtZkdXWHFSYjFTYS9XVDExQ1pIWjFJbVU3TzNu?=
 =?utf-8?B?TXc4dGgyYmd1RWx0RlNQYTEwOWwwSVlSVURxVG1ja3RQMHorUVErUzBUWU5n?=
 =?utf-8?B?VWxBTk0yVWY3NXVUNldIdVp1VFcyVWRkN2VvSWZLa1M4dUNDenhNZ3BZNnhC?=
 =?utf-8?B?aUgxbkJ1M0ZyZHQ3TVk1WnhKT2NqM2crWlc4MU9oZi93Rk95aXJBZGxlNEpj?=
 =?utf-8?B?L2U0WnR5Nm9LSFdxNFl3SHl4c055dTBZNmNFSFRHaFI0OVdTOHNUZ1E5VUNL?=
 =?utf-8?B?akozcSs3cCtpMHFBMzV5aGNFdkpMNURPUTBZOEd5TnBkOEpCMHo2RXM5eTZp?=
 =?utf-8?B?dU95UTRsZ3UxVitGTjEzOUgzZXVFamdUa3d2RlRJR3FhWWRlbXFNRkJaVnZ3?=
 =?utf-8?B?NDBMU3RNQXhTSENnTHJKeFljeG1QSnIrWnNmYk9aS2p0Nmk5NjdMeTQ0bXpx?=
 =?utf-8?B?RTdTSzM2YURLcVAvWVNEUUozM29WVnJSUXRoNExBUXloZ1VXU1VJZnFmTVpH?=
 =?utf-8?B?SmVVZXhCbjFRR1JiVTBmY0dvTnBNMXNkWmVEdGZhaXhJUWJqODR4T3RJL1BX?=
 =?utf-8?B?RzAvanR4am92ZlJjcVZFQXd5Z2NWLy9aM1RIekRoMmZWU2pLMUVCMFg3dmc0?=
 =?utf-8?B?YWRPUTF2OCtzeG1lSy90cTlIUG0yVGY0V2UyVjFEM3FMV01UZnZJN1JKd3pr?=
 =?utf-8?B?Vmp1S2lFdHNHSFROSU45Sm9yQ2RuM2Z0VlZjaUMxcFFBa1dmRW9xMnJzQmFl?=
 =?utf-8?B?Q1VvVENLZjh5MmFXaVpia3ZobFV6bnl3UitRYlZnYU83VU9xUEtzSTdDTzh4?=
 =?utf-8?B?Nm5KRHFTeVBhTjBNOERnOWFvejFlV25nNlBOTSsrZWg3dEZsUU15UUU5Q3p6?=
 =?utf-8?B?NWFyVktlMW5xYXhZT3NwTEtGNWNieGNhTE9qbUdrTWozdm4ydVJmMVMzRmVK?=
 =?utf-8?B?d2Y0MFBEVGxqU3phYVVoUDVTUlhoTXNvVmdQbVZPUnNwaVNCb2xaZlZ3Z3Np?=
 =?utf-8?B?YmdBY1owZ2t4SUdCaGV5bkkrR00zVWZaK092RFBJMzhFNVF2MCtKMlppTWE5?=
 =?utf-8?B?REFDRmNoMEFsNHZ4emwxa3J5NGh2MnpWdGZTZ3RjVXl1OUpjS3VXM2pWYnhk?=
 =?utf-8?B?anJBZi8wdEN3azVDM0l0cERyQ3NKZHRmRW12RmVIaHR6TVFrZXV5U3VrbFkz?=
 =?utf-8?B?ZFF4L0FyK3lVZUE5T1U0OGpUSEJoT1FwdFEvOXc0SWY3cmxSWlNQK25FakUr?=
 =?utf-8?B?eHVoYk5SN1F4bFo2MndJdStTRWJFL2xnTWdPbENYelpEZE04WUVGVXdYWEFp?=
 =?utf-8?B?NllhK2ZnbW1Pak1aSjQ4RG5VN2dWTWp2a0djc3lEbXBXcmp2TWVnbnVKSlVS?=
 =?utf-8?Q?y2hCedIkQiOqzfxw=3D?=
X-Exchange-RoutingPolicyChecked: iTrw8h7krmM6cb70Sz6Er4VDcm08W65zr84IY4hX6SYCleNYpEbkHepbBgTuvnGY8WOV/N3/ozT/BTyI60olqCum6cr1xFxHLcBn+zJyKVpT/Bprndu++kzn/lMzeA5NpW8IwRUsder2w0XDYt42e9HNBlo8JK+qhCaTdn86r25ChnoQbbx/peiKEGuxApoYc44DmcOLfMzgYJ+VMjp/DBMXZq+hnCWjRlOHTXR4/WMHyDRUA2xsPKRtglC2nNUcIrvAGr74LFFRG85dfPAfprV1X4o81Byzhv9VCBHYrACxpD1bEbXAOwKFmI5Ol3oIReNk/Y3HbBL4hKMwCkTojw==
X-MS-Exchange-CrossTenant-Network-Message-Id: c4acadbe-013e-476d-142d-08df5239d8b5
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:07:31.4779
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /d/dACNypsAtc/qIEPtWRjmDXlU7ulAfjW5IXJ5kOLUjCiGUuuiUzrcCpMPiAYiyEAVHnaMsTUjI1KPeF0OUN1h6ez8YEDPIzsvZkqX6/Wc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5169
X-OriginatorOrg: intel.com

Hi Chenyu,

On 11/26/26 8:10 AM, Chen Yu wrote:
> 
> OK, I think the current version is ok to fix the race, and we can deal with
> __resctrl_sched_in() later.
> 
> I fed AI with the patch 3/3 to generate a simplified test script, and try
> to reproduce:
> 1. The frequent forked task f joins the task list with group m's RMID, which
> is freed by rmdir.
> 2. A later mkdir N reuses the freed RMID, and task f shows up in the new group N.
> 
> Tested on a 160-CPU Intel server with the script, C does not show up in
> the new groups. 50 cycles passed.
> 
> Tested-by: Chen Yu <yu.c.chen@intel.com>
Thank you very much for this testing. Much appreciated.

Reinette
