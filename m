Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797470912;
	b=hV3IuW0JXjg1el4JLbf+iLNNO1BVXv1q1D9HfNXaVNnf+yayXOdDDGT356g1tHAkVRzW
	 TDL2ETf0GU60khJl8iuHTtRoA1AUnshktwrRSv5h0LDC+9cXb1yMVJPdcpB+E0Ww7NdJh
	 ZF62UehPZzNNGzlWA4BClLJKi9+EvZV0ucfqW7lkA6R/fqzAa5wooWWRQiKvEmPu7zMxN
	 +uy7tO4Z2JyBFfNhciNazb+WaSexdouq+hZTkKBJVazU+UrnSZN8cMB0IYKK7EwoGgVlZ
	 LX8fu3UhtsirrPV/yQ86gmhgM7AXUfn7CL+P6DyUO8zKIAWmkb9nnWsEsJya0Prsj4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470912;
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
	bh=DG1Mb2nos3nUEy8IT1jrRZ9PhoQGru28BWD1hJshWFw=;
	b=AjPknMW0SyJTiCtecg7tp2OXt18zceyEwfa1Vjkl8sqgqq8/FG3A4VSIp+1nz7ijU4cX
	 DN9fiPp01r1ydmT/6Kv3EZIKNqc+axdUv2dYT+Tl4qkc/1Y3mBmMsLce4DbJuDtYp08c+
	 vI9SvPU3xuPq8syqWPbkDBDnn0FB1gs7+xMx28yjOQHVJg1HGoLo0DPolSYdvJLppogtO
	 J49vktckJDtVUUonhSOVaOuFupg9rKc55OFYFSCU9VLgCLmP+bAdc6CSmArmmKz2rBmR1
	 /JqPdYoYRue6lCf2dBWrIIAy3x7335UGDFnn2R3q7SP6IlmCUpYlYOc/aOuVHXasEZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SWOaGLHq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.22
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010022.outbound.protection.outlook.com [52.101.61.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A375C606A320;
	Thu, 17 Dec 2026 01:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A375C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SWOaGLHq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mXPb5hEZHACjSSR8up4WbaD5yg0OR23Me1Yb7hecDY7J64rhj2Xf4AogUg1TGtEZLtgq6pvqyyElSP/DwikQYczPBnHcleJG8qFkQkis6jwQ2znLrkiCGFDjjsdS0GlOR8tI5aAsRMfqM5K7uBkLLEn7i7bKkNqUzeNqPEXC/ZQw2YrHqdZrILrGp9wkMGUCGScwddbU7a28tMYGzxRaGQJUd8oySurUJPIKEyO3hdlCNqy1Hkd9lrRX+99ZPx+qjZEEEkhiB1b6i1t15RMMpgYkQUZ1xyoJbAqfQHGHbvWQh83h8rk1CU5wgG5ntQhvy1fgm/KNXil1EcDCx6h2AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DG1Mb2nos3nUEy8IT1jrRZ9PhoQGru28BWD1hJshWFw=;
 b=oIgw4lo3BPl7Nj/TK2cQwEqqk5uuV2gTyzZ7GUQzWW6J0GaI8e6Wfb7BLW6vWxitZTcttIzj3+kZqxLOjS+WC8sdkEoZD1c+qShQ3YKQibklixxJ8Qrm71aE9goMrbjaBBiAMTy+4UUVf/MFI0X7Y1PVmgRYUi98wmjECHWjORMbrEh/DN/5GwOwGgOO9KcIjXHwxtDD8D/nSzug5HB8DjezLLJP3eV6lF6V/4/KhMHG4XOCXvXRWpgqAztfH/SK5fyyVktZYIvDHojVF8rys9w8Lj4bqZNU/7q9uFMINbKEykJugsSRhZ7UT2wbPEEI5H99GJs4jjNM0J7SwPNGkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DG1Mb2nos3nUEy8IT1jrRZ9PhoQGru28BWD1hJshWFw=;
 b=SWOaGLHqcGtiPElgk30zp5qSaUDcZiIFZlzVHrqb5SZu4n/VTnlAMI1eUV6BsuedgTbVg8+8s2pqCDRpRFqgBzonESsimw0YvK947fcbtwIBVsf47w+Jc7cI6wb3UG6lNdgZ+xgUjP8/EFF24X98NWEq+za4RpMkgLqoZNwtPZ4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by CH3PR12MB8233.namprd12.prod.outlook.com
 (2603:10b6:610:129::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 01:28:25 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 01:28:25 +0000
Message-ID: <95fc9bb4-bafc-4ef8-934e-5239eb5c0912@amd.com>
Date: Thu, 17 Dec 2026 12:28:14 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 16/23] dma-pool: Align shared atomic pools to the CoCo
 sharing granule
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Marc Zyngier <maz@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Will Deacon <will@kernel.org>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Andy Lutomirski <luto@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org, kvmarm@lists.linux.dev,
 patches@lists.linux.dev
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-17-aneesh.kumar@kernel.org>
 <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com> <yq5ao6alkazv.fsf@kernel.org>
 <yq5ald5pk82x.fsf@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <yq5ald5pk82x.fsf@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY6PR01CA0131.ausprd01.prod.outlook.com
 (2603:10c6:10:1b9::7) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|CH3PR12MB8233:EE_
X-MS-Office365-Filtering-Correlation-Id: 144c3bfe-7f42-4135-8e64-08df5bdd0b95
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|7416014|4143699003|11063799006|261022105027099003|261026121527099003|261026140227099003|261021135927099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261009221727099003|261009221227099003|261009223327099003|261009223027099003|261028144727099003|261009220027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	lEQMUsQt+2Cj31WNDSGNTBCOL0DPboMqrDzwCaNkb7/xEu1MPq/HmuA8teyaQ1ioWyeZW7F9oRcoACy0b72eKXfIzlzgXkwPdtwC0f0umaYwriYNhNNC1JCNhtGXPUWWGpeUqqJ84YYgSb24nFq+7PKWit6M61cT1LZ1hfJqKM3oZx4FRLWHT1ZPIgjG94dkjKNYwgm4Mqgg8FyecchuQzj5y9wq0J9FXCdUTUranYu4Mm8WnLwWA3qn3IzJ50lOHJ1cFPASC3Z9a5uZoity2qKKAMySm4PqGSf69HXw1Y4fbQlOv/kjEvUHPcDYwlm8yO8Hn3gzLBbJo2OzU6ZnAu1TF/ablDMog0j/jrQFgt+ybO8QWTe/kJMvEpDvtNrSPx6lqQyg7HBLwWsp9JiHEgkv6fv+8qD/EpKZ7zewM4Dat1uWNf3htVSw6sQWa4p9bpoSiPWVHfLnGhI5JCRPTakk4tTLNZrXS9UgzdZPZfLlNNjaInVTGeFn8EcN8bgh8lzEWEe0dyzBqYsohOXWDHepyoW2IpSi0qp0ObQAz6lRctNtjGxXSq3c9CVVI+rPItZCb2SgJYrM7KFAMGGUcEt5zsrQhoNNkLbJy0Y9bqxZTTbsS9S2gufh/eCIvE3N
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(7416014)(4143699003)(11063799006)(261022105027099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261009221727099003)(261009221227099003)(261009223327099003)(261009223027099003)(261028144727099003)(261009220027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OElzWmxjMy9nWFgvbU1hZTlldXQxSEt1eS8wN2hEcU5vbHdsWlNaRGxQTHFl?=
 =?utf-8?B?MlgyUzFBalNGL1ZJZi9DNW1zblZRSk5sYms5N25HNmNUQWlPS083U1ZiZ1Fi?=
 =?utf-8?B?N2JtbFdndVB1ZmtmaWNYN0pYaDVaTkJsWG94U1oyYkZSOUxqVWFOQmJUbm9O?=
 =?utf-8?B?N0hvS3ZxbzVEMjRMKzFhS2JEWS8vaERUVm1VZVV2emtZVFpvckU0R3ZvT2RL?=
 =?utf-8?B?YmN1RndnS2ZkWkR5WEF0d2xhSmtxdHpSQzlESVJ4eks2ZnJEUktIWVdkbE84?=
 =?utf-8?B?Q3NlNjlENmZ1ajE4bWxoZElFREc4TG1PVnpEa2orb0V1OW05aWtUMmhtK1JO?=
 =?utf-8?B?eU5MeXRwRWZyL1A2dExRVHYyU3JIN3RWYWlENWUrTndtTkFXYlpVengvRjNF?=
 =?utf-8?B?TFY4ZkFPNWp1VkhhRG12WWVodCtlNlhJOWgzTkhDd3ZpaGZWSDQrYXE2SUxO?=
 =?utf-8?B?WnoyRDhHUjFNSTlLd3dsaHh3Yk1ZWUM0amFWOHFVcE9sSjRhMnBFM2w5bEh3?=
 =?utf-8?B?QjloalNpZG5hZitsYmpFby8ydTdRdXpIN2dOcm1WQmRiZEJhSisxZDhOQXMy?=
 =?utf-8?B?NC81NEcwb1NxQk1pck5mVmZ5MFh5UkZhU2trK3B3N0U3K2twNFp3bGVINzMz?=
 =?utf-8?B?SXJycnFhQnFNcTM4cklkNTN1MmlQTWdXUDRsOXArN3BKWWxjaGUwNnpjZkx5?=
 =?utf-8?B?cTBpejhSMjFLd29nYWlmNXRJbVVvK0R4Zi8zOENwM08wSW5OUytjUTRWZjN2?=
 =?utf-8?B?amtTVHorM2lMZ0JyZjUzbG1qNlZsMWd1T0ttMnpoK1hNeHJSdndjcWV0V3lY?=
 =?utf-8?B?M2pHb0FZZnpyeHk0cE92cENkU2Q0QXQ1alYyYnhlYnZHTWhuZ1VkaU9BWGN5?=
 =?utf-8?B?QjZIbGFSYjBlSldCTExHZ2xvVW5xM1A1d0oxY2xUV1A1eURzWkhZdEhnRGFz?=
 =?utf-8?B?OVdEUkEvRFpJRkM1aWp2djNiclM1ZFpnb2RJMlZLYlA2bVJBRFpER3gzTWkz?=
 =?utf-8?B?dk9sRUxuRTAvWTBRclhDTW84eXZTOWk0OGhlODdnb3dMTVZ0bGdUU0U4NUZa?=
 =?utf-8?B?RTlabHJDeTBUU1J0WGwrSnNiV1dvUWVpZXhjbXZJQVZKSFZWOXVJdlVWVVBX?=
 =?utf-8?B?ZDJmeHlQYzNqQyszZG91VUpjY2ZwcEV2cEZVZVFNTlgwY29acFNrUmphVzc3?=
 =?utf-8?B?QlNNbmpjWng1VWNhZnNDMTBGK0VwMzdSWU1XL2FGWWZvNThZNjJLYnlNWVJ3?=
 =?utf-8?B?TzV3ckl4bmxUaGllc3BzaWoxaGJqTmFrYzRWcEliWmNJMlJjQ21jRERwdlRv?=
 =?utf-8?B?TDRMVXdMbXY4aFg1b1lwUW9XaUpDRWFwMDdidG51czdFMll5cGFPdXlTcytv?=
 =?utf-8?B?N0dkS1FJeTBMSHhaUnR6RFVmbnZ0WkRnL05aeXNMYnFWaFVHQXBwaWc0bUFh?=
 =?utf-8?B?b0wzcTdqN0tpME9qUEh6Zk5mcHpqU1FDRHY0d1VUNjcrdm5pREptMk4vU3pC?=
 =?utf-8?B?ZHBJbCs4TlB5UW02SjgySFRRNXdhMzllZEtISytaMFdJdXp3Z0pubjJXRVdH?=
 =?utf-8?B?cUp3dTUvUWREellmMFJCWkI3Y2tncnVqdUhhNVdjajRsZGhrQk51ZHg4WHBt?=
 =?utf-8?B?SWxkelJiNXRXbmlZSkZzU0NvYVBucGt6M010b3F1b1NvYlA0NWQwZ09EMyty?=
 =?utf-8?B?K3VvUjA5T0ZGdVVUb0NtMm9nWXJ1NE4wRHZVSFg5alM2UE5SV0tXMUZFMXB5?=
 =?utf-8?B?eXdQWWZZWlZGOXNDYTdTVGoxdHpoNlE2OWpTR1pWV1p4QkF3N2RGdHEzb3JZ?=
 =?utf-8?B?RXRqUXF4WkZSVDF2VkFSSTVITFo3bUJlYkM5NWhWQkxqaTdxL0RIRHk5ZVJF?=
 =?utf-8?B?NW5iK3pzRmFUSmVkYnZyVkFRM3huMnAvRGtYdzlqRWVDbHBtR3hoMnN6enpR?=
 =?utf-8?B?ZlF0RmdTdTVsenFqcGhWNU82WnVuNkZ6VStNOUFRaTFSUy9TNTNReCt6M3Js?=
 =?utf-8?B?R0lnL21MclVnZndSaG9oWXo5MlZhTWhnR0VVOXhqWGNBWEJoWlFnNGF6Rlhm?=
 =?utf-8?B?Wk9DYlB1dHRpa0hVR3J2RU8xb2JWZWVNTWpXblpKWE5jaHhDVnIrdDlBME4r?=
 =?utf-8?B?ZEFwdWEwNHRmV1JnZmxRN0RhR2NTZElPVTdPdDFRYWQ4emhWUXl1WEZNR0NI?=
 =?utf-8?B?SE5uT0dNQkpZdGZYTEpmcUNzTHNVNm9JQ1Qwd1FmM2tzRE9jUTlkdWlzK3ND?=
 =?utf-8?B?TFRab24xUkF1eHRCU04rT25nVFY0TEJpSTZoQ0VFc3V3WS9wNExOdUh0b0di?=
 =?utf-8?B?emJORnUvMjVISDNFYkxqMVZqeGt3OTg1WWVXYS9PK2hqS1I2ZkptQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 144c3bfe-7f42-4135-8e64-08df5bdd0b95
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 01:28:25.2816
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lPWHAFi3XfOMrIVQYx79AFLFSKUs0EVmIxPlVdmqo7k/fF7kEvgSnll24HqCZqmD1rBBsZkckSu3+ituy6gmOA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8233

On 16/12/26 18:17, Aneesh Kumar K.V wrote:
> Aneesh Kumar K.V <aneesh.kumar@kernel.org> writes:
> 
>> Alexey Kardashevskiy <aik@amd.com> writes:
>>
>>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
>>
>>   [ ... 59 lines skipped ... ]
>>
>>>> @@ -92,6 +95,21 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>>>>    	int ret = -ENOMEM;
>>>>    	pgprot_t prot __maybe_unused;
>>>>    
>>>> +	if (dma_pool->cc_shared) {
>>>> +		int err;
>>>> +
>>>> +		err = cc_shared_round_size(pool_size, &shared_size);
>>>> +		if (err)
>>>> +			return err;
>>>> +
>>>> +		pool_size = shared_size;
>>>> +		min_order = get_order(cc_shared_granule_size());
>>>> +		if (min_order > MAX_PAGE_ORDER)
>>>> +			return -E2BIG;
>>>> +
>>>> +		attrs = __DMA_ATTR_ALLOC_CC_SHARED;
>>>
>>>
>>> am I correct to assume I can ditch https://lore.kernel.org/r/20260916115159.1938195-10-aik@amd.com now?
>>>
>>
>>
>> It is not clear to me why that change was needed before. We should
>> already be marking things correctly. This patch passes attrs to
>> dma_alloc_from_contiguous().
>>
> 
> 
> I think I now understand why this is needed. We should do something
> similar to swiotlb_map() here. How about the following?
> 
> commit 2b5bfcdcc874f0e14669b7aa09f7f4cf521ebe6b
> Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> Date:   Wed Dec 16 12:14:15 2026 +0530
> 
>      dma-direct: Derive SWIOTLB allocation attributes from the pool
>      
>      A restricted SWIOTLB pool can contain shared memory even when
>      force_dma_unencrypted() is false for the device. For example, an SME
>      host may attach a shared pool to a device that supports encrypted DMA.
>      
>      Return the pool's sharing state through swiotlb_alloc() and use it when
>      checking the DMA mask and constructing the DMA address. This allows the
>      allocation to succeed with addressing that matches its backing memory.
>      
>      Also use the pool's sharing state when mapping the buffer into
>      userspace. The allocation attributes are local to the allocator and are
>      not passed back by a later dma_mmap_attrs() call. Add
>      is_swiotlb_shared() so this check works for any SWIOTLB pool, with a
>      stub when SWIOTLB is disabled.
>      
>      Fixes: d5fd03cdd6c0 ("dma: swiotlb: track pool encryption state and honor DMA_ATTR_CC_SHARED")
>      Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> 
> diff --git a/include/linux/swiotlb.h b/include/linux/swiotlb.h
> index 5f24edf47b68..f0e22644ba85 100644
> --- a/include/linux/swiotlb.h
> +++ b/include/linux/swiotlb.h
> @@ -176,6 +176,12 @@ static inline struct io_tlb_pool *swiotlb_find_pool(struct device *dev,
>   	return NULL;
>   }
>   
> +/* Report the backing memory state for an address in a SWIOTLB pool. */
> +static inline bool is_swiotlb_shared(struct device *dev, phys_addr_t paddr)
> +{
> +	return swiotlb_find_pool(dev, paddr) && dev->dma_io_tlb_mem->cc_shared;
> +}
> +
>   static inline bool is_swiotlb_force_bounce(struct device *dev)
>   {
>   	struct io_tlb_mem *mem = dev->dma_io_tlb_mem;
> @@ -206,6 +212,12 @@ static inline struct io_tlb_pool *swiotlb_find_pool(struct device *dev,
>   {
>   	return NULL;
>   }
> +
> +static inline bool is_swiotlb_shared(struct device *dev, phys_addr_t paddr)
> +{
> +	return false;
> +}
> +
>   static inline bool is_swiotlb_force_bounce(struct device *dev)
>   {
>   	return false;
> @@ -290,7 +302,7 @@ extern void swiotlb_print_info(void);
>   
>   #ifdef CONFIG_DMA_RESTRICTED_POOL
>   struct page *swiotlb_alloc(struct device *dev, size_t size,
> -		unsigned long attrs);
> +		unsigned long *attrs);
>   bool swiotlb_free(struct device *dev, struct page *page, size_t size);
>   void swiotlb_free_from_pool(struct device *dev,
>   		phys_addr_t tlb_addr, struct io_tlb_pool *pool);
> @@ -301,7 +313,7 @@ static inline bool is_swiotlb_for_alloc(struct device *dev)
>   }
>   #else
>   static inline struct page *swiotlb_alloc(struct device *dev, size_t size,
> -		unsigned long attrs)
> +		unsigned long *attrs)
>   {
>   	return NULL;
>   }
> diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
> index eb8612fa5b1c..5dc54ba84101 100644
> --- a/kernel/dma/direct.c
> +++ b/kernel/dma/direct.c
> @@ -70,10 +70,10 @@ static gfp_t dma_direct_optimal_gfp_mask(struct device *dev, u64 *phys_limit)
>   	return 0;
>   }
>   
> -bool dma_coherent_ok(struct device *dev, phys_addr_t phys, size_t size)
> +static bool __dma_coherent_ok(struct device *dev, phys_addr_t phys, size_t size,
> +		bool unencrypted)
>   {
> -	bool require_decrypted = force_dma_unencrypted(dev);
> -	dma_addr_t dma_addr = phys_to_dma_direct(dev, phys, require_decrypted);
> +	dma_addr_t dma_addr = phys_to_dma_direct(dev, phys, unencrypted);


Well, this approach does not work for my niche case from my other email in this thread.

My variant worked as here force_dma_unencrypted() returned false, dma_addr did not get the offset and the min_not_zero(dev->coherent_dma_mask, dev->bus_dma_limit) check passed.

To make your variant work, another patch is needed:

--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2767,7 +2767,7 @@ void pci_device_add(struct pci_dev *dev, struct pci_bus *bus)
         set_dev_node(&dev->dev, pcibus_to_node(bus));
         dev->dev.dma_mask = &dev->dma_mask;
         dev->dev.dma_parms = &dev->dma_parms;
-       dev->dev.coherent_dma_mask = 0xffffffffull;
+       dev->dev.coherent_dma_mask = 0xffffffffffffffffull;

as for reasons I do not understand the mask is just... 32bit. I need to either set the coherent mask to 0 and rely on dev->bus_dma_limit or increase it when the TDI gets accepted.

The "niche case" is "let's test vTOM in CVM + accepted TDI by enforcing SWIOTLB for all DMA allocations" so not very useful for real systems.

Back to my patch, I thought since we say "SWIOTLB is always shared", enforcing it right away would be easier to follow.

Thanks,


>   
>   	if (dma_addr == DMA_MAPPING_ERROR)
>   		return false;
> @@ -81,12 +81,18 @@ bool dma_coherent_ok(struct device *dev, phys_addr_t phys, size_t size)
>   		min_not_zero(dev->coherent_dma_mask, dev->bus_dma_limit);
>   }
>   
> +bool dma_coherent_ok(struct device *dev, phys_addr_t phys, size_t size)
> +{
> +	return __dma_coherent_ok(dev, phys, size, force_dma_unencrypted(dev));
> +}
> +
>   static struct page *dma_direct_alloc_swiotlb(struct device *dev, size_t size,
> -		unsigned long attrs)
> +		unsigned long *attrs)
>   {
>   	struct page *page = swiotlb_alloc(dev, size, attrs);
>   
> -	if (page && !dma_coherent_ok(dev, page_to_phys(page), size)) {
> +	if (page && !__dma_coherent_ok(dev, page_to_phys(page), size,
> +				       *attrs & __DMA_ATTR_ALLOC_CC_SHARED)) {
>   		swiotlb_free(dev, page, size);
>   		return NULL;
>   	}
> @@ -292,7 +298,7 @@ void *dma_direct_alloc(struct device *dev, size_t size,
>   	}
>   
>   	if (is_swiotlb_for_alloc(dev)) {
> -		page = dma_direct_alloc_swiotlb(dev, size, attrs);
> +		page = dma_direct_alloc_swiotlb(dev, size, &attrs);
>   		if (page) {
>   			/*
>   			 * swiotlb allocations comes from pool already marked
> @@ -441,7 +447,7 @@ struct page *dma_direct_alloc_pages(struct device *dev, size_t size,
>   						  &cpu_addr, gfp, attrs);
>   
>   	if (is_swiotlb_for_alloc(dev)) {
> -		page = dma_direct_alloc_swiotlb(dev, size, attrs);
> +		page = dma_direct_alloc_swiotlb(dev, size, &attrs);
>   		if (!page)
>   			return NULL;
>   
> @@ -640,7 +646,8 @@ int dma_direct_mmap(struct device *dev, struct vm_area_struct *vma,
>   	const pgoff_t pgoff_end = vma_end_pgoff(vma);
>   	int ret = -ENXIO;
>   
> -	if (force_dma_unencrypted(dev))
> +	if (force_dma_unencrypted(dev) ||
> +	    is_swiotlb_shared(dev, PFN_PHYS(pfn)))
>   		attrs |= DMA_ATTR_CC_SHARED;
>   
>   	vma->vm_page_prot = dma_pgprot(dev, vma->vm_page_prot, attrs);
> diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
> index 32908a559bcf..bcd6782f450b 100644
> --- a/kernel/dma/swiotlb.c
> +++ b/kernel/dma/swiotlb.c
> @@ -2000,7 +2000,8 @@ static inline void swiotlb_create_debugfs_files(struct io_tlb_mem *mem,
>   
>   #ifdef CONFIG_DMA_RESTRICTED_POOL
>   
> -struct page *swiotlb_alloc(struct device *dev, size_t size, unsigned long attrs)
> +struct page *swiotlb_alloc(struct device *dev, size_t size,
> +		unsigned long *attrs)
>   {
>   	struct io_tlb_mem *mem = dev->dma_io_tlb_mem;
>   	struct io_tlb_pool *pool;
> @@ -2011,9 +2012,6 @@ struct page *swiotlb_alloc(struct device *dev, size_t size, unsigned long attrs)
>   	if (!mem)
>   		return NULL;
>   
> -	if (mem->cc_shared != !!(attrs & __DMA_ATTR_ALLOC_CC_SHARED))
> -		return NULL;
> -
>   	align = (1 << (get_order(size) + PAGE_SHIFT)) - 1;
>   	index = swiotlb_find_slots(dev, 0, size, align, &pool);
>   	if (index == -1)
> @@ -2027,6 +2025,12 @@ struct page *swiotlb_alloc(struct device *dev, size_t size, unsigned long attrs)
>   		return NULL;
>   	}
>   
> +	/* Derive DMA addressing and CPU mappings from the pool's memory. */
> +	if (mem->cc_shared)
> +		*attrs |= __DMA_ATTR_ALLOC_CC_SHARED;
> +	else
> +		*attrs &= ~__DMA_ATTR_ALLOC_CC_SHARED;
> +
>   	return pfn_to_page(PFN_DOWN(tlb_addr));
>   }
>   
> 

-- 
Alexey

