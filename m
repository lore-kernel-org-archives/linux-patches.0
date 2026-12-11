Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009164;
	b=Mk6SsS+4j8qp14XRtjFuSxTRFgF3mI0iyA351cuZksHgsG/TBGk4Ux6dt73DZOPFR/X0
	 bFXSPW2TGbDf1iuOTxWGS6mE2m+4BPHlg+tNYWKYrhiwcUIIDmKkXTuGPNaBLXTw7PWPW
	 wwlz2n1VBtAYMHeORlG5sLsu77KCH+onflYlO9H7CGyunmwTOS7c+dPPIbIZa5mldLqv3
	 B9Hm6hiXnN7iA350cvNt4u/R7sJBnsr2OA0zDLz2M5h7YWzMCuKtyKsKx3HoVStu2OyDr
	 dcfn7Ok6kkmxGKpoGqq75Vb2Os6ENnzpX7vr7EhBi/D7mgL9/IH5ygN45+1AtbEvH4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009164;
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
	bh=5WwQ67hbKRGbUl8frTyu4sbml7CzqKz0VDPL8qIf0DQ=;
	b=oWAWjUgSQSGKr3KUEc0EwJhz50eGbU4nY6F3JSAluyPRDFS+dtnaDfJAvgceYga6IVeN
	 c1XhseclPotk5sl5xfYmDe1BAnHNYylzFL1dvXlPWkF6q6okRb5MkvM1+c4A6qI41dYnE
	 t1Cdh+1buxx59UiLvBw5p6fdwa4z7H/NsjjvcVE5BoHIQ2SLPprePW1x5BGUUy2eMR/yR
	 Er9ou36W9SSCn7vDqB+14zSTU5O39/txu9Mk1WLKCYulhS1L0PWKmXE6ZuvhILvVdyTpj
	 D1d9Ue/Ogb3z+MLIVJVc3H22LR4mbeR1mabp9Rjq0jcsN08NIU3m8MXl2LtjVDLSc/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kqmOG5Ot;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A4BB606A31D
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 17:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A4BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kqmOG5Ot
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797009163; x=1828545163;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=5WwQ67hbKRGbUl8frTyu4sbml7CzqKz0VDPL8qIf0DQ=;
  b=kqmOG5OtxLaLwKSFYKjEJzzlEZKIEWwHVqdSGXwSBmFnBD6EgKVb0pLs
   RYJnHvD9CsHvEPHNSDvMQD88m1I8InA4Yb/UK/5aJscx8fHiaQsG3OLNi
   Z72kqElm2VErTIZWi6CmZpa4A3fQr2xr9Yj4Nd72rcOXQgvir/YXNcTYM
   fBMnQK9X7rGn38qUBjqwPK+QR3ER+QP53pO/M1q29cRNvjyJExKnZG8T9
   PnI6jd97f5X5JTDJCKMyja8nfbV6aIqGhYWKDbRx31ulm9pG+0gg4YgYV
   OaLFOpqdJLpIHJWdnWQvhBJrOMsx2g4aOtnw7MP+OVI5ceQ3Krq2CbjQS
   Q==;
X-CSE-ConnectionGUID: NC88hD4WTPyj2mEmxISKoQ==
X-CSE-MsgGUID: V0tOdEalRG2wZknCQMHiLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5911319"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5911319"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:12:42 -0800
X-CSE-ConnectionGUID: L1YyQiUCTlGKHFBYx95blQ==
X-CSE-MsgGUID: YJgVSP7dRIKe9dY7jfnpPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16087820"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:12:41 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 09:12:41 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 09:12:41 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.7) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 09:12:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K/qfJhWRsVURshKuaaMWwZb7BKNjjXa5v2UqMCKSna0vB18Mc+kkpdCdPRhUyAvY7PZmMVY4wB09rmBqVDmZE1KJrHt/+962MrgfutCQ+V4vcBOVsbhBj4NuqoXwVMFCiMJNz/+qMLE8Y5A6pEjuRxQmAGfZrolpGa3emW2sLeulGwAKAbxIVYJVBZIOJnVlx17IsnQ7ryxdDASvmR1+4FG/q/vouFoNh5HtJ19Ox/zIWUGYL8FceZw8rcB5FRnQ4fNHGgbtcwOopL/T64sPn2EdJ865T9O+qRMo3RZDkZ1VcCwCu3ZQ9sbLQ2HmQZgABmniFtyCKqO1ZnseUycYjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5WwQ67hbKRGbUl8frTyu4sbml7CzqKz0VDPL8qIf0DQ=;
 b=jGkq63QdkZzlr+NDa/UMtnr1IBBzCoZZ1WWhIKzXEXDBnOqOoljZv/xBFtFARFvoEzcms5e7o8e9HP00UzdMtZf3KkAu3Zlnk8mOIwTBJGhE0qS7kZ77K0nQM8XbYusrs7ATEW80UiubJFWRubC/Q3oWiJ7ewKaarBeVHhnf0/f3eDJ9OVcdZrWE/4hB6ok0FhuSPqGRxD6tuT3Te3otcMedtgPYOOPfcwXbbsODCGiEUSPGTxWQ4q35InaWslwCSBEBQixIg6pgYmb0qYdbfLFlYznq3JOAka4TOBg/NpweQWqxKG1p6ghf726/lmrwLTMnYpGJtIS4VBl4eWlH8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by IA1PR11MB8863.namprd11.prod.outlook.com (2603:10b6:208:598::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Fri, 11 Dec
 2026 17:12:31 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 17:12:31 +0000
Message-ID: <04919e2d-6229-4bfc-a344-e1f7c800c85d@intel.com>
Date: Fri, 11 Dec 2026 09:12:29 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 02/24] x86/resctrl: Check if monitoring features are
 supported
To: Tony Luck <tony.luck@intel.com>, Fenghua Yu <fenghuay@nvidia.com>, "Maciej
 Wieczor-Retman" <maciej.wieczor-retman@intel.com>, Peter Newman
	<peternewman@google.com>, James Morse <james.morse@arm.com>, Babu Moger
	<babu.moger@amd.com>, Drew Fustini <dfustini@baylibre.com>, Dave Martin
	<Dave.Martin@arm.com>, Chen Yu <yu.c.chen@intel.com>, David E Box
	<david.e.box@intel.com>, <x86@kernel.org>
CC: Christoph Hellwig <hch@infradead.org>, <linux-kernel@vger.kernel.org>,
	<patches@lists.linux.dev>
References: <20261019205031.16977-1-tony.luck@intel.com>
 <20261019205031.16977-3-tony.luck@intel.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <20261019205031.16977-3-tony.luck@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0285.namprd04.prod.outlook.com
 (2603:10b6:303:89::20) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: af7912ff-bff3-439b-c51b-08df57a9f0d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|22082099003|18002099003|921020|261022075727099003|261021121427099003|261026121527099003|261102123227099003|10067099003|6133799003|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: mNGR+sVC3gmSUiIFf6nRNXq35jp4tGHcgp1O5GMszpJkShIjOMdHe/jw3thaj+GJPuqyO80xkvYsLg77ZX5jze1yyFuycBcMH5s+xjBBhzzstKrfeb3wXtRTnCn2hr+JwTngG+P4d2NolVEoIHPhcNv8r19EKD1kd6T/qIVltWYIfpmlTpOFMiVB6ezTfQ+rKvMvnfqY5qPpU3rmqUJUyBmryeJUlq4Izgfc+u8Pbq+t3xJ3zBGsbwnwiyaPUa3/BwDd9yU+6+p11Lv6RsO6ToPZibtPNPJ81nyoQbRT6ZfoEUYhFTjB2RDwDeLRpXr4EiPkmMZiPpW9EyeIlUyW+QyEUW8usWdviXL3X7YHzapn6wh7a8CafGeTe43z/06aPypoYKCJg5gGKxF7+0iX1tOv7O/AHxT867NAK6ah+90K4S8SEIRwE+7AD7iOG+5ypuUqdZApZJDGNIADEYJl6CtMkT0aUKKlIZU29Dgoqvq66AYzNuAL1SlEeKwxMOiekspyPI37fEPOKzG20QxQSPByPz/wtCmPzcGDHHfXB7nEREsidIBgft/6bk0QIQBTdHsOuR6QfzOAjE4AxKLOPlT3+5c1pjc1zYEFfVVl05SQ6bDx/Pix12oofj2ichGlP4nOe3auIHiTRluJrpKtMQ6BgDJ5lOkplW2Y7+mxbRplH3MaPPewdcvp2dEhS6dJUJ4naXmQve9znO/curr7Sw==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(921020)(261022075727099003)(261021121427099003)(261026121527099003)(261102123227099003)(10067099003)(6133799003)(4143699003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eFpEeVMxRE1QSFlidWJFaEJzMVJYUXlhZ0FQeFRlQ1l0a3VuYmVISTJmT3Zj?=
 =?utf-8?B?T0tBTHZrN1BTcGdBMEFrOE1VVnpzTXNJWHE2ZTNaVmdBQXVDQTJhTVN4czNl?=
 =?utf-8?B?MmtpbXBqK1E0d3IwanZ4SU04cGNUbjNuSjhWYUpGSGFLeHFJdDZMZktoekRp?=
 =?utf-8?B?K1FLRTJENGVIN3p6c2x5cjBndkpjYWxyUHNLRlVsWVE3N3Bwa29vZFVUMVNi?=
 =?utf-8?B?UkY1OHg4SXNlazJjVEN3alhaYVdHZ3hUb1pCUHFCWFVYZGFCOUhaMmM5enNs?=
 =?utf-8?B?ODJxck5rYUZZbm4rWDltemtPdXpNNWI1NGlTZVQzRTM0d0tGKzFIaElrckhU?=
 =?utf-8?B?V01TRWg1d0RnVmF6bmFrSnIxcjJLT3dJTGMwK1VLWUpYd2E2eDZ0elBybG56?=
 =?utf-8?B?ZG9HaEN0QmYrajl0cHBtd0gwMDZkK1NPM3E1c3ZKcm4xc1dza1ExZlc5YVdk?=
 =?utf-8?B?STN0Y0xJa3pvakFycVRWVEt6NTd0R2RpTWtCNXIvSXdVdDRUak1BcVhPOUVt?=
 =?utf-8?B?UThYZ1dCZlVDdDN5aWJYU25HRzVFa1YyMUY1RGxFVTJIWFdaS1I5dUYxZW5q?=
 =?utf-8?B?TGptTHp3SmpoVGsxWXRIMHdmY3BqdjE2d24yaE1EVHVLeUhueDlNZEVuR2VX?=
 =?utf-8?B?cXhVMWRZbVRuakhlK3hNdHVleUIvRFl2eCtBRnV6WU03T1hCWnVIam11Qy9o?=
 =?utf-8?B?VTFkNkZvNHM0cGprRU1MdmQ4L1M0QnpoUnIzbi9FVVVuL2NLWHdLRUUvVW1i?=
 =?utf-8?B?R3Y5VEhOMUZ0R0tCd3czQitFcW5DcmdNSkhPaUJ4RzY3ZzYvTStNZlNZY1Nl?=
 =?utf-8?B?MU14OGlsQmEzYUhBWDIwODZxNnVaSVBkcGxYb21kb29IL1loTzBZL1MrV0p5?=
 =?utf-8?B?ZlFldk13aENwQ04zTTc1N1RZT1lmd0pWMlpWV1ZsOTQ5NGZWYTBFUXpkdis4?=
 =?utf-8?B?c3o1RkQ1c3pnSUgxcFlYZmtnTjd1M0s5V05JV2haSkdqK3h0aEFqd2FhZkZp?=
 =?utf-8?B?UVl0WC8rQ3BZNWJPS3dhN0FiZzBMVGNnWmpOTE5vZUQ5T0M3aThScHR0Y2k0?=
 =?utf-8?B?Ykd2STVGVEpiNzFrd2pDbWR0eG9ieFRuWGVoc2t4OXN2UFkxelhocUhTenN5?=
 =?utf-8?B?d1NTa2RodFRESnQ4QXFYanNOM053MXY1THJtVHBhRVZuQ09NYURLZGJZRERm?=
 =?utf-8?B?d0F4L21BV2ZtQS80QmhtdHBaL1FxWGNKM09QNXE2TjVLR0duTEFZNW15NXhp?=
 =?utf-8?B?ZlVzeXFwNTZoemZNalVLSFJjdS90dks5UkJqZWZ1QVcxQStCMnppQVhUdXYv?=
 =?utf-8?B?ZGpoZ2dEd0VpMDM2RUdQTXVVNUdTMDhaZC9CMXVJQmUyekxPR0xVYTc2a0Ni?=
 =?utf-8?B?RnNvR0U2YldKclE1NjJ5dVMydE1xSlJ3cEZIK1A5dVRzbVRIOXBnQTF6c09T?=
 =?utf-8?B?bGZSemRmTzFCL3NQSGVLRi9Nb1BWK0Z3MTVMMDlOaVA3bmdHNmFoakd6ZHVE?=
 =?utf-8?B?UHQvUTNqaFJhckdsN0NlTEFha2Z0RzhXL1RPT1JGSHNXTFRTci81ZllFMlJa?=
 =?utf-8?B?U0JWSXNHVC80TVJZZFA4aXc1QnlrMkFSbEpiV2FycTgzUlIvWnc3NW5wd3Qx?=
 =?utf-8?B?aVNxYmdpWlBNNlpyQUJWb05jY1d6U3g4UklEbDlwZ3o5Sno4dllJWWFMVGRm?=
 =?utf-8?B?TVVQL2V1bGxFRER2YzhPRUNvQ2VpZHpJQlI4WlUxcWdRU0g0NWFkR2ozQnVl?=
 =?utf-8?B?MFg0Mjhub2RYRGF3V3d2d3dQcFRrdEZ1WUdnaUZIaVA3clE0c2JGRkVPQlZ6?=
 =?utf-8?B?am5HNWZpYldZbEJzWlJZRURsWStmR2Njby9XajlQVFVVK0J4UTZXdmF2TUcw?=
 =?utf-8?B?QzY4OVdtQXdRNjFkNFVqOFJYWHlRUDI4VnZTVTIrbnlXREhxV2d0UmMwZGpi?=
 =?utf-8?B?c2ViM1pQMnJVL1k1eEFsMGIxYi9DYzJ1ZzVSTUxQdEJIaVZoZkVSdjNOaHlk?=
 =?utf-8?B?NmlFQ1Q4b2hHVEsyZWVQdXhBUUdGSldvVlhKUUtNamVIWUM2enZ1NXZUY3kr?=
 =?utf-8?B?WmlaSGpLK1RqcytDZHJiSzRKU0JuSC9BTEhJYUc3QkVyTXVOcjNrMXc5ZmN6?=
 =?utf-8?B?cnd6MHZlcTA3ZCtoQlhPb0ZEcnF3cDdmenN1Q09sU01NeGdzWmZsbVErSy9F?=
 =?utf-8?B?Rm5Cc3VzK2RtdTN3eHJVWlE4aStrVnVxd2tXSzVNa251anVSREl6aWFTTGp0?=
 =?utf-8?B?Mk5KVDhGQjEvNUlBdWh0elNnSmt5WDNuMEJRVUUzdzVVeWFPN0JCYm9PL3h6?=
 =?utf-8?B?QkxjMlVwVExudk9YaHVZb1poYlpzK0I1WHNDek80aVdjbVhUYllhU2NDMWZv?=
 =?utf-8?Q?8TIx/y1yNd020/r8=3D?=
X-Exchange-RoutingPolicyChecked: MAP1dwiMokAC4GRO6ZtFfJl5oPHdrLEb5Q/98+eoqLFCGvhIeRmPzxnViFbW15E88QTZxEhGZJcrtUmyjyyRHdZHJ2iY8chf5bhbybG5n6cR3ROVYbludP3x/PC/IFoTb+pt0itYER7wAjADsjDMGo7Mh5xjo0sUC/ITbQiupg7SDn9RRec7ZL2ouaOi5gZGLZzbvv8BLS4W56u+yIp4Wd5L07LBiB81n78dm36ri/eXrQebJz7DQarwz/bGRTTgvbQQO8i6F8UJ0ZmYtYVclB8YFD8fmEssTPWa7bLFtaobbmhF+DFOrUhUu6AuJwEFnz99SDU8lZa75yDpFa3QLw==
X-MS-Exchange-CrossTenant-Network-Message-Id: af7912ff-bff3-439b-c51b-08df57a9f0d3
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:12:31.4406
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a6drqEG4op8xuHwWBvPYoIsuUNI8GtIA0/YVVZCLEDau7CgwnuVIgkKSUKfLaQZTTuQjOdSjbyJgvAnPfbbaz8suiK4NkD35Wv34lBimntk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB8863
X-OriginatorOrg: intel.com

Hi Tony,

On 10/19/26 1:50 PM, Tony Luck wrote:
> Both Intel and AMD manuals say that software must first check
> CPUID(0x7,0x0).EBX[12] (X86_FEATURE_CQM) to see if any resource monitoring
> features are supported before checking for resource specific features
> supported in subleaves. The L3 resource monitoring features are further gated
> by CPUID(0xF,0x0).EDX[1] (X86_FEATURE_CQM_LLC).
> 
> resctrl enables L3 monitoring based only on the individual monitoring
> features. It can thus enable L3 monitoring on a system that does not report
> support for resource monitoring.
> 
> Do not enable L3 monitoring unless both X86_FEATURE_CQM and X86_FEATURE_CQM_LLC
> are supported. This also applies to assignable counters, which rely on the
> RMID count and scale enumerated in CPUID leaf 0xF.
> 
> Fixes: cbc82b172638 ("x86: Add support for Intel Cache QoS Monitoring (CQM) detection")

On closer look I think this should instead be:
  Fixes: 6a445edce657 ("x86/intel_rdt/cqm: Add RDT monitoring initialization")

> Signed-off-by: Tony Luck <tony.luck@intel.com>
> Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>
> Tested-by: Tested-by: Chen Yu <yu.c.chen@intel.com>

Duplicate "Tested-by:".

Reinette
