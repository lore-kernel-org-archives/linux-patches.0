Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797375048;
	b=MgVyfIvWq+kCVoF0p9PE4Cykb2lwWVKOIGc2bAo0Jc/Uv0GpO5cI5rRY7LQkCT7eXv59
	 mWgVsLpcUn3uYWfMBnmB8OwvHuRqy3KlevAGbVGV6fhDuCDvsYXPPSE2ZPSkrTpvVMNd1
	 dW8OrDiYzs+267fYfNILWFSLYXHxD/grnX+IvES9MAe6NAyNYSBK9KoHvDacl525woLk2
	 XFtvy1284tpu2iUoPTGrCAyW0d9/Naecipp/nBm3g0jo3Q9X3LYkc8I+PB+cgl17by5EL
	 i9AXkP5+AwxNhyVZQWBLD3IIlXQmJKsHEYdY21z+7p47C6/7toA0rJcLAUktICVW/BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375048;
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
	bh=1GZubH9CFFsDNGmtcTbmV3YqxRolVGQUOvjQa0dPM4s=;
	b=12GbiLKKTfzxUjF2dtHDK/Y/mQdLXK4kVDrqUNlOOtW7fnI+k2vaN315MLE4kqFqYee0
	 TMtSMsTisKaqnpFrepN1arLOYKeAvQmEXDkCSdn3qGoYz2StdUfGCxYuQo8nsBPbffwsX
	 mkm0wT1VRPTCAydexX7BK/IxR3IH5SNfLJxs7gEjd5wNh2IQzAXMawpHM2FoGU/7Z0fwC
	 STobn/csivd1FQzQoD08LcKv/U9vgaE3TJqtj6bAEJ+j6dokqjeImQPMmNGwUCHIOyHsx
	 2usHUZiaX9JQ4XIQFWW564YaMjYMvepf7xwZMDsHJVsRTjR4wJetamHgS1BOxCR8HYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=P+Y56zJc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.58
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012058.outbound.protection.outlook.com [40.107.200.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9866E606A31F
	for <patches@lists.linux.dev>; Tue, 15 Dec 2026 22:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9866E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=P+Y56zJc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GRg01yI7lMJV+yn+vTkoC+S4p+N9UxfDDXqCPpAqA+hZOZCA3KCd2lbXO8NdszeG8778Qa3Iouzr1z4KnPpUXHjk5w4meG5LL9hBXmhC6g409yS22NyyhsTIFIdc5bQixzR3eaj1ETbvzucTH/qYXW1rDisoEiQtW1mCHh5bJOjDFPVujU3sm00e5ko6C6c1S1TsbZ6LquR38NnVqE+MejtwnJIZvNpF+nliiZvQvMo7ECeXdV/zy9Ew6CgyWQ6LxQ6mQBdDZBk1YHjjGp6UnTUHYoHt6zdBhEdW8Wp86MkgVpxCfxuQcqOb5FGhZOdV4KQ6ANE5eCgw7vT0UBnSgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1GZubH9CFFsDNGmtcTbmV3YqxRolVGQUOvjQa0dPM4s=;
 b=BMJLxO4ycV2e04JWpWMAJHIeB/BP9Vt++KWZlkHvCuPsrIXwCEcKv5M2zSyz32w85uslHe+7cqxrNs57pRWiN73KRy1rt53pejVEZSCfouFDTt8FJtR+8edxIjRcewX8jt1uG0OO0eY46hk1n+MDkRG8lo3l50Di82PJZwWWVYLXLXMV0QZgm6eRv41w7iTfky1pgrRJzGRtDa2MWX0KPImC552vUtVppw5t+HF56yGCneBTQbobrwfpoo/qxN4Ag48GzhRHgo4Klqp11qu6cHkAcmQQZ0hwV+VzGmwdbYI/kznIp+A3neAP/bXzFhCvdK+fC78ehHgtBP13kwgAKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1GZubH9CFFsDNGmtcTbmV3YqxRolVGQUOvjQa0dPM4s=;
 b=P+Y56zJcz013CaLJMQ5FQ/t3Qh7+n3JAIZD9prmYxBXQRcCzasmxBBtYXI8QNsUJbHXIjrel6DGE2Kx8o4Kh1t3feMVq1JVetIaPwOQNMKj4GQQ5/m/Djl6YcKmbuv9wqHzyKWxxYS8IHjIMZCT+aGX+1Z0bwNSOuIsNbGtxlG8aQNz6nsuLmLBnQRxKes4HY2R9wGXPtcBz+ig4UQcG+HlhrCbrcxOTY96awYhtrT2SQPNM3NwSR2WoC7pXQAzMUQd9sdZSPRA3GrXF6sYfz0Wd0fsKOGkRxMwru3HjZgecVSijbcHCzk9kaOOMHeHPd1Y9rMdqlU1+lJq3o1VQPQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS4PR12MB033229.namprd12.prod.outlook.com (2603:10b6:8:50c::24)
 by IA1PR12MB9064.namprd12.prod.outlook.com (2603:10b6:208:3a8::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Tue, 15 Dec
 2026 22:50:35 +0000
Received: from DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0]) by DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0%4]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 22:50:35 +0000
Message-ID: <34c2d296-3367-46ad-956d-03000bf03a96@nvidia.com>
Date: Tue, 15 Dec 2026 14:50:33 -0800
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
 tglx@linutronix.de, dave.hansen@linux.intel.com, Dave.Martin@arm.com,
 james.morse@arm.com, babu.moger@amd.com, fustini@kernel.org,
 jedrzej.wasiukiewicz@intel.com
Cc: peternewman@google.com, yu.c.chen@intel.com, x86@kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, patches@lists.linux.dev
References: <cover.1796411500.git.reinette.chatre@intel.com>
 <a157cbf2e2db3ef6a1d81e99395845b4c96681b7.1796411500.git.reinette.chatre@intel.com>
Content-Language: en-US
From: Fenghua Yu <fenghuay@nvidia.com>
In-Reply-To: <a157cbf2e2db3ef6a1d81e99395845b4c96681b7.1796411500.git.reinette.chatre@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0079.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::24) To DS4PR12MB033229.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PR12MB033229:EE_|IA1PR12MB9064:EE_
X-MS-Office365-Filtering-Correlation-Id: ca0cb2c7-08e3-4a55-a01b-08df5afdd4d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|18002099003|22082099003|6133799003|921020|56012099006|3023799007|11063799006|4143699003|10067099003|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	yS6idsIKm++2Ppbv+24ZRwomBNbVNYsLS6usgq3GFEFNTCOsPM7mGd56wg9sHdu1179qzdrzaYzSeJIdUFS+6idFONzQj8zY/FfKpYPLYfjG5TM12JrHoMoBZx35P5rE2fFHOIuz0h17cDl3bvSZv3/UFzY3+/DpWH10PnOMGmv+z81gyXP8spTapeMJFKFnTdMqgLjgiGQ/YfCc4GWyl+nXGREzst8YLIudCtzqDl7KYs+UNF6QUiij+qgmuOx+UppAqT2KWeCwkhMzM1nFDF31VIatKNJwXZPY4JJ7K668ybhIrabDRXf/Q0wAFm81EjVhxwtjgBZ44zhyEaJ2KNTBHAwPDqqBBVlFToLv+qKTOC6zkZzGAEbYbIvywOAJAgLz2kv7UBzyxmBs9oIUFkBZAuREh2Tb+XKsjQXgkziLW6dVkTtIpWT/QsRw2bjcFfA+ob/+IeTct67vzw5RM82ajbl3UZ1TPfezBLWGpoJfkljPw0kLoIR/YRpGav7C3ta6gOdQbfCUvpzdrDBose2Xqe2Mca5LRsQutUne4EDRG4JaR1R5jyUEoiPKDzN79NMxu2XgB300in790lLj8oWKsj7+6qVS0AzL43pIA3z9dSvrc6xZ0bmb7vDnFFvWe1/MXZ9TUtACcFNp5MF3V0+L9WvAAG0P8ffpjH9whLzEM6wcUW9tMDPvraK1L6JIrdf8sQlJreSD41dXS9BduA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB033229.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(18002099003)(22082099003)(6133799003)(921020)(56012099006)(3023799007)(11063799006)(4143699003)(10067099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b3dZOWJ5VWxSNXN6SWVRWC9OcHhNU1BmQkVKWEtlb1dMVEVsUTd5c2dxbHJa?=
 =?utf-8?B?L01iK2s4UDdacTRiVDJvUHNlTEowZnpCTk50L284b3RVWU5HbUVkbXkweWFM?=
 =?utf-8?B?UlkwZXFpZTQvWTZXVXRhNDYxRGwxNVJpcTNnTjZBVEN2Sm9GV0d6OHB3K1Y5?=
 =?utf-8?B?MnZpZTBBSUx5REhoQmFWS3diTFc5NVN2ZzByZStIRy9sVXhuTlpvWStMSGxu?=
 =?utf-8?B?dm1SajV2M0t0bVBCbStmdE80VzZsKzA3blVwUi9yRkdNenYrUFVoREw3STJR?=
 =?utf-8?B?TTlNUnpnbVU4cWpYbUExeFJENEoxRE5HYmozS0graktGTVFOa01PNlFVcW1n?=
 =?utf-8?B?UE1WY3hzNVBWZlJqb2lIci9RZWVnc28yT2VpOWE5QzNIM2RTMHRYMHp1NFJ5?=
 =?utf-8?B?YVZaZVBjaXZtVUNqR2Uzc3drUU5OeUcwMmNXRVdsbXZXNFBtbVA0di9SUFFl?=
 =?utf-8?B?aEZaSXJIS2F1SUYxRzBGQ25BYlp1Rlhhd1NlQ1Fmc1hPeExqMm53bEY2Z05h?=
 =?utf-8?B?V3QySlR3Vk04QVdGZEdGQUNuSVVjMlEwRDNyTVFkYmtnMFA2aFpTdDVJMDhj?=
 =?utf-8?B?bzFlNG92ZVpoTTZJNEZVdUR2UStiUG1BVnVlQ3BybENRZzNCUVlPZ3RWZkxW?=
 =?utf-8?B?TGUzRUlSS091RU9ZOHNUTzVPblZ6VXdaWEw0dmVjMWdJSmxmaEl6QU0vZnpQ?=
 =?utf-8?B?UTA0R3UyVFJ2cWpVRkppY2dRWEsvVlJtZXczeWszY2tCZUJuWWtCU0tBVHNU?=
 =?utf-8?B?WjRab3JGbUNFOE9uRkNoZHhvakdsTUVsaWM1KytsMkp2VytBVmUzR055OHE0?=
 =?utf-8?B?cGxxbkUxckVQY1hCY1poUzg3Z2UzTjFaUmkzRUUzM0VkdVNkajU1alpzcEFL?=
 =?utf-8?B?KzR3bW1TNE5JS21MVjR3aVZaa0ZhdjdrazRLZVRZbUFJU0dXMCtyV09nWW1l?=
 =?utf-8?B?MTY3WFd5YzFvOGsvVGxyOGcxUkdTZjkwTkZuR1M0Q1J2bHZtYURKQk9TTEg4?=
 =?utf-8?B?OUVvdnExT1MxeGFIc0VrcGNLV2lRQjF5TCtKOG1LSmZCaVJGa0loNnhJdi9l?=
 =?utf-8?B?RDA1SmUvOFJLYmNUL1Z2d0hYb1FLS3BWcGVxaUt5SHF2RFRXQmk5b1Z0MWpl?=
 =?utf-8?B?YTNUYkcxcGJBNlZuOE44K3pmSHVkVHQ5U3YyazdKRG51QTZHTWUyL0ZIeGx0?=
 =?utf-8?B?a0FzcXdvUHI2ZURuZFVKTUJhTiszZU5DQUtvMG85K3RpMkxWZDUzLy80RUJO?=
 =?utf-8?B?NVd4RFlabVdEQjVBcWV0N2pvU0FyYmhabDFPYUZRVUk0WEtiZzhRQmZDOVFp?=
 =?utf-8?B?ekk1RkVYUk5TZWpLRDJhVWxvN1dKMUtDRGJIaDZqc0c0RVdjcEJHWEorbkp2?=
 =?utf-8?B?K1hWTjdqY3lteUVVdGQ1dDhTNFo1UDFYemhnQnBFRXRkTnNEb1NIRWlSZ1dL?=
 =?utf-8?B?bUVLUnBnci9GQ1BIb0FQOG9nWTltUE1jMDFEN0V5b0c0N3Q4YzA5UnR2ZS9M?=
 =?utf-8?B?MkJwTWxjb3hUd0kwcFFIaXl4VnBrajY4T0p0MzBiN1RhdWRDQ2RyT0VmYzZZ?=
 =?utf-8?B?eGZ1c3d0YnRLNHB5U0pBN09zblNTblRhSnZhZ1Z2cU1ZR0o0TExrRkZnRlNa?=
 =?utf-8?B?OVNyM0VxcHY5dEdiaUNqZzBFZGVSNXdGb3lWOEdTTXhaV3ZlZk5rTkFyeEJI?=
 =?utf-8?B?OVhLNUtwK3FpWFBzMGgvcFZVYkZ5S2NCTWx5MW1OMitJZHhnZGxDRjMwbmZt?=
 =?utf-8?B?bWRWTll5bmdCd1hnTXdNZmI0czBENzk3cWdXMmN6U2NZNjA5dDhFZ1R2M2ZG?=
 =?utf-8?B?MCtUUXFlSGxaRG8wKzVQVEJEdlNsak5GMWxKZ2Q4ZnVXRWxsOWZCaDlyN3p0?=
 =?utf-8?B?OXoybVFxT2pocmtWU0U1RCsvb0tmaGI2bWFXZjBtdUR2dGUrWHgzd2tyYW1Q?=
 =?utf-8?B?ZnJoenY5cTZnSVJXcHpjNGdMRnF0SHNzUHNxY0pubkw4TEE3bmRnSVh0dndT?=
 =?utf-8?B?QnFuTVpKK21rQUlKVGVrM0N4aXdnYXVlWFVJU3pMNVhmdlBtcnJkbjZjN0VN?=
 =?utf-8?B?K1VRc0YzL3krOTVRaExlS0R6VU5QOVBuL2I5NVRKVFl2R0dsV1dTVVZuQVY0?=
 =?utf-8?B?MTdiQjRzOHBtWjA1aFZYL2Z6WFRSbEMydFU2TU1mYkpPbmFibGlsWUxHRzdU?=
 =?utf-8?B?UDQrSXlrZmpvR3c0TWt0cnhyTGMvQU1PTk1xVEg4VnoxZGdxeExRcjBXMXcx?=
 =?utf-8?B?V2Q0bGQ3cGRlZitHcW93eHliaXJlVmNoWFpFTi9QeGNOUmRXdnpnWGp4Ylhj?=
 =?utf-8?B?VUIwQjhwVmxOZzNPSXhQaStWVlBJclR1MkhxRldjclM0ZER2N2Fzdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ca0cb2c7-08e3-4a55-a01b-08df5afdd4d8
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB033229.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 22:50:35.5362
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pJ7EwviFiN7Rj+P4cfgUspR2dGeBGGnTB5sJmyA1KmxbB6NqjV8dWyDbbYxVApgeSl7YcZ2cQTd8nIOF+Dpwpw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB9064

Hi, Reinette,

On 12/4/26 11:15, Reinette Chatre wrote:
> During fork a task's CLOSID and RMID are copied into the new task by
> dup_task_struct(), early in copy_process() without holding tasklist_lock
> or any lock that resctrl takes. The new task becomes visible to a walk of
> the task list later in copy_process(), after it is linked onto the task
> list while the tasklist_lock is held for write.
> 
> Removing a resource group moves all of its tasks to another group by
> walking the task list while holding the tasklist_lock for read, and then
> frees the CLOSID and RMID of the removed group. A task that copies its
> parent's CLOSID and RMID before the walk reaches the parent is missed by
> the walk: it is not on the task list yet, and it cannot get there while
> the walk holds the tasklist_lock. By the time it is added to the task list
> the CLOSID and RMID it was initialized with have been freed.
> 
>      CPU0                                CPU1
>      ====                                ====
> 
>    fork()
>      copy_process()
>        dup_task_struct()
>          /*
>           * New task inherits the
>           * parent's CLOSID and RMID.
>           */
>                                      rdtgroup_rmdir_{ctrl,mon}()
>                                        rdt_move_group_tasks()
>                                          read_lock(&tasklist_lock)
>                                          for_each_process_thread()
>                                            /*
>                                             * Parent is moved out of
>                                             * the group. New task is
>                                             * not on the task list
>                                             * and is not moved.
>                                             */
>        write_lock_irq(&tasklist_lock)
>          /* Waits for the walk. */
>                                          read_unlock(&tasklist_lock)
>        /* Lock acquired. */
>        list_add_tail_rcu(&p->tasks, ...)
>        write_unlock_irq(&tasklist_lock)
>                                        free_rmid()
>                                        closid_free() /* ctrl only */
> 
>      New task and every task it creates use the freed CLOSID and RMID.
>      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> 
> The new task and every task it goes on to create keep using a CLOSID
> and RMID that resctrl believes are unused. Once those identifiers are
> handed to a resource group created later, the strays appear in that
> group's tasks file, their memory accesses are counted in its monitoring
> data, and they are subject to its allocation policy, while the group
> intended for them does not control or monitor them.
> 
> Introduce resctrl_copy_process() to copy the parent's CLOSID and RMID
> into the new task from copy_process(), while the tasklist_lock is held
> for write. The walk holds the same lock for read for its full duration,
> so the new task is either already on the task list and assigned by the
> walk, or the copy happens after the walk completed and observes the
> parent's new resource group.
> 
> resctrl_copy_process() reads two values that some architectures store
> separately. __rdtgroup_move_task() assigns them with two stores while
> holding only rdtgroup_mutex, which resctrl_copy_process() cannot take,
> so those reads can fall between the two stores and leave the new task
> with the CLOSID of one resource group and the RMID of another. Assign
> them from __rdtgroup_move_task() while holding tasklist_lock for read
> as well, so that resctrl_copy_process() observes both as intended.
> 
> Add an architecture call to perform the copy because CLOSID and RMID are
> stored per architecture and cannot be read and written as independent
> values on all of them.
> 
> Fixes: f3cbeacaa06e ("x86/intel_rdt/cqm: Add rmdir support")
> Reported-by: Jedrzej Wasiukiewicz <jedrzej.wasiukiewicz@intel.com>
> Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>
> Tested-by: Chen Yu <yu.c.chen@intel.com>
> ---
> Changes since RFC:
> - Make the MPAM resctrl_arch_copy_closid_rmid() a static inline in
>    include/linux/arm_mpam.h instead of an out-of-line function in
>    drivers/resctrl/mpam_resctrl.c. (Ben)
> - Drop the note to MPAM maintainers.
> - Add Chenyu's Tested-by tag.
> ---
>   arch/arm64/include/asm/mpam.h  |  6 ++++++
>   arch/x86/include/asm/resctrl.h |  7 +++++++
>   fs/resctrl/rdtgroup.c          | 21 +++++++++++++++++++++
>   include/linux/arm_mpam.h       |  8 ++++++++
>   include/linux/resctrl.h        | 28 ++++++++++++++++++++++++++++
>   kernel/fork.c                  |  3 +++
>   6 files changed, 73 insertions(+)
> 
> diff --git a/arch/arm64/include/asm/mpam.h b/arch/arm64/include/asm/mpam.h
> index 05aa71200f61..65b4677bd6fe 100644
> --- a/arch/arm64/include/asm/mpam.h
> +++ b/arch/arm64/include/asm/mpam.h
> @@ -62,6 +62,12 @@ static inline void mpam_set_task_partid_pmg(struct task_struct *tsk,
>   	WRITE_ONCE(task_thread_info(tsk)->mpam_partid_pmg, regval);
>   }
>   
> +static inline void mpam_copy_task_partid_pmg(struct task_struct *dst,
> +					     struct task_struct *src)
> +{
> +	WRITE_ONCE(task_thread_info(dst)->mpam_partid_pmg, mpam_get_regval(src));
> +}
> +
>   static inline void mpam_thread_switch(struct task_struct *tsk)
>   {
>   	u64 oldregval;
> diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
> index 8f6edcdcfd87..199ca9af0089 100644
> --- a/arch/x86/include/asm/resctrl.h
> +++ b/arch/x86/include/asm/resctrl.h
> @@ -153,6 +153,13 @@ static inline void resctrl_arch_set_closid_rmid(struct task_struct *tsk,
>   	WRITE_ONCE(tsk->rmid, rmid);
>   }
>   
> +static inline void resctrl_arch_copy_closid_rmid(struct task_struct *dst,
> +						 struct task_struct *src)
> +{
> +	WRITE_ONCE(dst->closid, READ_ONCE(src->closid));
> +	WRITE_ONCE(dst->rmid, READ_ONCE(src->rmid));
> +}
> +
>   static inline bool resctrl_arch_match_closid(struct task_struct *tsk, u32 closid)
>   {
>   	return READ_ONCE(tsk->closid) == closid;
> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index 57ab090072c2..ebf780fc5fe9 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -657,12 +657,28 @@ static int __rdtgroup_move_task(struct task_struct *tsk,
>   		return -EINVAL;
>   	}
>   
> +	/*
> +	 * Hold tasklist_lock for read so that resctrl_copy_process(), which
> +	 * holds it for write, cannot read the CLOSID and the RMID of @tsk
> +	 * while only one of the two has been updated.
> +	 *
> +	 * Hold tasklist_lock just for the @tsk update. A CPU running @tsk
> +	 * keeps using the CLOSID and RMID that resctrl_arch_sched_in()
> +	 * applied when @tsk was last scheduled in, so
> +	 * update_task_closid_rmid() below has to interrupt that CPU for the
> +	 * new resource group to take effect. Leave that until after
> +	 * tasklist_lock has been dropped: a CPU waiting for tasklist_lock
> +	 * for write waits with interrupts disabled, and @tsk's CPU is the
> +	 * one that may be waiting, because @tsk may be forking.
> +	 */
> +	read_lock(&tasklist_lock);
>   	if (rdtgrp->type == RDTMON_GROUP)
>   		resctrl_arch_set_closid_rmid(tsk, rdtgrp->mon.parent->closid,
>   					     rdtgrp->mon.rmid);
>   	else
>   		resctrl_arch_set_closid_rmid(tsk, rdtgrp->closid,
>   					     rdtgrp->mon.rmid);
> +	read_unlock(&tasklist_lock);
>   
>   	/*
>   	 * Ensure the task's closid and rmid are written before determining if
> @@ -2959,6 +2975,11 @@ static void schemata_list_destroy(void)
>    * If @mask is not NULL the cpus on which moved tasks are running are set
>    * in that mask so the update smp function call is restricted to affected
>    * cpus.
> + *
> + * Tasks created while this walks the task list are handled by
> + * resctrl_copy_process(), which tasklist_lock serializes against this walk.
> + * A new task is either visible to the walk and moved with the others, or
> + * resctrl_copy_process() assigns it after the walk completes.
>    */
>   static void rdt_move_group_tasks(struct rdtgroup *from, struct rdtgroup *to,
>   				 struct cpumask *mask)
> diff --git a/include/linux/arm_mpam.h b/include/linux/arm_mpam.h
> index 002f56e15362..8b6fe0542221 100644
> --- a/include/linux/arm_mpam.h
> +++ b/include/linux/arm_mpam.h
> @@ -8,6 +8,8 @@
>   #include <linux/resctrl_types.h>
>   #include <linux/types.h>
>   
> +#include <asm/mpam.h>
> +
>   struct mpam_msc;
>   
>   enum mpam_msc_iface {
> @@ -81,6 +83,12 @@ static inline unsigned int resctrl_arch_round_mon_val(unsigned int val)
>   	return val;
>   }
>   
> +static inline void resctrl_arch_copy_closid_rmid(struct task_struct *dst,
> +						 struct task_struct *src)
> +{
> +	mpam_copy_task_partid_pmg(dst, src);

resctrl_arch_copy_closid_rmid() unconditionally calls 
mpam_copy_task_partid_pmg(), which is defined only under 
CONFIG_ARM64_MPAM. SMMUv3 includes this header unconditionally and can 
build with MPAM disabled, including in ARM64 defconfig. That 
configuration will fail with an implicit-function-declaration error, 
even if the inline is unused.

Is this a right fix?

diff --git a/arch/arm64/include/asm/mpam.h b/arch/arm64/include/asm/mpam.h
index 65b4677bd6fe..12a766a847fe 100644
--- a/arch/arm64/include/asm/mpam.h
+++ b/arch/arm64/include/asm/mpam.h
@@ -96,6 +96,8 @@ static inline void mpam_thread_switch(struct 
task_struct *tsk)
  }
  #else
  static inline void mpam_thread_switch(struct task_struct *tsk) {}
+static inline void mpam_copy_task_partid_pmg(struct task_struct *dst,
+                                            struct task_struct *src) {}
  #endif /* CONFIG_ARM64_MPAM */

  #endif /* __ASM__MPAM_H */

Thanks.

-Fenghua

> +}
> +
>   /**
>    * mpam_register_requestor() - Register a requestor with the MPAM driver
>    * @partid_max:		The maximum PARTID value the requestor can generate.
> diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
> index 10dfdca7f4bf..32d8bf9ca9ba 100644
> --- a/include/linux/resctrl.h
> +++ b/include/linux/resctrl.h
> @@ -7,6 +7,8 @@
>   #include <linux/list.h>
>   #include <linux/pid.h>
>   #include <linux/resctrl_types.h>
> +#include <linux/sched.h>
> +#include <linux/sched/task.h>
>   
>   #ifdef CONFIG_ARCH_HAS_CPU_RESCTRL
>   #include <asm/resctrl.h>
> @@ -729,6 +731,32 @@ extern unsigned int resctrl_rmid_realloc_limit;
>   int resctrl_init(void);
>   void resctrl_exit(void);
>   
> +#ifdef CONFIG_RESCTRL_FS
> +/**
> + * resctrl_copy_process() - Give a new task the resource group of its parent.
> + * @child:	The new task, which is not yet on the task list.
> + *
> + * Call from copy_process() while tasklist_lock is held for write. Serialized
> + * against rdt_move_group_tasks() and __rdtgroup_move_task() that hold
> + * tasklist_lock for read.
> + *
> + * dup_task_struct() copies the parent's CLOSID and RMID into @child before
> + * @child is linked onto the task list. If the parent is moved out of a
> + * resource group that is being removed, that group's CLOSID and RMID are
> + * freed once the walk completes, leaving @child with stale assignments.
> + *
> + * Bring @child up to date with the parent.
> + */
> +static inline void resctrl_copy_process(struct task_struct *child)
> +{
> +	lockdep_assert_held_write(&tasklist_lock);
> +
> +	resctrl_arch_copy_closid_rmid(child, current);
> +}
> +#else
> +static inline void resctrl_copy_process(struct task_struct *child) { }
> +#endif
> +
>   #ifdef CONFIG_RESCTRL_FS_PSEUDO_LOCK
>   u64 resctrl_arch_get_prefetch_disable_bits(void);
>   int resctrl_arch_pseudo_lock_fn(void *_plr);
> diff --git a/kernel/fork.c b/kernel/fork.c
> index d55a7d21a8fb..b6aa49fe43bc 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c
> @@ -105,6 +105,7 @@
>   #include <linux/stackprotector.h>
>   #include <linux/user_events.h>
>   #include <linux/iommu.h>
> +#include <linux/resctrl.h>
>   #include <linux/rseq.h>
>   #include <uapi/linux/pidfd.h>
>   #include <linux/pidfs.h>
> @@ -2494,6 +2495,8 @@ __latent_entropy struct task_struct *copy_process(
>   
>   	klp_copy_process(p);
>   
> +	resctrl_copy_process(p);
> +
>   	sched_core_fork(p);
>   
>   	spin_lock(&current->sighand->siglock);

