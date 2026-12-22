Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797949553;
	b=kQDtSdKQ5cZRNkpyvgu5tgeNa3Yo0bBqbJuTzVjtBCVpRW+i7bqUM6FXwoTSK7SFRDVD
	 Yp8j7qKhjLyifQPAlhOuJNE/VshJqh2r8yFhtMm48r8uqbjNWpLHbJrECuJ9B5JZtUQZc
	 ltQM70xXC1n8vZ6MARMxCiaC+p4+DFM0fiAM1osq/oL5FN2Mes6b1dr0Ei57q1CSGye4V
	 nqgRZRnKB3qmkbzC7N9LhndpQk02z4E6HEnS84X+vfTVVUKGy5G3MQZXtQomjvUiM2OJF
	 KILfsBQCLBfMm5/8HM0kzLCJsPAwDvGs6o7hGA682iooguSllVAO1EcBedGaR0Z0zRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949553;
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
	bh=8aaY2tqn/NbEophnWqU6tGrU7DLZ9IpPvlsEpLASA7k=;
	b=pADArsMnarKQSRD/T/gOnjdvvdqtzF1otB/FbS4+OLtKOFLBMgNWtnNPOEpjieSywm9n
	 HOdBOkxqrthSX5qGdBpFpN1OXxRkHpgEO6Nm1f7WMBsbre2/Qv7xirVesrcbSswF6h8rU
	 krjQy4ES0e348nT50q7b/udMGO8EW0zWpJKWngO3MSDCJm01qNoj7hM+Kkt9kBaIJkT0M
	 Ddz/srh9Ti6awmbsM3ieHcWzr+W9lTh//siK/A/9zoYwAlYh+3lz6tKJs0XMlk+SeEKAl
	 H8eiJEkNF1CPcT0wkCHWVaGe13UaptQoGp+h+C66Ml6WZtWCeVhJ672tHn0bxCEjGrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=icVD6lAr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.47
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010047.outbound.protection.outlook.com [52.101.201.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426B2606A333;
	Tue, 22 Dec 2026 14:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 426B2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=icVD6lAr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZATq8/IHamCXDsUoNgldXUFGeKw5IADpAlvEkE89NbDtfr3WKNxYMMX8kSYC6B7k0j+BKPiEBYZXGfgayCXU7iSdnfACPpHFNyNiuhPbEO165SOAtiCEQpvhHHV61op9Qvgnp0OfoExHCyqaJnP/32lYlqxqoN+1g3JbpZgWk69glTr4EG1gS+nr/+hqacvQV+T0iLHxvxPsMc2wAw18wvCNjKGO/9uY08T10SswQR5V1mXuO+5acJvumOj1PVqfZafqFMUpoTRUQwHck/jIs8S/V7+ljCETDioMAMhnvm8QDQP98eDH8PBmDwm8SOzvLCRyCxRfSp0ct0VOxRaFpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8aaY2tqn/NbEophnWqU6tGrU7DLZ9IpPvlsEpLASA7k=;
 b=V8RbzQe/HgyPuAeY1hL+GyNyaHleF37N/22UmozcA0v6XVZoCLbiCIl7a6QTjEQ8d9Oj88Jqt8BRloyUvXFNCYnLwxW0PgGRbB/EKyIx/nfeGX6xRt185dagVxnMiNMitd0uF1FXszawXJzcA/gMClMX/eD/ZcLw7bi8XEbslUQ6aCbRvAs0jAEHpc61TpbFoS7nusKNYjwqU4rUcT8b+BObTVn126JuA2N/T/mUOWIsIJK7Gu4cmjZ697mAij+3MzP1yiCUPFITOQkvwTKI0vZ4Cb35j7aeBZ5/rlginfjoATpNZTq/PZQYDHMvZnpGSH1L25WPZxqvpH1X1+EnmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8aaY2tqn/NbEophnWqU6tGrU7DLZ9IpPvlsEpLASA7k=;
 b=icVD6lArYvF8g9syrqoKsMwfqjtOqcrERbu7BWJkp1R4qRKJftDO6j6iAW5AAVYGlnAZ40XJFdXOAVEp31W8ZtAXMzZolKr9brFsvw4lao5+sd/u9peLV9EGihgFqEIlOzFyHZLSybmp/OW8Ear9PbTZpaLiym/kp1xjGZKjgoE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by PH0PR12MB7837.namprd12.prod.outlook.com
 (2603:10b6:510:282::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 14:25:41 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 14:25:41 +0000
Message-ID: <7d0f2132-3a96-489b-9f72-75fdbb8ae631@amd.com>
Date: Wed, 23 Dec 2026 01:25:29 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Dave Hansen <dave.hansen@intel.com>, Borislav Petkov <bp@alien8.de>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, linux-coco@lists.linux.dev,
 Andrew Morton <akpm@linux-foundation.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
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
 <bb45d726-52d9-47c9-ac91-9083bd88bdfe@amd.com>
 <20261221151744.GD130723@nvidia.com>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261221151744.GD130723@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY6PR01CA0146.ausprd01.prod.outlook.com
 (2603:10c6:10:1ba::7) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|PH0PR12MB7837:EE_
X-MS-Office365-Filtering-Correlation-Id: b43b77db-8ccb-413a-399d-08df603774fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|23010399003|1800799024|18002099003|22082099003|10067099003|261009223027099003|261021121427099003|261028144727099003|261022105027099003|261026140227099003|261102123227099003|261022075727099003|261026121527099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	ffB73hU2raoj//3UL5n9napIS4rnPDKNPO75YFF1MT4qL7u8t0+uz6slVaf0+Bfc7dHScI3Y90Xd3pzi60KWrnzfPG2T6sirRgkgmY6bCzsEWhJKXPZze+Z+6gDWJVU1od6NGn1iuCsRap12AiBN53dgkxGEA11qt2px49JSi0zN+I0GmT6T1meymutcPuQkVWAqajRFsYn41SnTX6WGqr5v6hQCtZcXzMm5Xrxe83GDSV//FMFnYOYWGgP2MTXXaRPJGYTYFwPJlBstP3REGtuSZ+09y9YH6MOQ7KxbEbjeB37kKyv4SYyD51mSZqYT3q2Uq0aA51kuLz7fafT57sX9c+U9v2nfgLr/LqT5asFfXCuP1w4X4UR5PGqbSTQMKciVporlHZWIgJGZu9hhiKv/yETRznWNrsmGI5eHJ/kF/xJaEedOwQHL9GZqEPvoe0JBr6+Q/Z7+URx9hkdHyxTy+0oq4+Ezc6WvUHEyyxej85FrVzdD0oUeXBty7CJkD1SitHTBk2h4p3Tt90qTFQygRk61SJXrig3YDtc8cwCt5cb+TYu5irUxcgYYfVblPIKVpJkcTgDWY0OHjelCeAEFl7AoYteNV/DJu5iWfy5Qane7bWpOMRSy/Bz2aY8Cz48cAuJr1c810JvPt9F1x903sHy7LKASG/b4TlRtzzg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(23010399003)(1800799024)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026140227099003)(261102123227099003)(261022075727099003)(261026121527099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dHlxQlNXRFlkbDYzSS85dlRrQTZ1eEVVYmFrbWptMGZweXpUTG40NEFVY1Fx?=
 =?utf-8?B?SnF1NUVuN3JOUHc3YXhBZmRZZEtTV3FFaXZMMHhhK0FtcWRJeUNoUW0zNXNv?=
 =?utf-8?B?RGdjZDJGRmZ2d0MwOExZWEZSUjcrSjUyLy9pWjFndmtTamh1cW13bEpucWRu?=
 =?utf-8?B?eHdhTzhwMTNZeElHN3huemlaSlFpZ0JEU3lYSG5QZmFzZFRVN2VwSUNtSDdR?=
 =?utf-8?B?NCtwMWZhNEVKWXB1Y0tsZTZHOWRKeENCZ0pnQjh2OTAvcEQ0czk3NFJJaUVU?=
 =?utf-8?B?b2ZjTm1EQURoekpOTTlaWGgwSGdaQmxYTXIrd1VFdnJ2TnUxUjVtRzdXdWdw?=
 =?utf-8?B?VXBvNHBjVEhLazZwbm9NV3NYd1ZLVDc2Um1YaytabzErYUJmVFBIazlIMVQv?=
 =?utf-8?B?OVRsdVhMZGJUSk5GQzl2K1IxYWtPVjJqZGZHc2w3U0RZRjFwOFBCbkpTSHRh?=
 =?utf-8?B?T3EyblE4ZmRTSVVDVGpkUzF5T0dDMzV3Tm03WUd0R210WkFPbDdVV0hUTEZC?=
 =?utf-8?B?N3AwNEFCQzd6cWt4cnllV0xnMWk4K25PSG8vbDAyQlM1bkkzcm4zN0VDRWIy?=
 =?utf-8?B?SkZwT3pDSktIQ2ZDa21XbGxNNHAvWWs4ckJYbEM0Yk5tV3RrRnZkS01sZHFM?=
 =?utf-8?B?U3pnZm9PdlR5QWZDRGxER1hCamdUaDJjT0VpaXdzNkNkbFVKTllOdUNUWTkw?=
 =?utf-8?B?cWxlbVhna2I2TXZtQ3l4RGN0Z2RqNkpSUnJuU2VQb1BXc0E1c0RhMVk4Y01R?=
 =?utf-8?B?cnVwSW12d1lIRXVWaldxOW9GL24zd25lU3BtOWJjYUpjdFdZYy90eTF5VU1E?=
 =?utf-8?B?T0hJVmFRYU9sKzV0WkVNQzRMRWNrMWRIcFRuOUVmKy94UjFsWU9iREpHR0Zo?=
 =?utf-8?B?SXJBQTN0NS9jK2tDUExZMXJlYUl3NE9jOEJLV28xSWxWVHlvZEZMSUxnZE84?=
 =?utf-8?B?dlZ1V2YrRWx3U0NwZmJCeU44dnZKcWJQQUwrY1k1NjdmbjVOSG1XOXFxdEVs?=
 =?utf-8?B?V0F4MWJJam00RFNSRUkvYzgrVm9OdG13NE1LSHg1VzduSTk5OWJ6djVyYWdv?=
 =?utf-8?B?NnJ5WG9hbUdtQURkNjFaNFN2aC9xUHBsTk1PTjh6WW9HcVlpV2tkQmY0cGVM?=
 =?utf-8?B?dkZRcnFWV0lwKzBMOGF0VnJxcUJWdzU5STVTQzU0ajVzaCttWGZsVXVYVERV?=
 =?utf-8?B?TCtJWi81U3Vlc2NUT0ZuWnJsVnFKUGk0bW56UnlQSFA0c2JEcjRoRnVPSEZL?=
 =?utf-8?B?aUkyVm8wU1IyMWtFNFM2RFc3YVQ2c1lQc1VpeGZSc0N5NHVvWGZSTllzYnI4?=
 =?utf-8?B?eExMYVB6WTgzSTVzbkQrZHhqampRT216WXgwK2htdjh2RmlmMWNLT3dMeW0z?=
 =?utf-8?B?Q0I0RWNhaWRIZ3dGckN6MFBObmQxSnVURmtGa1hLbTgydDZudFp5TVVnL09I?=
 =?utf-8?B?YThycVdrWFFhUm1WRG1uSW0zZ05QTU1WdE5oWGc5aWt3K0Z2OWdNbUpvRjJm?=
 =?utf-8?B?Q2VkR2JndUpXMGQ5Q1BBeUlDd2h4L3VXRGJ0ZXh4ZGxoNTFXVHl4NWkwbTJ2?=
 =?utf-8?B?TW5lejFOc3BzMm92czJiT2c0enkrNFdhbittdFFvUlNnZnBKYnFwd2kwRGl6?=
 =?utf-8?B?a3BxN3hjN21DeVFLZnpCTU10NlN4bUt2cVhkNVNkRzJzUXRyZ24zbTd1cVdy?=
 =?utf-8?B?bEJ6eEp3cjVMS3NiQjlqR1hSTDA2ZFgwWmRWb20yQ2VoVVF2S21vRGFMME82?=
 =?utf-8?B?REdFdDFTbDdsNXpwUkRYNVFWdFAwQnlZczhXVWpTeHYyMWdqTElrRVNNK3BZ?=
 =?utf-8?B?ekJuRDZ6aVJrUlBydk84WVI3aVFreWNDd2ZwanFFeVY5NUE3akJIT3M1aDZZ?=
 =?utf-8?B?UDJGNDN1U05mUUY1NWRRUEQ1QnB6eXl6b01BZzRnbDc4YUFQOE9pWG41V1Vo?=
 =?utf-8?B?d3BFd0VXMEUvSFN1TWRiYUU0NW1xWWRjemFOUFNNV0wrS3RRMmowemRtS3Bq?=
 =?utf-8?B?ZUxXSkFNNmo0ZEU1aU9XL0F0UEdUeEFKMWVNSjZxcTF6RnFaNU1LS2doQ0Fo?=
 =?utf-8?B?ZjY4MlYzV2lOTzI3U2hzN1hEOHRrZ0Vnek5wTExPTWVpa0tYNzF2dmgvZlZ3?=
 =?utf-8?B?R0hobjAzV0l1bUZiRTM4VmZieUtQb3V0YkFxRmtNSkdLWnRFWDg4MW1nZmd6?=
 =?utf-8?B?aFViWUsyMnp4Z1RERkg0TStSbXVYb3A2YnFiTHRlR2lFSjFIY0VudlNGOFVi?=
 =?utf-8?B?dzJnMVBCWHdHeXFVZmlMNVJ5b3ZobjY4SlkrWUtRdDg5NkVwU25kUnRGaDFa?=
 =?utf-8?B?NlpJbkhKWGFFZXliVkZtUXEyUVFEcmk4c0QzV010MDNFNGtERE9iUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b43b77db-8ccb-413a-399d-08df603774fc
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 14:25:41.4886
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kd/v6R7oYxL0aj06zDbExkuZBh5AnXnF7/NBzaq9xYwsKX4lee63P+Sg8XceVsXmgeosTiePOJHZptWc4Vcn5w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7837

On 22/12/26 02:17, Jason Gunthorpe wrote:
> On Mon, Dec 21, 2026 at 05:27:28PM +1100, Alexey Kardashevskiy wrote:
>> I'd add that there are two distinct cases for zeroing 1) hiding
>> secrets or 2) getting guaranteed zeroed memory. And 2) did not
>> really work but everyone knows to not trust __GFP_ZERO so we have
>> memset(0) right after conversions all over the place.
> 
> What? That's not true at all. GFP_ZERO works in the kernel.

I meant if memory was allocated with GFP_ZERO and then immediately converted - it did not remain zeroed.

So AI points at things like this:
https://github.com/AMDESE/linux-kvm/blob/0f8396f89032bfd3f9f9965bf16c7bc724508437/arch/x86/hyperv/hv_init.c#L160

So GFP_ZERO does work, just useless in this situation.

> When we have an proper allocator API For shared memory places will use
> it with GFP_ZERO and it better return 0'd memory back. We can hide any
> arch optimizations here about how many zeroings are required inside
> the allocation. For now we should zero during allocation and zero

True.

> after set_memory_decrypted in common code.

Only if GFP_ZERO.

> Does TDX require zeroing
> after set_memory_encrypted too? Or is it safe to read from that kind
> of memory?>
> DMA API as well, I didn't look at what Catalin was pointing at, but
> the end result better be that GFP_ZERO to the DMA API gives back
> zero'd memory too.
> 
> Jason

-- 
Alexey

