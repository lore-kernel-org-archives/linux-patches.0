Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798110323;
	b=QqDvVhmgG+79Rt4NVP/ULOZOCxlhgWF9Twr02gHlJT8M4XXJpTPTpCUKgBI3Zv9hRdLS
	 YlibZMbr8uiwEHKG9GaOabH06fmrQsSdYV5q3mR5xHrD+DSC9Uf/qZsU+ijwizKfoWWoU
	 9fdCwlavSAuvdkikEL2V7XtyzwhXe8m3M8T15UYYdX1t9GRNKDou9AlH/SukH6S4M4Quv
	 ILglSWzCWGg1kJXibT49ISzQx6/ZMaGCaNrTYZC9k8Hv7flG2lA/EoRs6VBAr2dSffUqu
	 tuYIJz+8+DvUZWNWRAShvA1XJdXFBuglj1HB8WZqGpVFV5Y1ENr8MFVqTMcoWZE3Nng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110323;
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
	bh=Tzto/Qr7lV4j9HG2Va+rGAmb31EqRwoAZgEYlkKMevk=;
	b=1lEBxVPJQvLlwiM+6T3nXkmp0KUFlLp0hEayJo458TRngf26kT/ZROI0+2uucyUBw/w8
	 qWNgJ8ZoSg17k4heW1t/mc5SUItaJP9Z7eDTR2fz8sI+kttYHQ5pbsNIR3p+OK6JoGU++
	 HNnThq2qmmW3hoGhr95DH+/VRTQWAq1t2+DXJ8vB27AwpYO8d587S138undlvU3YB4TLq
	 8635zQtujsf4w13UvfLo9HBrIhg5+9EvsVpD9Vxw/xabbz5gDU3YRfofcDls5/zT3fKpa
	 km/2yg+kfH+Cu9n1pLb8sz8J+Mr9JnOkYGQdluKkP2KheJXue8S+XmOiIsS3EC3nqAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NkTje8Sx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.23
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012023.outbound.protection.outlook.com [52.101.53.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54389606A324;
	Thu, 24 Dec 2026 11:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54389606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NkTje8Sx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iTlH+uCqib3LTTII/kt8EFB4wOOJ3OEKDXd0igqtGoImDdXBZvbNG0wrZQISxkcUcbq5vxjmJI6oZYGgmWAfzYHiNzht5Ww8/c/cKQK6cWs62h9/V8kz1ggP2rcX4UejDZ5FXOvtMND/aA22HXTmKaXzNfsXAsBFjkqpuPCqDW+kA95l4qudCLxqiL0x83+3Y8ivwzoPHm7X4kowpSf3NFocPCYbAs41uGjQ9bCWYKPU6R7cf17gMerRdsNbB1BhPhh+kVn6KwwJTTzZzgHzYgRb/x7UnmHYgBCBUZVJLB/OG+cQBz2wHwduQC0PI/K3d+yWxHNsuGTfIQIh9ZPeBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tzto/Qr7lV4j9HG2Va+rGAmb31EqRwoAZgEYlkKMevk=;
 b=VF8YldZH7lZV+QkXTeCalTF5U5svUO4V8iUYzTkNjs8Bjoog6zSU9KCx3dW6MhxRk8s3zGBN4iqH14m/BMRbk4gZvh1im7Hok/Fih5JrY2mfblLmTeZBuMKaAGmTQ4eAh2s+66G38057KrdIRNdUHwBEdycSbCIUDqNjmTylmAn4XT2wKveaK47/DtrEfPGDp0i3x/SiRehu5ODUQA4aZYRGdtZaacX9msrdpgfr0zlEXD1y2jBbuWdQiMOda5kphEnO9Xs7XfpAOTdchQcj63JFh1WYgv422vTiSsgsxzyoQwsU+D+iB7ogyXSBC8AhBH1cJFxOTrtj3LBNJKUTbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tzto/Qr7lV4j9HG2Va+rGAmb31EqRwoAZgEYlkKMevk=;
 b=NkTje8SxxkCY+mUqjL+ZA1a9xCQAUQwOaC/NqGIaQblGS97dIz8DILafjZPqhPT338uhU3bWgAB0K4t9W1TKHwGkY8OWQ4k7Xt/rVNVcDlt2srVfpCS+03YYTGK82H1i8Yu12EVtiITpnjQNXsBDwrPQb5bjdGtHtlGK89D7SFk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by SN7PR12MB7953.namprd12.prod.outlook.com
 (2603:10b6:806:345::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 11:05:18 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 11:05:18 +0000
Message-ID: <fef0f1a6-f42d-4b5d-bb82-ffcbcbc1f4ee@amd.com>
Date: Thu, 24 Dec 2026 22:05:07 +1100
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
 <yq5ajykz3wzg.fsf@kernel.org> <b02e82b2-24aa-42a4-8491-a35e7975b115@amd.com>
 <yq5abj6b3sne.fsf@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <yq5abj6b3sne.fsf@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5PR01CA0123.ausprd01.prod.outlook.com
 (2603:10c6:10:246::9) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|SN7PR12MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: 75260cd2-e0bc-4bae-f797-08df61adcbb4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|366016|1800799024|7416014|376014|22082099003|18002099003|261102123227099003|10067099003|261009223027099003|261026140227099003|261022115727099003|261021121427099003|261026121527099003|261022105027099003|261028144727099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	JnIfjWC+ZVmzDFnebq89mw8p+g8f8idb4zbgmz4u92fSy90SvlAFf87VCukVvmVn4QKw3UZanj9PoI1rbswORHfXK6jAo1rYXCpNlp0JxATwBHBD+9oQ0FqEZFvE3f5rHSxY6aKudgLrhB4P6t7onxpW6PMVu0BDLOcH+8PmrpjvRXSmw6r2gDmYqdRQIqE3TNvXLCKHbu/KF1CPlVw16gFD4Wy9iyW1vCr229HsJsfPudu9Z/OfK4+uRwdRNORfG8lSszlgMPEzVbj8mb6CMbLAhaTrpr7qtV/h6uTtCxHjosFOYe17BS6kjfcN0t0o+96KVasEQR6YojDX9zdnWs3u8HKLljgngq/qZuuSz/JfmHnmLi+6so4A0w3cqnRPaCYhuHZO/Z/yifh0tf45MYIrq68ADPKgD8rMIf1r3fzZJsDq+6AY9TT3aBQN9SwtxVVPfjzYGQ0hU+UACr0YrNpH4YSp2YzDoHTq+YBi3upFBEQusbVyobLEo7BhMGvuTFHmvLkv0koJdFKBpkSS5DkgQQjx0uFfntDOIJ6Ypyee/ZjRZ7aAvJUzNoC3nhdKfW1aXEis6qbpL8SGn3PY5211NB4k29dFmGnA2u1YTmXhem5gSctVUlveLChJwwi7
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(1800799024)(7416014)(376014)(22082099003)(18002099003)(261102123227099003)(10067099003)(261009223027099003)(261026140227099003)(261022115727099003)(261021121427099003)(261026121527099003)(261022105027099003)(261028144727099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QktCUFdUZ09kZUtveExQRHQyeWpRdXp2Yi90OFlGN1VnNGFuekhCMG5PUlhI?=
 =?utf-8?B?OWs0NG9MTTEvYmdZY042WkloV3g5eXMxWStybm8vWmhEWW1pWXNNRFZMcFhM?=
 =?utf-8?B?U1NMYjkzeXFLOWxwRDZSSCtiOU1kamRXQndvK1p2NCtnZFBxbldEblQ5T2xZ?=
 =?utf-8?B?TXk1R28rZkVXNGxMQXZSZklmRkVWekFVUk9NSDZ2c2xoOFp0TlArdVlYT2pI?=
 =?utf-8?B?MjhXaWtnSHkvY0o5dFZCc21UMEw4ZXNzazV3ZDJHVGhIRWNkMktDMFpLN3Qw?=
 =?utf-8?B?TlFBQzV4NE5wVkoxK2FqYUNUVHF5WjlKTzNFeHNjYlc4ekQ1MnhHUExqejNL?=
 =?utf-8?B?UHVQV3VxTlN2MTYyMTFnYW55OXdZZnlJVjN0WmZaZ254a2lIaUpoOWxXc3FR?=
 =?utf-8?B?Y3JXbXdiOW9vSEk5N1lFRVBxLzJOcmpxRkc3RThpY0Rhakg3OHBWaWRKY1Uv?=
 =?utf-8?B?MXVFSjl3YTFVYStuOGFRRGJBUnhsdVpueXJxM2JrTUpLc0t5SmlOVVVCNDhI?=
 =?utf-8?B?TUx5QXFHaEh3aXpoY3UwVHdxQkdZSXY3bWtnUjlkUTM4SnJKSEMwZEd0NkFw?=
 =?utf-8?B?aWtUUm1PVVI2ZDdSbGo0RjZvVy80cEZyU3VMOVBsbXUzU1JmcGlINUdFcW5u?=
 =?utf-8?B?Z0wrbC9XNGRjSlBpNlpDRzRFdnltb2ZRVlh3RHh3UU8zWVVmbnpLdy91UHNI?=
 =?utf-8?B?VWR6VUtYZWNZQ0s1L2lId002bmRwZURIUmpmMnlSS3B2ZFg3NDU2bVBvVlEr?=
 =?utf-8?B?WFdqZ2w4RHg3U1NXUmtqRHdyN0VBeUY3NmpmcllVRGpoUVJ0UGlOTjByQ2tl?=
 =?utf-8?B?cUZSOTZUaUZaNGJqM3B5eFFaM0ZOYzJFU0dGZjVnblVBMERlWlZ5dWZRQjdW?=
 =?utf-8?B?TlhMTDNZUDZWZzlTTWk5V1pmWUJPaHp1bDJDRmw1QjY5dm5FZ0JhK3d5UDBW?=
 =?utf-8?B?N1pJQUQ1TGpWbVFlVXhSTWkwelpxT0kzK2NCUWkxeUh5TmlOeHR5STgzbmp5?=
 =?utf-8?B?THNmQ2FRTXVVUkltV3BKc0RKK0xkbVFHM21rbVdIbkRON2VJWXpEZm1iZEtj?=
 =?utf-8?B?OElOMG5nclFRUG9BMWQ1eWtzQk9VeUZ6dWl1VSsyRTZLbGc2bDJQdStsT2hv?=
 =?utf-8?B?T28yNlQrYStFRy8wbmlFVlZjZHIyZ3JENCtnc2d3YWQ3U2NZbHJtek9tSWta?=
 =?utf-8?B?R0ZxWS9DVDdDYkt2SisvbndYRzd0VWs2TlRlSTlZZEhUaHdremRKdXBkbkVN?=
 =?utf-8?B?YURTUTVLYUFNMm5yVkZxUDlaOW5vOVc0TlNkR2ZJUEpMZ3hLcEVTMVdIb3RF?=
 =?utf-8?B?ZFcvVjFzZ1d2eSszUlFScTRXUXBwNzFMZWlnMWhPZE1CcCt2MlROMjhyVlR5?=
 =?utf-8?B?TDNXaW1iK3ZVVTBUQWdzOFY4TnowMU1BWTVvQnBDaHJUREw2aUdTVHVhZmNv?=
 =?utf-8?B?RjZ5elZhR1QrYmJwZDlUWHYxcU5GT0oyK3c5ZExQQTdvd1o3NW5pN0VCclhJ?=
 =?utf-8?B?VmxYS1VRRm1kQnNVRnVQd1VYaGZ0d3doRXJlSm1kWXFjdjl4Qm5GYWZIemp1?=
 =?utf-8?B?L2JVc0FvT200akQ5VStScEdRb25UV3NjSjhWeHVOUnNCWHRVQ2JLTTBreWNT?=
 =?utf-8?B?b3FDV1lVVDVxRVVMTUxsUTZWdWJQb1QyVVJlSnVLbnMzQkZoTW5RaDZDU1Mv?=
 =?utf-8?B?V3U5VmVZeEd0aDRPVWduSmw3YTUrTFFBM1NlQk9NTFIwd2lESFBqWFArUVlj?=
 =?utf-8?B?dGN2VjJFVVBYZlhIZlliN3JCeVp1UlhpWkJySWZiT1Q4NnptUkUxV2U3WFU0?=
 =?utf-8?B?TnRkWHpKandMeFFVend0akF6RFRWZzg1dFVNSUVBbE9jL1ZmVldtVHBBamNp?=
 =?utf-8?B?QVpzaVJyU1UyQU1uVFY3ZFFXMk02NVZoU2VRblNNMVZaWGRFaGFQRzR2bCt3?=
 =?utf-8?B?QVlOdWR6aHBhSjNpL2doKzFYWmhsNjlvbm1paWN2U0MySkRpSlNORU1pVkRi?=
 =?utf-8?B?dWhCWmZZY0xvRVJCbzB6ZzdpdkFKVm5WT3FDeUhzMTM4SFQ5REN0OGVUcGR2?=
 =?utf-8?B?M2EwelpHS0loWWlYWTBaZTcrMVl1S0t1NjAxM0NEUEI3a3hyb0U0ZUR0Y0sx?=
 =?utf-8?B?RXdtSWZSZGd6MzVqbTc1ZkRiSG5SQW0zV0VmWHZLekdnejJ2RnU2blVGbEhS?=
 =?utf-8?B?TGIyQUluT0lNZkNndDNYT2VabitGM1dScVdhdEQvVUlES3lYbnRpekthVlht?=
 =?utf-8?B?aFArVVByVWN1WEdJMTBvZDcrRFdzVDBxYy8ydHJNalpGOWI0N213ZDFva2t6?=
 =?utf-8?B?YmdsZDNXY2o1ZU5aeCtIbERuckdYQjVnakFIdzMrSE1Xa0VTeGdXQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75260cd2-e0bc-4bae-f797-08df61adcbb4
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 11:05:18.5804
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iyBIkaHP6mV8sbRLq8utX4GpGaY8LYLJfBZirvWnkOHZDA+jKPN40Vb/eB8w09qhn+U7pBKI60e6eZPOOy6SMw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7953

On 24/12/26 21:00, Aneesh Kumar K.V wrote:
> Alexey Kardashevskiy <aik@amd.com> writes:
> 
>> On 24/12/26 19:26, Aneesh Kumar K.V wrote:
>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>
>>>> On 17/12/26 18:07, Aneesh Kumar K.V wrote:
>>>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>>>
>>>>>> On 16/12/26 18:17, Aneesh Kumar K.V wrote:
>>>>>>> Aneesh Kumar K.V <aneesh.kumar@kernel.org> writes:
>>>>>>>
>>>>>>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>>>>>>
>>>>>>>>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
>>>>>
>>>>>     [ ... 141 lines skipped ... ]
>>>>>
>>>>>>
>>>>>> Back to my patch, I thought since we say "SWIOTLB is always shared",
>>>>>> enforcing it right away would be easier to follow.
>>>>>>
>>>>>
>>>>> We currently use shared SWIOTLB memory in CoCo guests, but we track that
>>>>> explicitly through io_tlb_mem::cc_shared. I think DMA addressing should
>>>>> follow that field rather than assume that every SWIOTLB allocation is
>>>>> shared.
>>>>
>>>> sure but returning modified attrs from an allocator is just weird imho
>>>> - the caller asked one thing and got something else. thanks,
>>>>
>>>
>>> Another option is to reject allocations from a decrypted swiotlb pool
>>> when the device's allocation request requires private memory, instead of
>>> changing the requested attributes to match the pool.
>>>
>>> The pool's cc_shared state would then have to match the allocation
>>> request; otherwise, the allocation would fail. We do this already.
>>>
>>> struct page *swiotlb_alloc(struct device *dev, size_t size, unsigned long attrs)
>>> ...
>>> 	if (mem->cc_shared != !!(attrs & __DMA_ATTR_ALLOC_CC_SHARED))
>>> 		return NULL;
>>
>> That's worse. I am doing only semi-legit thing:
>>
>> ===
>> diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
>> index 53119065ab630..fb1898cdd9c12 100644
>> --- a/kernel/dma/swiotlb.c
>> +++ b/kernel/dma/swiotlb.c
>> @@ -506,6 +506,7 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
>>                   return;
>>
>>           io_tlb_default_mem.force_bounce = swiotlb_force_bounce;
>> +       io_tlb_default_mem.for_alloc = true;
>> ===
>>
>> it is not so unimaginable config...
> 
> I don't follow you here. If we want to allow an allocation request
> without __DMA_ATTR_ALLOC_CC_SHARED to use a shared SWIOTLB pool, we need
> to account for the returned memory being shared when constructing the
> DMA address and CPU mappings.
> 
> My patch updates the local allocation attributes to reflect that.
> Otherwise, we need to reject the allocation. I am not sure what other
> option you are suggesting.

The other option was here:
https://lore.kernel.org/all/20260916115159.1938195-10-aik@amd.com/

May be is_swiotlb_for_alloc() should modify the attrs if its cc_shared==true.


> 
> -aneesh

-- 
Alexey

