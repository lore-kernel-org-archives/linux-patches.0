Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796940170;
	b=BN0SgKKYLwyx+oV//x8hClXAMpkc6ICIdRcpv/Pc2PSiNZKnSihtMnScgG6Xe3Zm6J9a
	 XXJiJ40XBUIyq/qt/V7WF7Hfj7zfk9b4/zKy+5/6BogPtGG9yRQyudF5NDAsBuq1E1r3Z
	 UJDM8RvDu/s8PwgRtVviP+kuDJYkKQ0Jcyhhny18BXKydOBP6+utqHiyyzOYmCeia3rpl
	 NASITudEvHbXawcCom/wTeE8lroF+uYmjogRXkhLFJKTfEqF2z2hsBFLcp3sCxLX+dZgp
	 VUPzj+fYp5moC/iYoQ+PXqFbdz/4c6m/aCYm3v3d6VFbnWJZClsDwtWC46/tqGRQc2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940170;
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
	bh=v/fjUq8lMGsLwTfxGgPfKJdIIdysb4+wa/QJt0WpOlQ=;
	b=orMKbv2YKMhIthi/eO+Ji5Z5l3+OQD2D+Yl5cNZRSFpB+h8V9aBkRjrYkMxiVL+2EnHQ
	 yyukb6rbOgYmBvZwjs22PVfgb3RbI+ozI8MLBLUu8WNHtCE3RCK9GKK5W2xw8/aZrzfhj
	 c1JZ67K5hSy0MA+qy/TgPDjFpeYrGo7DR9I6oBaSs5lztxCe9oR4/yEIh/KZb+R8y2BFf
	 wYVIqjCLXaZpNTDw6+u0JrU9LPIp0S7TerKyMLLz9meAVmwE71TTMjTBf5ykRGDvnxmdq
	 vdnG/Ly2EkE1aciwzyIdzam6++vTHxhyUOQxmyWYLuGrBdGPHqfk98k2JMI5amckRjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=R69ZAuB1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.57
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011057.outbound.protection.outlook.com [52.101.52.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5C0606A31A
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 22:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E5C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=R69ZAuB1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rvCuX8OpyJSdtcAwW3EDHUhNYhyn/SkGZaURj8sTm9JLfmO4rNf9aNOanasXV/uA+tHI3598hV9OY0qq0VFyRNEKS+nX8FZkas9jcwwR4H2Ev8FDmd8+ZNhHwQh7HoAH/dItLu2cHMy10VFzb2zI+em2rCg8frBCkGR1aLwdu4Y/qicsQ2G9ri7qak9zIHkOwjy8ix7TSJqA7WbTJER6tKRAiyN/4ETs3BR5Y4WuFFjupUUtL+0ekMdisePmxSAeYpn9z47g1lqmKGlYpMrHZIEjyi3EunPGcjwHJmHOAQEN5dNMfKqs4TcqFEB7Y7n20AX3LRAOUcqmNcbQDGG26Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v/fjUq8lMGsLwTfxGgPfKJdIIdysb4+wa/QJt0WpOlQ=;
 b=RmGHRz7lKww/YauN/nbO4hbd2Enje4kYTGEkKpNaRCztjlYMh7zb2cBemkCSnt5uo8u9XuzVjU8eiIa2BHBsxYgCQPxDTA8um2h5s9kUb5xkqPpjegRZ5trof70cB5ODmCbhf6X7pbTvteIp+SaHb57Gy2PAV4TPsHul2CTvBvW2fxLF0RaWPRQvPByNJ+bz9PxEFIq5EOKGdDfpSX6w1DD7Zi9/X3eGqIpPBh1MSta2dQeLJPUhayLVXP0vQFXGZoNxOeha4d/geRyhwl6UUmrQ+Q0eVPdYCcLAPUT2VL0GN5C0K4F7qOrEsctClG4TNhwshzKG0wp/BO5Te5UCNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v/fjUq8lMGsLwTfxGgPfKJdIIdysb4+wa/QJt0WpOlQ=;
 b=R69ZAuB1qrV6PTQu5x+QD58vrTCTgxdIwZvk//QDYgqN1qB3Rhs6dYk2UO0388jpaL/UT3IJA9VWlLcoNggHb3M+aQwtjNPCxWreSDci99w2MN8aRk5+26cIgyCI5M28ZuF9xcsOdFtJG2TD1ZIApJ2jbhmd3gJnOw9i9Gz1Xt5qSZUh/9VqAfLoIyXNji3ykLVZikRM6PZ4jFwiJ+om3okbbV8dJ+JwW7kAsCdzDePnF8fXlu+ZEUxreyQYd5VMxxpVgWr74O0yQ6AEpYdWEb97JV0GrlVIfl+YzquPkOt3XgrcJROi3mUKgSD/gt7DG3Gy/Z+MHJeNjjuvJ8w9Pg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS4PR12MB033229.namprd12.prod.outlook.com (2603:10b6:8:50c::24)
 by MW4PR12MB7440.namprd12.prod.outlook.com (2603:10b6:303:223::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 22:02:35 +0000
Received: from DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0]) by DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 22:02:35 +0000
Message-ID: <b1977c94-73b6-4e8a-9d95-9a3cee8f0f1a@nvidia.com>
Date: Thu, 10 Dec 2026 14:02:32 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/4] arm64: mpam: Remove unneeded include of
 linux/arm_mpam.h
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
 <682cac9ba0f6fc9d0639f84498cbce4e5a256b28.1796411500.git.reinette.chatre@intel.com>
Content-Language: en-US
From: Fenghua Yu <fenghuay@nvidia.com>
In-Reply-To: <682cac9ba0f6fc9d0639f84498cbce4e5a256b28.1796411500.git.reinette.chatre@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BYAPR05CA0003.namprd05.prod.outlook.com
 (2603:10b6:a03:74::17) To DS4PR12MB033229.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PR12MB033229:EE_|MW4PR12MB7440:EE_
X-MS-Office365-Filtering-Correlation-Id: c12078e4-596a-43ae-fa1c-08df57094c14
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|4143699003|5023799004|11063799006|22082099003|18002099003|921020|56012099006|261021121427099003|261021123027099003|261102123227099003|10067099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	Q2OfC9HoW3c6CdxfP2pUcnEiRAwQkzAqmOc7b5c6KU7fMbm1/L/+aXMKMwltcP4wcjAtuxrVVOj5w6dY/byTs4RxrGHJo9YPM6JzZqj84z1Mnr3Ve0ZyDhF8BdXeLLshyANCjWlGIMhqdxulI4Af01O+Wgrn5MWku3EC1Inre7nEgofanHUmjRielHGyzvTML+VcHCVSn5/dZP6zT8cjK0ZOeauCq26ewTtoFpex6wv6ri9Tv6zEAguCKcbf8GERrSihtUxCRs3BCt5rjwhCrw2F62Oiz/jYTkHkWZeAYXGcNde4++LXHI/TJZp5RK3jPZXpHcMozlhnMj3cFNzGSK1XVXpZ5ABZd8LbAmVMwLC6OtmQJGitQjW5ts9cENVvC5o1e/r0UWjg7U6IK3vvVJjLbm7wSFF9y6kfC4/DSLLRKjSPSA6xN3N9rzoyKMf3QsDlw6gyCpsQlvUHpNJNw2xRq8iRhAEH4zFsrg43RGYRP20VGjCVJ6UuJs2a4hi3Zd60evsus/dX2Q6IlG6lRJqvi4NLPbTs5Z3JsPBDX3JM13dYJPLKYhY85JaPI1T2YXOaCzTV0NuuNOfkEdfJQDvqLed8tp+s3Z77vHLm3EjcdK5slsyTAR3cFBCQdBxB5sOXJfuYsmsDhgyqxGRQeqlDgwGQ3xJeXuhAO9tRhbRYHGQEGsvldN4YHr6AX4LvxRmugRtVC46dwKbwUUdQBw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB033229.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(4143699003)(5023799004)(11063799006)(22082099003)(18002099003)(921020)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TEg2NzNGVkQwZlNBYXMrK1g3U29GN3NZb3Jwc0RTY0Uxa09aZXVhMExkMzcz?=
 =?utf-8?B?VHplUEMwOUthUzYyTmpHK25PalQwZHJZOEVtNVNneEw5TE1wNTFmUVNWaC9K?=
 =?utf-8?B?VktzU3FESUo1OVVIMjk5WlFRckpseGJmOHo4bEpPenc4dFFVQVU2SUMzbmRv?=
 =?utf-8?B?K0krYmRaNDZHWVprNkxYRU1IVk9tQTFKTGpxeFJYZ1hBZ1lweUdsTlZiRWZZ?=
 =?utf-8?B?bjBLQkZhQXhjSVRRMlJzWjFBOGYrK2g1M25sQUpXK0ZIQ1pQYkpZZnBRQzJm?=
 =?utf-8?B?aTYwVVh6cVdSb3c0aUZlbTBXbmovTUhmQjBBRFQ4d3lULy91WW9WL3lzRTQ3?=
 =?utf-8?B?dHZoeTErc2E5bEtpTTNXdnFybnlDWjBsQlN4N1FHeWVUMjZrYzNwSHZaRmFh?=
 =?utf-8?B?Y3VXaWNSRTRrcndadFJNYktOYXMvY0h5TGY0dWN5V1h3MFFLeXBUWGpZOTdh?=
 =?utf-8?B?bEE3cHdhUHFYeUZva05seVJIV05TUlpsUEN3TCtHQno5cllmR1FzY3VlN3pD?=
 =?utf-8?B?WnZSMUdUaWYwd3Z4NzFzL2U2bit6eDJIUU9zU3VnY2w1U1B6dFYxMm9waVNn?=
 =?utf-8?B?MGRvQWlwOUYwN3VsMzFhVVRUbzNMRkVieThLOEJoU3FyNTRsc3NZSWowNE9h?=
 =?utf-8?B?ZTRFUERWcHpURm1MTnBBaTRSY3FYVzBPaFZ1NlltenE2ZUJVYTcwSnZQUGJN?=
 =?utf-8?B?VU10a0FPMkFDaVRIaDk2UngyUUxCb0lTZ0ZMRUxVTWlQTExGMmVqU1hFRU9M?=
 =?utf-8?B?SU5UQlQ0dk8yaUU3YVdGU290RDR1QWJFMEM1K3BYUEozNFNobTIxclh0aS8y?=
 =?utf-8?B?MExNRDJMVHBFVktOdXF0a3ZjQmhNNEpFdXprdHk4ckdndDVqakUzSTJlZml5?=
 =?utf-8?B?OFFGQlcxVnpqc2xTa2RwTHE4dVlwV1JhcWpIRHFRMGlGdit1cE5lbmpkRGNK?=
 =?utf-8?B?eGg1UXc1OWN4c0N5bThXUVdJUFFocGxxQjBBaWVXSkl1TnFmLzc1emlCdW5m?=
 =?utf-8?B?YWJBQ0V3N1VLeTNqQXJVZHV1d2E5cnlFbG8rOC9PdTltOUhCdjkvR0J0UFpW?=
 =?utf-8?B?T3M0RU9yKytLY0ZtUk1RT2JtbHMvRXVITGlFMm96YmVVMnlEc3JEVFlVckV1?=
 =?utf-8?B?RDluc2pVNyticE91VU52aEJBZ3ZhZXdRdzdrM2IrRGlITDIrblJONHhrdTJv?=
 =?utf-8?B?SG9aSEM4SjJhOG1vQWkzVmdwY05HNEFzMVZZbzFxRlVmL011MlRxS0htZE1B?=
 =?utf-8?B?VUZOMG9TZ2VrWnF5aERCRXArdVgvbXNqNy9nNmRockZFNCtzbkJmV1hSdjcr?=
 =?utf-8?B?Tzk5aXZDcUZidmltLytQRmtwNU9NOHdyUk5NUWhMOGVOYTVXRXVXNVFzME5W?=
 =?utf-8?B?U3FCQXBqUVllWXFlRUVCUUdoQlQ3MnRpMVJKQ21OaWV2VVc4Unk2ZUZoV0tT?=
 =?utf-8?B?UHBVZDhma3hkYy8yRmJnRk9lcDFqL0VtZWovR0o1Z3A0Y0JibkZTRE5BS2FP?=
 =?utf-8?B?MHB0cjJLb2VXTm9pNlptRXZyTmtEdk1FY29QWEtTUVdXUVErOWpoSG43UGYy?=
 =?utf-8?B?THhmVlBNOVEyRnBlYkJoZ1hnaDVzdzNIbVpGYjE2eURoS3NCWmt0cHhyZkhs?=
 =?utf-8?B?R2J1VTJmYUhXblN6aTIvMnkrTWxuVEozVGMzVGN0S2FTblVKdERENk9UaW9H?=
 =?utf-8?B?Q1BPa3FQeDlHUXdhVzlLR3JmMnFvTHB4WUkwMll5OFhhU0pzUGM1QUtyVDJM?=
 =?utf-8?B?WjBqaUNGcGZ3K1hUclV6cWhMSTYyU2crbm5acTMwUjBoMGROZEkzSVBwYmEy?=
 =?utf-8?B?Tmd5L2VkT2czTkpreTFlWVp3RmxyaE5TMER6Ri9WNk1wYjc4b3hRY2lORVcx?=
 =?utf-8?B?WCtCQmNLZGNhbFM0UzhnQWxiU0NmK2hYN1EyOGdCcUZtRlhkN2dTUzZISlNv?=
 =?utf-8?B?cjdBR1VNUlhHTGlwd1g2UmlDUmh3OWlTRmppa2FGT2wvVThHendqTTJXeWRM?=
 =?utf-8?B?dS9HU2QvZFFSYmJVSTVEbGpocFdLVi9vb1NiTXAvMmV6K0VHUEN2TzlKVFhJ?=
 =?utf-8?B?Wk5URzNmbzBwTHJ0c3c0YUZJb0NuTW1vN2E3TWxNZXZhekdsNlFYS1h4bThq?=
 =?utf-8?B?TVZiSnlSa3hIR0Fub2xjRCtlSkFGcHdTSU9jNnpwQ2FkRlVLUm9mQ01jTFEv?=
 =?utf-8?B?NnVidFBlL25scE1QaElIbDQyZ1Fqck9SYVo0R2tudFNhalpXQjVVYkxxU0JW?=
 =?utf-8?B?bE1PN3hXNmVnakJiTE0wT0I1OXkzcFZLaGZyYys3ZFV6eVU2alo2UW0wNTVB?=
 =?utf-8?B?UzJ1SlVSNWJiTmkxOWVEVUI4Q25WV1FzZlF4UWtBcmJFUnVWUDlUUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c12078e4-596a-43ae-fa1c-08df57094c14
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB033229.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:02:35.3888
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5SXm5k2bXyY9lUCx18efj/wi+i/4uUWccB/44PQuV/gcTmhGOZk3UUwzuc9XlV51ciQ1s0Udj0Ucu7iqzWn6SQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7440



On 12/4/26 11:15, Reinette Chatre wrote:
> asm/mpam.h includes linux/arm_mpam.h but uses nothing it declares.
> Every file that relies on linux/arm_mpam.h includes it directly.
> 
> Remove the include so that linux/arm_mpam.h can include asm/mpam.h, in
> preparation for using the task MPAM accessors from linux/arm_mpam.h.
> 
> Suggested-by: Ben Horgan <ben.horgan@arm.com>
> Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>

Reviewed-by: Fenghua Yu <fenghuay@nvidia.com>

Thanks.

-Fenghua

> ---
> Changes since RFC:
> - New patch.
> ---
>   arch/arm64/include/asm/mpam.h | 1 -
>   1 file changed, 1 deletion(-)
> 
> diff --git a/arch/arm64/include/asm/mpam.h b/arch/arm64/include/asm/mpam.h
> index 70d396e7b6da..05aa71200f61 100644
> --- a/arch/arm64/include/asm/mpam.h
> +++ b/arch/arm64/include/asm/mpam.h
> @@ -4,7 +4,6 @@
>   #ifndef __ASM__MPAM_H
>   #define __ASM__MPAM_H
>   
> -#include <linux/arm_mpam.h>
>   #include <linux/bitfield.h>
>   #include <linux/jump_label.h>
>   #include <linux/percpu.h>

