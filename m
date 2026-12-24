Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798085166;
	b=VUK1Y77HIrLYT7ckZGxRX7QsA+S8LrCxNuRcjCgSaCIjVK7wAUysK/XDOlMwxnzZCmjz
	 O8Kd2mN3DD3jjRhrTY49ATr5JGsrXscHJj8uhQP3Id36p9KsOood5yjiSNgqd777D+aLb
	 3Ieyr1K6sGFwICQKHe0GdHbGEYVyrEFsoFN6kFTsO91hL0ILo+KHj5kZTZmU/RhpLxQbM
	 16ZYnFbGEHz86NDWMD8xlkqYIqjziC+ANrGq25BoUPmV55MLBcxGDIKs32L+JfLWrCtVs
	 7mZUyv3LjQ5VGOO4lMLpMLmtHmX0lzD0hozq++7wBhq+c5oNBOhPzfnqV31Ec5MjcmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085166;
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
	bh=7TyFGZ0Xp4l1GggsjG1QpqK/xe9feGFINMS7icOB5Xs=;
	b=CG8zB+57glfJzBSmqFEeiFe0/ZLHq5gtH0VqubRpSASDxKqt+plSjyAhGd9z7mW9eXf/
	 U1+S4lrY8eKpIDaaFY+PQ6cpR8mcRdMJjy6pH5WV2hkOdLBhBjoeQBFuH5Adb1IY0DrPo
	 kXGRyeyg/3d7wnpCSATwPikcfrdJeRZYDnSLeS9hol+WtkQ3DNxF7162gUGWYn6TyIbxZ
	 0DzWeaZuLBESewyk49nYPXCHbdcVdlfRwLdF6byrRYs3dJVvQwCO7XgaIXDLVnGORxOBn
	 UnPWFInf6jJd4jr8ua85IgDkEb81yTQp0T2NgjxpLlLE6JnYWO5U9zZpX8+0t9eOeWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LC0ZHHpp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.10
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011010.outbound.protection.outlook.com [40.93.194.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FF6606A334;
	Thu, 24 Dec 2026 04:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0FF6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LC0ZHHpp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mopm5RO0H2mE9citeQ1jLctt5TFiVcAGLb9MgnaSI80kPzrewwRwz74v6XNXMqefOB+3SnOa44Zz5B486yuGTdkiwHTde8c8UC3OdWWHagwSoAr2h0Ea6Pdn/4vM4fKp91MI49UJryzt2g3vQ8sLbiE/njy7bFuOdq+PlUKOrlQjJCyuQlyEeZZ3n43FONYRTM9+/yO7o+GNXCgYwZmSIw0uJ/SJQp6e20QihCNZpQwjA3DGBsey8wQrbG+PlXrJkpQDi0EZT0rd40WDu2SvvuZiFWWJCqixTRZvABttTTu7/9gs42BqGyGQVPR0YegFM3q5aa7pCOyRppXtx3fLgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7TyFGZ0Xp4l1GggsjG1QpqK/xe9feGFINMS7icOB5Xs=;
 b=dRUC3f6nGW0rqzUHoOyv9C8Ne6SL0l1JyrVAlkkBTHBVxhI/+UJj1buXx33JhDRTRuEPuJ6eWcJcGwEhHMQQta05XOt5ja5H4Wh4LZWGZGUi9wXj7xhbVMtbmos3tBjsJh4ME3/ugo2N6ldOkFwz9ce2MqsSZ6VmLSp3NYMkI2oWCIliEOx2+bt0mwNV4nqSuYZHPmRQQsZHhyI0zSCdRncZMS0/LKeEbLVHzTnCz/6I38LvmK+BnNJpqclw3RDa4zFuH6l91Ah4LsLZyNA4TVTkOp2Bd3DZ8eW5Y2JQwpQwKUHBdL7J0xa0nZxa3xEE7bFwcp423cuBet3eVj9CAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7TyFGZ0Xp4l1GggsjG1QpqK/xe9feGFINMS7icOB5Xs=;
 b=LC0ZHHpp8ZKDzuIoPmpif1Gy5g8072LLEMX96VVYQbx+pyZqCoh4KOI/OHh3FAtRUmHDB48/yqqj1V6NrVrPuvuC2qwLXfnsy8vLTt12y/AK75KobVhP3FbrKtytn7ri96aWpIgXAWdFq1G+EBoV2bpo7JxzOj69eMJFLY7OB3c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by IA5PR12MB999323.namprd12.prod.outlook.com
 (2603:10b6:208:605::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 04:06:01 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 04:06:01 +0000
Message-ID: <69043123-0cfb-422f-9452-54e1ab3545b7@amd.com>
Date: Thu, 24 Dec 2026 15:05:47 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 23/23] swiotlb: Make rounded shared pool capacity
 allocatable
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
 <20261202095446.2029567-24-aneesh.kumar@kernel.org>
 <305d14a8-a67d-4ec7-8fa7-574633e03758@amd.com> <yq5ah5gdk794.fsf@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <yq5ah5gdk794.fsf@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5PR01CA0054.ausprd01.prod.outlook.com
 (2603:10c6:10:1fc::20) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|IA5PR12MB999323:EE_
X-MS-Office365-Filtering-Correlation-Id: 0532a0a9-513f-4893-cb5d-08df617338ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|261102123227099003|261021121427099003|261021130227099003|261021135927099003|261021123027099003|10067099003|261026130827099003|261026121527099003|261022105027099003|11063799006|261022075727099003|261022115727099003|261026140227099003|56012099006|4143699003|261022113327099003|261028144727099003|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	QhYThThh67+6O513pkewx01381t4iK/hTo8MEnEDwN+8dVSZaw7IVXRHqK62OrWtiXIIJkqK7RVbo3AGyCDeK8cU0DjQu9pWmkkBJyJAeARN1sV0B11RZC2PB0J37qeIZ2T5crO4cLKy8a5AG4049b42Ua7Nq+BZ9sqkCiZLmvbV2JH42tWJo2RDkwB97ihtCRZEwSvTh5sHeYW3/28Fj3nbFC+KvptzEJhEH3B2V0vlH+IQhFliq7s+9QvfI5ytpCtwtZtnKjzJkAhI9a8wVlbZLCXvAbyZCloxMiJaT+7w7L1kVOSPCJZvkr64ZWdaCgwDRkLn3LbFrxp0WSo7HGCengnaLnZswXYFUXiYNQlVXkYisVcNjtBhGv8eUfOHRpqY8DUkSqyj0jCZLrpLWKT4sBLWIOjhsISPpfFMnbFQC3X/PeXxz2bwWiOYnXJw94FOSnKZ8F+2unYFmzzhZNah6yWjJA0YWPAjd+mBZZNgAR55aZeyEYcTcsXXIO+eWc+seGGQgP2dIKNXWD6xOzT7XtVJMsERqlqH+1uREZgGNS+c8L/JvH7ALZtPoPFyC57urbXWatF8cMJVHPKAf/+bjbIzSIKvb7/3H2mzyHze+6xlUUK6Iv0bYkpkLOQfVaDM3wqk82RINh8Q3/JaI9WHtkND4AvqB2G7fO/crk8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(261102123227099003)(261021121427099003)(261021130227099003)(261021135927099003)(261021123027099003)(10067099003)(261026130827099003)(261026121527099003)(261022105027099003)(11063799006)(261022075727099003)(261022115727099003)(261026140227099003)(56012099006)(4143699003)(261022113327099003)(261028144727099003)(6133799003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YVkxTW0weFpFUHBucjI2bUhIQlB6NTBUWmlwcmdPdW1SNlZId3hqclkycGlx?=
 =?utf-8?B?YTJxSTdiNkFRMkpWL2daSFJvR01FV3o1UGN2TVVwcWpZa1ZNbzZkSmMwRXBj?=
 =?utf-8?B?UTJtQ2MzbitTenBVcEZjMmRIaTZ2QnUxekVJRmZvb0U4bHdSUVBJL29JTDVD?=
 =?utf-8?B?VjdEOUM5U0I0U0xKRWJXS1RPSjM0RzhsSEc5dWpaZFRJRUZGSHNMb0pOK0da?=
 =?utf-8?B?b29wR2c0NlBCNFBzNTdGeDNkV1gwd3RySG1MWXBHMGdKRW4xeXRpYkhkaXBm?=
 =?utf-8?B?M1RpVUJJUEVNdWN2OFBnL1NJcFcyNWlmbEhjaEZ4dGlTK0ZHMWlNcjhvSzRJ?=
 =?utf-8?B?aXdON0JSeUZaTUVqOS9KZFN2bkxtdTZrVUNqM1VvZUNla2NScTdiZE0xSW9p?=
 =?utf-8?B?VDc4ZDhpUFNnV2ZJZ3RodkJBL2JlKytOOGtuK1NhSE1pNE56RDB3UURFNlJW?=
 =?utf-8?B?MGFBbDI5YWhXZjAxUDNXWTVYcEdqQVp0blBMUmk0UStEWVpNUndrUHFITXd1?=
 =?utf-8?B?eUVja2dSNU10U3grSW1lVGFLU2hoQ0xCTFJ1YjhSQ2pOdDVvUVZFRVJwRkV3?=
 =?utf-8?B?bE80dHIzSDE2d2Y1VUVQZTdHUHM2N1JWRkhmYjA2bUtCR3BZcCt4dno2bGZC?=
 =?utf-8?B?WVdDQ25jOEsyQ1A0U2hacnp0NTZubEkvUGM1QXM4L3dWa3N5YUh3VmFSVndT?=
 =?utf-8?B?V0ZPbEFtUUlQUVdsa0l1RGdVejZHUjNpSGlGUXkzTm83cmpLVDMyeS9WVHY4?=
 =?utf-8?B?RDRWOFlGWjVJUlVKNmtFbldpcWJaaHdjRVpjbHBRT2xuU0xld1lMa3U1c3pE?=
 =?utf-8?B?elROM0VpOEduOUw3VGM5NXhFUFk1bFVOekluZGdhempDYUdCM0VlZDF4N1Jt?=
 =?utf-8?B?UUY1V2xoSU9EZWdIS2ZENEM2Y3RKVllDRGJ5azRFVCs1SkZnaThOOTV6Q0ly?=
 =?utf-8?B?OEhOSnVPQWtwSUNmYlVPRzlzdUpHR1pIdkFlUXhwL25QZDNDaU5PbnQrN2ts?=
 =?utf-8?B?aGUrQ0gwYXEwMFJlNzhqRDVETGFhaFR2Zk5MV1NTMzN3b1hmd3dCZTVYWWJ5?=
 =?utf-8?B?dWRGcHJjSEt5YStmTmovL3krck14U0RCSG1oR0p5dWNSdE5DclVnenY2VEtP?=
 =?utf-8?B?SUJFUnVFZlEyaEh0UWRoNEpGNzJKUE8wUW5uN255NkpMaGdseDF5d2JiRnFL?=
 =?utf-8?B?TnBJTzBOdG1GWG00YnlRZDd3ZW1vM1lYZE1LSjIvaENHeFdHR2dzaFNoNE5Q?=
 =?utf-8?B?Z0NrS3hBYi96SW0zL3VWUHdvZFE1c2NlM2lNSCthSWxoakpUQVM5L3JINExi?=
 =?utf-8?B?dGJHai9JV0NISVVobGpBYXNmQTdCMEVnc2VpMjZTWTcxcjlRN3RUOVh1Tksv?=
 =?utf-8?B?SWVNdmx0U255RXhVdmNHMVV2MUVrOE5CNEhucWN6YlZiK1BONWcxOWgvdVlX?=
 =?utf-8?B?MEx5eGt1d0Rpc2g4TGxGbmdwRzBXbTc0Wmp5Q29ZRExkTXZwNEgzenZ2RktS?=
 =?utf-8?B?OUZRSTd3YndvemJyZ2NEcFVFalIrYzVDMmZ6OTdwVi9yUkNzRmI2NU9FTXNF?=
 =?utf-8?B?M2pGSm9RNnVBRWMyUURXTVZHOU9GdkYvY0NyZ3lvVHlmN0h5RkZIczlNeSs1?=
 =?utf-8?B?VCt5MitqaXZ1WnJNVkVLaHQ0RHNETkRGUnk2OTc0czIxemtMN0Y2MEZtTnFR?=
 =?utf-8?B?RkJGK3ZrblM5WC9IcENvSHNYMFNFTzBGRXhKT2FQU1BwOCtjYzVYdko3aEFZ?=
 =?utf-8?B?eTBjQW5xaXk2SFJZZXJlMy9XSko3ZCtyeFowVWF6SEM1VUJqRmZnbzdGT2Fa?=
 =?utf-8?B?c0tiTHlnNVYzTVdrempmbkFWcDhhOTFlWUlSYlJRNTdmUHpld1JQN25UbWJo?=
 =?utf-8?B?TXUzNzJCdUlnelQ4VTFieUhSMmVqRTVDdWRpUUhVR29ydTU4ZDdwNnZwSGRP?=
 =?utf-8?B?U2FYMGlNL3FZN2M4Z2c5bmRPTk5YSmZ0WVpoQjl1QU5EQnFnOVEvN3RHQ2NX?=
 =?utf-8?B?WitsVjR6Sm9uLzBiNURPS0tzVWYwZlJudlJGenZNb1BOeXlLMUNoL3pNOUNo?=
 =?utf-8?B?ZmRxSm1jdGkwazhwTFBNNEk1SmdOU01qYmNTaStTdjBtRWVJbmVPUllNa0xN?=
 =?utf-8?B?UHYySGl1dGdtMjJXZms2YXlTYzIxTGZybE02VnUzK1dvTDRBMnR2RHltcWJ3?=
 =?utf-8?B?d2xXeFRKRGtvcmcyclhnallwa09YbVkycnlkWXl6dzJMWEU5czZ2blhRQXZl?=
 =?utf-8?B?UWRpKzdXK1locUQyV0lUL1dBWi8ycG9PUDJUVTU1enp0SHNYd0FIVWVnWW5V?=
 =?utf-8?B?SThnV3dIMVV6eFdTcGFiZG9IZ0k5dk5rZ0FlUGlHaUlBajRTWmhhdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0532a0a9-513f-4893-cb5d-08df617338ac
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 04:06:01.1063
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l5vYtbRXz4Ng/AThRwPw2qF3fnswssgrT1487Q456hhUTjWuqVKaUL5LxS/Xpn9lTpimZDSW+MVFKjETnEMmfA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA5PR12MB999323

On 16/12/26 18:35, Aneesh Kumar K.V wrote:
> Alexey Kardashevskiy <aik@amd.com> writes:
> 
>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
> 
>   [ ... 117 lines skipped ... ]
> 
>>> @@ -496,14 +508,16 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
>>>    		swiotlb_adjust_nareas(num_possible_cpus());
>>>    
>>>    	nslabs = default_nslabs;
>>> -	nareas = limit_nareas(default_nareas, nslabs);
>>> -	while ((tlb = swiotlb_memblock_alloc(nslabs, flags, remap)) == NULL) {
>>> +	while ((tlb = swiotlb_memblock_alloc(nslabs, &alloc_nslabs, flags,
>>> +					     remap)) == NULL) {
>>>    		if (nslabs <= IO_TLB_MIN_SLABS)
>>>    			return;
>>>    		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
>>
>>
>> The loop is trying to allocate 2 times fewer memory on every iteration
>> but swiotlb_memblock_alloc() bumps the nslabs to the granule size if
>> the requested memory for nslabs is smaller than
>> cc_shared_granule_size()). Hardly possible in the real life I suppose
>> (although I am considering making cc_shared_granule_size() return 2MB
>> on AMD) but confusing, do I miss something?
>>
> 
> 
> No, you are correct. Once the request becomes smaller than the sharing
> granule, reducing it further does not necessarily reduce the backing
> allocation.
> 
> In the series, rounding to cc_shared_granule_size() is internal to the
> allocation APIs. Callers retain their requested sizes and existing
> fallback policies. After a successful allocation, callers that can use
> the additional capacity obtain the actual size with
> cc_shared_alloc_size().
> 
> The dma-buf system heap is the other example. alloc_largest_available()
> tries the existing candidate orders even when rounding produces the same
> backing size. Those attempts are still useful because the final fallback
> allows reclaim and does not set __GFP_NORETRY.
> 
> Other examples are atomic_pool_expand(), which reduces the requested
> order, and the SWIOTLB allocation loops, which retain their
> IO_TLB_MIN_SLABS limits. swiotlb_init_late() also bases remap retries on
> the requested order rather than the rounded allocation size.


May be make IO_TLB_MIN_SLABS = max(IO_TLB_MIN_SLABS, cc_shared_granule_size()) ? thanks,


> 
> So these loops still make progress through their requested sizes or
> allocation policies. However, as you point out, some attempts can
> request the same backing size after rounding.
> 
> -aneesh

-- 
Alexey

