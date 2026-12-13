Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797194149;
	b=Hwtam6nYqmVxNRbTJRy4xeMPAZLDhbdgyhaIHJtps+tU872dleq7idxCFKXNxZd5JXzL
	 Cyxwbco3t3qflMaKzEbKH4YPHC7F6L3LiFQbcwFLl6NzmqWZB7iP38qG+WlSm5TBwQWqv
	 Lvk0UfIWu/saNhw7rjQgJhsliK16bPnsbQ5AliJshYpp0QGt2+Hvb4tYDAGHvQklkN1m0
	 SjMX5EEwABspSI+2FSDafjUHamOHm+t3H//5As3jY2P8KVHvZOpsgwYFyrPwU5Y6THdqU
	 iDGYHnw8ZzeaRc6bv6gt4njQmHYx95uttOBM+CvneLDStPGSLaWH1vrztN5FaV6WLQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194149;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=dUIr6lNDZQvDiZWIotLSjRfXxHV/yyAGkmCz0+FPRyY=;
	b=YLHZb8ivQ1ZpI4O03srjp8Ed0GHgvQwksmb/GtUx4b5r1YU37XkteTJKNXGAupuyj3iE
	 hMravObD+slHd6dX6LBeRi0zQ1u/ck+/0SHpLGOoNa7/qZmxdVLpzhaLvXOVJQIWZhdHz
	 Yh4ciObqQ4+hdbCXEXBpYDIP8R7bjq7bC6RwSHyztDz12lrK3Ww9Cyi07vGE1LhWi3ERc
	 EeJM/T8bop6IAfI+0VfhT/9h4bg0xlQw98uBTJVWOYBMD6od7e+E+INVYFLjm4bTmftHY
	 dAyGZoha4ZqWx7qVMd6xvDd4ft45Ig7zfpBMSG3s/cBuX1t6Yot7e9x+Veet0jbVE5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZdA5ursF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.31
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013031.outbound.protection.outlook.com [40.107.201.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAFA606A327
	for <patches@lists.linux.dev>; Sun, 13 Dec 2026 20:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AAFA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZdA5ursF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fyxehmDN71U6d86kxX4dghP3M78amPrUnda3vPhsK2LTZYT44STOGIfvp/RSRjvkaGR5uLX1e9boZpE+Sm1vpOZIznoGybsynUUhAheVFlKepLlBCZaG718SdGEn6jp9CerItp6/KBnI+leDlDFU3ZAe2IrlN2/qvNNXZ0GisgfQBp0//GcE7XSHyo+VRG2E+zFFHNa7slityCnFuDxNdhtD7uNr7BK5XA3+7VCHsiK0+KtO89vBdUyBcYg1BmfUCYGl66vegGDOg/P0rMR6krzesdjImKvFT0I+gBrDMtf8I3L7bA3qNTeUjvqFjdOOhBXiepNqikkD3Y2QdKzJww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dUIr6lNDZQvDiZWIotLSjRfXxHV/yyAGkmCz0+FPRyY=;
 b=ZgQx9rgE9e5MDdQ//j7y/mkUUYabMC8/ZMgInJaPLnmzpWMYQT2pZRXf5abY5KWGcvjHCc57KFF4Yo2uLLuJeXO1e30AU6VS5dyJdXsTKWMg1O0NiPsAVGIwVXdofR4uyfFez3ku+UL8u8iEuo2/DNvEvAYLjUONqGGqgYOS7FKxIF3rRpkxiGx8++kJilPSGXY3bowAbvCnsLYvf5hUN1UH658XQNSxC9eQKerxT9CwlxJr00F3sBjMXtgEnoFzBWjWjd1P4Kp7np/zpB6YASwQBcSuJb+d/Zz6tdteuDwzMT++FkpgDa2jLBKblt4SrqN4/E0MRT0Ee8KLYZeQEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dUIr6lNDZQvDiZWIotLSjRfXxHV/yyAGkmCz0+FPRyY=;
 b=ZdA5ursF1/VFV6xQMxIZQfqos5fEpryiUb2KmzP08Cc3etrYbOBKWVayJtmgsh57O/jVjFrz8QdyMOKFTB9JV32/ff3HCayatcAuXPIu80Xn9DCbuJE8X+kdQl/IaU3AVGt9bEVYOw1cfxuPC9oXDuLaoFi3TbBHJ6dBRonhdaPwVTN6eRdFIMn0NjEk3elTuYWaHGK8hahFjSdyQ08JWilsn1Y0OOnACUGqGHinTlFYrlU+ACZYk41778U6jCGri0NiB1oP2P+7PJqlbLdNOVLMUXm6Le3+Rp1SA6tIabXVO/FAXdH0u52cmZsDnraiCvprOyXAvCaDPfgHJtch5w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS4PR12MB033229.namprd12.prod.outlook.com (2603:10b6:8:50c::24)
 by IA0PR12MB7579.namprd12.prod.outlook.com (2603:10b6:208:43c::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 20:35:44 +0000
Received: from DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0]) by DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0%4]) with mapi id 15.21.0709.005; Sun, 13 Dec 2026
 20:35:44 +0000
Message-ID: <aca7b0ba-7edd-4972-bd67-e85ed9a70f04@nvidia.com>
Date: Sun, 13 Dec 2026 12:35:42 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/4] arm,x86/resctrl: Assert tasklist_lock is held when
 setting CLOSID and RMID
To: Reinette Chatre <reinette.chatre@intel.com>, kees@kernel.org,
 mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, david@kernel.org, ljs@kernel.org,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, surenb@google.com,
 mhocko@suse.com, tony.luck@intel.com, ben.horgan@arm.com, bp@alien8.de,
 tglx@linutronix.de, dave.hansen@linux.intel.com, Dave.Martin@arm.com,
 james.morse@arm.com, babu.moger@amd.com, fustini@kernel.org,
 jedrzej.wasiukiewicz@intel.com
Cc: peternewman@google.com, yu.c.chen@intel.com, x86@kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, patches@lists.linux.dev
References: <cover.1796411500.git.reinette.chatre@intel.com>
 <b0b5078b1511c0cc0ffbb3ed70bc7341e9090a53.1796411500.git.reinette.chatre@intel.com>
Content-Language: en-US
From: Fenghua Yu <fenghuay@nvidia.com>
In-Reply-To: <b0b5078b1511c0cc0ffbb3ed70bc7341e9090a53.1796411500.git.reinette.chatre@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0019.namprd03.prod.outlook.com
 (2603:10b6:a03:33a::24) To DS4PR12MB033229.namprd12.prod.outlook.com
 (2603:10b6:8:50c::24)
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
X-MS-TrafficTypeDiagnostic: DS4PR12MB033229:EE_|IA0PR12MB7579:EE_
X-MS-Office365-Filtering-Correlation-Id: c865c0e3-70fd-48dc-b674-08df5958a965
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|1800799024|366016|4143699003|11063799006|261021121427099003|261009223027099003|921020|22082099003|18002099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	9tfovTFhfg/OR70zC7ZMGu7zBe9v6QsEBqXL5aJ3cYN9mmxCaB9wLOWng0AWuB2QmUhE3//7rvIQXcdXCWHDaESgN7HI/x4nb+d/WiWEcnkjFS94gkXyAin7rnfYkUbwp0ntuEZfDyIOxnkJ/dgt1rMMF/MYLAUB97qzWSsQnP0m0inTEjHTwcIRrx19sObRLAHiADYz2Uaa+XetK/61rJd1GBbGdmx8Z8tEZqXDz9iqm2a/vXgrkoS6SBytWw/DpohiBy2DKSipoxb2fWib+1u6mHdIYGAxO+5NybyTVlJlq6Fhb4W97U2Ljs1wE8ZgA2d1GW2xmdToed6ryViDvliMuaY0p8mX0e4tFcSiti3n3qD3Z088kDJGatRzmy4tLVVnsc4TGjbIYjO6oMsgSbGTV0+y1Vj5KE1DoSJ59CV8iWJI9antH+mONcpcK7Q3nnHluMF8w0xTqux2csZYwHhLibfutcjVUY7kiEHXqjRstEtqq96OPQ7M/YT7eAatQjDFnOONp4g2POo41yAtWG4Jc8fGjT3dqxXTpYLM+nwNHcnB4VYWCopDlJgH/guPm29LbAqLk300Hk6qwEhc/Zc9f35SRqQOydUIJ5ZknZpbePsEPNOgpgTCjeFZalo2aAUrMugdaUc8CCHuN3IYNE3JXpZgJYz+PIhxbFreUj6sTLqicg9a+3z81D2mscsRw9GzGCkdavt8t8rWvS6slA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB033229.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(4143699003)(11063799006)(261021121427099003)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dTc1WjMxdU1ObmxkREVMaUxNSHQ3ZXdmbFZNYmYvL1crMU1aZlc2OS9OUU1a?=
 =?utf-8?B?TlVjeENlSkxJY01LOTJVbStqMjQ3dXZiSkpSMHN6ZWtDTEFrVElpVkNDNEEy?=
 =?utf-8?B?SVA4UElSbmxmclZSSXMrZkJoTWZEZmYxQk9YZzBPSkR4dDZoVlJyZ1NFUWRF?=
 =?utf-8?B?ekxoU2gzcklLM2ZGQVdGVFhQS2piWXpVd2tzQTNYUjU0YjJSWmg3L1hXYnZl?=
 =?utf-8?B?UHd5S0hIckhCRWRHRWtmYndSdXU5eXQxZTdwWUpjRzI1YTYwUFl5aDlDWXF2?=
 =?utf-8?B?NmdnWEtZa0VRbFRkK3lWVk4zRzMyVGQ5RkZMbkRiQU4wSnNUQ1IrV3JOZVdM?=
 =?utf-8?B?eTNReDhReW44Y2RxNWRxV0k0ajRDQnlWK3R5VFBoOEMwZnk4bXJpWklyK3Qz?=
 =?utf-8?B?eC9iRGJWdEsvbzQ4YXJYNTZGOHZrZ2l5ellTSjlhWDNLQzBmeDNVeFpMaFpD?=
 =?utf-8?B?ZU5yVWpiLyticzRPVG1Fbk9GRGsydHRXRnJpbXpHeWxTRGU3ejFRb0dkQldQ?=
 =?utf-8?B?TEh2bmVaSnRqb1dHcE4zcWJocGYwS2s3aUZxWlo0QmFGelNoV01Qbm1yVTF1?=
 =?utf-8?B?Uk00Rlc2Y0wrb0ExV1JZdkJzRSttckk2RGFMMjhld2hjWFFoRUJTTUV3N3di?=
 =?utf-8?B?OWRJb0s2Rzh0VjZyK0JSVWEzZnFWUld2VDRmczBsU2ZMWDdzcEtJV0hOUGlH?=
 =?utf-8?B?bmhNS2s2V0h0bHYreGQ0R05yZ2JzQlF3NEs1cVVsVlVuamU5eGFDbmNkOGJZ?=
 =?utf-8?B?Q3N1a1VoYjhlaHRiZlBOZmNqemRpYkRXVnJWOXNKWjVYTGFHeVBHNkduUWZi?=
 =?utf-8?B?YlViTW1BYkoxV01zMHFydE9LalQrbzB6TGpaZnBzSDdsbGZyUG90QWxCSEsw?=
 =?utf-8?B?V3gvMVVBUUlBKzI1U2ZSSk1IVWJsazVWdHVLL2VoODZQMWJIc0xQU3BGc2lm?=
 =?utf-8?B?MGJPTzRGRTBDWWxzYUJIeFYxZXhLRVg3U1NKamN3SjJWcXlERDlxMUdqaU51?=
 =?utf-8?B?ZkZGN2g4OEwzeEdJR2N3UkEyM2RhWkFxeGo5WkVkVzZJSHB6UGs3aTZZOS8r?=
 =?utf-8?B?RzF0Rk1QZEVHcFFvcVJPUUJEelBCN1VGWFZqZHBHYTJsQ3ZMdXZaZWtJdGpJ?=
 =?utf-8?B?dFE3QU11dkRlbkV6bW9BVXpWV3RscTdrNjRLejJSWXFuclJiNUxPSHh2OVZL?=
 =?utf-8?B?ajZtelRlcWswUXZod3V4dmhDSE1hZmYyS2haWUFjT2tpTER0ZmJvUzRPYVdt?=
 =?utf-8?B?eXNEUzVUd2E1byt1T2dBQVovY0h2SHpTSlJZcXNYR3c3KzVZQThjTnFjK0lQ?=
 =?utf-8?B?b2lPb1dpdWRFQkRIREtheWxJNmxTYzFPZVpNYmQyMlBlQWlFcWo0dFFwdTJC?=
 =?utf-8?B?Z0dYRS9QTWlzNjBHWUcyZXUyWEFNYkFkV3N5WnIzekQ1TkJhd0RuQmJxQzJR?=
 =?utf-8?B?LzRyYUR0ek5VNGRHRmt6UHNabzB6V3hYZVhMdkRiR1YzSVNTcnJkZkV5Y2Rx?=
 =?utf-8?B?MEYwZFI4VXNSV0dGSkkyQXcyYkxDdjA4aGtEL2RZeGx3Q2thbXJQeHFSbzJm?=
 =?utf-8?B?NWwrazVjS29udzR1MjNQZ1JkUklFUGk2VGRuaFUyVWI1ekJ3KzdvbFZuWWNQ?=
 =?utf-8?B?MEdMamYxNGc4Tk9KZjFZKzdwUlZHN2dYamJob0NCellaRDNVNGErb1M1MTJl?=
 =?utf-8?B?M1VOU3ViN3dpbmpPMlpiUzdKdGtaQng5M0NTMVNqVDZpSjg2OVpkYkJiTjQ4?=
 =?utf-8?B?UzBxTjhsS043TzZpZHBXeGlIdkpQdTVBclJoVGNVOG8zREpUcWd0Sytxc2x6?=
 =?utf-8?B?M3ptbmZPcW41Q29SWUdlaG5XYVB6V0xac0o5TmRFYWx6cXVNNmp3N1FEVlhS?=
 =?utf-8?B?U1lURW82OVc0aXRzViszMzNySlRYdTJSZVRlY01GdEQvN3ZvRHNXenJ4TTVm?=
 =?utf-8?B?VWRtdmVvdkxuUE1helRXMnBZZytRWjVqdzgzR3dhcWlsVGMzZ2YzNUlHVWEr?=
 =?utf-8?B?NWJRQzM0aDJGTkJlQkZRQU0wZUdjSDVvV0gvR1d4RmR4NHAvR3JBdndjNTFr?=
 =?utf-8?B?bG9tclNZYUZXU0FVUUVoOHUxenpacVNXdzNlUDR6a1FYaE0zdlplNmxyZUZm?=
 =?utf-8?B?dEY0dEl0Um5tMktENnl4b2hoWEE1NE8xN0hVTEFUK1FrTjNWRVR6RlJwTG9C?=
 =?utf-8?B?UUZlOVlISEFsZUxmZE9rTUtDMHZDU1YrRzZJS21ZRU1IQ0x5YmsvSWNMcWtx?=
 =?utf-8?B?UndpcUVUaDUzeE5BZytsWHY5ODRNWmQzQkM1Rm1sY2JENUZ6NTRodlJ3QnNK?=
 =?utf-8?B?T1YrL0UrUTQzQ0JER1d3TVJKWU1KWUZsQTRTbWpnME1qdnNObE9lUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c865c0e3-70fd-48dc-b674-08df5958a965
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB033229.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 20:35:44.5264
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZkYVp8+cb0HjFByyv4SuG082nzcHrTcm2YXmxK48g9E2umA37CfI2+trMvkVVQiRm0Zo2Q/4eBE/M8EhzGKIGQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7579

Hi, Rinette,

On 12/4/26 11:15, Reinette Chatre wrote:
> resctrl_arch_set_closid_rmid() assigns a task's CLOSID and RMID. All of
> its callers hold tasklist_lock for read, which is what lets
> resctrl_copy_process() read both values as intended.
> 
> Each architecture declares resctrl_arch_set_closid_rmid() itself, so
> there is no shared declaration in which to record that requirement.
> Record it in the implementations instead.
> 
> Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>
> ---
>   arch/x86/include/asm/resctrl.h | 4 ++++
>   drivers/resctrl/mpam_resctrl.c | 2 ++
>   2 files changed, 6 insertions(+)
> 
> diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
> index 199ca9af0089..48bf22fb6b47 100644
> --- a/arch/x86/include/asm/resctrl.h
> +++ b/arch/x86/include/asm/resctrl.h
> @@ -5,9 +5,11 @@
>   #ifdef CONFIG_X86_CPU_RESCTRL
>   
>   #include <linux/jump_label.h>
> +#include <linux/lockdep.h>
>   #include <linux/percpu.h>
>   #include <linux/resctrl_types.h>
>   #include <linux/sched.h>
> +#include <linux/sched/task.h>
>   
>   #include <asm/msr.h>
>   
> @@ -149,6 +151,8 @@ static inline void resctrl_arch_set_cpu_default_closid_rmid(int cpu, u32 closid,
>   static inline void resctrl_arch_set_closid_rmid(struct task_struct *tsk,
>   						u32 closid, u32 rmid)
>   {
> +	lockdep_assert_held(&tasklist_lock);

Since tasklist_lock is held for read in all callers, 
lockdep_assert_held() cannot check if any caller accidentally hold 
tasklist_lock for write. Is it good to assert tasklist_lock for read 
only so write lock will be warned?
+	lockdep_assert_held_read(&tasklist_lock);

> +
>   	WRITE_ONCE(tsk->closid, closid);
>   	WRITE_ONCE(tsk->rmid, rmid);
>   }
> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
> index 5468367776e2..a5f66bf761c2 100644
> --- a/drivers/resctrl/mpam_resctrl.c
> +++ b/drivers/resctrl/mpam_resctrl.c
> @@ -332,6 +332,8 @@ void resctrl_arch_sync_cpu_closid_rmid(void *info)
>   
>   void resctrl_arch_set_closid_rmid(struct task_struct *tsk, u32 closid, u32 rmid)
>   {
> +	lockdep_assert_held(&tasklist_lock);
Ditto.
> +
>   	WARN_ON_ONCE(closid > U16_MAX);
>   	WARN_ON_ONCE(rmid > U8_MAX);
>   

Thanks.

-Fenghua
