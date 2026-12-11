Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796956044;
	b=BUftHcblKaoxeF6i+wkHZfemffd7FWKqLQfO6lxfm+FED/s5vzNYkzgA3iiE76iIKXFo
	 Srp5E4KqEuvy6HKCMn4XIO1aNXRD1YxYD8XrjoKBoANmGLy48KeKlvqFIynrTy/+poJwM
	 rnm8AMgTvnWkY2hTBwUkHFpz8kwY9oLbSgEkaHrEib9xO6D+/pznkv0kRkz6Mt/UV+S8J
	 /Yu5uv90eQOkAK54m1P3J+ZxYbJZzFvfR7cG7w8+4CYZboYoiKpQ43+n8gikZE1TPhjGj
	 9YhdUDy8S33Kpt/w2sR5weKHDR9yMcWwCcucA6HJGf7H8kECToys1UIQeLHCcAuXV0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956044;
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
	bh=V+yJVi7kCTsJ6jP5OXPC8oTfWrw+SYT96c/b4doE5ds=;
	b=inQ5/B+eacX6nBGbZfq81SM2bciuKgFU0mlr24OMr8O1pXfg7AqRWzwrbmlXGxLD+gk4
	 S0kdyNkc2qy/xqfpAk/2ekWhbtkJu7Va6q16naE/4VkfUUCjCKDKc6JOKF4xFcddoxIfs
	 tLZNv2ZjW3ADZx/GBl4NSw5JtaAD1mmR65o8S7b3ujORzX0oEVqdCLWSMLgLQKvY0dCNZ
	 cDJ443mDurzQgCx5JYauIwWmQ+UyWiYUbXXJ1iOlw/1msb5PjeSl7P4S+eCYoc3jE/VP6
	 KXdvwCfBxfJk0fV0lGtmRveRWNInCmH6OefbcpNkV417YX3LaihQZtT+XAcAGKcF/Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aL0sBPQP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.34
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012034.outbound.protection.outlook.com [52.101.48.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70EBC606A31D;
	Fri, 11 Dec 2026 02:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70EBC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aL0sBPQP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xoT3tyoHpp2hw1kJSw5mV2YB/m6gqJHKx3NeRSb0rFy7RUQ9lpmr5OLrGB6r73tN67UdzN2vZf4FRo8sPe5O+KvnZOU7Y+wesxZFwAJ6brovWm++c2k5DakgrZLlQL5DAbHHz3ECURm104VRJztsUmW5CZDv5kE+F7R2Y6Wb+PVdV0gqg4EbuoXuw8DtcS/fLDCOK+Akgb2rwQ0lNCNQ6axFBs2OWjrnv2/tupEiZ5UGyi9mS7a6eKULO2QyH8gKmybXPRTHH/yyScmyRkIkOpic3t+150hRGw5TZeMJPoNqhgeTRkGUqD9RMjNADdDA5ICTXGLbF2AzDOoIuY8/nA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V+yJVi7kCTsJ6jP5OXPC8oTfWrw+SYT96c/b4doE5ds=;
 b=fIitip6XVLOjsOSVYAx8SRquyMzCoGOXp1ruerUs8mC8i+5gLGtx1R2KDFhyqR2fUbkbamjYY+Mng987GstUEr+O1cHmuWKCQvpWq1UZZWMeC8mI1jCW3aA2jh/AFgkaz1P+1FO3akWhcEJAbg73BUzL4ME0K2b0f1410srcd4NDDciQ1LeMlB+HYVK4WiWyUgMtA5TYHmzemfzYpdR080BwaO0pyQyqQkDWJAWQgX8oN4JXsDl1pwGzLJcN5VX0x+Gsx8kHGJ80cNCPeP9W5oo6YnPSTFtWcLDUinOhJ1x6bF83YKmeQv/Rjk7IPscULz2LbeiXg2wfGIGl+q3aug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V+yJVi7kCTsJ6jP5OXPC8oTfWrw+SYT96c/b4doE5ds=;
 b=aL0sBPQP8ja2eAy+QHhg6Wp5IqZ5N6hl3JunhbYfbj4O9tgZ7mCmOCMZLGDa51rXuxRiCKuPG+JuazLSZ/nTrQWDKwrAPHqyEbJt/OjfrHJDWoeZ5grEMqt5zEMwLtK9A256J0E0b4PEh2jyYmOHzCyXm+djWxDDT/weBhGarOk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by IA0PR12MB7749.namprd12.prod.outlook.com
 (2603:10b6:208:432::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 02:27:19 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 02:27:18 +0000
Message-ID: <ccee4c03-1a07-49bd-934f-fe75bf35b9cb@amd.com>
Date: Fri, 11 Dec 2026 13:27:10 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH tsm v2 4/4] attestation: Move AMD SEV Guest tsm_report
 driver
To: Jason Gunthorpe <jgg@nvidia.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, Borislav Petkov
 <bp@alien8.de>, Jonathan Corbet <corbet@lwn.net>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Kiryl Shutsemau <kas@kernel.org>, kvm@vger.kernel.org,
 linux-coco@lists.linux.dev, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, Lukas Wunner <lukas@wunner.de>,
 Ingo Molnar <mingo@redhat.com>, Randy Dunlap <rdunlap@infradead.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>, Shuah Khan <shuah@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org
Cc: Jiri Pirko <jiri@nvidia.com>, patches@lists.linux.dev,
 Yeoreum Yun <yeoreum.yun@arm.com>
References: <4-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <4-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0116.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:20b::11) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|IA0PR12MB7749:EE_
X-MS-Office365-Filtering-Correlation-Id: afe0202f-92a6-4f9a-b96f-08df572e474d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|18002099003|921020|22082099003|10067099003|56012099006|261022105027099003|261102123227099003|261022075727099003|261028144727099003|261026140227099003|261021135927099003|261009223027099003|261021121427099003|11063799006|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	aljPQpjInj2cxoDS329qh9HqSKfU38XdGdI4raeTjLtRt3Ez3dJW2SMbbwPy1KtKMogzj1JPvfr7DLsjT4VEsjpMqN+L/PA2lmeH4kU6TA1aA0tEI/pboSrOLF8FGrYTwgQ8fstLgJuNBaOjIwiWnNNso/8XzJKM1psE369D8WPAG79yoWEwQg/vgdcH+EOb2H7njQzGZgram8eA87sbQz9Sh3c5JYAkT/XhiknlMI9kq3mAM3kf/cXBriMYhZr6vlVHXa75DRP6tC3MA0L3RsSYVwLDKtJE58YxEaOK9Dk9BF7EnoxOHO9DRtRwYaf/za67TaLn1Vwu1wUtdFuwNJJZrC3Bj8Mm52QPa8+IlhCh7QVty2B5aTMjm5Q9YIBzzVr+6TkeHE6r62ddArB3oeR3c61RB0EMNuhaXfXzBTaLIhb2Sq7byZGvpWxnCqPLGlxZAu82jVRyn32yPPSNhRRLvgd6tOMaNkF6r96RsK4bc0BQOYuz3vmuTtM2dTyTpAvL6s1+z3xBI0zxRhyB+lTBNRAZZR8i3KcMUWA7ODfa20o26IHM9GpYdiUN2ulgp63kf7hoPkF6yeoIHFsRCFngTpHgg7K/GMui+P/XWuUos9fUjCxZcIYhZX/JL4Rf4aNz2n9uPEIHJGtmitCim+YSxRK9Qf4r0lBCVLI+YLQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(18002099003)(921020)(22082099003)(10067099003)(56012099006)(261022105027099003)(261102123227099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021135927099003)(261009223027099003)(261021121427099003)(11063799006)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c2p5QW9PSy9QNzUwNUZvN21PUzdwTE1XdXZ6aU5FK2k3bWVCR2k0Y1psUUl1?=
 =?utf-8?B?VWdCdnh2NnQvUFlVTThQdlBQaGE5bGlDdXBpRFZBaFlFcHFGTlV6Qnc3YVlM?=
 =?utf-8?B?L1VOOWh2bzQ5eDFXV1ZzKzluaDUwajNhVE1iUHowOHRoZERyT2plN0MvaGhz?=
 =?utf-8?B?ekJMVC9xVWlZOWx0VGwxQ0lGTy9BWTdvN3d1RFhhSmNJNi9BMmxkR01tNVBK?=
 =?utf-8?B?cVJYZWk4cUgvdFRKOFczb3dCMHY4aWJMUkJraG5LUlJaT2FGZTFlcWF6akU1?=
 =?utf-8?B?UXBQRE5PK2tTdHpNaUEybU5YTXhjaXpjVGRuUmEvZDBkclhBbDArSWVhZHVC?=
 =?utf-8?B?NUEvS3JPN25rMk1ueVlUditORzYrZHZYakVXc29PcTN1eDF5cmtwYzFDNGJN?=
 =?utf-8?B?R21QaWtuR1A1Q0F1VXZ2ZFVEWUNPQXJ0bHNzTUR5Z0FkYkZ6MmlXL2RmQ2tv?=
 =?utf-8?B?UXJwWXFmUUhKSlJCbGk2ZjhGTm9aa3ZnbFBtai9oRnhMTGVkcE95ZEJ4K1NC?=
 =?utf-8?B?ZUx5cUJRWmJ3L3NIRGZsR2N4TXF1QnNxeXFHV2FreE01ZkV1Q3BXL2wxM01V?=
 =?utf-8?B?T0VVQ0c2WEFQMThraXprWlp1Z1hkalBscDJzS0E3d2JTOU9ITkFGaCtJaUli?=
 =?utf-8?B?T1F6UWRHbXdlbHlRaXlXdHEvRFhaYUdTUGZlcjcwd0VWSzFyZzdtMGJrNFpB?=
 =?utf-8?B?akk1YTBZeDNlanFwaU5Ta0ZlT2pYT2wzR1k0MVliS2hZTzFObVdaeG1lVlJL?=
 =?utf-8?B?clNZUXFxam9SbkhDYkVVb2VRYUtaMWl3aDRTSkdiQlYyMGVCYlg0WTdpeWxp?=
 =?utf-8?B?ZzlJZ0VSN0NrRGx3M05jVENWOFU5dzBCZkUvaklMNWFSbDg0T2V3bVJqay8x?=
 =?utf-8?B?cFc3a3M0UXRlVEloOUl2YjUzaFV0WFhKWGZxQ1JoT1lMWXZhZEozRHlHU2Ix?=
 =?utf-8?B?S1J1YTBIdnNDRGZwTnQyQXlvdlZYKytjOXB5aE1xdkN0OVRHMmtuSWxzWThT?=
 =?utf-8?B?MW5LaXBEYjdxc3lYSlpjeDFZalVvTnNFbm5Kajc0MElLbTgwZnhCL04vSFcx?=
 =?utf-8?B?TWhFTFE2dXBwb0w4YktXbVdaV29MaisvUDYzeUxWckdVOEJTRnB5ei8vYUlo?=
 =?utf-8?B?cVE1aFlvcFM3UW03cjJNYVZsUmdPTUJrYlJ3QUlNRk1SNUN3RjZZRUtycFJQ?=
 =?utf-8?B?RGx3ZkdrSitkUWQ3YkhScTh0MnF2ZlpZejZYclU4Q0pFV0Z4WkRKMzZ3MDJr?=
 =?utf-8?B?YXJUS3pCdlh5eUJCaEdwaFJFMDZPTG9lbnlGbXBzaU1BRGhFSis5dXkxdWN1?=
 =?utf-8?B?NjlSK1VhRkhWZit5WUFiZDd3dXFwaFRUbzFQdEo5QWMwREpoWFA3dSthY1hI?=
 =?utf-8?B?bDdndnlzQ25LNzBINUhkcjUxc050QzVCbVgxOEFWcXU4K1p0NS9Rb0xHMXhn?=
 =?utf-8?B?ZlA4MTJ3UWNIMmJiQzRVMmpnM1AzYU5vVjZxaHhRRzkzdlM1QzBBRjJNMWRC?=
 =?utf-8?B?MEJTM1VyOElKWkJWQ21Gclc5R0VoZVFxSm04VEtIa1NkWlkyYXdvRWVIZ1pI?=
 =?utf-8?B?SzRlajhISEV1dkVXWVo2bkJ0M2Irci9qMVZrbjRGbkNhQTRvUE1POTR2b29W?=
 =?utf-8?B?SDBnVjRtcEY2WERwbHQ5M3h4R3ZkVm92MjQxbFUvdG1oYlEzaEkybTF2bkRt?=
 =?utf-8?B?ZmQ2ZlJ5bnZaaVBjaWw2cEpwLzNYdmJtRytlb2N1NFl5dGQxdjhIMUErNklJ?=
 =?utf-8?B?K1hucDdwWG92cTkvOVcvYktMTGN3L0REaGNqN2xoZnNiL2NwL05iQlcrZG9j?=
 =?utf-8?B?T0dMM2VITmpFcDd2VFN0THFOMCtQYmxQbnRZdGEvNHNBVXZkSUdyOXhpM20w?=
 =?utf-8?B?MkhjOTcxRUd1Zytza240dFJwd3JjV1NxUThyNlVrVXd4MlFzWm14MEVMUjVr?=
 =?utf-8?B?OWdqTEpsSEMvZklkanY0V05EVmZwZ3lZTDFQeWFPdytETlAwanVTR1o1aVl2?=
 =?utf-8?B?eXYyZFc0d1RlY0pKN2FFc2prU0xObjVqNm4vUHAwSmtFUUZtUVRMeFVhSy9y?=
 =?utf-8?B?a0g3c1E0Wjl2V1FOdWVsMG42NjcyY3hiOU5PcGxQMm9Sb3pHeW1zVWxFZWdq?=
 =?utf-8?B?VVlpRkgrcG11bWdSTnpFNXMrN0tEb3p3ZmlmY0xJS2JTN0NqQS8wNEFjMGhC?=
 =?utf-8?B?WitMaExwcTNlKzc4NjJSVjdYUThuN3hKRjRneDZrN3dzak10bHpRSjI5ckFy?=
 =?utf-8?B?R0IzYm9KNFJjVGQ0dzBHcDBlRDNIU0pTUExUcDkrNFIvZysyeEdpN29ZRXR3?=
 =?utf-8?B?c0FsWFgvZzh3WHEyQ291bTFDTlQ4bFdYSGE3dHYrTnM2TEExWjRaZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: afe0202f-92a6-4f9a-b96f-08df572e474d
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 02:27:18.9180
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WhRWaT+mTxYsJcvUBSfHiCu7FVzHjF76GrrANovIlrJ7UK+K+nDv6FJWLgppPC58VuxW442Jzbqi8D4ogd4Uow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7749

On 10/12/26 07:29, Jason Gunthorpe wrote:
> sev-guest.c is the driver for the Root of Trust inside the PSP accessed
> by confidential VMs.
> 
> It supports a direct access path and one that first goes through the
> Secure VM Service Module (SVSM) running at VM Privilege Level 0 (VMPL0).
> This allows the SVSM to mix its own data into the challenge, for instance
> to bind the vTPM's EK. It also supports both a new and an old report
> format.
> 
> Move it into drivers/attestation/amd/sev-guest.c.
> 
> Module autoloading still uses the platform_driver created by the arch
> code.
> 
> The module name is left unchanged because of the MODULE_PARAM
> vmpck_id. Hopefully this can be removed later so the module name can be
> consistent. See:
>   https://lore.kernel.org/r/bedfbb77-f133-4321-b697-b18ea0286fea@amd.com
> 
> Cc: Tom Lendacky <thomas.lendacky@amd.com>~
> Reviewed-by: Jiri Pirko <jiri@nvidia.com>
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>
> ---
>   drivers/attestation/Kconfig                       |  1 +
>   drivers/attestation/Makefile                      |  1 +
>   drivers/attestation/amd/Kconfig                   | 15 +++++++++++++++
>   drivers/attestation/amd/Makefile                  |  2 ++
>   .../sev-guest => attestation/amd}/sev-guest.c     |  2 +-


There are also going to be TSM drivers for host and guest which I keep for now in host/guest folders in my working tree:

./amd/Makefile
./amd/Kconfig
./amd/sev-guest.c
./amd/guest
./amd/guest/Makefile
./amd/guest/tio.c
./amd/guest/Kconfig
./amd/host
./amd/host/sev-dev-tio.h
./amd/host/sev-dev-tio-dbg.h
./amd/host/Makefile
./amd/host/sev-dev-tio.c
./amd/host/Kconfig
./amd/host/sev-dev-tsm.c


and now sev-guest.c sticks out in the root of all amd stuff, looks a bit weird to me.

otherwise

Tested-by: Alexey Kardashevskiy <aik@amd.com>
Reviewed-by: Alexey Kardashevskiy <aik@amd.com>

thanks,

>   drivers/virt/coco/Kconfig                         |  2 --
>   drivers/virt/coco/Makefile                        |  1 -
>   drivers/virt/coco/sev-guest/Kconfig               | 13 -------------
>   drivers/virt/coco/sev-guest/Makefile              |  2 --
>   9 files changed, 20 insertions(+), 19 deletions(-)
>   create mode 100644 drivers/attestation/amd/Kconfig
>   create mode 100644 drivers/attestation/amd/Makefile
>   rename drivers/{virt/coco/sev-guest => attestation/amd}/sev-guest.c (99%)
>   delete mode 100644 drivers/virt/coco/sev-guest/Kconfig
>   delete mode 100644 drivers/virt/coco/sev-guest/Makefile
> 
> diff --git a/drivers/attestation/Kconfig b/drivers/attestation/Kconfig
> index d632503a55f85a..4312acc27fc47d 100644
> --- a/drivers/attestation/Kconfig
> +++ b/drivers/attestation/Kconfig
> @@ -17,6 +17,7 @@ menuconfig ATTESTATION
>   	  If you are unsure, say N.
>   
>   if ATTESTATION
> +source "drivers/attestation/amd/Kconfig"
>   source "drivers/attestation/arm/Kconfig"
>   source "drivers/attestation/intel/Kconfig"
>   endif # ATTESTATION
> diff --git a/drivers/attestation/Makefile b/drivers/attestation/Makefile
> index e12162cb55e30b..2c98a03013f983 100644
> --- a/drivers/attestation/Makefile
> +++ b/drivers/attestation/Makefile
> @@ -4,5 +4,6 @@ attestation-y := \
>   	tsm-report.o
>   obj-$(CONFIG_ATTESTATION) += attestation.o
>   
> +obj-$(CONFIG_ATTESTATION_AMD_SEV_GUEST) += amd/
>   obj-$(CONFIG_ATTESTATION_ARM_CCA_GUEST) += arm/
>   obj-$(CONFIG_ATTESTATION_INTEL_TDX_GUEST) += intel/
> diff --git a/drivers/attestation/amd/Kconfig b/drivers/attestation/amd/Kconfig
> new file mode 100644
> index 00000000000000..5380c47fc5b208
> --- /dev/null
> +++ b/drivers/attestation/amd/Kconfig
> @@ -0,0 +1,15 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +config ATTESTATION_AMD_SEV_GUEST
> +	tristate "AMD SEV Guest Attestation Driver"
> +	depends on AMD_MEM_ENCRYPT
> +	help
> +	  Driver for the SEV-SNP firmware to access the root of trust in the PSP
> +	  for confidential VMs. This provides at least two kinds of signed
> +	  reports using a GUID scheme to select them. There are no extendable
> +	  measurement registers.
> +
> +	  Reports are available in user-created directories under
> +	  /sys/kernel/config/tsm/report/ with provider "sev_guest".
> +
> +	  The /dev/sev-guest misc device also provides report and derived-key
> +	  ioctls. SVSM service reports and manifests use the TSM interface.
> diff --git a/drivers/attestation/amd/Makefile b/drivers/attestation/amd/Makefile
> new file mode 100644
> index 00000000000000..6d19574ac814a2
> --- /dev/null
> +++ b/drivers/attestation/amd/Makefile
> @@ -0,0 +1,2 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +obj-$(CONFIG_ATTESTATION_AMD_SEV_GUEST) += sev-guest.o
> diff --git a/drivers/virt/coco/sev-guest/sev-guest.c b/drivers/attestation/amd/sev-guest.c
> similarity index 99%
> rename from drivers/virt/coco/sev-guest/sev-guest.c
> rename to drivers/attestation/amd/sev-guest.c
> index 5fade6cc135727..2a32b5bbf198f7 100644
> --- a/drivers/virt/coco/sev-guest/sev-guest.c
> +++ b/drivers/attestation/amd/sev-guest.c
> @@ -612,7 +612,7 @@ static bool sev_report_bin_attr_visible(int n)
>   }
>   
>   static struct tsm_report_ops sev_tsm_report_ops = {
> -	.name = KBUILD_MODNAME,
> +	.name = "sev_guest",
>   	.report_new = sev_report_new,
>   	.report_attr_visible = sev_report_attr_visible,
>   	.report_bin_attr_visible = sev_report_bin_attr_visible,
> diff --git a/drivers/virt/coco/Kconfig b/drivers/virt/coco/Kconfig
> index 5329f82c2b1e6d..bd226c6ddb3fde 100644
> --- a/drivers/virt/coco/Kconfig
> +++ b/drivers/virt/coco/Kconfig
> @@ -7,8 +7,6 @@ if VIRT_DRIVERS
>   source "drivers/virt/coco/efi_secret/Kconfig"
>   
>   source "drivers/virt/coco/pkvm-guest/Kconfig"
> -
> -source "drivers/virt/coco/sev-guest/Kconfig"
>   endif
>   
>   source "drivers/virt/coco/tdx-host/Kconfig"
> diff --git a/drivers/virt/coco/Makefile b/drivers/virt/coco/Makefile
> index ea4e27a5ce5040..dee8fb922755f5 100644
> --- a/drivers/virt/coco/Makefile
> +++ b/drivers/virt/coco/Makefile
> @@ -4,6 +4,5 @@
>   #
>   obj-$(CONFIG_EFI_SECRET)	+= efi_secret/
>   obj-$(CONFIG_ARM_PKVM_GUEST)	+= pkvm-guest/
> -obj-$(CONFIG_SEV_GUEST)		+= sev-guest/
>   obj-$(CONFIG_INTEL_TDX_HOST)	+= tdx-host/
>   obj-$(CONFIG_TSM) 		+= tsm-core.o
> diff --git a/drivers/virt/coco/sev-guest/Kconfig b/drivers/virt/coco/sev-guest/Kconfig
> deleted file mode 100644
> index f615fc9409c86f..00000000000000
> --- a/drivers/virt/coco/sev-guest/Kconfig
> +++ /dev/null
> @@ -1,13 +0,0 @@
> -config SEV_GUEST
> -	tristate "AMD SEV Guest driver"
> -	default m
> -	depends on AMD_MEM_ENCRYPT
> -	depends on ATTESTATION
> -	help
> -	  SEV-SNP firmware provides the guest a mechanism to communicate with
> -	  the PSP without risk from a malicious hypervisor who wishes to read,
> -	  alter, drop or replay the messages sent. The driver provides
> -	  userspace interface to communicate with the PSP to request the
> -	  attestation report and more.
> -
> -	  If you choose 'M' here, this module will be called sev-guest.
> diff --git a/drivers/virt/coco/sev-guest/Makefile b/drivers/virt/coco/sev-guest/Makefile
> deleted file mode 100644
> index 63d67c27723a60..00000000000000
> --- a/drivers/virt/coco/sev-guest/Makefile
> +++ /dev/null
> @@ -1,2 +0,0 @@
> -# SPDX-License-Identifier: GPL-2.0-only
> -obj-$(CONFIG_SEV_GUEST) += sev-guest.o

-- 
Alexey

