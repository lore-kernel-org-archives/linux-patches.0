Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765374;
	b=PMxydx98WGnGFiYni520ykLnPudfELZKcTr1hJbgO1qksFxB0hccMPIqjJbQomDcUzca
	 j+VL0DlNpZLcpdRY4hEWVimKfsrZtntcIzsZSh3OeFEIJ3mWAT2k9JB72gZHx158z5GZG
	 CCvSi0sMIbv7GJblSGpfDiL1YWzr/YzOevR6DQi3fAHorqJusqiwe4/yo6w32tGmzwOvD
	 wZ1yDgPM8YoNlMTaRjBTNhT4ukHXjecp4ttVYKlIjFCdr3xxFo94dCoVyg+1f2RryvMd2
	 volmsxZluIvfm/h+DFj7xI3D27PzdK/sapkuGKnaPkDWgoMiWDjDfc/viL+V0RhIP8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765374;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=7zFLYhQCZJGNrfUxVZ7bFWk1WGEtrhHiHjaaUot4jSo=;
	b=ZVsNkMQiMrTzbrcAd9xcYuELVxC5ho6MwvrqcwaqCRtUT43lR1ivgiAvuv3mzppDBrSG
	 jvd6fC3iSzZ/VhfPPimuqTOrnwopM46ysMTL+HfY5hJIc+0eu69VTAhDXGxvaY6OmK0EM
	 OtaSGdGwCunbO5QyEMksHDgd4gW7hPMuoaJ96cXg5yUlu8ceLIKOpm8vV/3xKX8Io68sb
	 Gr3lj2CLtRUSRrhk3rebtoOWG/GIlqiVT0mPlVb/UsifBi9sZXwH2hSJ77mRkdrCEdNxF
	 0iBtC+xno0vvpdPtrWibnALXgQLQyybQgFMSRd+6NP9489jah3sLrgbmYRsMEf8ow5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3jOztAbw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.68
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010068.outbound.protection.outlook.com [52.101.85.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04367606A31D;
	Tue,  8 Dec 2026 21:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04367606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3jOztAbw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c5KV8xl6X5DHAtYoxOiwq14QWscAvxPEDFe5kul2mxE5E0AQCfM+/t2zb8lXYC3fI/GKx6FNZdMQRPPaV6WTX6uVbh3cYolQWt2O5H1qT6+Sd7KQ6mlwPkim+PkSKm3YXrZzxpSkb7BSoPqE39I1vJiFymnpuhXibqWbp9OySMa1dXUyw1TE2B1O4ROArIR3qAUI/0RmeOSt3Xch/T3GLJrvxCpDGxSFAdr39hmaiXDBjHY+7mE1C9my5q6j/kq+V1cY8NPNGkyNrhCLRoiIu76hS6B8b5eoFhW06r98JjaCnrxltpaIaS5D44NrvfWFUzQKbKqyemB/sso9xqH9uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7zFLYhQCZJGNrfUxVZ7bFWk1WGEtrhHiHjaaUot4jSo=;
 b=bKDIlvMj8E0HLABmNrTrRx65gm6h6aGH8AshfJkJq+X+kFl+UmfOCniucoHIGd4WMs1Mk+w6z6VHqS1Ijj4reAZGTfFB46XybS5xiH9knRXIzM4GVkwRlghXQbQw74TrkuTHKDfZc1KA0Zoqho2cYYROiaaGIaL2IQfDR+YU6Y2yK5XSYx/jD7+lzSRkAzCnYjc2/2shAslHCbc0mUMUwN6tKG1NTl5bAipZvQPfTe8MmVtOYU8prRIxkSS75Tc4GRHtjAnQ1oSqrJz5VHAZ+Sx9HG9wfDMrK/CE9oeYlGF5ikF02x32pbyrNbf/Sdv3JiTKXPSE8LmoUn+M2GFIzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7zFLYhQCZJGNrfUxVZ7bFWk1WGEtrhHiHjaaUot4jSo=;
 b=3jOztAbwGNK/9CVnvsvkczDGzNBb+GaU6bBcnzyBZ0oGwdsgUTcgYZpJJdDMwrk+X0nrmxwFm1kgEhR+B1E8Pbe0hMpgTIVV5kuo+zl3k+bT8OoRUaPdvjapYiA2ixSBqslTcVgOKD/7klF6BSxXPf8K784QJG0GZZ9aHhOQA/U=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 by SA1PR12MB6824.namprd12.prod.outlook.com (2603:10b6:806:25f::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Tue, 8 Dec
 2026 21:29:30 +0000
Received: from SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46]) by SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 21:29:29 +0000
Message-ID: <5d595820-7d78-4dec-92b0-d48bdec875c0@amd.com>
Date: Tue, 8 Dec 2026 15:29:26 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH tsm 4/4] attestation: Move AMD SEV Guest tsm_report driver
To: Jason Gunthorpe <jgg@nvidia.com>, Borislav Petkov <bp@alien8.de>
Cc: Michael Roth <michael.roth@amd.com>, Alexey Kardashevskiy <aik@amd.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Kiryl Shutsemau <kas@kernel.org>,
 kvm@vger.kernel.org, linux-coco@lists.linux.dev, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, Lukas Wunner <lukas@wunner.de>,
 Ingo Molnar <mingo@redhat.com>, Randy Dunlap <rdunlap@infradead.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>, Shuah Khan <shuah@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, Jiri Pirko <jiri@resnulli.us>, patches@lists.linux.dev,
 Yeoreum Yun <yeoreum.yun@arm.com>
References: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <20261201030553.GIaw45kbbzhKzVJ1gr@fat_crate.local>
 <20261201130704.GE114472@nvidia.com> <20261208155029.GA945960@nvidia.com>
 <007400f5-e6fe-4bee-9b12-269d63eb2e13@amd.com>
 <20261208173750.GE139675@nvidia.com>
 <9102896A-A288-484A-9246-9762526C01AD@alien8.de>
 <20261208184414.GF139675@nvidia.com>
From: Tom Lendacky <thomas.lendacky@amd.com>
Content-Language: en-US
Autocrypt: addr=thomas.lendacky@amd.com; keydata=
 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
 WiyqywZI5g==
In-Reply-To: <20261208184414.GF139675@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR10CA0030.namprd10.prod.outlook.com
 (2603:10b6:610:4c::40) To SN7PR12MB8131.namprd12.prod.outlook.com
 (2603:10b6:806:32d::12)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8131:EE_|SA1PR12MB6824:EE_
X-MS-Office365-Filtering-Correlation-Id: 9de935af-c075-4c91-904b-08df557257b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|376014|23010399003|366016|261026121527099003|56012099006|261028144727099003|261021121427099003|261102123227099003|261022075727099003|261026140227099003|10067099003|261021135927099003|261022105027099003|18002099003|22082099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	gBTKAVFJ+zAsyoV8rqg2zPjy/fkWA/iI0ZJztqhQShGxyuWGhDTehPE0fdy2odkuEQwIGc3FS5YljHXS9uqe6TVe/8uSEU368dZUmpWsjAbpSC85DpXEfpqshL6uKcw//zfG9ZxVfd3uOnqhjdSPXTsN58WnA/RScrwduHymCnwkXvLAd/psP7fa+YxPzs7FV+WvAarESubXIBsHsbnVVMF/DMU4Equntvu5nUmxsRBPw6OIUSSGmIYJt4gvrz7I4gVbUHM7QVQxin5VgQW9jIzEojeI8kRjRD/cHI6cNbqnpWCL/2+IeiehqSu2c59DVL93rV/ygiqq4xLZwJQccG8xKowju542qjIIxUL4W8aC72BkhNdBFbDbeZqX6SYjpLQUMDmieQAqA9Mx11Q3JH8NxBEqGUUQinG2LN/ttSeZpRsPGi4kef7A+8CmYk3qjMepn7uaoIq2n9wl9GQxqF/vn0NMBz0Wq+EG9+qw5MdZOfCznu4SfDOQYFwhQIPaE3QT+RND7qk88fgVr+TZ3vUzJEerlZ5ZnAecx6aiFOh69lzU1uxB4ZsM122SDWF8lk4bDnK8Fq58L99J+XXbgIvG9ugM2Rnyvdfzeg4B9XkbLoQN2FxgD+E4b7J5fb/3iQxXfaYoplIP3seff88Wvvc2PCoBtC9tCypjXe0gfRA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8131.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(23010399003)(366016)(261026121527099003)(56012099006)(261028144727099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026140227099003)(10067099003)(261021135927099003)(261022105027099003)(18002099003)(22082099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?emVMSzZCL2FuQkhNTWlrdGpvTkVBM2l3cFcrZFY5YTNQV2JVbUlNRjJOYW45?=
 =?utf-8?B?QXdMMENFRnpLREJlK0cxSFFNOXdJOEZZWXE5RmlORExVQXkrZ1k0VldJSm5w?=
 =?utf-8?B?bTJZeDhOdzdET0pEd2FwWVBxR2R1bmNCWkJGeUdmYkxKR0x2WDlBQ0ZEcFZy?=
 =?utf-8?B?RWpQS3h3VVZ0Mzg0QjBBOUZjc0dVMmFwZEw0c25zU0I2THJZVVVIQzBRUytR?=
 =?utf-8?B?YTE3V3N1MWZqWkJ1bEVpcVY3NGN6VlZPNGlXOWpmSUZxSWJRVW1FRjg4TURK?=
 =?utf-8?B?bmFzUGZ3QkRaTHhoMEN2TVdpM1pRS2JNTldmdkpLMmFHTnh5RWV0NmloZEMv?=
 =?utf-8?B?NTNWdEcrZGpFQjdRUk0zZDZVSHVsUWxBdlhycGlrcEdieDExaVFZVzNJb0ZX?=
 =?utf-8?B?Vm9VL3V5VDJLa1kwMm5KUEFTdTMvb04xL2RsQWk1VC83bUZhdnZiRktudmU1?=
 =?utf-8?B?b1M5dXdXQktGejU3S3ovV2Fka01kcnJlT0FJMzJ5S3NRcTdXZTRrejZBejZ6?=
 =?utf-8?B?ZjJhRGNyTkJRVnArMHlkZm1TSVlYWWs1T3crV2FVNlg1MkNYVG0zSk9uREpL?=
 =?utf-8?B?NUlRcUQ1QkhZY3o1ZWVWVy84QmM1NllZaUtubzNSbmZPaFgydzJFRnRIdlhk?=
 =?utf-8?B?THZ1TVNBdURkbHdsZFc4RGRJdC9BdmRnNEdZUSthZERxNTRvMDJ5K0IxNlJI?=
 =?utf-8?B?N1lRRngvNHhkbEFrV05vNXFBdXdCRWtWR21IaVRnYmtTcHFwNTFHTjY4ZVNM?=
 =?utf-8?B?ekxwd2FsVXBzRCt2aDlxTlZQK29uaHFibHB1NEp1QmlEMStxS2ptQ2w0YjNo?=
 =?utf-8?B?MVhUbVhnRVplbG1LR3pnajJFaG02UmYyRnFBb1NlSlh5NGk4Z29WcWQ2ODVt?=
 =?utf-8?B?TjFiZ20xVlNBSTdVcHJTMmh0RE5qRDNiYXZ0TUhaMkoxRVltZ0VFbDhqZzNF?=
 =?utf-8?B?c2ZyNzZ2RXZpeGE0UDFWcW5LaWZMK0p0bHRXUjRqMzA0M0pnUk94RlNwUmZu?=
 =?utf-8?B?Y1dYUWlvVW5xM0xLdURyWllwM1I1bGNVMjlXRG8yZmhZNEgzRVA3V1o2Qnl1?=
 =?utf-8?B?eFk4ZVlXOUh4NlhOQnB6aTZ4bm1zY1pIZUV3OU5EZldyK2hNa0dheUo0OE5F?=
 =?utf-8?B?R0ZjOUo3ZFVaWDdFU1I2ZVM0VHpJYTdReXRFUFNJNitsYjdFQU1MRmkvbmNn?=
 =?utf-8?B?Yk1XZkRGSXhqNzBmNnVwVEM4eVFtcWRERHhJdlFaMU8rdjEvZ1Z0RUV5VWsw?=
 =?utf-8?B?ZHRwdDlZYTVlenBYbDdHZTlBUW5XY2p5RnZEaFlpTzExNUwwbW1MaG5WZWFT?=
 =?utf-8?B?SGdMZ3E3Y29SOFJUOGc5azdJd0FsNHpZbFlkYkl1aTh0aUFnWlpOYlBKWHY0?=
 =?utf-8?B?bWRnSHZuTmNwbzdvVGVKUEJJV2NabFE5V2kyK0h5UFE4ZTBzekpmYXlONXZL?=
 =?utf-8?B?TEg3WENyWFNIYTRLNHVrNFFjSU5kQ2dpeXJXR01XdTUvQ203dWVTNXp4ZWJF?=
 =?utf-8?B?enVIZFpGeHlVYi9CdEI5OTlVYTVLdVo0UWZyODl4MlJrUXYyZVdDdm84blcz?=
 =?utf-8?B?MHMyRkxJMkRxU0syOTVsa3d0dWJDNTI2UzZ0TVcyWGhTNXVPOHIvaDNmaStD?=
 =?utf-8?B?SERHeDM2N25PVXZacS9Ud1dsa2MzT1d0bWpMWC9veTZ1VWJIS2hVcGtGYW5R?=
 =?utf-8?B?QWhkRHZIWDFYblNRcXZoSkpkc0lRc0llK0ltVHBMSy9iMGVPQVlqUkNqajhu?=
 =?utf-8?B?OHlycWJpMzgrQjg3VXpXQjQ4LzVQK2RuMUJkalJyKzdEYTNqejgrakZaWWJN?=
 =?utf-8?B?ajFoVzFiNU5hUzBNanhmWklOY1RwL0NjTGFza1VnTlk5UkJiWkE4U2pzQjdu?=
 =?utf-8?B?MGN3djQ0ZDBVeW53bDVhc2hxKzdoZFhSQ3N6V3RVc3BhV3dQb0tQOE1WRVBl?=
 =?utf-8?B?QVZVdHdnQUNNOWtsRVUzYW0yZXpnd2p5TjR0ak1ucUt4YnpydWhzRjZGWEIx?=
 =?utf-8?B?OEVNUnl3NkhKQzZ6bm1Td0NxUkxyTThrV2xqaEprUFJFU0VHVDJ3eTlmdDl1?=
 =?utf-8?B?UzZXblFKbWFTbTZKaVNiMlhsZFUyM0J5b1BaSitRdXdzT3RkZjlEaW4xKzFL?=
 =?utf-8?B?c1B3SVQyZlNIWnNFbWh3R0hmV2dzakdmaXk2aVZRdnJURkY3K3BOemFrSVVW?=
 =?utf-8?B?UWNsRThyLytTMEJ3SnBFbjJvNzEzOHJJeXczUEpVK1ArdVJiNTlmVnZQY3Bs?=
 =?utf-8?B?NU5DRUNud0pmVmIzcEFsTERpU2pYNEwwN2Z4ak9ja3NOSlhkaFpkTWFPbkdT?=
 =?utf-8?Q?s0RlxIEy1wz2xn7KfU?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9de935af-c075-4c91-904b-08df557257b2
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8131.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 21:29:29.7656
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1NMjiBspPPF6Rz1okDSoO8FQxFIItAF1c2OkosBvFijfcrRyrScyIIa6YeMf/r4oSN7MWuLqwMT8wO6zJYxghQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6824

On 12/8/26 12:44, Jason Gunthorpe wrote:
> On Tue, Dec 08, 2026 at 05:56:51PM +0000, Borislav Petkov wrote:
> 
>>> AMD should have never created modules parameters for something dynamic
>>> like this for exactly this reason, BTW.
>>
>> No, AMD should've used its crystal ball to figure out that Jason
>> will want to move that driver at some point and then code for the
>> future.
> 
> AMD shouldn't have done this:
> 
>  +Communication between an SEV guest and the SEV firmware in the AMD Secure
>  +Processor (ASP, aka PSP) is protected by a VM Platform Communication Key
>  +(VMPCK). By default, the sev-guest driver uses the VMPCK associated with the
>  +VM Privilege Level (VMPL) at which the guest is running. Should this key be
>  +wiped by the sev-guest driver (see the driver for reasons why a VMPCK can be
>  +wiped), a different key can be used by reloading the sev-guest driver and
>                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>  +specifying the desired key using the vmpck_id module parameter.
> 
> It is obviously insane to make a uAPI that says 'if the kernel had an
> error reload the module and increment this secret module parameter by
> one, but you only get to do it a few times!'
> 
> This is so completely unusable, I have a strong feeling this is just a
> debugging aide and we shouldn't be pretending it is stable uAPI.

It is not a debugging aid, it is protection against the hypervisor. If the
hypervisor, for whatever reason, returns an error back to the guest
instead of invoking the SEV firmware, then the message sequence number is
never updated.

The message sequence number is used for the IV, and to prevent IV reuse
with the AES-GCM algorithm, the VMPCK (corresponding to vmpck_id) must be
wiped so it is not reused with an old IV. The module parameter allows for
use of a different key.

The discussion at the time deemed the module parameter as better than the
driver just automatically moving to the next key and possibly exhausting
the keys before the user knew what was happening. The other choice was to
automatically detect an available key and just use it, but that was
dropped IIRC. An SNP user familiar with guest requests and attestation
reports will be knowledgeable about VMPCKs.

Thanks,
Tom

> 
> Hence the question.
> 
> Jason

