Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797378279;
	b=H0gLmo/PcDTjfrUkaROD2EG8Fl4o9iaq6yqWqfUM+1xuMBbBdEK/BmQ3iWECHGmFg3/2
	 pXT7PEz8DyqK3wvTD5gcDvY38RPWXwU0ZRl8vki+Z3Ju4xGBFOk3KHAIt5XJ0V1mAlaEu
	 +ix9Vg930Mkx3wOfNwuVcTN4vPiXjBnVXMkquuPtMznVTNPXQpHb5guFZhqRH+4vDzSY0
	 aSPf7H+SmIImrmysMf6ENRehQW6AxZC7s16SGRWnQD7bTa31x7Wt+BvGN9iUFEDBKHufi
	 UbuErhDtLXtDWljlfchLeShbxZypVPYNVVhpG42SH8OTHwnxR9zHGUSjjT0VlCr+cGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378279;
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
	bh=0XQgcrtLwg6ZB1E5sqWVl0diTurwUQ85VHQxVLFZzu4=;
	b=kjis6OOcM8NMmXtnicI1KjkpqWykqbzX2bneQXx1Sgg4U6FOYSoDdIBEpF+eQThgwE40
	 bYzq/yjDlS7LZXxx14G1nmRDFwlvYww+edlsAQLvGdiEYk2pNYbuSJCpRy0rGPvCsosMK
	 jRRWOcNcuAwSKbKL9yoGwdyYkiMszUuIFQvoB80LlmcrYhdXt7mECo+RdG5aG/vucHlZe
	 NpAbOz1kxDMjNppqOct/O95foOQGnkHobE2n3TuY5mGlyA6BX0oreMixsQFIljUje2VUW
	 Mz8FhhBs5CvpH2iticBxweRdGimjH8130hT6DzwUxUQUtRUoKYIWp8JLubIZH1B4rgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NkQetMig;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE6C8606A321
	for <patches@lists.linux.dev>; Tue, 15 Dec 2026 23:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE6C8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NkQetMig
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797378279; x=1828914279;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=0XQgcrtLwg6ZB1E5sqWVl0diTurwUQ85VHQxVLFZzu4=;
  b=NkQetMig8CTL608xDRErhdwA2AQKPrJ8EyakRCIR0vLvvTd5Rk6dyF2p
   Vf/M2E4k5ZaqM8XxEuEJrxXS+Bd5WeinwcuAD17QWAtqJPXrdYq1kInC9
   UkT505E0I93aDqVelQuEkpJ1Mvsv7MTMj6dvGKArgz5mN1PfvHJIEEVXe
   kbGbUi/TfMHkTOgANPeUqHbY2IpeDK+rQJ7Gn/ubRawiuOTb9pKtxDdF1
   4/E+X9k7bAPoFQGnVnFrEe+T0jQ8Gtn0IGOQvEyD02ylW33FCsapx1yLQ
   6TEWcD7J7niA/VYEhC1Fz+scRpORx+WkQ0t2/ivH4RbN41lJkALNt0ftN
   g==;
X-CSE-ConnectionGUID: uOwOSLNBQjGF6qY6Z9xOhA==
X-CSE-MsgGUID: 4Fx1Vm9ISH+izoKrPu408A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6443999"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6443999"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 15:44:37 -0800
X-CSE-ConnectionGUID: big7tuOHSI6BG3i1i4ZOUA==
X-CSE-MsgGUID: 9lEGB+pYRyiEGodQNlvuCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17408279"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 15:44:37 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:44:36 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 15:44:36 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.18) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:44:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NC/y/DEleDM1GpvdD5hAwCKs/ZsTkA3K4ndAETrYIr4XGLKMQDPcoD6GLnhDRNLm7vvHQE+2MYaKf/kge+cQcUk8ajxq8Ny7Wg0Wsbl5kGBvQA9pyxjgdIX084tTr6xHWEKjmsfeg+2AY8sYLjZQh+vda7Gi31qPcHeSpVv334NCT01Homa4JcSFkGI3IIbqCZ/tSVqcgzx0VBvae03eYH62K8IYN5Ts6tfPrjH79JSOn7oT8oQR31t1lSxIUs41z5dc5RIMCdp5/ScN+ukjC8eTIr8OE5g2Q934qzv4pHak+6+IbS/iudrhVX01LBlIaW5d/b0oke5+iDdxDRV2Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0XQgcrtLwg6ZB1E5sqWVl0diTurwUQ85VHQxVLFZzu4=;
 b=LTITY5o9sCQM6ikvHPJMvqsRxwAIdiV6oSzlmM2AEvnht3Fxol0dqIEcPJcSuXtXFCA1Ueb2vNQnp8cQ+8jZLKq2DetJtGaj+nPkuxkbn0VUbMzxCKWjnEkccKlwoS6d10lpGVX/nu62ceSrKUbr+btysKf/tO0Px2X1o8xe4cyRyA1wiXSuZkJUErIOtYU0dCiGl/tl6Xq4jhommbXWQaSmIz4iameRzz9JVt6s0ww5AiV38oeVLPhE2zgGwrLfR97WaTYlV/VYFx1uXF74ZZdoemCtBZ4Nf1aYLshRrnymLIZsMPt2IvlWHzxThtx7irK8Cb4ccqvi6rlY991u9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8379.namprd11.prod.outlook.com (2603:10b6:208:488::20)
 by CH3PR11MB7819.namprd11.prod.outlook.com (2603:10b6:610:125::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 23:44:27 +0000
Received: from IA0PR11MB8379.namprd11.prod.outlook.com
 ([fe80::549f:e4b3:e10d:aaa6]) by IA0PR11MB8379.namprd11.prod.outlook.com
 ([fe80::549f:e4b3:e10d:aaa6%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 23:44:27 +0000
Message-ID: <093e8d89-113e-4cd0-8603-feafd33eefc4@intel.com>
Date: Tue, 15 Dec 2026 15:44:21 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] fork,arm,x86,fs/resctrl: Fix stale resource group
 assignment vs copy_process()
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
 <a157cbf2e2db3ef6a1d81e99395845b4c96681b7.1796411500.git.reinette.chatre@intel.com>
 <34c2d296-3367-46ad-956d-03000bf03a96@nvidia.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <34c2d296-3367-46ad-956d-03000bf03a96@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0146.namprd04.prod.outlook.com
 (2603:10b6:303:84::31) To IA0PR11MB8379.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8379:EE_|CH3PR11MB7819:EE_
X-MS-Office365-Filtering-Correlation-Id: d9ab55c1-d2b1-4b60-ba58-08df5b055ae2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|11063799006|56012099006|4143699003|6133799003|3023799007|921020|18002099003|22082099003|261009223027099003|261026140227099003|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: RE1FOYitXuI3FFxkvTg0/WmEddpyusYqaIFluiUy0TtyIC0gTieT1iunaosMxR77NRpQ4r/+Du0iKYy3KKfoz9F4RJY3TUlgcsrRhlwYQxzJ4EJ0HgSWHsYtvAYeSMWDkw5HYP/09z+ViTE5zifvuxX80awsTGmko0G2X0PG6ifoSIR8FgFWz+bqqjCinrlRxtqBh1b+aNVA3g3yJVHm25pUVuIBQkebW9Eftc+rCnb1vnjrCYjWlsLuE71Y5bfLDJGsFds8WAXH9edB4wAihBqanpZkC0gQ8HldTW1SRm0cNCZL/a32XnAfYOfT1l3VZwHL+oOUWTGndNthmhq4LNEe9We8we1fiXARJFJUkRenwM9PMEbtjz7rdpqOnyT1eVQSRjQnV4O1hkzytELGd0Uw7/+EHGxwMRPpztRc20XfPfo1wH1VfLEKGuA6gek8ZbRIUiqGXj9SoaUKSmkaalVtSBmSYtZggYHysRnIctJiSf4odQ7apEHe6yFVZbmrLGTSpObZkq8LgNA8HEXh1PrYg14QUWf8u4Y5RIPTYUP4wgEl4jTpZwclBwZGWa3l5pnvmY8BpYHnFvKfdfiYnSWnoOhzEj/hyruHvPzCkKvk+5Y+Khxxf9W+mB+U8OQgNhCMwCfn7/0NbgKPg7TQdRryvbMD5qiq8Me3LVU0mQk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8379.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(921020)(18002099003)(22082099003)(261009223027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZEt2YWtvTDRCVVZpWG0zaVZQQ0g1SFBqcWVKRWFieFlJOFcrOEdVcHFGRW8z?=
 =?utf-8?B?RnlyS2lsZHliMlRGVEk4aU1SRjNSS3hNc1Jpd3FSSDk1MWNxay9RZk9CckIx?=
 =?utf-8?B?NEZ4U21GODFMMDhWZVJMWEJKZmNMQitwVmxyU010TVMvc2hGMlR6Ynp0Qi9Y?=
 =?utf-8?B?M3RsOENoNmQ5aFM4eWQvR21GT1BhdDNBZmJpSS92L3pxQVVZTTk0bUZSQUxB?=
 =?utf-8?B?TlFOREcwdHF3aHRtK2tjenV6d1NNbTNxM0FHdktrM3hIM0JhbzBFK3d0dS84?=
 =?utf-8?B?QzdiNFVsOWhNZEtock1pYnplSlkwSkRTUm91dnVUNGZZTTBkVysweGNXeC8r?=
 =?utf-8?B?QU9mQnd1V01hUy9zalNkdnFsVVNIdkpiOTZyeHMza1R3NllmVEdZckxXbTQz?=
 =?utf-8?B?SWlCWHlFSEtlZ2ZPUzMxdTZ0eHBLUS9hVDBpNFE2T21KbU45T0JmUHQzOTl6?=
 =?utf-8?B?dDliNDAySEFzVE5INWlPbmswdHNrTzJveHduNmFsc1pzQmpBcjR4Z0lvVG5y?=
 =?utf-8?B?Qko3RHI1OHlKM21XWEZoZlI0VVptdGhTZDF3MHE1WXFhQXZIaG12WEFLQlVK?=
 =?utf-8?B?MFhiYXprV3p1WkFlazRQcmg3TlNnaytldWNEKzNMSm1HL1FrSkpRVUlWZ1Yw?=
 =?utf-8?B?VUFCWkFzR0ZXTldodUxPZWJaSmE0OFU2cWVZN3pwc3dWbllYRTJ3a2ljb0JW?=
 =?utf-8?B?aWZwQzdtWDhxbTlmSmtvSDc3eFoxditvRmNTWEpqZnNnVEpPNHc3eTBMa3FK?=
 =?utf-8?B?YUJWQUdBR2d3ZnFhUnFacFROVC9jUnZhQktXZ3c5a3owMmZuc2hhYWZUK2tT?=
 =?utf-8?B?VW5RWHU1ZjQ4aTc0dHBzcloram9ucUNJWHZLUUlJSi9CNmdRMEdjNWY1SWdy?=
 =?utf-8?B?UWNtc2dUYlNrMXZITDViUFFCZHhzNzNwY2Z3Szc1eXpDdHhzdVRTWjMxbTk3?=
 =?utf-8?B?ajVGUDFpSGowdUVvVmJIVEx6QUdxY2xQdWw3V0NJWktSV2V4amcwUUcyTEJW?=
 =?utf-8?B?YWNpQ09TQ0JmM2JpZWN0Wks1N3hSQk9UR2w2aXdwSTBFOVBzeFU5WnBlT2FU?=
 =?utf-8?B?MisrSS9jZUwyWG9HSnNYUXN0YzhUc0RjYVdsMDRpTW1OQnFoL2NNeFFRaUhz?=
 =?utf-8?B?alBiaHBWbGNkRlc3Q1FVZG5yZDNEYmVVT0dsYjRqUkJuMDQ4MFFpUnErUHYy?=
 =?utf-8?B?eWxEb1ZFWXdzTmpja0F0MVRtRWRrTGFVdjh6aFZ2SWc2eGJEd2JmWExXS1Jz?=
 =?utf-8?B?Z3lMV3JTQ3AzVUJ6VWdkejd2QkdRSkY0R0ltVE9KZ21tWXRhU0NteGNVSG00?=
 =?utf-8?B?c0tIcTBDRTVFQ3BqTEU4NVBEQ2xOMVJ6ditXUVhYRDZOZ1VVZ2lDU2diUm1n?=
 =?utf-8?B?TEhKaTBkU0twNU8zeW4vS3F6VCt4enRkR0paWkRmN0tuS0Fod3ZMalgvYlhx?=
 =?utf-8?B?RjFoOWpNL3JLY2FTV21wSjlXcENaV3J2ZVhibmNWNG9sckdZSXJQRjI1WFJq?=
 =?utf-8?B?SmFGb1h0bm13ZXRqZlVmUk5jaVpPbFFUY0xVMWg3a2pUZWwrMzhMVFJxYjll?=
 =?utf-8?B?SVI4NElIVmR3VTdHR0J3OE1tR0pxU1AxcUVnKzZoQVJHNU1SdFpQMm9BcFdq?=
 =?utf-8?B?VExXQ2FrRU5jeTU2dFBtWXl0VXpNUS9aampTZ05FaVJ6aEx0ODArZXpUbnhJ?=
 =?utf-8?B?dTZsUVhEQ2dNZWt3ZThCZ3VaTGpEaGt1N3dMUWE4U2dwWVh0OFRtUE0yQko0?=
 =?utf-8?B?cG83NWRBN2d6MU5vY3J4NkxhWE1EazZGOG91ZGQyRHZFaGJpSm5hKzdDalR0?=
 =?utf-8?B?WlFGMlVNa2JxYm5xNGlIOVI5MHhNc05KUWlUYnhwdC9NREhXUlpHS1BXS2Q4?=
 =?utf-8?B?SGVqTGIxa1lJbTRiajN4QVlYZVdoelQvNWNjSXo5UTEvT2lFTU5RbzVYMVp4?=
 =?utf-8?B?WnVzd0pUYUU0SHF6cU1zNVJheTUzMEFyWVZ4Y2VkQk1zRWh1dUpMRC9yUXhU?=
 =?utf-8?B?N3J6Tm1FKzYxekZITjNIdDhSSWtlSzJVWDRsWlBTdnBGTWc1cFh4S2xDTHMv?=
 =?utf-8?B?OUwzMGdLOGU2Q0dNWXVuSVl3Mm5NUi9IUGRUb0FJbk9aMEU0K09IOEZLeVQ2?=
 =?utf-8?B?NjN3Y1pOTUVVdk1xTmIvOXA4RlJoRktDeG5TbEowT0pnaVlmaTBkTjd1b2Zt?=
 =?utf-8?B?Q3JrWmc5VHFlVXUvd0gxR0FiREJyMVVCRkxZc2RPcVVTM0NNYkZiaWsvNXdV?=
 =?utf-8?B?VEUzbUlKRllBcTVobXQ3czBQMUhIZFV5eTFTTGtSdlhXTlJ6UE93SUNITVFE?=
 =?utf-8?B?SDZSM1ZxU2VqZXhGaGUvZXBNKzRhSzFBZ0lnT2hOeS9aMHVMVnY5eUxKWi8r?=
 =?utf-8?Q?AZfLBeb2iAKm2aIo=3D?=
X-Exchange-RoutingPolicyChecked: OR3B0iVFs1hY2BvxZ4W9kXbBaToOCEElCTQ9uFEFe7Z1K0wnLGfAJexW/bTkbKyejDYjCa/e7pidWvRUIKQ9k2KeQ8i/800k4S5tn/y1L5tRFp49NvLhda9IPuyoQ9I2MdshBXWCNhWy36R6E5kApZn5BkKdqxo7isJIwnrsY9rgqNt4UhhMYYqO6UiiY502YhnMnyhFq8jBcka8fMDsHaHSEZcT1M5ethLcvg3zZazhuWCS/E1qYbKGA4Ks0Hox8emWKex2IvaduYFdGDCUX8VONdnF6WQWrPHCe366cbu3AM7OcmAIR7GocqkiaCKdCa7Ov8t1T2u3ON6UCp5nCg==
X-MS-Exchange-CrossTenant-Network-Message-Id: d9ab55c1-d2b1-4b60-ba58-08df5b055ae2
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8379.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 23:44:27.0203
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PHl7TqboJqZ9wYtCh1zsdm6ZT+V1oZGcn7CSujAq7eyAkoM9J8Mxf99F9+1AiiKSFMW/TVaGQMfN8HA/VfeozrJoHwaZX17iLUsxpuYtd8E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7819
X-OriginatorOrg: intel.com

Hi Fenghua,

On 12/15/26 2:50 PM, Fenghua Yu wrote:
> On 12/4/26 11:15, Reinette Chatre wrote:

...

>> diff --git a/include/linux/arm_mpam.h b/include/linux/arm_mpam.h
>> index 002f56e15362..8b6fe0542221 100644
>> --- a/include/linux/arm_mpam.h
>> +++ b/include/linux/arm_mpam.h
>> @@ -8,6 +8,8 @@
>>   #include <linux/resctrl_types.h>
>>   #include <linux/types.h>
>>   +#include <asm/mpam.h>
>> +
>>   struct mpam_msc;
>>     enum mpam_msc_iface {
>> @@ -81,6 +83,12 @@ static inline unsigned int resctrl_arch_round_mon_val(unsigned int val)
>>       return val;
>>   }
>>   +static inline void resctrl_arch_copy_closid_rmid(struct task_struct *dst,
>> +                         struct task_struct *src)
>> +{
>> +    mpam_copy_task_partid_pmg(dst, src);
> 
> resctrl_arch_copy_closid_rmid() unconditionally calls
> mpam_copy_task_partid_pmg(), which is defined only under
> CONFIG_ARM64_MPAM. SMMUv3 includes this header unconditionally and
> can build with MPAM disabled, including in ARM64 defconfig. That

I am not able to find this include upstream. Only reference I can find to SMMU
and MPAM is

	https://lore.kernel.org/lkml/20261103121534.532108-1-leeonion.muyu@gmail.com/

Above message points to the code on James's mpam/snapshot+extras/v6.18-rc1 branch while
the thread mentions that there is no active work on upstreaming that.

Are you encountering this issue while testing this series on top of (a rebase of)
James's mpam/snapshot+extras/v6.18-rc1 ?

> configuration will fail with an implicit-function-declaration error,
> even if the inline is unused.
> 
> Is this a right fix?

Possibly, but since this is out of tree code that may have a different shape once merged
it is not possible for me to confirm. 

Your fixup looks reasonable to me (final decision is of course with MPAM folks). Today all
files including linux/arm_mpam.h are only built with ARM64_MPAM=y. This fixup addresses a
new requirement that has not yet revealed itself to upstream that arm_mpam.h also needs
to compile with ARM64_MPAM=n.

> diff --git a/arch/arm64/include/asm/mpam.h b/arch/arm64/include/asm/mpam.h
> index 65b4677bd6fe..12a766a847fe 100644
> --- a/arch/arm64/include/asm/mpam.h
> +++ b/arch/arm64/include/asm/mpam.h
> @@ -96,6 +96,8 @@ static inline void mpam_thread_switch(struct task_struct *tsk)
>  }
>  #else
>  static inline void mpam_thread_switch(struct task_struct *tsk) {}
> +static inline void mpam_copy_task_partid_pmg(struct task_struct *dst,
> +                                            struct task_struct *src) {}
>  #endif /* CONFIG_ARM64_MPAM */
> 
>  #endif /* __ASM__MPAM_H */

Reinette
