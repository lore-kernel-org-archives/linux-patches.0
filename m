Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285541;
	b=OvbRfslys6/I20XHmAT80qPooXbUdS2CNsuUC37yMkSSht74mTYf52cU9OnQR+obyRtx
	 Hq8BlaewFNBagJE5gVf90FSxZBE5YPAKLnY4V16Ra4cdWwFuA6+zjxyhKP43UyH7lDG/I
	 616dFlOfNVW8ZnbAMMEFNWfyx4plu2B9J5K5btMk0Zqv+7+34dtRNtKj7RGMzlnGlVAuM
	 IvCOa59B7AA7xne+k2iNGWVrQAHRAvO8EaB0c1D4PXeZlHniQeTEQ1KunoAHb6Vin/UOO
	 MfL3kdRR0A2sbgUOpS/lX0JlNr16pmN/FaHH86RTj8JncPjbkgySmIey+8J5TqE8Akw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285541;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:From:Content-Language:In-Reply-To:Content-Type:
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
	bh=RJxYqNmiEXKHL/9K/JwPSvyZBHnSbvwU8gS5qvtWCtc=;
	b=0+zTs5GvRY7bf2i2AP3wi7COjdjWz37ppA1vn1XZnY6qopR+8Uc262yaoXIAEX/C7JRG
	 KwVEP5BHrGtuEx+SZIiQKcCa/Mswz50o5m3pdzNxSp8o9k/9kC6lOst/B+T9RT7fInBPq
	 FnZezhUAA6Or33HRLLiF/8xQwP9v2301m5aPu027mtS8QUlaYGrDv/XmWhSLBqq78ahe8
	 rWjaMJdgLUuENlOgKUUada9GGDJC0bajUhdB4UZ1JO6XL8ll/o6h3ZXP4errtjIlYKwSZ
	 Pmwn7n92yPLdxYfQ0d5Qqtf070UGTKKtSNtU58Rz8qXCY66vb1GfsPODIjqAc+OngXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Oo6xBzZe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D281606A31F
	for <patches@lists.linux.dev>; Mon, 14 Dec 2026 21:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D281606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Oo6xBzZe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797285540; x=1828821540;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=RJxYqNmiEXKHL/9K/JwPSvyZBHnSbvwU8gS5qvtWCtc=;
  b=Oo6xBzZefgTgqdj8L+IjU0RuxMaImAax54qGZccbJ7+BbBxK4lWCfRyT
   3ka2TlHFtG4VUsHuQGHRGUaSjPsWQf64HxSikbbSWA4+DmgCUBu36Q808
   ymgThLLz92iXokUX7arMU7apMnHxDDunV1m8YswhdtZ8yWIzZSGEOo4JD
   9Ra4d5mgQKyj4YHITj7uwFtMV+CvlUERz64WJu3FDS99cB8Au/a0msITe
   9KGtEwYUXp/TiZGgC9pXJtqhYEuoYW+7D/EsjqZjclmBWqEvHcKL1fCla
   vSTYPNpTLVMaQAZJ8VUCCQbWxXZcYTvHEHseWV0qEIq0KTgRDr4ZPF8bC
   g==;
X-CSE-ConnectionGUID: Gx8T+4dCT9+obcm0d1m8Nw==
X-CSE-MsgGUID: I5CByhreQIKarLJehfnRaA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6345032"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6345032"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 13:58:59 -0800
X-CSE-ConnectionGUID: ZwPlxAftTrex6GkQngivHQ==
X-CSE-MsgGUID: jUh0M0prSPyp5Y6zDC1sWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16699185"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 13:58:56 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 13:58:55 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 13:58:55 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.34) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 13:58:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TEgHoOJvzl7VLJ01LAf6bDpuepiLRHWEhIe6QgJXzXLsXYE4Mj5/1O7nAgQTyBqe2+j6fas9wr9maHOX84KoYpeNJ+UKRM1fKr6ZXGz+rNUcazghxZtiuh4tra9Q2cbbVv+kH/YdMj8fUWxYJo4Xz3u3DLuL2LBlXl13cTGBOmcHnpH5tv4ggkA4QVvDg8X0ariS2frFJ4UkES+lQJJ6D5V0NVYidsfu3NGo4sfs75Z+4Z7pPDrONZv8duFde1itSUBaf1IKb/EZq9nH0YUGBHnyHLTisTHKkSaCqQtNRyylzOPHADYwQJvcaPpvBDhJqj5swDtLK41N6+UTU9cDpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RJxYqNmiEXKHL/9K/JwPSvyZBHnSbvwU8gS5qvtWCtc=;
 b=HDXhPoPqsVzuGT5/Vtu/hFsoDKN2n0frP5Te8ccCjzDwflAEZLr7DDqfx6yWNWWVdZiLcx7JbBK87vdMpfJthBwP6s6IDm0VADaKuctzbnTodwhdaAgEEWDinzmE+r2OJ0xDi3bMH/l8nyQXpSZUJv31qocv6hI1+eGRDgMe9P2jfC4cvGKH4lwIYu+iUxusHVVWpwZmhdOnVNNEUppAxFw1fYMOqKs9D1VQwJvYsXuRnpZnhRC7iCcmfDMz8GtFkcsupReQ3Ly+1V+W7ZczODtCieElkKqgUCnvJ+xn5WgEBJBsNq33QBjPHZ8XnJ2XB4sX2hvvbn90A/neuIf05A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8379.namprd11.prod.outlook.com (2603:10b6:208:488::20)
 by SJ1PR11MB6202.namprd11.prod.outlook.com (2603:10b6:a03:45b::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 21:58:38 +0000
Received: from IA0PR11MB8379.namprd11.prod.outlook.com
 ([fe80::549f:e4b3:e10d:aaa6]) by IA0PR11MB8379.namprd11.prod.outlook.com
 ([fe80::549f:e4b3:e10d:aaa6%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 21:58:38 +0000
Message-ID: <62c37591-3a82-4e2b-a69c-15a3ec67297a@intel.com>
Date: Mon, 14 Dec 2026 13:58:33 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/4] arm,x86/resctrl: Assert tasklist_lock is held when
 setting CLOSID and RMID
To: Fenghua Yu <fenghuay@nvidia.com>, <kees@kernel.org>, <mingo@redhat.com>,
	<peterz@infradead.org>, <juri.lelli@redhat.com>,
	<vincent.guittot@linaro.org>, <dietmar.eggemann@arm.com>,
	<rostedt@goodmis.org>, <bsegall@google.com>, <mgorman@suse.de>,
	<vschneid@redhat.com>, <kprateek.nayak@amd.com>, <david@kernel.org>,
	<ljs@kernel.org>, <liam@infradead.org>, <vbabka@kernel.org>,
	<rppt@kernel.org>, <surenb@google.com>, <mhocko@suse.com>,
	<tony.luck@intel.com>, <ben.horgan@arm.com>, <bp@alien8.de>,
	<tglx@linutronix.de>, <dave.hansen@linux.intel.com>, <Dave.Martin@arm.com>,
	<james.morse@arm.com>, <babu.moger@amd.com>, <fustini@kernel.org>,
	<jedrzej.wasiukiewicz@intel.com>
CC: <peternewman@google.com>, <yu.c.chen@intel.com>, <x86@kernel.org>,
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
	<patches@lists.linux.dev>
References: <cover.1796411500.git.reinette.chatre@intel.com>
 <b0b5078b1511c0cc0ffbb3ed70bc7341e9090a53.1796411500.git.reinette.chatre@intel.com>
 <aca7b0ba-7edd-4972-bd67-e85ed9a70f04@nvidia.com>
From: Reinette Chatre <reinette.chatre@intel.com>
Content-Language: en-US
In-Reply-To: <aca7b0ba-7edd-4972-bd67-e85ed9a70f04@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0073.namprd04.prod.outlook.com
 (2603:10b6:303:6b::18) To IA0PR11MB8379.namprd11.prod.outlook.com
 (2603:10b6:208:488::20)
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8379:EE_|SJ1PR11MB6202:EE_
X-MS-Office365-Filtering-Correlation-Id: 60b0ff1c-b791-4aa8-2c82-08df5a2d684f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|921020|261021121427099003|10067099003|261026121527099003|261102123227099003|261009223027099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 4upANo38vmRRgmbfytL9eBdk6gLUhCGHslzOIOLlV6kB2i1jjleoGrmqDyHl0t80brfR31AvDGifnc/MtCs2u0uvWW0CHOCrwuc6qrY4k9iK1Lqi8AFM0QqGjnu230FsN9WZXFSMiPJkfhv7R7Y8sBwOkXaKkQ4IKBi01HtJ9L7qYir0jgCcHCfx+Yfx92xYMLIV0ONYh/r+SuJniNupRM3uAavtUUnJi/h8kqMAygSejs+gnZTIoio9Xx3bqKFQynykgkoEVDgYlI8DTu8SDn/MTcTv/wWl7BrtJ1/fKfl+MoWznDq3K3kJ8g7tau3rURh1zhvsayrZNdoYAwDjN74s/yo0tPFShfvlmIQNGY/5FmJSADMrqgV2BpNILf+SdOfsDJo5QBFd4+H8IybsmP95Y+KS5VHHB4XvlKSxwE113Jy2eoLlpWzp3WfsiaPR+PjRMwdJRurpVjNsisfXcDLCIkFpcsflQs2p+aeCI2xjR/GdWCEmwpxZaW3JTPeT5oocfX2KdichnaFHSpPxWV70e8yUZKdtO30JsLCrT8RW5VFFtlHTmchs7+Wf7rpjv0Z6ZpLtMeQsjMETypYX0IYMjiNZPI7TF6IDEguDln3Db70rXMI6aYStV2bzm4w3q1ALRBhMTpN/3JWtwcAvHvwnWWZyZG9tCMimHs4Xa0RLWpwTBbM6wz1A0q2u8Shul6SSfnZ6uyjDR4ZHibnN2Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8379.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(921020)(261021121427099003)(10067099003)(261026121527099003)(261102123227099003)(261009223027099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S0xQQ2hWbzJHWFNWWU5tUDVWRlN1eW9RK29CRloxOFM1MmVOREdNcHlwaEZP?=
 =?utf-8?B?T3ljZlBFRzJ5d0xJVlh3Ky82WDJyVGUzQjdKWXF2R2xPSW5MYS9nalZvRjZD?=
 =?utf-8?B?ZGVaVkxSbHFHOVgvSDMxRmNtU0d2Z1pwb01lTDhCQmc4OGJrMDFLM2Z0dXll?=
 =?utf-8?B?UzhUT1FyS2NOVnVkLzIwRVBUSmw3TU9HVlB6OEhON0tpc3krSm5SVEU2RmVt?=
 =?utf-8?B?Um1yZ1dDM1JCbTBveld2RTUyRVZ3Z3JpaEtxTU5NOUxncmxqbGxyR2VPUzh2?=
 =?utf-8?B?S1lwUTZ4Q1F5VlFWRzBqalAycG1ndzhzdllCbEFnQmxHNnFpUmZwdlE4aDNs?=
 =?utf-8?B?Tys3NnZ1YWNPSm9XNGQ0UXJKdHBzUXRHd1hiMWtmQ1lDcFRMSmh5a1Y4RHFZ?=
 =?utf-8?B?b0RxNi9la0wyTk9lSzB5QkpKRkJwVlVQU2ZCenNiWXc3cHZndUthWndySnNT?=
 =?utf-8?B?YUthS2lOelJ6STBjSndQS1htZEFYMU1jclB6c09pQUhZem5md2ljYXZKbXpF?=
 =?utf-8?B?ekhwS2wxYVQ2Zy9ueUVBaFdGSE4zR1p0SHplWUJ2Uk1BMS9oTmFnREhiRmpx?=
 =?utf-8?B?MzB4Z1QzWnBnWGZETi9zMGRyZlExL2x3R3BKc1B3czB0WWxGVjZlS1VLL0tw?=
 =?utf-8?B?Yzkya1FRUDVXaGtMN01LbUszcGl0WW1pbkFMY0U0cHhSZTJSQm9yY0pRQUxQ?=
 =?utf-8?B?SUpPVCtxUDB1Sm1PVHkxRHRvZTRMS0RPNVJwRWE3bE1sUVZ0S2Nqc29nbkZR?=
 =?utf-8?B?Rkk0dGowMkJiUWxUREJtTjRvdlBnYmsvU0gzREFEWGdCdWcwTVEvcVY3Q3FM?=
 =?utf-8?B?dDltb1ZkbDMxTVF3czlDRGE3cW5MeERHNUw3R0V2ZWI4NlhTMGtnc1NaQ0dJ?=
 =?utf-8?B?QUNzVkViYTNFSG9sdllFNFROS0VwY2EweGUxd1hJM1ZKSERCZVBqcjNSVGRh?=
 =?utf-8?B?ZE9ieTdSeU9oTDR2SVdpbE4wYUp1ZWN5QVFwS0VxbzNndmErNHYrbEdHRzcx?=
 =?utf-8?B?dnFrRHVJaDNWYUZFVVhJb25ScElzQVdFUk5VYkNIanF5ZTdtVDNnMy9vVWxP?=
 =?utf-8?B?SVZpSUlTWDNMYTFOckxaOE1QQ0NhTjY3YlV2NWdLN3g4S2J5c0preTdORWtH?=
 =?utf-8?B?N3RNRnUzcWpvZWpkZ3FpNzBWZGphR1N1a3FCdm5uYTBWVGNRVnFKMlEyRm5X?=
 =?utf-8?B?cndCZFFsRGNGOTlxSkNzMmtRSy9IeG42Nlk1NVJUSm8wOFl3b2VvcE42Q3Zw?=
 =?utf-8?B?dlE2dlprYXhic2FNZ2hFTXJvR2p2MGVqTlNpV2dNVFRKVkFaMGNUSHFTN05k?=
 =?utf-8?B?Mm4rMzUyTk1JekdhbVhuQU9hVkdINmlYMFI1bWlvSjVyaWgrdGhDd3dBMWJF?=
 =?utf-8?B?alV4alZDVWQrWG5WZkhsdlorRWRVdGNUekNPN0hES3RpOTJuK1hrUTZOWWk2?=
 =?utf-8?B?NDdKbWxtSWpUQ3Fjbm1uOEFuWDIydUVBU0IrZklZMGRkMkFNNWZhdE5zbFFY?=
 =?utf-8?B?VG1UOC9nTUk5cWJoRnAvaFhaai9HcldYbmpnZmlPVjUvcENqMnNydEFsT3Ny?=
 =?utf-8?B?d0J5MUhHUExNcE1HTSsrWW1PRW9QWXZDNGNFWlQrYVJFTDFDZTArUkJySXFI?=
 =?utf-8?B?RElnUVVGNnBuby8vcGpESGtOSEZmdjhtVHI3c2JES2xhWG5RbXptK0VUTGV1?=
 =?utf-8?B?eTNQU1ppRTBnNkl1VWRsb0t3VGxBOGw5TUFPOVMwS3NPQ3g0c3hZZ2o0eXRM?=
 =?utf-8?B?RGZkUzdPRGJPaGdzWUFMbjR6MlpWcGJCQ0phaGphMUpSNm8rZ2FubHgwUG16?=
 =?utf-8?B?V0tIVHdJU3pTN3AyeU40OGZ2NlN6TnovUm4zZUZWdE1Fc1RGbzZ2Z2oxZHNx?=
 =?utf-8?B?MkpZcVkyZVJ4bDJkdUtPeERsRGt0N05GR1FCSFl2TjlmS1djVlRVTk9OZkJq?=
 =?utf-8?B?bGdvTkZjbmVOdHF4WjNMTkNNVzlNaXkrbk04WEx2Q3ozUzNVNkNYdzZUWVE0?=
 =?utf-8?B?d0VObEoxdDViZVAxVjdndzZDMk5UQmpJdzd5bFZpa0JvUmN3M1FmREl6SG9p?=
 =?utf-8?B?dGtjS2Y0bEQ5QkhKZi9BM0Vld2pseURMeDhoMkc4dlZLMVJndldoMFVIY1dI?=
 =?utf-8?B?ejZDM3pzbndWRjNieGRKd29TYnpkcFd4ZnI2VHlXaE9Eb28yVU51elI2UW1h?=
 =?utf-8?B?ZFQ1dW9hdGJaQ2ZBOUt1QmUwT2phQjV6bUF6aGgyb0FtK0RaM3I2VTQ5dWln?=
 =?utf-8?B?UENTR0FUTk5MK0xkWUZtYVNBYTRHK2Rwd2ZTY09qYURqVmhmT2o0ZUpRVS9U?=
 =?utf-8?B?U3pQYnRQV0pWL0QxdGMwaGh0NVRZelU3bWZIWGZaRHZCdXdYM1lGU1VtRHhu?=
 =?utf-8?Q?yNcFfvc2SmfRZkBQ=3D?=
X-Exchange-RoutingPolicyChecked: PqGDb8+6IMzABBHVV7DE/iHT8Pfg7RVSyUfNeLuWeYIAY+jDXEgt48FKq2+T7+0SvLat1mKiKKFdHxY6sqwrMEMxl1IDYrQeV7kX4s98Yv7x5mgZJrM1cztftsF30WUtQOdzMoaVwpQwqgfjFCM25F5yKP9yHobSJWqf3NWZdSvanRTkessnRAb0DjWfyigyooYru6OvSo7O4TRsqB1xgauS984IM6+1Bwg1ykCbuSIJkqQJbUyUrNxYUt4pWdJ9BSugpbpqTolcRVxiRhyfmC7I0vOrm3tn1PN57cTjlAL01SUZc/n8Jx7mj+3p7MhWK+adjRXtBZj2wfVMLErQfA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 60b0ff1c-b791-4aa8-2c82-08df5a2d684f
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8379.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 21:58:38.3613
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8bqVn1kw/uPpvMydJBkpBPL73BlRPfZgytmiXkJjIDKj4PChTNsPlNrC8V6OT9+eb+TwnStjW9o/0F1a6KBDAGN0IXxhC9Y/DKDzGKkM5ic=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR11MB6202
X-OriginatorOrg: intel.com

Hi Fenghua,

On 12/13/26 12:35 PM, Fenghua Yu wrote:
> On 12/4/26 11:15, Reinette Chatre wrote:
>> resctrl_arch_set_closid_rmid() assigns a task's CLOSID and RMID. All of
>> its callers hold tasklist_lock for read, which is what lets
>> resctrl_copy_process() read both values as intended.
>>
>> Each architecture declares resctrl_arch_set_closid_rmid() itself, so
>> there is no shared declaration in which to record that requirement.
>> Record it in the implementations instead.
>>
>> Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>
>> ---
>>   arch/x86/include/asm/resctrl.h | 4 ++++
>>   drivers/resctrl/mpam_resctrl.c | 2 ++
>>   2 files changed, 6 insertions(+)
>>
>> diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
>> index 199ca9af0089..48bf22fb6b47 100644
>> --- a/arch/x86/include/asm/resctrl.h
>> +++ b/arch/x86/include/asm/resctrl.h
>> @@ -5,9 +5,11 @@
>>   #ifdef CONFIG_X86_CPU_RESCTRL
>>     #include <linux/jump_label.h>
>> +#include <linux/lockdep.h>
>>   #include <linux/percpu.h>
>>   #include <linux/resctrl_types.h>
>>   #include <linux/sched.h>
>> +#include <linux/sched/task.h>
>>     #include <asm/msr.h>
>>   @@ -149,6 +151,8 @@ static inline void resctrl_arch_set_cpu_default_closid_rmid(int cpu, u32 closid,
>>   static inline void resctrl_arch_set_closid_rmid(struct task_struct *tsk,
>>                           u32 closid, u32 rmid)
>>   {
>> +    lockdep_assert_held(&tasklist_lock);
> 
> Since tasklist_lock is held for read in all callers, lockdep_assert_held() cannot check if any caller accidentally hold tasklist_lock for write. Is it good to assert tasklist_lock for read only so write lock will be warned?

An assert that the write lock is held would be a flag on correct code. Any hold of
tasklist_lock gives needed synchronization with resctrl_copy_process(). Holding a
write lock from resctrl would be very costly and likely a design issue though.

I think the changelog creates wrong impression for this change since it may be interpreted
that "read" lock is what is required. Would it be more readable if I change the changelog
to instead read as below?

	resctrl_arch_set_closid_rmid() assigns a task's CLOSID and RMID. Its callers must
	hold tasklist_lock so that resctrl_copy_process(), which holds it for write, reads
	both values as intended. Holding it for read, as all callers do, is sufficient.

Reinette

