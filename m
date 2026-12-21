Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797834466;
	b=Ls5pNqRu+kwJkNOm8U05vpyOQbN+17eZWUT2CHG3sTWgbvoTLmNnKmZ/mZeTPHI7znT9
	 /kvJBfbIyWFEAzxf/37Vu3VFB9dX1ZqeOXy6wF91swa5EfbodePcB2vQaxuvCdJpY9Gg1
	 VzQEqQk+zdTkThIW/AFxyKAY4UkBmujkI3LI+E3gjGqvvug50lv9ah8WL22uAaXCFbhwV
	 2/9u5EmrO0q//jWKGi6NOgdx6fDGoysv1qtpWBo4pUlQmxoT+0Pmw6ZZjxqi0m3jxas4k
	 XrVlLD5OcnA7xQq8k9lHvqIV+USiSNjzBYrz1MWBCQruopYmVy0vjCLLhrQTLNrH5Bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834466;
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
	bh=ACh2e+WdaYCgb3Y/tatquavjmXqtLHzwbz3/hhtEReE=;
	b=Q/jPO91gTYjw+85GbIn1XC1i60ryXfG1uM9HCxVPVc//v8u3P3DEXVVBLBdI1UwbAV0h
	 Nv2l5jXSQWdGvzcoctBC4XcLM2o/jwtLk83kfGXKzD1mmcmptpf7I3EGmaNZP6DWtH1tR
	 oq2+NefbIDU1z9l7UvY5unXuGQhwDG5UonICBhSeh1RKeq5I3NjU9xd2t4cLktYKpAtvq
	 dsLekBZx2MQQtSz0UZtIGbnOwtOwTSqXAXu2/+ARuwuutBc9GY2agaJmh7RItNSG0v4QP
	 GCkDdMb+hJbBeLxMla5kvMBS/nxX7Fl/XTAI8tUwigqyAiMNou3frNs5XNxm+ibxU1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=skIxP5Nh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.38
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013038.outbound.protection.outlook.com [40.93.201.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3527606A333;
	Mon, 21 Dec 2026 06:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3527606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=skIxP5Nh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=upkC8EYtj4vzKNZSfCSAXgwmPBTYJvpbbeUz9c515awIPZCNzg296T7jjAuyIW+AH54kZUj9E2Qlbv3w2sTt0LOu4vndCVYkNrUfZcwWaOaod6Kw1GfFQZZ96xTSS8ApC/VitaimY611Cn//n9JWQ7q33EBMSGlZTKbURpVXnkDrlErX1IYl7oVgZ46l8HuV79UoB6E1sjMVWI3IvvN/8E+2iVYAkSGeX+A5R/70HlpniAeD6C0zjpWfOJ/6WD6CCbOXHJoRs5HDsTpd3xaKRwuU/fvAiE4prWC8/rEsX6IaLIFQPwMfA3bAl3DhVkfzXRbecZqYWVIaRrTWGIK2ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ACh2e+WdaYCgb3Y/tatquavjmXqtLHzwbz3/hhtEReE=;
 b=DXAFH/iWWZdHaziP74tfPAChIRhU1khMVN4u8hh1jpOcXdXZWjy/H8SEW9iVg3P6M/wWCxxuEYVeu9mtgip+olLUWdsOLvrohYBpbXTqkWUHs+ZCZ0owhgVGqbZI9oMjqw3BqqmHS8vempZ/dzfd+hRndEAhrbo9nrhxAqq1N/YooDZ+PA0Fmq8gieF3Tedy222mq4J+UZVw7mtO6rew+5QqA/R4oFHe9qxUXefV29a21Nmld5SryuDQXx43XF5WOnYX9D+qT2afNpQNSYosqCNdCD22LRjxwCPGZImzPYE+EsBxe6BDSNLcIklbFlwEWNovPHtqXOhcy3Lhp+kZAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ACh2e+WdaYCgb3Y/tatquavjmXqtLHzwbz3/hhtEReE=;
 b=skIxP5NhSLzHfsbqR10t/PztkAq+G1Q9iL/AX6dpYZlxm891LkNmBPiygF8XXTalbSvo2iRsqXPWeBohx+dUfm1jfwvAL6EN//Mg9pK0Dbf6PmBgitVs9I/iXKjKSmJylX6FRUHGGpeurqLoEUHRFwEMe60uVAGO9UAre+J+Bp8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by BN7PPFA8145BD40.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6de) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:27:41 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 06:27:41 +0000
Message-ID: <bb45d726-52d9-47c9-ac91-9083bd88bdfe@amd.com>
Date: Mon, 21 Dec 2026 17:27:28 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
To: Dave Hansen <dave.hansen@intel.com>, Borislav Petkov <bp@alien8.de>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
 Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev,
 Andrew Morton <akpm@linux-foundation.org>,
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
 Ingo Molnar <mingo@redhat.com>, Haiyang Zhang <haiyangz@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org, kvmarm@lists.linux.dev,
 patches@lists.linux.dev
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0177.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:249::17) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|BN7PPFA8145BD40:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b490e67-124b-4a19-cf93-08df5f2b83d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|376014|366016|1800799024|18002099003|22082099003|10067099003|3023799007|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261102123227099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	SUWFZNvqZVoDBe3WoCbOcmSmJhLUcHuUnmxYibYBRbKgJh5r7bALmJmo7D7C+8OqwK9YJUP49mesXBIs9Y1tUp9XfuQxQkutxpINECFJABTHvk2247WMMU8twnihumtX8l6rRmJRWaBkAv8BsaECu6cqHJL+OE1HSXHsvUxBDE4c3PpCqHL/aBb/pVdLbmoJjpiPzpYvtwMW+oE933dBEznVoaYm29fCJC94+AbFu1V73I0uzDsEV42yUtZEla6vTknm3sH7V4eIsB0XxvDQqwZMb0VMP+31rB38Fm9u7rn8x5ysxLsssx0HVdUZbpdt+eLumKUEmb4yK7PLDH8b/YJOoVMiyG0KSC2i+MITfSXNNjjDxzOGT3H83kdioSw0hAZUC1V5oPoREwswFLBqQKJRzK8LLTne6AN0naIDy3gJRxBaao89VqL0GtgBQTNHH9hSfaF04F7zVm5Xnga71iPDwDsuwlMfQIlZXWSV5WEiN4TfjGuGqUgUpW1eGMUHS1t0ryNkDpQD3mIRwqPyX8EdVie8IvuEoOZt8UoxwwL1VRib7mY7lMfV8xTYfIvwEWQY0WojCcw2Um/28214iMkMcldYrC1mgBw6UIuz8ScFeVEY+9V21lN+zx9JXnXIBAs786shbkT8CQac8Zsf6HH2cQV++ESHE634hgXf7Ac=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(366016)(1800799024)(18002099003)(22082099003)(10067099003)(3023799007)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261102123227099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dGFQZzRubmdRTE5yQkFZTUIzQUQ2eElUUWl3Ui9LMU80WHBhMWxKRWkrc3BG?=
 =?utf-8?B?NjdwN3U0WUw0NldUd1djTnVaR25oUDlGL3NKeUxoVmY5elZyaUNpSVhmYnRz?=
 =?utf-8?B?Rm5JSWFMdng1T05iVmRpMnB2K3RLVkZhc29JVS9OeS92L0pzRFZ2STZzdnhP?=
 =?utf-8?B?enJkUFN2Y3g5aDN3Qmxta3lodkZRWEFqN2duMTQ5Z2wyMkljejg5b3RoaVBs?=
 =?utf-8?B?cEJJQzMzNnp0MWFueUZOK0FYdHczQW9zNVRqU3lwc3p2UlFCdU4xSUhRUWhx?=
 =?utf-8?B?V29VbGgrOXZpU3dxemg0WjdEMThDaldLRnN5QUVXanBtTzJZUGFuNmN6RXZ0?=
 =?utf-8?B?NW9aN3Yzd25DQ2Jha0xyMFIzWEJIWXlBdytzTDlEWFFHZlYzakFtSHRVWEhy?=
 =?utf-8?B?WXQ5cFdZL1prNVg1eThmaUdZdUx0cVZycm5qbjlicXNKZ3JqbjFwOHFpbU5W?=
 =?utf-8?B?bllqcEFNWGpOTjRWWVVCM0RrN3NRQm9NYzRQRkRGVUJFL2ZwN1RLQjZPdzB6?=
 =?utf-8?B?VHdoV1UxRnUxVm9XNysvVDBQMjROdEhnNXdEb1dBUWdCK1VCbHlrTTBlekZ5?=
 =?utf-8?B?UG1jSUk4U3Z4WUVtNjkrQnEvMWs4VWF1b3NLQ1hJYkFGeDBuQlgvTkRlUkk2?=
 =?utf-8?B?emxqcHkzbUpjemVtTnB5L25pdURVZFNxZEsxZlFLUk5oblMzUjZTVjNwMUZR?=
 =?utf-8?B?YU5IWDJHN3JtWWkwWnRGNE52bUZkSzFodjgwVytLeGRPeGlBZkNBMEdsa25t?=
 =?utf-8?B?eUtyNXM0RFpSQU9wanNKd0lzK3hCZjdrQzBWWUVXMVRYVzdFNTdSQTJoTmdt?=
 =?utf-8?B?N0h4Z3FvNVlTYnNuWHY1d3UwK3RHU2RsL3g2cHJzWWNRNStmeEhGeFZHUWF2?=
 =?utf-8?B?VzZQd1k5R3RiSjNxNE12UExZRUhQa3Y1M3pOVzRxR0lmRkpIUmVPMlMybzNj?=
 =?utf-8?B?cG1pYW4vNDJoT1NXSnpSb3hqUzRvcEtYMTQrbXMzbjA4OTFaQm1xUFpDSGQ0?=
 =?utf-8?B?blgyQ08yKzJyc05SN0x6NXY3S21sZGJmOE4yZjFzZEhFandZNUZsTnpVYWVY?=
 =?utf-8?B?TGhGYXRISy9IOW9WYkNNU1B1b1VFQVd6eHhoNHlwbUlMc3NhdzlMUXo3NzRn?=
 =?utf-8?B?TjVUeEJyQlZleHI5Q0taZkw0TkFNRjZ2bG9JUDh6L2tHeEh0b2JCemhNOFBl?=
 =?utf-8?B?OW1ialhHVFNBM3RMNUFUcTVYYUV2TklHZmxCWFAxZXdiNzZwdXR5aWpkdmc2?=
 =?utf-8?B?YmNnUE5lUEhrTE5SN09nbVoyamF3b21kQ2NOdTEzWFVPUUhQU0Z0VHFLSDFU?=
 =?utf-8?B?dkxzSDJsUUxuL1BDa0VTOUtVOTdjb2ZQc2s4S25sVGhEcWtDNVRTMG1tb0ZV?=
 =?utf-8?B?VVdneDJLUmxaS3ZZRUtxQjVWQStjajYwMkNOZjZqMmtjUVJkaEFubVJOOE1H?=
 =?utf-8?B?Z2I3RWl0VXZuZ01XalFVTnU0QStFQlVKZUpWeWYwRm1DUFhDL0FYamwzeTVw?=
 =?utf-8?B?ZmRWSzhQZDhjOUNwNExGRkt2L3hGN2pnd3VHL0svR0loNDVSc1lIT2FlaDd1?=
 =?utf-8?B?aktGN0NQZWNIZEREYWFEYnd2bFMzbVk3M2xnR1ZnUzlPNDJqZ2VmTFdrTzFR?=
 =?utf-8?B?Mk13dTVvYnF2alJzUUdzZWpWVXBkL3hNRW55NzRLMkV1SDF1c2xFWGVJdW5O?=
 =?utf-8?B?MGxYN0hDUG02WUhIbjBMS0xlVzRqT0JEblVQN1VTOWs2eWl3WWQvVHVhdUhF?=
 =?utf-8?B?QjloWE5kSVRhVFcvWlhsdHZTU1VmSXllVW9pdEx5MHNURmc1OWsyRmZNbzhX?=
 =?utf-8?B?ZkdxS1RBc2ZYU0Z1NktySUdLZGNPVXlGMVY1bGM0eDBqMkJWVXlZQTRFV3dU?=
 =?utf-8?B?SndMc0k2bG5OK0pFeEJTLzNiWlZpbUV0WWdjNU5XSmgwSjRNZHNEM3Q5cDJW?=
 =?utf-8?B?WUJWdndMZTRIcFpWN3ZYY0JKdnhWVENXa0liRGJGbjhKeXI5RW5QdElxaGh4?=
 =?utf-8?B?NW56b0I0ZVpBbEw1VmhzVG90VThMRlBFS0hmOGtKeFJOMC9kbkNubzl3Vm5J?=
 =?utf-8?B?UkNEZGVlTWIxUnlaNnZYcFh4TmdGeXk5WFNZM3dOM1dSTWhTRjFkRXFEbG1S?=
 =?utf-8?B?SW8zYTdRaHFFdjI0cWtpWVZLT2hZbk1VSGppSDBXUElCTlJhdmtJaklrZzlm?=
 =?utf-8?B?NENmZmR4bWsyOE1pcmZGOUNGdGhWS2NrTmZ1TTQ5SFJPQ2tDRGl4bjhDQldh?=
 =?utf-8?B?eTRyYzh2NEwxNm9XLzUyckllV0N1MDFGZEV2d0w5TmlySUxtVmdna0NZMGZs?=
 =?utf-8?B?RG5PU1hNMk1YR2JKb1M1UHFRS3VSR25ZYllhMm1BOVBzQmlDeTRXQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b490e67-124b-4a19-cf93-08df5f2b83d5
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:27:41.1082
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IU5a+w8NIH2/TEPMs/2ErCMYeiRPQdVxC57kHzhbQ2LMgRtEpe+qKg8Glvkpwqx4pYhVqt5+lKcTpor5OTfBDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFA8145BD40

On 18/12/26 01:51, Dave Hansen wrote:
> On 12/16/26 18:42, Borislav Petkov wrote:
>> On Wed, Dec 16, 2026 at 02:05:19PM +0530, Aneesh Kumar K.V wrote:
>>> I meant the CoCo firmware stack. As you can see from the existing x86
>>> callers that need zeroed memory, they do memset() after a
>>> private-to-shared conversion because the conversion can modify the
>>> contents.
>> What CoCo firmware stack and what does that have to do with zeroed memory?
> 
> IIRC, there are SEV (or maybe it was SME) variants that don't hide
> ciphertext. 

The ciphertext hiding (an SNP extension) makes the hw return FFs when accessed with a wrong current ASID (==wrong key) instead of returning cipher text (what all other variants of SEV do).

> They change the memory encryption key on conversions. Reads
> after this see the old contents, but decrypted with the wrong key.

Correct.

> It's not quite right to say that the conversion modifies the contents,
> though. It _looks_ that way, but there was no actual write to memory.

Weeeell, in early boot an SEV guest preserves memory some time during conversion (copy somewhere, flip the Cbit, copy back).

But at no point the PSP FW knows/does conversion or requires memory writes.

> TDX also _must_ write to the memory as a part of the private=>shared
> conversion process. You get machine checks without them because TDX
> endeavors to hide ciphertext.
> 
> Aneesh, I also think it would be a valuable exercise to collect all of
> the "encryption" users you are targeting here and explain what their
> properties and constraints are. That seems like excellent cover letter
> fodder.

I'd add that there are two distinct cases for zeroing 1) hiding secrets or 2) getting guaranteed zeroed memory. And 2) did not really work but everyone knows to not trust __GFP_ZERO so we have memset(0) right after conversions all over the place.


-- 
Alexey

