Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798086900;
	b=F+DuMKrIPQZAzAYhPG8I66HMNbrpPxUGxEOblLaaxPT8JWwMk6Dv9mlPE992gTIEOqvb
	 LuQOFThLyzck3n6Eq8/89jOwvPJ2GFnV67peSBxMrxE2jLQyzFgxGGHKw4XmPjQaWXIrb
	 Cz4DxXDNSWf3VXblIllNBAI7ht4xbL3XGqpgM0Z6w9JC23iySKhfXy6Jt94z8sNdJmL3R
	 x4/Cgh/Xgflv7YVfksfcH9glwe20RdYCcn2AGONIFDAQCpdq5mnNQf0+fx9zvXYjRkdkD
	 RyCZs1tJRcubo37Go5VecxyNbkQ1EsbVyWCe8XNMvfKr7iIyWUrcFUG/7FQXUW+gcag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086900;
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
	bh=3IzFoUz6GdQ/JOxltLTgDS/QyZajeIJsSlvlyLzNwgI=;
	b=qM/7Oo8DLkpnEuZT8pSlX4uAO2iE8twJbikBk5FZdTLjZUUFIWiePjNEzQUEasZUUdRg
	 lgexJm+gEzpaijCQrLQVyvhTk0khoh2BX12TKQw6kwPPZQ6v0Mj2SrVoDmeVoG8K+PfLb
	 pbjAnNSyLjKxZ7TdQBB+nFwktkYilpvtUamHbOnzlTNliGvAyq8UtKjF1TR4VU2Sqf2zb
	 mnVbhl/TfKRIBGT+6mMrPUzX7eZyPf4tpa7ScWix9q4ouxemPvSQq5KZNcTGdsQi4eC98
	 AvfQyAWPao9mD2eJXGjiaJinTonr2HlV/3NlPtkLdHPbcUjuHMsajVOUPjboiBDnUeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="du8b/IvT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.61
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012061.outbound.protection.outlook.com [52.101.48.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A6B4606A31F;
	Thu, 24 Dec 2026 04:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A6B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=du8b/IvT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IQEpOivuwBee1o8Ryb16Qs2KGIonUDXIs0bIz83iy7rLmFeDNEFSlAuHFoI3hWBf0vjlbq2YGz1OmzW6TwOMPBkGkmL8/Kpem8jqvsdeXTJpjv5rDRBVfXoSN1LMPSqH4xDK1wbzINynvifuWb6btZCxEfVKPtUPXeTcGxSyoZ0++7pjfA37NQtQ9+3Ah9HyVHPYrtfw76LPi6/Fc0CoJdOvN/dP62v19+htguee1n/hCp61LuKE+uATBhZXNjsBnas7N5mt36XSuEAe5g4+8WpnGtAOvbq14W+GxJOmNkWiTzVMHUHiX1arZ9c/SblXcwp7+qI2a4aKXgqAHE9+6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3IzFoUz6GdQ/JOxltLTgDS/QyZajeIJsSlvlyLzNwgI=;
 b=g9ealVNfEErov3v01WIN3f3k8Y0DGfW4QuBq16q+v+1PThKhE4ooijMVpAFbRaO1RDLdigGvui8z+bs5khvaw/Nde5eEmdH7rxpjjLX+VESBiWZrpwPHZzO6ZluOw+F93xGYYV1tuayOwm6ccU41fe8PpahfIAr/boj8lBI+cC2lfx0/y7807bgG9VmhXU+M9/5MYcVOOT+YfTLwbKSZx5bvgzrjusRankepwKu92NLRb4yrzJzdH5HgnH39ziD1vg/GvcmPRCzRydJuHzaez354jRJOBQEds5cQcZUhATxLtCYNo9Z/DW1FrLZgRUq034P0QITRk894N9O2lIg0NA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3IzFoUz6GdQ/JOxltLTgDS/QyZajeIJsSlvlyLzNwgI=;
 b=du8b/IvTN9Vnk5IuIHqJkhLkli61R654xfBB4qXGkaNnFXcOffkmkpBbeNBLqX1TF40IgEpJXAfgrcfoJzj3xGTzyAG4xMA+q5mLuumJGKWfj/TaiXl/3N1uPIJkd0mvTzO0Hr9Oh+JRHM2vKJZQD1ya7aHcftr7igvrXTqujy4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by DS7PR12MB6240.namprd12.prod.outlook.com
 (2603:10b6:8:94::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 04:34:53 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 04:34:53 +0000
Message-ID: <2929e574-d04b-4cc4-b618-40f5f0aee83d@amd.com>
Date: Thu, 24 Dec 2026 15:34:41 +1100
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
 <yq5a1p7gjsga.fsf@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <yq5a1p7gjsga.fsf@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY6PR01CA0108.ausprd01.prod.outlook.com
 (2603:10c6:10:111::23) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|DS7PR12MB6240:EE_
X-MS-Office365-Filtering-Correlation-Id: 401fc7e6-9c3d-4ca3-e2c7-08df6177415e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|4143699003|56012099006|11063799006|22082099003|18002099003|261102123227099003|261021121427099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	mUFm+/0tzKyoNSqWsGXyfWVFCRL7WB/pxUgGr6NKtVeBP07slHxIaEOrLgoKPU4OyiI0HG3KBN/BwvBJv8BJid9Y63vc4yyPjc5b1DJQfJxjKrqhWcWTj+EDyknenlrwLVMrGuZ12aZLkCXfI+BHa2gYgQmk3Wqgz6dZxbGcL7ut5qe5eQVObkk09+IM0Oo/R7hBAMRKeBwb8BJGKx9cCkRUjHJjTks9NfIQp2oofjnDPMI4DyX595sisUEd2kmjRoGFdlqJygmJkWkfx9aT5RWScAN9lYHiu5diyLJtnpBgaGkGs1tpEcuz5zb5oA+Zf/jj0P6o0rgfBa9heTC9vT7CIgeS+lC8pBY+mKiHWFTCjnyLOtiz52t0WNlrFwTjaaTqF7nMsF0SGG9q62GpJsiveLnRAQRoGu5fjJl3oXS8SwWnfxgAWyrCYd+18b4EjCsXsSIiyK4lgdhAEdjnoq8aaKkDW14BH2jVQZfvNzomK6D3B8b9lWe3kxaEyneKxS1O+1tkpBhuDPXMZoNjERXLnnQ4/gnCimZsD89MtjkLNOjcmFN1eZgQqCAUrh4vnXe1fI1sJsNpPBI9XG0iXcGHSTMkRDPuEeT13ePkeiZ6RRlL9c1lwX7jJqGOhwH24BBT+l4MyHt3Y8qYuwbJw77kRQRa0efVyqZNSQV5UDs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(4143699003)(56012099006)(11063799006)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TEY5YlpDY0k5RzZlQ0xIQlpPakpaMHArR0JiYktvczlHc2dsdDd2ZU5TSVJP?=
 =?utf-8?B?OFkrSkdsdVVjVUx6Wi9NTXZtcWtzc3dHa2xGdmFDMDlCV2xXTUhhdkZISWh3?=
 =?utf-8?B?SjRHRVVSaTVCd1VrRFZiNVlpZVhVQ3BWSTYwN3doUVRublBsY3RTNlcyak1m?=
 =?utf-8?B?U3RsbWlNSERpblJqZFcvWUt5bE42dzRSNDBxT2U5TWdyRUozbnhOL1JyVkVZ?=
 =?utf-8?B?b0k2cll4cjhkRG1BUkoveGJMSWRQaWFIeGRjNEd3L0N0VVRzbUIydHlYeWc3?=
 =?utf-8?B?SzBGdVphODNjR1MxSE5wRGxBYzZYUVNBVUVLbGhxYlNROWNod1lreC9ZdUs1?=
 =?utf-8?B?eXNGTm1GYklsRVlwRVAvUFBaTDcwUy9ZMnJaQ0lTKzVzUVMwNUwwcHlzdU5v?=
 =?utf-8?B?dzRhSmkzUGtwa2lxQW83bSt4WWV2V1ZwMlFyamMwR3FNTThtb0tndzFMRk5n?=
 =?utf-8?B?dGdVSUtxNHV1MzRremFLaE5yd2h0b0R6Y2xXdlByZjIzYnI3STUyOG5FcHY2?=
 =?utf-8?B?M3BEOEdiTmVNTlpBNlVmWE5nNVVRZGR3WkZCQVBudXltaGtOTy9XckxnbHgz?=
 =?utf-8?B?VnNzb0lrR2tCcnlqVDh2anpNby9JOXlZUnVvb2FrS1VvZXlCUk9SM1RyWEQx?=
 =?utf-8?B?RXZjaWprTmF0TGNlUFhHNDVrSDdTNDdVcndlOTZWQ2RYZWl2TVRKVUN4WlUx?=
 =?utf-8?B?WjNlQzA2STYrbkVNSVdYT1VldFdpU0JLSG1HNjNJemgyRmtoR21yWHpuSFJO?=
 =?utf-8?B?UC9Yb3dIMUowOTA0SHhockRiQU5KZWdFYlVvbHYwY0pkZUdXM29HQUlaNnJ6?=
 =?utf-8?B?a1BkTHRlQlg1MU1FNWxLOFhpZG9wdm1ONXJPSWFONVROTmxDVU5zVGZ6dk1Y?=
 =?utf-8?B?eSt3TUlJYU5sRlNWeXh5WWNmSzFhcDIwWEJuejBEZHFqYU5tUnI3NlBhbjVr?=
 =?utf-8?B?QW9INFdtZkZuWC9MbTNNSUx4bkpJc3RtUHU4d1FQeDFGZHpjdVhaTGRhNXll?=
 =?utf-8?B?VHBTRmM2SEhTUlg3Ykt1citQdXhFY0hncFJtdGFyUkNsRmNLcXBQYjNZenNt?=
 =?utf-8?B?UTd5N1orSTRaL1A0Z2lERThxb3YyL0xEdGlubE91TDFlbGE0ckJldHlWeU43?=
 =?utf-8?B?aFBtaUM1amZ3eTNZZWMvRVFSZlpGckpxRFlId1RIejZJZzFWcW1ORHdhdC9E?=
 =?utf-8?B?Lyt1MmUwQ3Mvc2YyMFN0ZzZVNld1NHBGdU4xS3M5WUtnZGljRSt5UEY0aFhC?=
 =?utf-8?B?YjB4cy9IRDJXYkxKOFY0VHJTSDBGQitUUWZKcXF4NHB1ci9LbDdhcmd6MnZi?=
 =?utf-8?B?ZjZiUTdsN0tFTnQwcFJhWVhQOURjT1p6cFJYUXkxRjBGTDF1YUZTcUYxZC9C?=
 =?utf-8?B?ZzMzakUvaEU3dE8ra2MyVy9uaU1ZeXE1QmNXSE1xWnBEamVIMzdrelVjcDlH?=
 =?utf-8?B?Y3FzVk5qUkQ0V0ZIRng4Yk1PdHZyZVhsOWRYdmQvblVNTW5PTnEwZGhoNURO?=
 =?utf-8?B?OHRtVXg3WGp1Sk9ZSmJBUm9pK3JuTFpWcDZtRDVtKzhrODVycUl3dUVpeFND?=
 =?utf-8?B?VGtKdldkRTNzMWVrRERXOFVzVVRYOXNIQnVGYTI4U0podkpIT2RhTzdtUThP?=
 =?utf-8?B?ZVhXaXFGK1laNDFPdzJZdUdpRTJMRStaazdpRjN6ZkNFYjJXNkJ4aG5HUUQz?=
 =?utf-8?B?UEpaTFpiN1NrNUlVN296TG1ZZ1RIYzhPR0ZGNXhuN1ZiY2pEVTdPU2R5ZzQ5?=
 =?utf-8?B?QS94TjloekgxV2luQ1d6NTcxN2dQUm80RlJmbm1xTUdlU2NlNE5zQ1lqMmgw?=
 =?utf-8?B?MjZhNVJPVEw5dnlXODFoalh5YnpjTVB0VHlPOEszeDB1aTM4dnBpakQ3Y2JH?=
 =?utf-8?B?VERncHQrRjFwYkdieWNpVXNEY2k4dEhYNEQxeDgwc25vb3oyZ28xQzZobzMx?=
 =?utf-8?B?RmxKMXJQaUw1dG43WlhraXVILzBFc3kwdW92V0JqWUg2OWtwT0F0dkVhdFBR?=
 =?utf-8?B?bUYxQWhOTUQ3cEpkNDErbU1IeldleFJiaGFidEVWcnl3azA5eUNuNHBlZDRj?=
 =?utf-8?B?WExINEowKzdEeUFFakpSYmp5OGp2dU9UQVJIMXo5d09raThZVW5tNGZVZ2Vy?=
 =?utf-8?B?MGxLSTZ3S0RJQnFPVGdVTFBWODN6VGFlTXVnV0c1SStOQWdNQTB6U29Qa1NR?=
 =?utf-8?B?WjB4MHpzeTB4bCtVMlgyVEd5TlAvSlVCM3pxTFRuMUVuVzlTdkF0dEszeUts?=
 =?utf-8?B?Q0NEM2h2TDE2alhINkdLM0RkUDBFeFo0cFJjOG1hWDNDSlRvbGp3cmxCdTNY?=
 =?utf-8?Q?24wmY/S5qA+TA4sbH3?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 401fc7e6-9c3d-4ca3-e2c7-08df6177415e
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 04:34:53.8160
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KE5sGCZYJwoWSvD/MjwjTMDtwp92vweAG1Bl0e4U8EW1hLzk/TfKZuRwKNDBDhaTHtK8lhQ+lH4HG6Of9/A57Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6240

On 17/12/26 18:07, Aneesh Kumar K.V wrote:
> Alexey Kardashevskiy <aik@amd.com> writes:
> 
>> On 16/12/26 18:17, Aneesh Kumar K.V wrote:
>>> Aneesh Kumar K.V <aneesh.kumar@kernel.org> writes:
>>>
>>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>>
>>>>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
> 
>   [ ... 141 lines skipped ... ]
> 
>>
>> Back to my patch, I thought since we say "SWIOTLB is always shared",
>> enforcing it right away would be easier to follow.
>>
> 
> We currently use shared SWIOTLB memory in CoCo guests, but we track that
> explicitly through io_tlb_mem::cc_shared. I think DMA addressing should
> follow that field rather than assume that every SWIOTLB allocation is
> shared.

sure but returning modified attrs from an allocator is just weird imho - the caller asked one thing and got something else. thanks,

> 
> 
> -aneesh

-- 
Alexey

