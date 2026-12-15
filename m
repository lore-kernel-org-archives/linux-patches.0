Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797323563;
	b=b0hVB+OT4QMLW8dsfz+S63zpLwg0XhuoTel0rI9O0R06lZOePJ22qmtGXs2YyY3qZYBq
	 v2iH24lo/XlBY+3J4VTTrRbkU7xcwDm1P7JlWwlfCHI+tKM0i54gKL1E1YoVbfU0mL7ho
	 JTH6t0ERTMgtbdUWJsKvwNKN40TEz0hCkusl7A9YFfwILOkMK2A+25ZHDAbqlhB89xTXP
	 32yPhAofit3kdGyWTwEqvzWtFPPPMwruqPkoNY3RnYJgGzivUEeTpUUS7/Vd+PHLNlisw
	 cuki1AOR0JxyaZeDA6+uJ3jbkaPll0+zNolftb5xkLsmnDehEibzIgzSPsGNc8FqjOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323563;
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
	bh=di48LxfT3sjnFPe0D9LWPH+V3EmNb7dj4CURjCqBW1I=;
	b=SKPTCsA/UAf0wnqzJ7IMrF6QJMbFMinhAyStX1GyLK0zyuo9lOlpEMA9Bok+j5FtEGI1
	 pkw32UR5zmQD52UmNHpJhh4ZTB4akbNH+EA61jGGeDP//4aTWG9i3cOdW0CUBZRzZMWvh
	 DymMxlH6VFYmTeg6pq/ftSULivo1Nqi52jsGeJkR5dPslQihGex5ExiL9UfYO0IG5C43H
	 iGnYaGauvFzuVu5Y1PhFXmNwL5eOYkGdeV4vukEn/dgKlP5wAx7JWGoDhSxFKgeXq6uED
	 Wa5JYF2c/iCI8TlUf0LWqJl+VAp/00RSMqThwtGAkhp18ONlLPkcMFXn5QpaQ4xqnzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wtOGJ3+q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.19
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010019.outbound.protection.outlook.com [52.101.56.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2030F606A31F;
	Tue, 15 Dec 2026 08:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2030F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wtOGJ3+q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sZq8DNMMpLoBmtM18zHoM2fZgv9qE3eI3hZNueet9heNoRfIPtVY9qy5G2ngaI45/9g9s3MMpHqBNwqxYHbs9q6LroG2DNIKrLY0MFUYDgEG0Ppo600DXBFGDrhc6Pf9Bi2gce5U1V8BDGCanDdEjS9OkcE9WmfkIML9Er1BRxcmXrxbJ7NrjOqF+nm4RgaXCDKsKwnDxaOu/on3J0Z94e/IgScHk8hyf4fI5ImOluyH0BNMq/enFQVHzjxwrr5aHvQafSLR/d8/p2Kgb4/LpQD3Jhe7bI7khesaDd4T1FQAlMEz0PRi0L6alov+wHL+UdGD1/af6ZHEqf6uTb9bGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=di48LxfT3sjnFPe0D9LWPH+V3EmNb7dj4CURjCqBW1I=;
 b=ZHBdV7D9YPKmduuKiPGoTUdxU6ciXjMf8HGrgMHEHk6P9yRRMdqEFQRv0FuhgKSwg20LRNhxflPtarWCjq8snQCMw6nPyYFK4lvqFDQsotjKz/QZqJfT3QHXjDYtwaFhaolMD8U7z6yWlVX28CP/PYXMgOUMbhrIUJ1wzXH6jjJ8NJO2DumkC21e4WY/oAIn6W6nLjVGG0Mc9sdQ39qjy4DaPiXXxp9O9zw5b2noZrg+0E7jN7/h5gnSL9d7aDXgtFOUrLKZAky4TazQc5kHvjqYPlWgbFguwyqohYORHPB0W0MBZeJT6Gij6i0JmZzYYEpCaNvXaGWBRxSoILZelw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=di48LxfT3sjnFPe0D9LWPH+V3EmNb7dj4CURjCqBW1I=;
 b=wtOGJ3+qbfJyID1slUWsFqtEOHoAtmTZJB7YryZWSvdGQxsLvWZl7u/6r/69ZcwEA4201KY8faO37pymKl/OZkhu/bLOPcnf0DBnbsmn8ZrBbvtz4CE6ejxJZUyzdigI3oeMjcAiq0AQqw5lKEqc7dd8eeryxPssuOHLLogWJlQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by MW4PR12MB7014.namprd12.prod.outlook.com
 (2603:10b6:303:218::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 08:32:39 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 08:32:39 +0000
Message-ID: <8efe1989-05cb-415c-bb19-7303fde4e9ca@amd.com>
Date: Tue, 15 Dec 2026 19:32:29 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 15/18] iommufd/viommu: Allow PCI TSM backends to
 provide vIOMMU operations
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
Cc: Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>,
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
 Xu Yilun <yilun.xu@linux.intel.com>, Ashish Kalra <ashish.kalra@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 Jonathan Cameron <jonathan.cameron@huawei.com>,
 Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
 iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
 patches@lists.linux.dev
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-16-aneesh.kumar@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261125081121.379481-16-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY0PR01CA0007.ausprd01.prod.outlook.com
 (2603:10c6:10:1bb::15) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|MW4PR12MB7014:EE_
X-MS-Office365-Filtering-Correlation-Id: 23caf16d-8a83-4deb-482c-08df5a85faa8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|7416014|1800799024|11063799006|56012099006|4143699003|261009223027099003|18002099003|22082099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261021121427099003|261021123027099003|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/8GKz/ZLl3LJYJjn3kSr+I1CTdy8UoaQ5paPlpWN3XZ+lvtaJ33zA5Pswb0RKrp+zGQm1MtN7TUkO5Im4cb/aCRTQCymISewpnSDcdVeclKmYRE1HVpCUBBYuoO6575ET3w0dcACoIWyavCyVeSOQJN2frleG8En7RxQo+kTGsXhovbLgbwEyDrqAtjtGlezP45GZ6AnhwuLiTMD61xTVcYhJa0TJJcWOKssy5Ef1UkkHNah/3Jyfw/ukg1yMKK1PbypWb4lKQ/CK/UoQPdXT7VoRyV6dArRyqE616LhRuIvGhaKcjWS/fWD9BvG2D1kMSNOeyDK4bZlkUexcWwvYaKXTrLuMDDW//7b2Yb2HHtgOktriyrDs5+kYSf+EEhyQeLViK2CzQ7EL2TRDddwEzxuz4cy7X+yndSrToejh8dBkZauiNECfX5x0heLGLZmnxQ7Y0J/2KA9UYYpqgIxQW67+FuibpoqIzGzvWa0OMroaGA/TUYsHDJooBtDWK5ZdbZWapvqsVdrk6SlGKyg/i5Bhtn/1AqJHBUOaxMgb8YBB/gQEHhmYE886nDDIhR1iNaaZUu9Dsr8AJxVo4I1Aj7wDgxPCkGvfugZchRG/6U7CUytb08cpnQISoYs28qMY/vk95RQeh72wyfhc324hFTs6tUtddHreEFFUOTCQMw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(7416014)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102130727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K0hNMHZSaTRBZFZwY1hyNEl1RS9CMmU1eXI4RmprRTFaNy9jaE0xdm1ydTJq?=
 =?utf-8?B?YnNYY25tMEhxU0RxbXhCVG83cHNua0QrRkVhQ0Y2em5SZDBXc3VtWlFYT0Nm?=
 =?utf-8?B?VXVpNE9TRzB2MkQ4bGY2NzY4L0t3RHpZdDRHVlRIaElrbjBUeTRVSHB1SFor?=
 =?utf-8?B?c0g4elgyZ0V6QVRTSGJzNDJQMGYrSldkbTA1cDh6MzJ2cFQyL3MyUGNqd1VI?=
 =?utf-8?B?MXltS0FOdEo3Mm55Q0FkUjc0bUVUbWt3L28yVnEyTFdnVkJuNVYrc1IzTUM1?=
 =?utf-8?B?N0FyM1EwMEgxUDF6YkVLQ0owTWxjMUYwM0dBaDZnaGR3ZVVPNGhHcTFzS2hW?=
 =?utf-8?B?cGxXMGFsMVN1S0pJMm5OR3IwTUo1a0pkK3l3Tzhjc253NGp6djRjNm1tcEUz?=
 =?utf-8?B?SXl0aU1PYzVCcUdpU0xCbXh6enFURXZMb3FBWHhVQStXeCtXcHFqeHVsOU9r?=
 =?utf-8?B?OU9YZE82ZHhhQ1BYNjZod0o4akFuRExxT3BZTUpSeWE4ZytZbzNWNW1DT1R6?=
 =?utf-8?B?dzFLMXl2TGRSaWVJdXNkVkZZT1ZpdXQyTmZWdVBEcHl3V2h0bEFDREtWRVEz?=
 =?utf-8?B?WWtmN2hxa3BUUUV0dXlveXdCYm5iWlYzRHZ6Uk5SVXgzUU5raDdFa2lBeVhv?=
 =?utf-8?B?VzVidWJmQVJoY2VCMHA4WFRCY09RbTNlOS83S3A4UDBjTFErT0lZMGVQMW5R?=
 =?utf-8?B?QStxdm5YUTBnd2hDTkJJeERxd0kwSG1ZM2ttWTVzc2JKSEVVOXJ2cWV4dVZl?=
 =?utf-8?B?d3ZhOEhNZE5QaURuWmpLQ0d2dFVSLzZGQWMvbmFPbmx5ZGhpN0hHdGxGK2xt?=
 =?utf-8?B?a3pxVmNhQjFTWXpGMm5hOVVrYllJNXdHUjNVTFhNNnFCY1dKeTQyd1NKOVND?=
 =?utf-8?B?bDBDbWZWODdkOXdGNFFvendyQUtQbFp0dUVZckcrNWdPaUVGeU1VeUhWd05R?=
 =?utf-8?B?czFudWZZeTExNFhuelhpbjM0Wk1QSjMvQllPd1JmVEdzZG5BbjgyVjRaMkZ3?=
 =?utf-8?B?MWtja29EcTFJUHdIbU1aNndlZFlOTEJ2Q3JDbUk1TTNBcytxcTFpMnhHR3Iy?=
 =?utf-8?B?NG9RS3kvc3g0b1hnR0k5RzRqWlJwL25QYit6TGlDQWJjbjR2a1d6MEN1SHZO?=
 =?utf-8?B?NW5OU3RpbFNCamVyNzBWNEFQbTZ3WjBsNXNvOTVHOEZSZGFOOG1PR21NVG9P?=
 =?utf-8?B?MXVmM1BNNERrL3cxazcvc3l4bFFzZ1U5dkxVVGdZVTI0Z2RLVHRPSXZMWE5x?=
 =?utf-8?B?c2RuanZ1bUtOTHJzV2U4bjIxWnQ1RjRCMUYvcTc2VnUzRHZNTDhXb2lLTVIv?=
 =?utf-8?B?VUlLdDBHU3BObTU1clBIUG41MU5mS3pTU2FqdERCRXAvaVNkemgzMER1MVVT?=
 =?utf-8?B?YnVCQU13RWgzRjR5QmpRRXBZVk9EZnA2Y3A1TGVOdHVTQ3o2QWF1a0l2Mm1D?=
 =?utf-8?B?YTRVdTQza2hrdzR4R3BsWUhpTDl4bldGMEZBR1hobmZGemRmd0RtN2xwSkFH?=
 =?utf-8?B?RVVTK1RPTXJvRDBEajVUQkFuU2R1NXJJdm1naG9oNUI1S0l4aENLdi8wSWor?=
 =?utf-8?B?ZTVVYnhQL3B0R3VMOVp6VVVtWVFKN0t6RVh3ZkxYbVhBVkJPVTIzNlpPOENB?=
 =?utf-8?B?cDhnMm5sMFVEUkIyazNnMEJBNXRTREkrVE1aZ0pabWZXSERseDlSaGkrV2V1?=
 =?utf-8?B?NVpWSnNqZDczRzhOL0xUMTdmVlhGT1NxVHhpc0tLckN6UW5ybXMvaTg4dlV1?=
 =?utf-8?B?UC9Kam85dUQrNTNyQVg5aUxVaFpzRTZDUzY5azExUW1rdCtnSzk0M2txMnJC?=
 =?utf-8?B?NUdHekVpSkcrcldPTlRtL2pJQ3RrWjVGamtpdXF2MzZ6cXpOelZ1eEJ4NVlI?=
 =?utf-8?B?ekpya0d0dURlMW9mUWVsSklDcTRtYktWYWRUS2c4Y0dORHJxV29hMUhma2FJ?=
 =?utf-8?B?d3c5V3JaNWNta2dXbEVMV09oanZvRUJPdE1TaE1VVjhDWGV2ZDNlSmFkWnYr?=
 =?utf-8?B?ZytKTFNQcmE3YjY4Y25uVm5qbVBrLzZ4MEVFaVlaSFYvdXVMZWRTclR0ZXZo?=
 =?utf-8?B?SnZkUG0rSlhRYnRmWUlKUWVrckExeExMWnI4cGpVL3I1VGVhTHRNVjh3UW13?=
 =?utf-8?B?bmxkVjFOYTJEQmF2cU5FWE5KSUlMTnJmQXpDRUJYdm9XL2tNZHd5K2lkNmI2?=
 =?utf-8?B?dHB6QVQvd1AzV1ArN1hoQW4vaEVOQUlodzdGZ1AwRTlwbHpPWC84dGVRdzlL?=
 =?utf-8?B?TGVhT1doSnlGTGVsZ2lCS3VMdld1VDN6YmRkWDRyemJvZWJtRG9WbFhVVGpm?=
 =?utf-8?B?U0ozWkFLYXQweU9SVE1EOEtQNXE5WnBMTmtDVVo3ZTdJN1VrZjRQZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23caf16d-8a83-4deb-482c-08df5a85faa8
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:32:39.3465
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nqcjB1XHFLCyp8SvEmIPv6hTTLA7EAKS1g8f7eSddVJ9CK4VY6Pj62/4NElt7cOJ4O7f0n+J/r4CuPt62ko4eA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7014

On 25/11/26 19:11, Aneesh Kumar K.V (Arm) wrote:
> Allow VIOMMU_ALLOC to use the TSM lookup helpers and query its vIOMMU
> operations before falling back to the physical IOMMU driver.
> 
> Add the PCI TSM viommu_get_ops callback and tsm_viommu_get_ops() helper
> to query operations for a requested vIOMMU type.
> 
> Add a TSM backing tag and store iommu_dev and tsm_dev in a union.
> 
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Kevin Tian <kevin.tian@intel.com>
> Cc: Joerg Roedel <joro@8bytes.org>
> Cc: Will Deacon <will@kernel.org>
> Cc: Robin Murphy <robin.murphy@arm.com>
> Cc: Bjorn Helgaas <bhelgaas@google.com>
> Cc: Alexey Kardashevskiy <aik@amd.com>
> Cc: Lukas Wunner <lukas@wunner.de>
> Cc: Xu Yilun <yilun.xu@linux.intel.com>
> Cc: iommu@lists.linux.dev
> Cc: linux-pci@vger.kernel.org
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>   drivers/iommu/iommufd/viommu.c | 60 +++++++++++++++++++++++++---------
>   drivers/virt/coco/tsm-core.c   | 11 +++++++
>   include/linux/iommufd.h        |  8 ++++-
>   include/linux/pci-tsm.h        | 11 +++++++
>   include/linux/tsm.h            | 11 +++++++
>   5 files changed, 84 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/iommu/iommufd/viommu.c b/drivers/iommu/iommufd/viommu.c
> index dab499d24c45..909ef86f39a9 100644
> --- a/drivers/iommu/iommufd/viommu.c
> +++ b/drivers/iommu/iommufd/viommu.c
> @@ -15,6 +15,10 @@ void iommufd_viommu_destroy(struct iommufd_object *obj)
>   
>   	if (viommu->ops && viommu->ops->destroy)
>   		viommu->ops->destroy(viommu);
> +
> +	if (viommu->backing == IOMMUFD_VIOMMU_BACKING_TSM)
> +		tsm_put_device(viommu->tsm_dev);
> +
>   	refcount_dec(&viommu->hwpt->common.obj.users);
>   	if (viommu->kvm_file)
>   		fput(viommu->kvm_file);
> @@ -32,7 +36,7 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>   	struct iommufd_hwpt_paging *hwpt_paging;
>   	struct iommufd_viommu *viommu;
>   	struct iommufd_device *idev;
> -	struct iommu_device *iommu_dev;
> +	struct iommu_device *iommu_dev = NULL;
>   	const struct iommufd_viommu_ops *ops;

ops = NULL here

>   	size_t viommu_size;
>   	int rc;
> @@ -44,20 +48,38 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>   	if (IS_ERR(idev))
>   		return PTR_ERR(idev);
>   
> -	iommu_dev = iommufd_device_get_iommu_dev(idev);
> -	if (!iommu_dev) {
> -		rc = -EOPNOTSUPP;
> +	struct tsm_dev *tsm_dev __free(tsm_put_device) = tsm_get_device(idev->dev);
> +	if (IS_ERR(tsm_dev)) {
> +		rc = PTR_ERR(tsm_dev);
>   		goto out_put_idev;
>   	}
> -	if (!iommu_dev->ops->get_viommu_ops) {
> -		rc = -EOPNOTSUPP;
> +
> +	if (tsm_dev)
> +		ops = tsm_viommu_get_ops(tsm_dev, idev->dev, cmd->type);
> +	else
> +		ops = NULL;
> +
> +	if (IS_ERR(ops)) {
> +		rc = PTR_ERR(ops);
>   		goto out_put_idev;
>   	}
> -	ops = iommu_dev->ops->get_viommu_ops(idev->dev, cmd->type);
> +
>   	if (!ops) {
> -		rc = -EOPNOTSUPP;
> -		goto out_put_idev;
> +		tsm_put_device(no_free_ptr(tsm_dev));

Here a reference is dropped...

> +
> +		iommu_dev = iommufd_device_get_iommu_dev(idev);
> +		if (!iommu_dev || !iommu_dev->ops->get_viommu_ops) {
> +			rc = -EOPNOTSUPP;
> +			goto out_put_idev;
> +		}
> +
> +		ops = iommu_dev->ops->get_viommu_ops(idev->dev, cmd->type);
> +		if (!ops) {
> +			rc = -EOPNOTSUPP;
> +			goto out_put_idev;
> +		}
>   	}
> +

The new line does not belong to this patch :) imho the entire hunk between tsm_get_device till here is a bit hard to read.

>   	/*
>   	 * It is a driver bug to omit the required operations or provide a size
>   	 * smaller than the core vIOMMU structure.
> @@ -100,13 +122,19 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>   	refcount_inc(&viommu->hwpt->common.obj.users);
>   	INIT_LIST_HEAD(&viommu->veventqs);
>   	init_rwsem(&viommu->veventqs_rwsem);
> -	/*
> -	 * It is the most likely case that a physical IOMMU is unpluggable. A
> -	 * pluggable IOMMU instance (if exists) is responsible for refcounting
> -	 * on its own.
> -	 */
> -	viommu->backing = IOMMUFD_VIOMMU_BACKING_IOMMU;
> -	viommu->iommu_dev = iommu_dev;
> +
> +	if (tsm_dev) {
> +		viommu->backing = IOMMUFD_VIOMMU_BACKING_TSM;
> +		viommu->tsm_dev = no_free_ptr(tsm_dev);

... and here it is just assigned even though 13/18 says "The vIOMMU keeps the TSM device and module references until it is destroyed".


> +	} else {
> +		/*
> +		 * It is the most likely case that a physical IOMMU is unpluggable.
> +		 * A pluggable IOMMU instance (if exists) is responsible for
> +		 * refcounting on its own.
> +		 */
> +		viommu->backing = IOMMUFD_VIOMMU_BACKING_IOMMU;
> +		viommu->iommu_dev = iommu_dev;
> +	}
>   
>   	rc = ops->viommu_init(viommu, idev->dev,
>   			      hwpt_paging->common.domain,
> diff --git a/drivers/virt/coco/tsm-core.c b/drivers/virt/coco/tsm-core.c
> index 4f735c628ec3..8cb6fdaf8a84 100644
> --- a/drivers/virt/coco/tsm-core.c
> +++ b/drivers/virt/coco/tsm-core.c
> @@ -9,6 +9,17 @@
>   #include <linux/cleanup.h>
>   #include <linux/pci-tsm.h>
>   
> +/* The caller must hold a tsm_get_device() reference for the entire use. */
> +const struct iommufd_viommu_ops *tsm_viommu_get_ops(struct tsm_dev *tsm_dev,
> +		struct device *dev, enum iommu_viommu_type type)
> +{
> +	if (!tsm_dev->pci_ops->viommu_get_ops)
> +		return NULL;
> +
> +	return tsm_dev->pci_ops->viommu_get_ops(dev, type);
> +}
> +EXPORT_SYMBOL_GPL(tsm_viommu_get_ops);
> +
>   static void tsm_release(struct device *);
>   static const struct class tsm_class = {
>   	.name		= "tsm",
> diff --git a/include/linux/iommufd.h b/include/linux/iommufd.h
> index 192d46b8ccfd..77c1a2944c3b 100644
> --- a/include/linux/iommufd.h
> +++ b/include/linux/iommufd.h
> @@ -23,6 +23,7 @@ struct iommufd_access;
>   struct iommufd_ctx;
>   struct iommufd_device;
>   struct iommufd_viommu_ops;
> +struct tsm_dev;
>   struct page;
>   
>   enum iommufd_object_type {
> @@ -100,13 +101,18 @@ void iommufd_ctx_get(struct iommufd_ctx *ictx);
>   
>   enum iommufd_viommu_backing {
>   	IOMMUFD_VIOMMU_BACKING_IOMMU,
> +	IOMMUFD_VIOMMU_BACKING_TSM,

Why do we need 2 types btw? I can make things work on AMD with either so the disctinction is not clear. Like, why we do not push everyone to do IOMMUFD_VIOMMU_BACKING_TSM?


>   };
>   
>   struct iommufd_viommu {
>   	struct iommufd_object obj;
>   	struct iommufd_ctx *ictx;
>   	enum iommufd_viommu_backing backing;
> -	struct iommu_device *iommu_dev;
> +	union {
> +		struct iommu_device *iommu_dev;
> +		struct tsm_dev *tsm_dev;
> +	};

a nit: I find this approach rather confusing compared to no new iommufd_viommu_backing enum and just having 2 pointers, without union, might help with debugging later on. Thanks,

> +
>   	struct iommufd_hwpt_paging *hwpt;
>   	struct file *kvm_file;
>   
> diff --git a/include/linux/pci-tsm.h b/include/linux/pci-tsm.h
> index 6e31faa2c36c..44895c585d75 100644
> --- a/include/linux/pci-tsm.h
> +++ b/include/linux/pci-tsm.h
> @@ -3,7 +3,9 @@
>   #define __PCI_TSM_H
>   #include <linux/mutex.h>
>   #include <linux/pci.h>
> +#include <uapi/linux/iommufd.h>
>   
> +struct iommufd_viommu_ops;
>   struct module;
>   struct pci_tsm;
>   struct tsm_dev;
> @@ -16,14 +18,23 @@ struct tsm_dev;
>    * @devsec_ops: Lock, unlock, and interrogate the security state of the
>    *		function via the platform TSM (typically virtual function
>    *		operations).
> + * @viommu_get_ops: Return operations for a supported TSM-owned vIOMMU type,
> + *		  or NULL if unsupported
>    * @owner: Module implementing the PCI TSM operations
>    *
> + * The vIOMMU owner holds a TSM device reference and pins the backend module
> + * before querying @viommu_get_ops, releasing both after vIOMMU destruction.
> + * A backend providing this callback must not unregister its TSM while the
> + * module is pinned.
> + *
>    * This operations are mutually exclusive either a tsm_dev instance
>    * manages physical link properties or it manages function security
>    * states like TDISP lock/unlock.
>    */
>   struct pci_tsm_ops {
>   	struct module *owner;
> +	const struct iommufd_viommu_ops *(*viommu_get_ops)(
> +		struct device *dev, enum iommu_viommu_type type);
>   
>   	/*
>   	 * struct pci_tsm_link_ops - Manage physical link and the TSM/DSM session
> diff --git a/include/linux/tsm.h b/include/linux/tsm.h
> index dc03b2e38eaf..a1c805d6342f 100644
> --- a/include/linux/tsm.h
> +++ b/include/linux/tsm.h
> @@ -110,6 +110,8 @@ struct tsm_report_ops {
>   };
>   
>   struct pci_tsm_ops;
> +struct iommufd_viommu_ops;
> +
>   struct tsm_dev {
>   	struct device dev;
>   	int id;
> @@ -128,6 +130,8 @@ struct tsm_dev *find_tsm_dev(int id);
>   #ifdef CONFIG_TSM
>   struct tsm_dev *tsm_get_device(struct device *dev);
>   void tsm_put_device(struct tsm_dev *tsm_dev);
> +const struct iommufd_viommu_ops *tsm_viommu_get_ops(struct tsm_dev *tsm_dev,
> +		struct device *dev, enum iommu_viommu_type type);
>   #else
>   static inline struct tsm_dev *tsm_get_device(struct device *dev)
>   {
> @@ -137,6 +141,13 @@ static inline struct tsm_dev *tsm_get_device(struct device *dev)
>   static inline void tsm_put_device(struct tsm_dev *tsm_dev)
>   {
>   }
> +
> +static inline const struct iommufd_viommu_ops *
> +tsm_viommu_get_ops(struct tsm_dev *tsm_dev, struct device *dev,
> +		enum iommu_viommu_type type)
> +{
> +	return NULL;
> +}
>   #endif
>   
>   DEFINE_FREE(tsm_put_device, struct tsm_dev *,

-- 
Alexey

