Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797190206;
	b=RyXsPNXz32EFGAmB/yyVDGzZLvVqkaPn2XxnAQ8IWYEJnqmr+GBBVi0fBniGrrSiIDZK
	 svKKMa6nXdrOlmsgZbeFbCQrDmOTyeIaGegXI8yc1XQR/7WaLPu3K6hgQ645Kv6tpiOEh
	 iPje/RUB5FBQbflFNuxqUQWkRSAexbXsHh3TceAqd53ouR6+StgjMiTEOrSBrgZnvI2vH
	 DDH7LQOpcG6rLZrTgJF320519NZPZuJ4EhcMjJvLwaHRvqT/HL+cEAohvDXlyz1iSnlLs
	 yDBFH6fJh49MVAdXDTSr123TK1E8s+UaAbWy1ZfT51kH2PTPvdOXZYs1rB7CLve9dAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190206;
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
	bh=4dYtJGH2NULBuFYqWOow4KLy35zeqyDr8hjpYMZE2Gc=;
	b=X6HjmRRxZIBT/o4jSJTYIc/DnZz8hA/c74rQthFgZS0RyZoJxNYla0djcx6sDnwCJo8T
	 IqFTpYPeMlqeGAvmYADQrtiBcj4qbdhSFQuPXZULF4Jh3ECvIrltaKwfWobjal0DOA1Fj
	 85n0WUmGy2qK0vVl0pvYtAbKxIt91AFeu7xG27E8B7Dk4GsZLuzLsWtRemvCVNsqhGSz5
	 e/69GQsQ6IyMV7SchemDlLFPQgokODvCxCLyUe/nz+BYF28/D5YPTZQDHzfp+sk40rpIM
	 XpIgW+sdS96ysJcAQt55rhfBbvHWz0NGhQnSecTZAcv6SByI4A8aroRbUZGuXbTiLkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lTT3Xlgm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.66
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011066.outbound.protection.outlook.com [40.107.208.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD11606A32F
	for <patches@lists.linux.dev>; Sun, 13 Dec 2026 19:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD11606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lTT3Xlgm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oOvrIQ9FJnG6bR9EqAj1f59/Vd7kWXv40bForqhnCdk6z39gEB4J5y8WzZQIUn9LhRa9FG637CFs0S42q0WQh+hE9B0hxSpHgQF2gv57KN2ZR6Ox59PWutjP54RpkPYl/enudq2RBaliSyJaEaNhKC+AfUZvOWZvkIe1AnSvlyXfqQqINuLGZHuD3mCaZnECE0dAYLBPFXmXBW4l0R/0nLnIkNVZw/HaSKGtfCvrJbiErTB/MBU2ARKjjVevW8WAQlaW+Z0UYEFk25y+dzWlmxW0nZhRkguwWZa9bOmsuiyAnrF3fbsHzO7tt9xYue2E7iwk2osiIRPGzbRROlg5tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4dYtJGH2NULBuFYqWOow4KLy35zeqyDr8hjpYMZE2Gc=;
 b=m6mEp3w4Rju1KH5bM/84UNu16X7W7pBXVnQH3YozmuE9WNcpeipuhmeucpVJfibopGu+q2yLPiqpRTzDCxe9Db02DI7koNWD2nMvPRe8TvpSMRlfOnDsVqkjPgNQqKjATBHdhc2+meIRMcQVjkP8C2ikdh83MRq+vIP/OW8FrYSh5iIet7+QDrblkX+GlTTRP5LpfULFncjZqOA0BIVEmkOOx5wS6VMB6ybSn7Cg8QvaT1AIo/ZFW0J/sofI5hp7AHeMKHCmTm8WbCIPMuZu1Pb+lPKTCjoqEaSjBJ95rDRkxCjX1989FCev/dbTWUJg/RMqAnrVUO67qxaGGw0NKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4dYtJGH2NULBuFYqWOow4KLy35zeqyDr8hjpYMZE2Gc=;
 b=lTT3Xlgmx00hi0Ic45ywTVapIjhlVGCCc7iulDlP9RgPkmMZWi95D4k/PWDe5BK/f2jXjltUx4xanEV6fhZySOuhSLathKMYZDlc2otE1uNM+gEEJzeNiE9rjKkl99MZxmwQ/3RAeoky9hxZbJTAaoxBnSbXZiqvawMkIKMZn09np/EDAiDcceqf3/ELSeXB+7JVdYeqa8wRZcxS3INWbwLQAurFE6DfWRt4WXfVxToK54i6ACI4aXe2Iqb2cdxUt0YsTxSjBv4FovDcFHP4SGlwnmXSCFLUbmKC4nzHra8wnvJJb5/6qbCq9NKYgIeHT8JwwX+NUMc06nfxkVuyjQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS4PR12MB033229.namprd12.prod.outlook.com (2603:10b6:8:50c::24)
 by IA0PR12MB8277.namprd12.prod.outlook.com (2603:10b6:208:3de::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 19:30:02 +0000
Received: from DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0]) by DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0%4]) with mapi id 15.21.0709.005; Sun, 13 Dec 2026
 19:30:01 +0000
Message-ID: <8948e8bf-1e72-4dd9-a099-d8164a224ccc@nvidia.com>
Date: Sun, 13 Dec 2026 11:29:59 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] fork,arm,x86,fs/resctrl: Fix stale resource group
 assignment vs copy_process()
To: Reinette Chatre <reinette.chatre@intel.com>, kees@kernel.org,
 mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, david@kernel.org, ljs@kernel.org,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, surenb@google.com,
 mhocko@suse.com, tony.luck@intel.com, ben.horgan@arm.com, bp@alien8.de,
 tglx@linutronix.de, Dave Hansen <dave.hansen@linux.intel.com>,
 Dave.Martin@arm.com, james.morse@arm.com, babu.moger@amd.com,
 fustini@kernel.org, jedrzej.wasiukiewicz@intel.com
Cc: peternewman@google.com, yu.c.chen@intel.com, x86@kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, patches@lists.linux.dev
References: <cover.1796411500.git.reinette.chatre@intel.com>
 <a157cbf2e2db3ef6a1d81e99395845b4c96681b7.1796411500.git.reinette.chatre@intel.com>
 <2b83a2c2-4814-4d9b-bc9d-54b43faaacba@nvidia.com>
 <fdf15675-5042-44ca-a964-ad1cca07f6f6@intel.com>
Content-Language: en-US
From: Fenghua Yu <fenghuay@nvidia.com>
In-Reply-To: <fdf15675-5042-44ca-a964-ad1cca07f6f6@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY1P220CA0049.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59e::15) To DS4PR12MB033229.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PR12MB033229:EE_|IA0PR12MB8277:EE_
X-MS-Office365-Filtering-Correlation-Id: 66a73dd7-c503-4c83-9f42-08df594f7b63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|366016|18002099003|22082099003|921020|10067099003|261026121527099003|261009223027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	cSl8zAmbaK37WIwJgBPylTPlgKoxxa/cidVNHT08zwdbfZTjSWPBtKoS8dWP/8PiuYfu4V3ExWMHswccPfP4XmmmpTHoPAJVErLky1LqKJ/YWTapPtCGArZa78eOzezcGTPIwWBwLQtXWqmGguGC0+LFMpjjpMjhzvBNx72IowzbKqMbNNXtM23HcOP+vRV8Bz8Ty8C/gcaAb2CO00QNeHWCHg3Q/OrcVmhSnpqbIPamLSEMZMtVgK7gmnl555W25tj746OZD+OMv0PsH3dphP7koEadsCP1kk77R6o3iPyzLdfGkUjg20Y1OpGp2KVcDbNgEbJkogRKsiy5koczDnK46Veel/sFy9VJlo6iamEicE3/ycA1LrrX5lyMOY5CuDY8KwL3cloo+NYnD/dfHUJzECrM0QzvtgZ2NDfFd3/dl/Hpuy/o4uOHTv4cCOYFUyM8oulVWHJvo10ALcHypiaSFAHy2N1dGGQ7Rf2siIIEsBn2K7QMb/ogd2NQYxjyoJ5hCAkdCzxdW6yYx3geTtIp6Y0h4EZsfHWNFYdDxqI/6o1kr9BMO1Y0WxGUZcK2UCj3Bt9jTn7V5/247LPdGRq/JDIkF1SvdWaBfCsFN9ENDArbaF28omCZPpzZ6KF6ifaUJryn2l5TnqUO2SMBrS7hz2EYin8QOr3P00wsI7ySNEpCo0lChoBsQzc8lPr1l0jhfT+8wptEmosMhgEgqg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB033229.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(366016)(18002099003)(22082099003)(921020)(10067099003)(261026121527099003)(261009223027099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cEQyNU93VTM4a2lwb1kxNHowbFVSTk9Udi9GZVRmKy9wcmhzdlZCaGlWbWJZ?=
 =?utf-8?B?dFZibHBsWStoNXdmeERaY3phdGNoMW9pRHdVYXdGUGhRVzErSy9RTWVVTHBJ?=
 =?utf-8?B?MitMU2xIaVJYb3hDeU4vT0NETzVudGRXUkFiclRuN2FVMkNmVVdoQVgvSEhV?=
 =?utf-8?B?cFAza3prdEtPb0FUYW1XUHc3Vkp5SDBoVHk0SlFJclc0K2JQMVBlQUxyOC9K?=
 =?utf-8?B?UVlTZ01obDFWZmxtZEZWL0ZMUExJSE5YSVlhT2k3eWJKYy9xYnl6azVLMnZW?=
 =?utf-8?B?ZzlXZld0SE5ubUJscncvQStsWFhjNWlscFcwQkRybEdiQUJtV2tMRnJHYmdV?=
 =?utf-8?B?QnR0TnBKT0JmZDEvenJtWWd1WVl3ZnNQNjdJMjZ4YnlZMDUra0hwSjU3bzZm?=
 =?utf-8?B?TUoxWmpnMVQ3Yk0vSC9NanJNNnZEc0ZvZVVnZlpTZWozMWczNWkzNFJaTFg3?=
 =?utf-8?B?Z0ZqLzZ5dHZwYVZxQ01rdG80VnJxNHZZbUcvbWR2cjArZ2VNTytxeGhhVXdX?=
 =?utf-8?B?bjNkQnZUMDY4OVdBd3pTaEU2MmlTWDU2ZmI3QkljblR1d1FzZ1pLRjRiL1I1?=
 =?utf-8?B?dTFBbXJ2WHllR25MaE1xaGNXUVRLVTd1dE1GRVErME1Sazd4NG03T0Y3QzI3?=
 =?utf-8?B?ei9TbnlzeWtXTHh2Tm14U2ozSkVmMmt6emJMZktTeFRjZ2lYUWt5UGk1SW9l?=
 =?utf-8?B?QzBhVFFGUmFnMEZoQjVSZGxvUGtLaWEzblMxb1IzSFZIVlNZMTVBbTIwQnhi?=
 =?utf-8?B?L0J4YmVVR2laLzVHVVAydG5OejB2OHNBWDN4dWRQaFl1UkhISGlyTEcvUWVL?=
 =?utf-8?B?SmM3czM5YlNHN1hwaU85dDNPMDdXcERmL0s4Ui9WVjM2ZElMYkZhMEsweDZO?=
 =?utf-8?B?MGljR3pDaEM2RmlSZUpiVWZaUHdYZnRkTjN2WkVabTAyTUhpWmFVSVNYdFl2?=
 =?utf-8?B?ZE1XU3J1aDFsVFBGNFpncFF1eis2U2sxN2NhM2F2QUpvTjZBRkEwT1JnL1RX?=
 =?utf-8?B?dTVGNHkxNmpwVmJ3RjdTaEtVR3hqR2d2NitaVDVEeHV0ZTRtK3JyQ1ZJWldV?=
 =?utf-8?B?TFowTUZOeHkxTWp6WFFmTVJrd25QclliOXVzMm5MY2x4NDdJaHBsU1BEWmp1?=
 =?utf-8?B?ekpLY1NHN1psdHF0Z04vV0R6UEgyWGVISUJ0b1VkYkFMZG5uUCtVZUZkNVU2?=
 =?utf-8?B?T0FXM014dlpJcytYZDJSdXdZMWpyU2wwdEtyMDllM3UvbERWbFNLTHl6ajdU?=
 =?utf-8?B?K0lEQUtrS0RpQ1dYQUQrRFpYTXVncFJ0KzN5Slk1RlNjdFBEbWVsZG9iWnE1?=
 =?utf-8?B?UDZNUE1paXh2Um81MCtJdHJNalV1UmxVUklGVnphODZjam5mVmpYMVduS0dK?=
 =?utf-8?B?aFJ4cWhUSTF5Yms4RFJ0Q1M3TGkvS1dZZHBDL3NwV05LQmVCKzZPaDgxQmVz?=
 =?utf-8?B?eUJSdHlQaGRtVkZjWVhnc0ZpcnB0eEpDZEZNNTZmMVVidGJ0MjRuV0xDbHhZ?=
 =?utf-8?B?Zk9Wajl4Z0hjRG5BZ2Zxc0pyVWNtQUZrQ0xPeGxLKzVNVktqNWg4TEkxeGRF?=
 =?utf-8?B?OEVQY0RTcWlIajJUditjek9kYnBueGtCaHYvdUozVVRveXd6N25oM2o1UWZZ?=
 =?utf-8?B?Zi9SMzZLMFZ1UkFWYXBpYXZxSGJUa3JJbHh0bEtCZkE4Y2RlL2liYnBYZ3Jk?=
 =?utf-8?B?TjVtaVVPcEN2Rk1abkhrWVZFY21hRlJ5SnZYV2RzVC9WOG9UUCtNZWhEWXFn?=
 =?utf-8?B?T25NZGVHK2lZdk4yaTFlT1czQ0J6M240REdYU1FPaytseG1RS0RrNFY1eVhm?=
 =?utf-8?B?Z1hpbXdnNUpDc3BaTzd5dUlKbEYrS2VYWXRwNTJmeW1YVmtDVVo1d0xGbzJS?=
 =?utf-8?B?U0JyZ1AyS1FramNBV1RpMVJuZW12c3lIdlJzMjFteXFXNVMzanhTV09GL0FN?=
 =?utf-8?B?ZVNsRXZpU1hjYncyOGc4YmFhRmE3aFowNmJKK3ErQTNvVERUUUlNTEhTeDhy?=
 =?utf-8?B?dWxNUmozUUkxRmNzRjZSV0ZmbkxhMmRZeFI1eXRNeFZGb010MFFxZFU5RmxI?=
 =?utf-8?B?Wms3enRiMjdYemJSZi85eS9ESDVwZE9YQmMxN2NNaDdTd1d6Zld1dEdreWI0?=
 =?utf-8?B?cUdORzd1SkFJY0RQSmpPK0VWNGVVQXVGdVNGYmZ4V0hRVU5nQ1Y1T2Q5SVRE?=
 =?utf-8?B?T0JMbmlSa21CS3VFOEt1djEzTTdMdHEyTXpLL2t6cVd0Z0JsUnVtTDh2YW5l?=
 =?utf-8?B?MklLNS9jRXNYVUNLVDNwcG1hWlVlbTFuWkFEMFAwNlp2dTdTNzNjNkdNRXNv?=
 =?utf-8?B?Qnk3dW5lSlBtNUNrSHplWDNFblNXL3pGNVhUTzcvZTZjZU1PRExzUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 66a73dd7-c503-4c83-9f42-08df594f7b63
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB033229.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 19:30:01.8718
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x31Gkk9+5Wc1XBR1RHHnTPrSHnUVj4m2NTQdiL36DDaBiDCMba2QzBikStEXX4eBSaNOOKPpkyvf8qPecmeyPA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8277

Hi, Reinette,

On 12/10/26 15:43, Reinette Chatre wrote:
> Hi Fenghua,
> 
> Thank you very much for taking a look.
> 
> On 12/10/26 2:00 PM, Fenghua Yu wrote:
>>> diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
>>> index 8f6edcdcfd87..199ca9af0089 100644
>>> --- a/arch/x86/include/asm/resctrl.h
>>> +++ b/arch/x86/include/asm/resctrl.h
>>> @@ -153,6 +153,13 @@ static inline void resctrl_arch_set_closid_rmid(struct task_struct *tsk,
>>>        WRITE_ONCE(tsk->rmid, rmid);
>>>    }
>>>    +static inline void resctrl_arch_copy_closid_rmid(struct task_struct *dst,
>>> +                         struct task_struct *src)
>>> +{
>>> +    WRITE_ONCE(dst->closid, READ_ONCE(src->closid));
>>> +    WRITE_ONCE(dst->rmid, READ_ONCE(src->rmid));
>> Is there a reason not to call resctrl_arch_set_closid_rmid() here?
>>      resctrl_arch_set_closid_rmid(dst, READ_ONCE(src->closid),
>>                       READ_ONCE(src->rmid));
>>
> I find that making it clear that this is a direct copy makes the code easier
> to follow while preparing it for a smooth transition to the x86 conversion
> to an u64 used for storing the CLOSID and RMID within struct task_struct.
> 
> The direct copy is easier to read because it does not mix the "assign this
> group to a task" and "fork-time copy" semantics. Avoiding this coupling
> prevents any changes to "assign this group to a task" (tracepoints, accounting,
> any checks) from being inherited by the fork flow.
> Another way the x86 direct copy makes the code easier to read is that x86 calling
> resctrl_arch_set_closid_rmid() while MPAM continues doing a direct copy makes
> one look like an oversight.
> 
> When looking ahead at the planned conversion to u64 the copy code becomes
> a single:
> 	WRITE_ONCE(dst->closid_rmid, READ_ONCE(src->closid_rmid))
> Cycling the copy code through the setter would result in an unnecessary
> split and recombine.
> 
> The only functional change between the two solutions is that the suggestion
> performs both loads before either store while the current implementation alternates
> load and store. That does not matter since the destination is unreachable
> and the source is ensured to be consistent via tasklist_lock.
> 
> Reinette

This makes sense.

Tested-by: Fenghua Yu <fenghuay@nvidia.com>
Reviewed-by: Fenghua Yu <fenghuay@nvidia.com>

Thanks.

-Fenghua
