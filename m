Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796829505;
	b=IwgDM/zlVVlUAH9QfSvHH03KrwJM02/cf5ktdPD8O6Qthy+hP9yh4CvSknMvnKTavrYo
	 0dQK6Nxfk4bLhfo0SmeuRDbx/lUarbtRFxlSBXvA0YnCGWoTThjGPQDbbMqEA9cST2e4E
	 a4ys4Lt5kVdoB7WRHk0WjdbIxNjDxWvtBIe2R2/9egT2gXfJzLfzIhSvovfule3Ri9ASg
	 fJ9H6OgscMpTN73fmt5CK8cZDTGm8U3JjE46JBA6y7A4ZPONf/rCW4lkUqqBe1627I/Ps
	 3/6JXimrGmRfN3BBrzZaMZZyBRA8HSqFbb9pflWLrGWpunFM73Ll31ykOimSTVqt5oA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829505;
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
	bh=iBUK3Q4hY76LR1huQNOSqPO0op2bSYCvs++M5IC+yMM=;
	b=DvQ0Za+l9817NqjJz9YT5MuPVO4rZPd/0on4hYnmEEsgZmC1M+mKTXE+cjA17SinbiYa
	 mSJkiHXSLhoR+gpNvMdo0QLbYRjeXcEUNjcaKVETvDEcmtrozadfuhAIkPz+YAzfxj3Xi
	 zizsGh9rJK3Q1IUOrZVYNfWZlwAkhS2/rfgL/GNSJV2S4nQezbDfnklCofMs3aib+rSUH
	 TxOX5Xo1jZB1gdfUzjdrNyW1g2gPm0jILYdHDP2AdFScbWqZGjaYuhOLWAD7Zw9utiqZH
	 mYRYlCIqPjFwZhdLfWqHdhgq1L4h+PwENgjYJldYLSHcP2tVCCNjyez6rWULtw1KsYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=e64uH3rk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.46
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012046.outbound.protection.outlook.com [52.101.43.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5355E606A334;
	Wed,  9 Dec 2026 15:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5355E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=e64uH3rk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oVFoaDzwmMmgnLItPij7p5QwfnJXI98yEqD8aoilsYLSG/gUdzkiKQw6nnRaz/hy1Qbg8WV61/dsnrUJYAxoEaGM3nZVcD1pAyZT7ygx8VNOh1YrBpHjmORQOOMed1En3WazvNM00NTcYOFKGuSj+IJO+cqw2iaVQtgO2hFwUvZXpuedQ8c8qb3Acd+1ToZnUZOXrqbeCgu+vUc4wWkEO0EaTvmINC8Aha4hgMPFyD01guyS0GDkBs9rU0MJhHHW+gwuizLYKrmX4RJ9KF2687P5JiEN2xEAMCexvXVBJwmUGvAGXES8ncvWoiS8uJ4OSC/NC93vl9eC82d6HNjg6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iBUK3Q4hY76LR1huQNOSqPO0op2bSYCvs++M5IC+yMM=;
 b=M9QcU5dE+lCrsmgfn7sfvUHwd0LrzCY63IfeKksXPJSh4+7ngH+8Mb6mR1dMx0QYwwZlDbmLqCzNka+vyfYEa5cQYxJz5KI+AsmMeHXKX4SzJ+3lw9qsVKGDyFJq881CXKLKkt9oxDu8Uf1Kig11qB3nDMyJ84S3HmLa3nVzUE+iwTqitlDO1B8/pA1ZodWexvnn/4tipfD/jkjPzyhi5PN6TMTS5WDZofQy757mR2n+Rr11F8WAbnO2cluidhFTXqDq10E18oersuQn+02w8xU0aLXYHIUmnEJP8oDzCtSJ/cAphbdCvDePLJ89VEyhgDpjmQ2AdcEaFfOsPgFmOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iBUK3Q4hY76LR1huQNOSqPO0op2bSYCvs++M5IC+yMM=;
 b=e64uH3rkDA/s3clIUVPmioFMoFYqjSRmqa4gqCl8JQY3l7wjAUn/qC8kyRSmOgkNRFLS8ak1AfVKcCvhE1lAqoIpO3FsVFgw0X+S7zW3W+VSp7ZgW6zkdgF9oTVM94iPsR/B8k/9N1XmkxMFyNl1Lg4KA3XQov8b2My/XHeM0+M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 by CH3PR12MB9023.namprd12.prod.outlook.com (2603:10b6:610:17b::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 15:18:14 +0000
Received: from SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46]) by SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 15:18:13 +0000
Message-ID: <bedfbb77-f133-4321-b697-b18ea0286fea@amd.com>
Date: Wed, 9 Dec 2026 09:18:09 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH tsm 4/4] attestation: Move AMD SEV Guest tsm_report driver
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Borislav Petkov <bp@alien8.de>, Michael Roth <michael.roth@amd.com>,
 Alexey Kardashevskiy <aik@amd.com>,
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
 <5d595820-7d78-4dec-92b0-d48bdec875c0@amd.com>
 <20261208232306.GH139675@nvidia.com>
From: Tom Lendacky <thomas.lendacky@amd.com>
Content-Language: en-US
Autocrypt: addr=thomas.lendacky@amd.com; keydata=
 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
 WiyqywZI5g==
In-Reply-To: <20261208232306.GH139675@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH5PR02CA0024.namprd02.prod.outlook.com
 (2603:10b6:610:1ed::6) To SN7PR12MB8131.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8131:EE_|CH3PR12MB9023:EE_
X-MS-Office365-Filtering-Correlation-Id: 0df25f55-2413-4c5f-538f-08df5607a479
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|261102123227099003|261026140227099003|56012099006|261021123027099003|261026121527099003|261021135927099003|261022075727099003|261022105027099003|261021121427099003|261028144727099003|10067099003|22082099003|18002099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	YKfP1OO9FQAppQyTXwrOO1WgdL5iwWkGMus6S6EDqMF7wOvYqaKu5II2cRSBbiKK5Hlh8zNbFtp5caGX0lRrpdySKKQiS8V8Finlpp5gFwVSEk4oWYHKbPiWGkf85tBAtWiqAdWO7kWeAAUPkthaVGjKP7e2HWy9rbANoVrEH4GY2lEdVsZ/uXz5Y9Y7dpTaajWiDg4/Yrc8MPN8ZWtJYY1UpkksoA24DqfaGZnQRsw8MPVCGJL8Dqvj/CCOPNj15kuSKlTZn5voz1Yv0LD7+tFoXfNvhyv623bPbbMkoJSnD2B1eeFp5f7cAU3Goe2MZL2DXPjWgEgy9QZJ+j0s8Qieln6OVkC0yhg8wUFcpO8dlXWrfKEpVaQc1LOMvcUiKeSag8I+LkARg0qJIfP5Yf7GhaPKSLi/kD49I6e37HPqXZKWuD1qOejMZmAcpum19Rp/gMpgJ6lSVGsU9meAQ7fQZkchPYJ4fCNmeWxiSt4tyfKRO+yI/l7avLf6c73iXK5ZOC6wdh4CnwI/IJHUZFJBcG3ifj1g13vmvCShysMjxXc8QAQ5mPIpXlx16D7tn5LLY3TStYtQZ80QpaIeDUwkgDDTEn47V1xHbC6EHEW1TVXiaaa3X5BSPIe9/TIduVSZz1/HIzSVn+TgitY5YdhSgWq/+MQGw40CumRz9yQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8131.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(261102123227099003)(261026140227099003)(56012099006)(261021123027099003)(261026121527099003)(261021135927099003)(261022075727099003)(261022105027099003)(261021121427099003)(261028144727099003)(10067099003)(22082099003)(18002099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S1NjRHRFUU9idXE4VzQrVExzMzVNL1ZvWnM2Rm9KMHdmOEhZQ3RQSWp6dHJo?=
 =?utf-8?B?WngzSGsxaFZNblpVU3ZNSXRkN3lMS0djcWY2OFV4SW10RHZGWllqTDVUcjJi?=
 =?utf-8?B?cytiaEFYNlpWRUp2SFRTRmwyRks3RWFMbzA3NU9WTGEvZXNsZFJ6VG1mV2pY?=
 =?utf-8?B?UHkyQzJuaDIyRlZBM3A0cVRvUklEM05IR2V0bU9kUEJlekExRmxSMGlSdmN1?=
 =?utf-8?B?N3ZCZGx1UFhUUHFOQit2QXRMQTJXNlhERU9QU043RzVtbFRxUVFZbWhuYlFK?=
 =?utf-8?B?NzliVXNvbWFocmRUcGllV0NyRmwwTEMwOVI2MnFyVENyZlJGS3NJVUROb1Jl?=
 =?utf-8?B?L3MvQnY4OStSdVgvUkVYazFXblRZMStTdVZqcHA5aWpwTDcvMVNLM1VUYUZ5?=
 =?utf-8?B?aFVnU1BpdzlGZlZ0ZTVBb2hFeThVSWgxMEtLSUFrdFRITDVRdUkwU0ZHSm9i?=
 =?utf-8?B?SC9BekFhV0JFb2tCa0pIWi90WXhZdngvZnIwdXdrQkZxNFBjS2Vhcnl6clB1?=
 =?utf-8?B?Qi8zRmtKQlE4ZXJhYW9SMC9pNk9kYnRGMVZXS0dabXJjazg5NnFrNElyc0l0?=
 =?utf-8?B?RmJGdXB2OTlNSDgvNzAwb2NhVmVUVUgzcldhQkFTYTcrYjI1OUFIYmloZVlS?=
 =?utf-8?B?aGhFeExZRkMyTGxGWGV5YzhBSVUzYTBFek1QNG9HaXBZQlliMU9qbkE1TTA2?=
 =?utf-8?B?RWdaVkJnN2oyTXJJNFRUNTNMVXpiNlJiSHNVQllnUnlmVFZzSXNHYWk0bWNI?=
 =?utf-8?B?QmVkTGdTSCt1UGg4TE9jMlFja1MyQkF0VkM3RGFGcDQrYXFaZnNJamVWL1BI?=
 =?utf-8?B?ckNrdElnRXZkazBET0V0cmNJUkwvbDBLcUxvYm81RkljMkpXaFFobW9SVHNx?=
 =?utf-8?B?TGZpOXRyNVpDeitwOVgvVzlzUml5RUloZlBJb2cxWFlXU285d24wYVozZkdz?=
 =?utf-8?B?LzhzMmVHY2hhMFJFTDZ3R2VoWTZGdGpGdFk1TmxxeWwxY25wUVlrenhPRlQ5?=
 =?utf-8?B?c05IenFQbGcyTktjM1FjVXVSN2JETUFyNE4xaVZxNUdrN2VIMHcxVWx2UDJP?=
 =?utf-8?B?cFNVVnRLN0ptWHlsMXowc2dJTHVEVDZOVVlYTVYrUUN5eWlnMEd5cVNXMzdQ?=
 =?utf-8?B?SVVSUHI1c0VCbGhkd0J5dmRIVTJGZ21TdXVudEdDWVk2U3ZDbXZrQVBDY1R2?=
 =?utf-8?B?MnIvZjRlYU1zZVdyVjQvbDhyUU5NSnJBd2xaanlnRlQ3Ni9wcDhQVWFUYmJI?=
 =?utf-8?B?dUV2VTlSSS9HQVloelBuYldiWEdmemMwdDdyVkNXOGlqNnFkODJPV2xZRGJ6?=
 =?utf-8?B?QS9LRnc3d3V2cE1qM1RuYmhsdkR3WnVSSi9TL2cvREtpbUF6K0llM081Tkl2?=
 =?utf-8?B?WmJQZEwzc1NHTUdqUWEyQjJmT2ZjSlNHb1pYdmRIUkgrMVZDSGhtMU9sY3h4?=
 =?utf-8?B?b01PTkxreUh5MWFQb3NueW80K0hwdTF5bG01L3p5RmM5dmhVaTF4amo1TFRx?=
 =?utf-8?B?MmwwWEtFN3Z6c1VFdlI1K0llNU8zcXR2a0NHWUZkbVJyaDMyWDZ6LzUxY1k5?=
 =?utf-8?B?bjgvVmEvOG9Kb2J6K0FCaGIwa1BQVDF2aWdqNHlxeWRqamlBZnB3ZExOemw4?=
 =?utf-8?B?czBoTzR2cmlvKzJBci85QVF0NDhlU3FJNlZyMmhueGNvVHhyZUMySmhXOWVR?=
 =?utf-8?B?dFJFdEtOaGpwTm93WHU0NTY0VVlhdVRIWFRZWTZRYkduSnFQU0YwQytadkJ6?=
 =?utf-8?B?RCtmcXRNUVphLzMxalZkRXN4ektsc0loYytMTDRmd3hsVmIrRlEyeGNDZkdt?=
 =?utf-8?B?R2d2b3JaVElsYjR3YUxsY2F0M3ZMUHM1RkZ6WlpWYnJ6Q3B5SnA4SW9oSTdQ?=
 =?utf-8?B?MGp2WGRGSmNsWk5RT1VET1NJOFRYRmxrejFhZE1tZk5iMXpvWk01L3I0UXJy?=
 =?utf-8?B?OGlVazNrZ05pcm9ySUxQN1NIb2NrUzZ4ZmtWZlJnYVhTRno2a3JHVmJZcmNY?=
 =?utf-8?B?TXo4aG12Q2RHUnovdVh1bCtFaFE2ZGlNMlFzNUlhZCtwTVVtRFNydURaOW1W?=
 =?utf-8?B?ZTE4d2F6TlNibVZjdkcxSzU5SWNxR0RmUmZQQ0JZNnQxcElaY1ZIY3lrdER5?=
 =?utf-8?B?M0M5TE1ROVZURFlQakZObVBpMHJmN0JmUm5SaDh4b01hNlprNzB6VVRZYWZG?=
 =?utf-8?B?dXlDMHRNTG5xazFxeG02ekVGaDVlOTVSZk5GVEt6TXo1QXN6KzhPS1dYdW0y?=
 =?utf-8?B?VVBpNTZwZE9pWXlJY05Vd1BPTVRNRWlGbEFUYkRNLzhUWU1DWmFtZThWSnc1?=
 =?utf-8?Q?DeFX7aMd8uHh9/0Gzp?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0df25f55-2413-4c5f-538f-08df5607a479
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8131.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:18:13.5900
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UWMQJ2rnPBvUfFYRuWvTOPLk26tfhFKtqxfPg9I0IiBpyoSZO0qyxv902XpA/kBQ0cFu5HA8aCg+jBga48Ui7g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9023

On 12/8/26 17:23, Jason Gunthorpe wrote:
> On Tue, Dec 08, 2026 at 03:29:26PM -0600, Tom Lendacky wrote:
>> On 12/8/26 12:44, Jason Gunthorpe wrote:
>>> On Tue, Dec 08, 2026 at 05:56:51PM +0000, Borislav Petkov wrote:
>>>
>>>>> AMD should have never created modules parameters for something dynamic
>>>>> like this for exactly this reason, BTW.
>>>>
>>>> No, AMD should've used its crystal ball to figure out that Jason
>>>> will want to move that driver at some point and then code for the
>>>> future.
>>>
>>> AMD shouldn't have done this:
>>>
>>>  +Communication between an SEV guest and the SEV firmware in the AMD Secure
>>>  +Processor (ASP, aka PSP) is protected by a VM Platform Communication Key
>>>  +(VMPCK). By default, the sev-guest driver uses the VMPCK associated with the
>>>  +VM Privilege Level (VMPL) at which the guest is running. Should this key be
>>>  +wiped by the sev-guest driver (see the driver for reasons why a VMPCK can be
>>>  +wiped), a different key can be used by reloading the sev-guest driver and
>>>                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>>>  +specifying the desired key using the vmpck_id module parameter.
>>>
>>> It is obviously insane to make a uAPI that says 'if the kernel had an
>>> error reload the module and increment this secret module parameter by
>>> one, but you only get to do it a few times!'
>>>
>>> This is so completely unusable, I have a strong feeling this is just a
>>> debugging aide and we shouldn't be pretending it is stable uAPI.
>>
>> It is not a debugging aid, it is protection against the hypervisor. If the
>> hypervisor, for whatever reason, returns an error back to the guest
>> instead of invoking the SEV firmware, then the message sequence number is
>> never updated.
>>
>> The message sequence number is used for the IV, and to prevent IV reuse
>> with the AES-GCM algorithm, the VMPCK (corresponding to vmpck_id) must be
>> wiped so it is not reused with an old IV.
> 
> That's fine, and I saw all of that. It doesn't justify the module
> parameter.
> 
> It is clear this communication channel has a big hypervisor controlled
> Denial Of Service in it, but that's OK. DOS is not something our CC
> threat models expect to prevent. There are DOSs like this all over the
> place!
> 
> All the guest needs to do is detect and exclude a malicious hypervisor
> then fail shut.
> 
> In various other cases like this we have been wondering if we should
> have a WARN_ON like construct CC_INTEGRITY_FAIL or something for
> detections like this. Something that can optionally panic the kernel
> to prevent escalating attacks when we detect an outside party
> attempting to interfere in things.
> 
> It is this I am asking about:
> 
>> The module parameter allows for use of a different key.
>>
>> The discussion at the time deemed the module parameter as better than the
>> driver just automatically moving to the next key and possibly exhausting
>> the keys before the user knew what was happening. The other choice was to
>> automatically detect an available key and just use it, but that was
>> dropped IIRC. An SNP user familiar with guest requests and attestation
>> reports will be knowledgeable about VMPCKs.
> 
> You have the correct choice already, detect the faulty/hostile
> hypervisor and stop the guest to protect it. That is 100% the only
> correct thing to do.
> 
> The guest never needs to try to recover from attacks on it. Arguably
> recovery is going to only open security weakness. It needs to log and
> escalate these events because they may indicate an actual security
> breach and need investigation.
> 
> So, did anyone build this recovery? Is there some script in userspace
> out in the wild reloading modules and changing parameters?

I'm not the person that can answer that, but there may be... who knows.

> 
> If your only use model is an actual human notices the dmesg and
> manually reloads the module from an interactive shell - that's not a
> production facility, thats a debugging aide.
> 
> So.. Look, I will change the module name back for now, but I urge you
> to delete this module parameter, and then we can align the module name
> later.

Sure, we can look at it later.

Thanks,
Tom

> 
> Jason

