Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797217674;
	b=Xz21JFlWnWhMZUC2xU5r1K0B+yypRHHAzExb7PwUsXyH7S0hVh50DwNlXIWglIGptqVj
	 dt06/A4m71uUkv3gR768zzz64podI8g+G1TZ3+VLlQiM9cmVOXJ/MnM9F8bYb/G8Xcjwo
	 n23roET85LmZkKY9PcppiVrTOWlcQvSFSb57skdqYSTPwHnpfzeKZTl8uz+Ca15bDQ6sc
	 vgnz+jkDqpFCdb/XFVZ3AouGUcSBb+8locStBcgYmWHQ37RyXAd05aD+RoFOpgZwqaNig
	 ps21BhBu3mSwNmRERc5hLV2iCaHI3//XmIXuuX0ak2iO7hfYUTsehJMsJ7DPDU57WNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217674;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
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
	bh=wDuTb7Pf1T/Y66tteoUl8b/GulOftczrrPshyKkFJJ8=;
	b=yjAe3O/AJg1HX3yQN+uNb+AaIYV207jZ2qQaRr+81H4I55AxltuOPtBrGj7m1RgCcGf6
	 k4/8hzHvl6osueiWmW6uny46HD4w8wqcZH3DL5YSmnmN6CoVyNIo1DtxeISYTJm6rxZRg
	 +TBriFKUsOjRKR6xhs/Et1jQAiPECVSuZsTkGrgrWZzDR5PtlW+BpJ2xlLXDIjO0r3DM7
	 /134MM2kb8S30YopEBmCG1q5TuMbYN1uoEVbzAMoYHhWh2moR3jj3H0u9OYKU6kDzTdEM
	 u+dlPTHYTU3Qp3i/SkO/mE1G16eGwVuapQz74VJBXzEHU+FpeoXC0N5gfHle24fVc9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="g/zRSod7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.63
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010063.outbound.protection.outlook.com [52.101.85.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F80606A327;
	Mon, 14 Dec 2026 03:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F80606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=g/zRSod7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Oft5Lk+NOu+HY/R9K8Hm76ORktKHTImlyZ2SUkLa58aYo7Gi0rI+0HdLwDd31jYT9HZFvzXGDRHOEuxkkkcCvbf2d84N0/qgBoi87/W9gwcnbjj259/hD98skhBVegsMDmljzAqj9jLTGxr0bM8wg4OQfh0Kpc6+aErmmLUPACOd1OpjaQzSVkZnrLffc64h/ALFwYlR+BgZoeC9tpj+5YZumIBfUNbgQX46VzxiAk/7SHtoiXMm1GHZtIGZbjeatxS580xJ5hDtyLTfYxOHrEqwaIs9QduifwFZvACUJjMWMWVQay7CODZy/GwbF80BJy9XcpqAfMggnYpFcD8CSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wDuTb7Pf1T/Y66tteoUl8b/GulOftczrrPshyKkFJJ8=;
 b=KJswNlPfcG500lN483jxH1wYQxIGb7GNObO/t6G0qa6x8rP7IY8UT/gV7VGKGAmj4xXAIEMHLicSNcL1ycchVABX8l8GlFABYmn8qh1HB+II7PY6k5U6/mQ/2KS0Ijn6VELHmVSD/M0SXb7Os/KOp/lh961+flLgOlageocCGs7wGcAKgLHj7nCQyoN8J48RQK/FTGUIEz69R3/VPugG8kf2oWyNsePy4WYnMHWnfm2cFBdHHSZv4BRn0EWCGt7qh2WUimIV7LISciP6NEP1G0Yl/wm9HVwmSrpbpajO072Y02iaxKV5Lh1Fm7kWXZQGAXPivt+hAlt1izu3sxdU1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wDuTb7Pf1T/Y66tteoUl8b/GulOftczrrPshyKkFJJ8=;
 b=g/zRSod7Rwz7iTcWRH3C4VaBXzJmZH9ismPqXSMLk13u1pjYi5OzPA6CYchvCg8zdpjlvdMwzYgykcFItVssdsH+HnCTmaQiRGp9uOH/M4DDiuOeSPyYuYl7RmqaODLL0IKbJe/GOCWs/czEgrKdY7DY++WJt31RvZXNBo4kSU0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by CH3PR12MB8910.namprd12.prod.outlook.com
 (2603:10b6:610:179::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 03:07:49 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 03:07:49 +0000
Message-ID: <30d712fd-eb67-4559-890d-8942bc621e1b@amd.com>
Date: Mon, 14 Dec 2026 14:07:39 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 02/18] virt: coco: tsm: Require PCI operations when
 registering a TSM
To: Xu Yilun <yilun.xu@linux.intel.com>,
 "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Alex Williamson <alex@shazbot.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, Kevin Tian <kevin.tian@intel.com>,
 Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
 Nicolin Chen <nicolinc@nvidia.com>, Robin Murphy <robin.murphy@arm.com>,
 Samuel Ortiz <sameo@rivosinc.com>,
 Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
 Steven Price <steven.price@arm.com>,
 Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>,
 Thierry Reding <thierry.reding@kernel.org>,
 Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
 Ashish Kalra <ashish.kalra@amd.com>, Herbert Xu
 <herbert@gondor.apana.org.au>, Jonathan Cameron
 <jonathan.cameron@huawei.com>, Tom Lendacky <thomas.lendacky@amd.com>,
 kvm@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-pci@vger.kernel.org,
 linux-tegra@vger.kernel.org, patches@lists.linux.dev,
 Lu Baolu <baolu.lu@linux.intel.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-3-aneesh.kumar@kernel.org>
 <awzhx5VvnK/HZyuv@yilunxu-OptiPlex-7050>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <awzhx5VvnK/HZyuv@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0194.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:249::20) To SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10)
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|CH3PR12MB8910:EE_
X-MS-Office365-Filtering-Correlation-Id: f03cdeb7-a4e0-487a-9a99-08df598f6f38
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|11063799006|56012099006|4143699003|18002099003|22082099003|261028144727099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	YwhzGHtqqnkfEF7v1+pKYPFnwgjJ2N9Dx1zVjXorpwpw1qMu3q1d5GEKHdQ0RRxSFKXr7PPymIAnne8AcL8nwbIkKpSrUhc9RSM6Lfl91rGNNqN1c6gXMdjv+kGuT1ggau5xJdFJ8aosg3QFMzpC/E84MnwzG3MZLjJsoQiqsefHTKw0sj3JRxLkmGPaZq17qSHPLBs+Vj9PiaBsmreTOouTxpenqLsmjHJc1UA1uAM/pgOe8r0xOb52oEkOlr0vuJOr5CHWznYnqXGkNIJKUwxsDsloxy5Y7fj+TKIZodc9tzJP2MVTwRJRNJAxzoMwrOx2j0Rrz3Am6T8BJNVvibbLgwdORjF907+Iry5epa5eEknuFvmQTHWduRtxlL5XGZ5+0WTeYkPnr8X7x5IyGqtrJ9Vf6Huiqw8xvMpOBj35HvP9NC7eRZ6oKTVZnO8n879TYrMk4v4rkCXjD0/ecJPAvvyWeEdmP50SEpv5A89aejBbq+BYwslE3UQvHib9o6oEYq2uGYHT3pjttdeocdDU0JpM/cmcZSlwpvqQGeiSrXtPitOCiCa34pZEp87emTWkt6S389ZGKjqy6Kekq3Wa8OPq76vzi7w9fn/nBFDD5eOQULT44zXdwJvsGfk2to1zfJ0rFS7iLZb0fwCPapVeH59KZyQCBbj31RU08uo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OElyQ0dVWEU1VWtGYXFrd1BwaWl1TWkrVXVGMkZuQVcrM0lRWUlPdExiZ3A5?=
 =?utf-8?B?ZXhqQ2FVU2F5WXhYODQrRUNWSC9ERUNLNmZSb05OVWsvdEF3NDVBanloaUNp?=
 =?utf-8?B?VXNPb3lEN1F5VjdPV0tLUUJIbmFEQ05VYWFjZzd1N1hZMVh0OFNBWEZBandy?=
 =?utf-8?B?UEFES3RsY2NEMkxkNXFwQzVtZ3U4NE9hSVYyb2JJeGNCdENFeDdFSGhWYUtF?=
 =?utf-8?B?STJkeWZsQ2txVnBXbmh2SFR5MkZhSzhjUzJhVTJCRW1HQzk5MU14Rmt6SGNk?=
 =?utf-8?B?R2kxQnNmVXNQb2psc0FncHVvVlZQZ3RabjBjcXYzdEUvVFZtQkFGVjk3c3k4?=
 =?utf-8?B?UENUV3ZhRWhzSStGZFVvVytGL3daQmg1MEVnWCtDT2lLQWgxSFhsR1k5aDhT?=
 =?utf-8?B?eTUxNHNwaG5JWDEwR3p5bnpNQkxwcTZ2SHYzbTlSdTBTNEJpbGwxZ2ZocTdT?=
 =?utf-8?B?UnlRM2NJS3NBOUNwSmtCc1g5aFNtRS81WWQ3LzlVYkVGWVFZbkRtdHFOQ3dH?=
 =?utf-8?B?dDhUZm5VbmJVbDVvaVVUU1BPa1dnQkZpbDJLR2JPWEc3a0JzSnAyd1Awb3Qz?=
 =?utf-8?B?Z0NYc0dWWVdmSy9iUUJ4OEg2aHVnb3Z3bnlER3l1SzlPa3VmZG0rV1ZzSjJN?=
 =?utf-8?B?YS9SWHJuaFYrdFB4THRjbzY4b1lDdDhvTXI2cnNsVUs5OFloUFZJc2xwNndx?=
 =?utf-8?B?eHRvNDdMK3JuUFBWTnR5Y3o4VTd6VThUYUphTDFJTGtZNTlRbHVlTlhMNHdk?=
 =?utf-8?B?d3ZEK3BZSDBXUDZmQThQK0lsNzV0RFZPd0J6aVA2OUVEL0FaTjdmZjc3ZlQv?=
 =?utf-8?B?LzVKbmUzVEpGallJMitKKzlwOWNlU2hHSFhmMHRxSmczRkcyOVQ1ZmE2Syt3?=
 =?utf-8?B?bmNHZzBqUjQwRU53bEMvaGxZV29RUHBZM2ltWnJWbXlBV2xiWXFyWVdsVnZy?=
 =?utf-8?B?Q3JHTFJjSTFyZkdLODl3dm5ldVpnQlFGYmI2TjJINzM4R2Zna3dPNkJwUTRn?=
 =?utf-8?B?UVFrcXR1U0hqeCtRVmpCRlh0RUhDUUcyY1YvdXVQM3dwUkhmZWx2MmhyeHp0?=
 =?utf-8?B?TytVZkx4V1ZnQWRXZzRnUmJOSjgvM1RYbHZsTnM5SHJxR3hQMzZJYjZJcFpn?=
 =?utf-8?B?bU5MZFZZOVFSWFQ0K3dkd0hRT01HNUJMK0p1R3N4NUY4V1ZHdGdNOGVpNXZW?=
 =?utf-8?B?QW9WT2RDWXNQL1c1K0h3U1o1R0hjbVdtMUZPZjVOQXN3U0tNWlczbmFQcXc0?=
 =?utf-8?B?em9hRDVwTVh0ei9KcHp0MVRIOG8vUnJ6UngxdXRCMmY3ME5RZlMxc2VCdVhp?=
 =?utf-8?B?LzIvWjIybmgybVg5Rk5OM3ZiMmRrM1huTVhEb1c2WXE3UDdVTnZlc01Bd1pP?=
 =?utf-8?B?MFVTWWVkWEFMN21KbnE4bWE0SHNsOUN2VnJSVmNLa0lzYmd6ZG56Y1lOM2p6?=
 =?utf-8?B?dTVoOVZSKzNIYkpPQmlXWVFXQk1XVStodFJTc0YrNjRYalI1WDFTenFUdkR4?=
 =?utf-8?B?QU5wMm1NUVdZMlRWVE5WamtwUkxtSGxKcVpOcXB2S015STE1YkFWQ0NUTnNV?=
 =?utf-8?B?aWtYbnJRcXFENm1HNVVOQi9oNm5UQmVkd0RiTk0yOC9HQnBhQ1dCb3ZrdnZ4?=
 =?utf-8?B?cGgzaW1aaldwd09MWjJQWDNiZU1vVEYrYm5IVFRjSEhYc2p0dm9yOVl2RkZw?=
 =?utf-8?B?ZDRBSm0weUNVdTZrbEdkSzVaK0lpSkE5VTRsdWVGa2dOYlVWSXE0LzFPMTlC?=
 =?utf-8?B?MlZjUjJQVnBNQXNCVWJveU1pc2M5bXJTeDlOQkRJMW1TMStWNEwzODZtR25z?=
 =?utf-8?B?MERUdjZjQmtaR0Qzc2tKQ3ZZS2tIZ0xrTzM3NWRYNWZjYThhOTZkbkFCS0tE?=
 =?utf-8?B?bXpoSnNUUnlnVzl1LzZwSytEeEpVcnJBQlJjMUp0L0V5Ymx3NGJiblBNbXZR?=
 =?utf-8?B?eGt5L1VIRFNXN2g4WlhQQTV2eWk5SGJoRFJ6Nm81NzZkT1BZTldVVmJXKzZK?=
 =?utf-8?B?M0czbDlTdGk3ZStac2w2SndFRHZBRTlQbzluYUE4U3AyZitKNHcwcU5QbEE1?=
 =?utf-8?B?UHowTXRJWFIydXFZSlM0U0ZXNmx0N0o4Risvc25ITE1kWGJzRmtMOG1sSjI3?=
 =?utf-8?B?VEtTYUFoVStrK0xENGtEOW11YTg1L29JUElQNzNpMFBWNGlMcnRDS05QbEFo?=
 =?utf-8?B?ajFmaXlyczJlaEFkTUhyUExQZnROaFRHMXhOa3dQc1JEYWgwVGtONGxWaFFE?=
 =?utf-8?B?WDhwN3ZuSUV0dzFXdmFpcGhxcnR6VmJ3Nnc1WCt6VElDQUs2d0JEV2M2UnhZ?=
 =?utf-8?B?WFlUd1czcHQrMENPb25MV3pPZ2k0VHRiVXFlOXpHc1dSeEF6NXppUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f03cdeb7-a4e0-487a-9a99-08df598f6f38
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 03:07:49.3700
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EYOcGO29qHmAprbRbC5gHhJO8yXiQJHPO3VP1UhDblZLKlilqKAU+nphTDJyOPotckYqO+Y5Z+6e7hE7tylERA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8910

On 30/11/26 13:39, Xu Yilun wrote:
> On Wed, Nov 25, 2026 at 01:41:05PM +0530, Aneesh Kumar K.V (Arm) wrote:
>> Reject a NULL pci_ops argument in tsm_register(). Every registered TSM
>> now has PCI operations, so registration no longer needs separate paths
>> for TSMs without them.
>>
>> Registration guarantees pci_ops is set, so call pci_tsm_unregister()
>> without testing that pointer again.
>>
>> Cc: Alexey Kardashevskiy <aik@amd.com>
>> Cc: Jason Gunthorpe <jgg@ziepe.ca>
>> Cc: Lukas Wunner <lukas@wunner.de>
>> Cc: linux-coco@lists.linux.dev
>> Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
>> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> 
> Reviewed-by: Xu Yilun <yilun.xu@intel.com>

Reviewed-by: Alexey Kardashevskiy <aik@amd.com>
-- 
Alexey

