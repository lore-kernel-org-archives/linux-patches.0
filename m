Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798105090;
	b=ySref65MwUVSIvRjP7kYaxo7b7mrHeFXcRGRFiiiYAb4NTB6pyLA1nELDHkYRafS6CQW
	 mwdcSUMJDZxYF4WdPtZJdtTudZnvidN+ZBLbujq535nCXuk5IlQnt9u6CPui3RvaBcaIG
	 zW5mBvaJZae8prua/rRXL96nHJTs/Z90YceDwlmwz0B4Zahx7DoYUM6sLnh6+KjbwTwLy
	 737LkO2nNHv0JbW996lfKyj7yMWqU59OmPbhYI4MT1O4Bhw/125DxBanjwwP0cn3YSyzt
	 sHbibHNDeXNAy3Jz21U02pQtLe6fGoMjlIvI0IKXvarCF1NLGVminVpEIRMtuMlEUeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105090;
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
	bh=mzBxZ13voyC3fxGuWv8MMqepHaYxqytqxDnS3RsBqxw=;
	b=E3k1K1IL9fTFBQ3zVDaOSJQ5II7BebTLNNNbzjlZkCJBSzBsrQDJdJn1zZVLrAVZ6TNc
	 QqI4/PGLS0PH+GOrctZzz61V1K/8hvH99kZctUs5mUEn3l5vc4X6ymeI6a9agWJQ3PvqQ
	 0eP5KgWU51tu+zsqcz4QVaHHnMC0P44TT0QeRgO8W9K7w4Oy+7RAgS3etVWZZbDtfSbw2
	 mj1+meJnH5U6QDUziotloob8LJNxH0JK2rxrzay+T0pzm76DFqtt2do8QBgoQcRP8A4gx
	 CeiMwArMj34fpYUbdE2As9xMjKBXksmxOgJ0GBBnCIeDk/ku+LdHuMTl1eG+bXs1lBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MsFzHAyD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.32
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012032.outbound.protection.outlook.com [52.101.48.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2634606A31A;
	Thu, 24 Dec 2026 09:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2634606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MsFzHAyD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=weAptDytSznNvlMpZ+RrRiT3gwXE1M0exx/6xQJ2wHr0axnIgOJmoMXB5XB1jiR0AkNajSJyhwlBQ++nA2TDD80NKXQEoa84gHDr21RAslob8M0tumwDuv9VJqnJ2s0pWQhn1qX1NDc06KEc3afeZ4xOBa2jdsfWHPJ0awo3tTNfO2Z5vIVRkR1ch/o/z1g6vTqV2wddNUTgeECjTkwVK+EdYve9q1GGExDqn2+8UGsem1eZc/5d23hOPxX7DObEeErV3mNXUABsqXYi+YffKoXVkHXTELoZc0q8zewYZm1zpL3tCZXaRIF9nfDomt+pSWAw15loofy7JEgIzOb7CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mzBxZ13voyC3fxGuWv8MMqepHaYxqytqxDnS3RsBqxw=;
 b=yAujbJY7XpzpRwWdJddfF+9ZZNBZWLPnDBcvZ8r6nPMXQdWfdupNaouaLIlNi4A1WxT25QKMmIPYKaFl2hSHARIfvfncyGKtxUOw6ig0PulIRThMdBtuYUhVOBFRZPxAAiKJkjC1N+WFWV72QILokuSvY0dHrmkzCiASzOjCFY7vUDstDifnB4+gTichtseup+GbXFRbNheITwQ0RtDWZqbnD82MA19yiEUsSAg7LK84tuxfjzCXr/qngRkki7ZusYWLyX9aNIU18je9x4JWHvEDXXWqt4TtGEL53vAyTteTofPzZVPimjncj+6YA9p0WaAnu4hHkAypQos9+qDpMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mzBxZ13voyC3fxGuWv8MMqepHaYxqytqxDnS3RsBqxw=;
 b=MsFzHAyDbL0TppRIWJi35Y7JPGBDAXzfGOzYWWdk+pYw32mzw8Dh5pwHu6HZhd6cyqsw1aInxq2mxLbgqer68YgeGMNfJZctwdMDRdhvWbhiUKsUHVdkPSF+RjevtCJXgQ/7G1i0vvm3pglcKfNHiNhj0BLX9Jgf+tKW4hp0+AI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by LV8PR12MB9182.namprd12.prod.outlook.com
 (2603:10b6:408:192::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 09:34:47 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 09:34:47 +0000
Message-ID: <b02e82b2-24aa-42a4-8491-a35e7975b115@amd.com>
Date: Thu, 24 Dec 2026 20:34:33 +1100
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
 <yq5ald5pk82x.fsf@kernel.org> <95fc9bb4-bafc-4ef8-934e-5239eb5c0912@amd.com>
 <yq5a1p7gjsga.fsf@kernel.org> <2929e574-d04b-4cc4-b618-40f5f0aee83d@amd.com>
 <yq5ajykz3wzg.fsf@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <yq5ajykz3wzg.fsf@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0130.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:209::10) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|LV8PR12MB9182:EE_
X-MS-Office365-Filtering-Correlation-Id: 593eddfe-c9ee-4c90-a0a4-08df61a1264e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|10067099003|261009223027099003|261021121427099003|261102123227099003|261022115727099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	5eyNPyCMvllpzb9ON3S0rU+kgzVy4q6X5CrtJDoJ61k2y77KVVhNx3bMDTAzLagHIHWzFyqrcA0GLeBkuz8Mh1vtHbN3dfnk6Z65mRchSJ/fok+XQpcVEwqJfzHEkktSYBZTxvhIggarPowvlcLn0xSviT955B8CCXs5+3io4uvbwyjmHRcke4uGgQNOnOkzDRI/igyLccxguI1KjPOA4nonP0QOlrK9OO638/fMpIZsRrvq1FvoaQv//eBAXwucUfhBNQHuYBHBQ1d/GhgcOo14CkOL6XXY3Qn33LK3PXDlvQEvFYo+Eg0j0Rzn47ujdPP8bx8+6jpKS8lxCMYRTpL64pusKIU+50pj0wHTTtevHCaCjKYA8TKm4HffOwDT2NcOLJaK2eTeKo8x3+LvsNEuMSaKZbVZDIINrmDaDpU210lfYAjvvkIDxEFJRYXXj+X9RFXWse75NO6aXECalxd/C94Hx7c5FQEiCTIRrlVoM72hU+gLhnmzVJ5M8N74VWUT9BiVuMnBgfL9mtEE01Gd8QcfaGRyKhNKxn2W9A1S4/Di6cPyKkASUkx4ip+PzGJ8yG++glv6BjJ82iW1EUBA4E+XRkZzfaormKhF71eWTI8N3jNkxwr2rXoEdJdZGiHwuQADbzUt7/Ry51EiJ12KEXGQOAVZVKo28xD7dH8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022115727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RXJPYm9OYmJpeDluQmRDVFZIZDAvaGhSd1g2T20wcUJtWFNBbERyZnJuR3lN?=
 =?utf-8?B?R0ErQTZZK1JhSTJUdGJIbEw4dEFrUGpaMlRwaFBrMW1JM2p3dGJNTXZwaGxt?=
 =?utf-8?B?d3BZSjJybjM3eFlNMkxIdVdPUmNzTVFtOGRaM1o4dWtwbGVyNXdFNDFyWWhQ?=
 =?utf-8?B?aW9TR1ZXRlYvKzJnT1VCQ01HYUJtWkdhRTgrMTNOM0EwdHRQNFE2NTdxaVBy?=
 =?utf-8?B?cWVsSW14a3l3ZVBVcUcvYk52SENaNmphN0didFBhNnlVUWZLUVI3NTErNUll?=
 =?utf-8?B?cE5aQXVWakpDZDdqQlAxTjRxdCs3VG1sNFdkWUI5M290SFZZRThpOWI1WWRS?=
 =?utf-8?B?Ym9RbVNTZm1zU3FRcWRmQkFjTUNSN0VCZkhPT1p5T2Y5VHNWakx0MXVpMEhq?=
 =?utf-8?B?VWROQjZhVDFBK3pFTE5YM3hvelRzVEVjdDVlWTNHeFY4N0F4RGtGeWdWZHFK?=
 =?utf-8?B?LzZ0VE5TdUJKYUg5TnZFcmdWSlNtUXUxZVVucVg5eTIvMmo3WG9BYnJuQlc2?=
 =?utf-8?B?b2M4RHBrUG5XaW1VWU5HTzdQdXhBQ2tZSU5uSGpmQ2l4ZExUWnpFVGNiZ2F0?=
 =?utf-8?B?Wkd2K2lUMUhoNlJDNWNHdkFzc2lSNHlnTjFrMDFOb3k1MlEzTC9VTTlZeE4x?=
 =?utf-8?B?aGFWamord0l1MnFFRlpYd2xiakhpdEd0U2J1OGRzUWFHTmhjRXFNbDkvU29K?=
 =?utf-8?B?TWVVYndVU3ZaU0Q3dXVMUlc5VlJDczk4Y1plc1N1UFhUOFJPZUszdGpuNGNC?=
 =?utf-8?B?ckxoYTNEOU93Vy94NVhnZ3IxWG9FV1ViQlJJM0c2LzNGdUxJdnhQQXhPd0ww?=
 =?utf-8?B?bGx1eXZOUnduRkVEMTBsL3RveEd0bmpWUTFIS0lxY1V3b3huRGtRRUJJdUJX?=
 =?utf-8?B?dkErdU9LMTBOK0ZoK0JqVHFpeEMwd1VZdkVqNlJTZFVzVnVEdzVkeXVGT0FI?=
 =?utf-8?B?TVFZTUN3RitnQzUwOG5qVDdYUzdXb1VzdUQ1WFFBOFo1RU5VOGJlbEhUVE5o?=
 =?utf-8?B?WEo3WUNWNEFSK29tRlRJZVpnSjZrVDczY2tZQWxDZ0JEOWgzMWlKamF5Q29a?=
 =?utf-8?B?N0RBQVNOTFdrVzB1OWt1SnJBelQvN1FVRWp5cDdVOHVUajJLQjByNWhPMXVh?=
 =?utf-8?B?Tmh6dk1mY0JSQ3dpMktUeVRJc0tWMWovNWY4b2UxZXoxSklzalpYUXo3d0Jy?=
 =?utf-8?B?SFhhT0lCYUxsOHZ2QjlyTmJ2SG1MTTRzU3RvV0JYMVFjaCtud3dvcjJjQlNB?=
 =?utf-8?B?bm0wNVJBUkNTZmNzbmcwUHRSUHFyR0pUMWNzVkVhR00zajY2aWI5WnE0TjJa?=
 =?utf-8?B?QnJWSmVaQ3JWMkpIc0JISFhSUnBqUEdDeER5eUh5ODR2M0JQUEpzQVB1UUsz?=
 =?utf-8?B?SU5VblZycVp5eDhqTEx5MGRaTWRWV0ZWOG9haHhDZyswT21Pb214aTNWVWZG?=
 =?utf-8?B?cFBINFF0ejhyOVV5NVgwaktyQzFQbjNXcnVmQlZHTTBYcmlBRXJReTVreGVL?=
 =?utf-8?B?V2Z2UWRRS2FqQ3ZrTWU4YW5qSDUvNGxtNG8zZjFpUnBiTyt5dmxDMHc0OW1J?=
 =?utf-8?B?dWRNeEI4MUwrQ2JsUUxHL1BvamQ5WmpKOVl0VndtdzNXc0lwQmRGSGlVMFRF?=
 =?utf-8?B?aEk3M1RMZmtBcUw1Vlc3OEpaQkEzUXFBcXE2NlFTQzg0YVFwaytjWVVnNHdD?=
 =?utf-8?B?ZzBKN2kvUTQvMUw4V3dCYnFwTlZjYmg1MkIyRS9FTFBPbWFhNjhDcjZxeDI4?=
 =?utf-8?B?a2c1Ti91QnhTbjBSNU1PanB0V215c2tQbXdDbE5RYjFBemYzZVZvMHV6Zndk?=
 =?utf-8?B?emVOTUIwUzByb2xmUEhOb092R2hqdENQV2hhNUZ2MzJsajkrNlBKbitTVDh1?=
 =?utf-8?B?NWFkUTJEc2dCL1l0K3pTenRLTjNuQ2pIQzdqVnBkRlJqUmhRWWdVeCt3MGk2?=
 =?utf-8?B?cGRwdmM5NXhaUFBVN29CZk83MVc2UEE4MzdTeHVyZ3RNa3VKd3V4cktYdFBN?=
 =?utf-8?B?K2Y1UFNLTG9XdGJ2V0dJY1k0WG5lcGRmUWkvZHhld0JGNUpRUGFNSmRuVm5v?=
 =?utf-8?B?NXR5REZLMHl4NE1ReGN6Mldtd2dBSGRjOUd3RjRqRHcxSTBxYk1zT04ra2N6?=
 =?utf-8?B?UldmbDdoVjZYNjQ4eWZBWlc3ejdMeTJVenlHRkJnMEdMUkJIN3JrSk9DR1A4?=
 =?utf-8?B?U1FTSmlzQTFmQUR5MlFHdHY1K2xaNGdYOHpjVEVBelZPOHhnbGJWS1BCbTRl?=
 =?utf-8?B?NlRDd0dabFo0ZDZDeUdGRVNJWWdqb2Y0b3hheC9aOStQaGs5WWVjdmcvTXZq?=
 =?utf-8?Q?G+r2Zfi1sI2QW8iubB?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 593eddfe-c9ee-4c90-a0a4-08df61a1264e
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 09:34:47.1199
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 25ee7+Pcsmz0KtXDM9I23TtEGzNt0wxi0qoN2StB1QqpI/MuUTMeq+2BLrJMkVeVPLLlB6UckSKqQdd9BzRtOQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9182

On 24/12/26 19:26, Aneesh Kumar K.V wrote:
> Alexey Kardashevskiy <aik@amd.com> writes:
> 
>> On 17/12/26 18:07, Aneesh Kumar K.V wrote:
>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>
>>>> On 16/12/26 18:17, Aneesh Kumar K.V wrote:
>>>>> Aneesh Kumar K.V <aneesh.kumar@kernel.org> writes:
>>>>>
>>>>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>>>>
>>>>>>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
>>>
>>>    [ ... 141 lines skipped ... ]
>>>
>>>>
>>>> Back to my patch, I thought since we say "SWIOTLB is always shared",
>>>> enforcing it right away would be easier to follow.
>>>>
>>>
>>> We currently use shared SWIOTLB memory in CoCo guests, but we track that
>>> explicitly through io_tlb_mem::cc_shared. I think DMA addressing should
>>> follow that field rather than assume that every SWIOTLB allocation is
>>> shared.
>>
>> sure but returning modified attrs from an allocator is just weird imho
>> - the caller asked one thing and got something else. thanks,
>>
> 
> Another option is to reject allocations from a decrypted swiotlb pool
> when the device's allocation request requires private memory, instead of
> changing the requested attributes to match the pool.
> 
> The pool's cc_shared state would then have to match the allocation
> request; otherwise, the allocation would fail. We do this already.
> 
> struct page *swiotlb_alloc(struct device *dev, size_t size, unsigned long attrs)
> ...
> 	if (mem->cc_shared != !!(attrs & __DMA_ATTR_ALLOC_CC_SHARED))
> 		return NULL;

That's worse. I am doing only semi-legit thing:

===
diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 53119065ab630..fb1898cdd9c12 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -506,6 +506,7 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
                 return;

         io_tlb_default_mem.force_bounce = swiotlb_force_bounce;
+       io_tlb_default_mem.for_alloc = true;
===

it is not so unimaginable config...

> 
> -aneesh

-- 
Alexey

