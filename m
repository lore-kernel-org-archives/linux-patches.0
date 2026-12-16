Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=40.93.196.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797399419;
	b=bqz61P0uGvBtZV4Oeaz0VSu+p2+JJ/BZFkV4YqAi9Qgos5bTRqEpkNyAnjWezpm0fgSC
	 oNaejV5UV/49O88wSpYdFgk0xQeRClBprUOc9MBdZicd1G+Sd8VjcqFB6oWjLDQZjoQVd
	 7hx0bfIVIKgI/Jnus11Sgd/XvpirglEuyo6HIGWcvpCXbr1VxOOQySUzawoLStTNe05Of
	 VbyK/mZj4UqWrNCJHSmQ9BqnuSuuaNUp0Cazjtq9JXaJy/Sr2iTTit8LhzyAmiTEmIWho
	 PEJS6EM+lw+RSzfZkXou7wBwZAC4ksFworxrfXPv3QXlbakSOOowLaVMtSyZ19jXiLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399419;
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
	bh=4wWqeX1EIz0c92gFxgG9/0lEIvt7wZf/wNIxSIBZ5yw=;
	b=oHcfbKc02istuspgxKUhBQB6PFQTWUCqXlZAfmDt+Prm9rv5dHiXhO2gHFIyqgRLsGvh
	 FK/V6WkfFPIMn5IzdwxjV8SbbmlVuoWeIXGmwZbef9dY4fBG/2ZbFFXZhouLewHIWq3Sn
	 4nGbGyPMcQQ+uuXO6A3ex63DQs/yOoWwByeYGBoWbSdnRxS1enNZ5GTPlpHyRGfa5fBVh
	 2qFujaVtbeUKyoI0soPIiYkEDNey+OAUr0/OKD64BS4dgsDETq/elFofAR8BTdEC7i2Oo
	 WjHJLbqt/6hwJIBlb82h5HPMOK1gM6klVYk+hmxgL4BYfCWX3HbtTPFYVsjNRsJH27w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="ap3/hfBg";
	arc=fail smtp.remote-ip=40.93.196.55
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013055.outbound.protection.outlook.com [40.93.196.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 354A4606A322;
	Wed, 16 Dec 2026 05:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 354A4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ap3/hfBg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KUvo/AaKTqYzLzcaSHJsgMyoOsR77LRh1Uv/dCwH2NfxT1k0jN+vIzoWFvWUQzQrfSaylch/IVN4hipKMHATE5HbWXFZxTqePtaiE+dNKzIRQvO2B6rrgmBmikqKkb50yukAdwotcmLJOPsaZADfpv1WH61kJifo7NXY80MHw35l4QGJuGSAKfr0NUijDbPNSk+3Ft9C4iurCdA3npeF6Sy5pUswSDhjOKW7r8k0ST1zkOvQn3k28+RdY8OobQ5L1OM1R+2YQYQd0mf9B9crP8c/XM7IbXPiIIVMc4rA/U4VmSOdmtdAeX0P8ZJxXzCns2ANllt/O164rAHS+pED1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4wWqeX1EIz0c92gFxgG9/0lEIvt7wZf/wNIxSIBZ5yw=;
 b=ROTy0T6OwozrLFu0vFy/jczxlyHp2CGaoHFC0Qe8e/8wfuoDBvsa9jJcbjjR9AuvfEwY1CrH13tjzUTshZ9vxLFDdtFws2bvw+25jexkL8SBkF6i/tvIUpoNZID3nux7fhwNgR84gBdFrZ61Aa9vQWOmmWAdcXsfkBXpzBlvS9jdI4pPYkJ/+c4/AStXh/rPZH75J2kOzs5XOy9urFzODkqbn6WZVdriAnFOmi7+GA85MJPx8TLmiTJ30cLMo0pC5cU4OcjPeEKJIvH96k1NiQtDnVfWTgvC2CNcRJ9Lb6shpDuPZgSnO+PBoAUiEgl8ob0SALpDuyx1CDWNV+gNRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4wWqeX1EIz0c92gFxgG9/0lEIvt7wZf/wNIxSIBZ5yw=;
 b=ap3/hfBgcbXgBeMEmYcCVsPYq7tjc0WerbaQBNVEhPx7ucNjO9C6mLg6SKHHRCVy0It+JHxX8uRmE7Ib3NaueQMzk8zbuzS+0iqAL0c+84VCaV1vQJXOYHBzJgOQVo1f+S2IMicMzqyJjWovUH37dG27sCXRVUGFpcV1h5RPdeU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by DS7PR12MB5839.namprd12.prod.outlook.com
 (2603:10b6:8:7a::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 05:36:54 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 05:36:54 +0000
Message-ID: <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com>
Date: Wed, 16 Dec 2026 16:36:42 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 16/23] dma-pool: Align shared atomic pools to the CoCo
 sharing granule
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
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
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261202095446.2029567-17-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY6PR01CA0042.ausprd01.prod.outlook.com
 (2603:10c6:10:e9::11) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|DS7PR12MB5839:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a877d7e-410d-47b3-b433-08df5b36978e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|10067099003|261102123227099003|261009223027099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261022075727099003|261026140227099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	aa5Vppa4r9ZIyo1VvydGrpduY52K3SSM+zjnU2tp8iw9HeRoAtgvIXJ4R5O9lD8QXhQ6ufvNUC8p1RDYZ4UQHbHEIDZdbQT7eo5riBY/F8Ompw1soJsQ7VqvqmmEjbyaIwRnzNinuqVzExM5Q6A3s1rHDw5UP+CWeJoSgvjDMn9hm9omqRWXcvRqz6whcq0giW1rvzmMlD89tivZJjrTrEa+bxp1ET2usFQKhb9zxMMwM2QYOlSzoJh4Bgd7fjf8V3Rze37CLg6UXzMYYicNZ/OTE5x0oF+7DG/t71OwzHbmuRjQyKx27CRE/qS7LRi3MGkaXf8+3L7n/iJ4oyy4XHRbyvNOShz0Xb1Y82ctMiuCmgPBSQ97griunBa4h7b/HsEtk199KVyb0SBYUgh8kd25vNkTvXUJMZxv4F8hB9ktLlMlUvaawsfEepkis+vBYqJQ2+PCnHaL4OLLWPz5DivFSS8NBBcE/UEq/DBV5IHiVHhFuO51U51a2AWI7yfGb6aSb5ATUzohxrJDoUej3V9nnpgWFNAWti9+nqGHsw9hLu2bBCtmhYb2NcDAdMXPeOKRSmXM0t4HBc2MeCCaA0y9tXwQf8TyEzb/lc9N4ibIvjZmG9g4xEyJcRGkwBza
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261009223027099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022075727099003)(261026140227099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TTRJV0pZTyswSEZmc1htWk5rRVR6UzZCUTNvUGk3NjlkbW1CaGN3YnRDSjBN?=
 =?utf-8?B?MG1OQXpXakVCaXh1ZnNSSWRsQ0dNRStabm5XNmpsYzV5TTlscnZXMFFmZkxn?=
 =?utf-8?B?d2RmeVkxSUEzUkl1bzZuOVFQN2NKNm1PeUpneFVQaTBOa2M0Z1ZoWURlNEhh?=
 =?utf-8?B?d0VMUTQxdGNZY2ZjaVp6NG5ubXNXRjlKaGhFMGhpYlpCaGErUE9qUFNUa1ZB?=
 =?utf-8?B?NmF2QmR1M3NuY3Vuc05zOUFWcHkwdCtRU25MWTcwQnR1ZndMUjNEbi9TOHR3?=
 =?utf-8?B?MkdxLzhtdWFiWEdFMk04cWpQSzVhb3dpRUxuanV2d1VSYzB3M3dJbzhQTStn?=
 =?utf-8?B?SmdSeHpkREtxd3pCZjgzR2JXK0hLaWY5d1NkaVZPRW9QdStCU0FLZ0o1dGVy?=
 =?utf-8?B?OUhMbGRHK1g5OHhLcFdmZk9hT0JWdVpuOExoVmhpUXRYRmw5UEx2SlhSZXNl?=
 =?utf-8?B?Z2ZkU21ia28zTE85dnRVaGhSZnhoTVhrMzZwcEdobmxFb3FkSXZlSFBMN1ly?=
 =?utf-8?B?VmJvRCt4MDIybldrRjBMeHc3V0RBMEo4bjQrVHZmemI4YU9yMllwR0JCdndW?=
 =?utf-8?B?d1BMV0VlUXNKU1dqYlFVR096VzlCSlY5anZQNWJ5TnluREVMTlZKeEhzaStt?=
 =?utf-8?B?dDNWVVcvOTdrZ0NVTWxFcXkvNExIRHo5RHRtamxjUnVtZVJVbW9SQ1N6STd5?=
 =?utf-8?B?aGp4YzAxZVFScG1LZkdZT1h0RU5hS0dkTGR5bUIvZ2NNYWxqdDBTRnVRWW8w?=
 =?utf-8?B?K0wxOHk1RmQ4OUtxaEhvTUkvc0N2LzNTaWkwMEEyK3l0OG9KS1VMN3JpMFpN?=
 =?utf-8?B?WHNNUXlsT2RYSmFxd1M3UGFLdkdBUFdrUEFkZWptdG9UWmM0QWgrdW1tZ0Nh?=
 =?utf-8?B?RTVJUGcvMVA1cGRiYU1YbStXN2tUdDhCaFl5RTI0QlRUcEMwZ1pPemw5a0x4?=
 =?utf-8?B?K2E1U3lnNS9lTjRIem1KdDRROE85WWhhci9tTFlXT1BrSUVvR1BmVHAzTTNM?=
 =?utf-8?B?eXczQXQ2eDhYZXQ3YmRVeUdmTlFTNXB4ZWJIVVJlTlJPSW5vd0pab1dRVjRu?=
 =?utf-8?B?b0xmNUJVM1FObnZyTWJWMXVQL24vU3BoYXZZR1MwM0dIV0wzNU9USWZyTHFm?=
 =?utf-8?B?UnhWMG1zZ0dXdWNWZkhPZ2N0ODg1TjNycjNaS0NHRUUxdlZRRmlVdTNKczBL?=
 =?utf-8?B?MERGSGwyN2UxOXltdml1b2h5WmcyZTJQRW5LZTV2RU95YjVXaXBWMC9mOSsy?=
 =?utf-8?B?Mm5qanNuUG8ya2xvSXBpWnlXZkZ4OGF1SkRDQ0pTZDV2UDF2NzBta0JiRmxl?=
 =?utf-8?B?eFg4V0lVWnVURTZVVU16SXhDUG1RZjUvNjVpYVc0VnNJb2FzejBxdTY1WjVy?=
 =?utf-8?B?bEVGc0Q4MkFNdkpQekxYaXBBd2Q0OG8wdUMwcEJIbUlqcUxlYm1oTzhMelFv?=
 =?utf-8?B?RzM1cVBXOWlYeXJwa1U5NHN6NTAwdE9GQVJtVm85YUNmaXo5SHNDdWJheVF5?=
 =?utf-8?B?d1A5N1h5aCtwMG1HNldIZUg0NFNnYUJxNmJ0Nk9DTU9uY3hiMlA5VVVYcnFj?=
 =?utf-8?B?NWFlREJrYjAxNTNaOFNyU3lEQkVDZ3l0MWh6cG0xSXdYRVFvZEJFQkw1MlE0?=
 =?utf-8?B?cXJwMUFLSlFlMENiQktVUTJXTXBPQWh6VnB6eDR0NWk2bE1QeGtNT09pRytC?=
 =?utf-8?B?aVdBWndHL0pWZ0k0NFdKQUY1Y2NidS9KK3c5S3kyN0NzRXMwL096dWpILzVw?=
 =?utf-8?B?NVJQVlhWbk1UTm9uaThFNUF2TklPMVVTS3A5MnZEY3VwYkNEbVZmRGwrY2di?=
 =?utf-8?B?cGFSdTJvZ2xWcXlHSzZwWmdFWFhNVng2aWFIaE9Wd3pGSDJSUWFDNFJKemRI?=
 =?utf-8?B?clRsaERYbm5jeTNwa0VMYnEwalc2RzhzZGpMVjA0d2RFSEx4bzZuM2tMVGpU?=
 =?utf-8?B?SzA4TFBBejBrb0pvSVA5WXUyNGtUY243bXpLK1UwY2FnSmQxZi9MQlRFUGFH?=
 =?utf-8?B?WE9wT05KMm1jdGtkaFBvbjFIZHBIT25CY3pXTThyTEV2WWZHWmFiUkdrQkdR?=
 =?utf-8?B?RWYwcXF3RllvNHRwWG8xRndkZDBFR1c5T0lkNEg1d01uSXFQRWFYMDRPTEE2?=
 =?utf-8?B?N1BLWDFtU2RVbHJtRXNUTnIrTDRKelIyWFBERW5qdzVDbWdTTlJYUWY2R0Fa?=
 =?utf-8?B?MDZnNkJOU3BKQkx1VmV4cE9XT0x6SkM5cWNpQTRKMzNVRCtFT3lEQWY2Mys0?=
 =?utf-8?B?eFQzdStpUDBOUldXalZ1TjU5OTNNVUxsL0VkRUdYNjdZMzBwUEtFVVU1VmhO?=
 =?utf-8?B?WXZzb3hHd3paUzJPRVR5cTBrRTRMbUgrZnYyS04zakx0cG1vUmlPZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a877d7e-410d-47b3-b433-08df5b36978e
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 05:36:54.0228
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YLRZqEZrsP7Ed6NpyLMJADFbAzbqOjtge0T204z7V7a2l3mQ4pdgYqwjsiWstYEvto90hrg65947vYPepWMogw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5839

On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
> Atomic DMA allocations cannot perform a potentially sleeping
> private/shared state transition at allocation time. The atomic DMA pools
> avoid this by transitioning their backing allocations in a sleepable
> context and suballocating memory that is already shared.
> 
> Architectures may require these transitions to use a shared granule size
> larger than PAGE_SIZE. The existing fallback loop can reduce the backing
> allocation below the order required by that size, producing a range that
> cannot be safely transitioned.
> 
> For pools marked cc_shared, round the requested pool size up to a multiple
> of the shared granule size and prevent allocation fallback below the order
> required by that size. Pass __DMA_ATTR_ALLOC_CC_SHARED to
> dma_alloc_from_contiguous() so it enforces the mandatory alignment. If CMA
> cannot satisfy it, fall back to the buddy allocator. Non-shared pools pass
> zero attributes and retain the existing CMA alignment policy.
> 
> Use the cc_make_shared() and cc_make_private() helpers to transition the
> backing allocation and validate its address and size.
> 
> Individual atomic allocations may remain smaller than the shared granule
> size because the backing allocation remains owned by the pool and in the
> shared state.
> 
> Cc: Marek Szyprowski <m.szyprowski@samsung.com>
> Cc: Robin Murphy <robin.murphy@arm.com>
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>   kernel/dma/pool.c | 29 +++++++++++++++++++++++------
>   1 file changed, 23 insertions(+), 6 deletions(-)
> 
> diff --git a/kernel/dma/pool.c b/kernel/dma/pool.c
> index 088149b99103..cd467ee64823 100644
> --- a/kernel/dma/pool.c
> +++ b/kernel/dma/pool.c
> @@ -4,12 +4,12 @@
>    * Copyright (C) 2020 Google LLC
>    */
>   #include <linux/cma.h>
> +#include <linux/cc_shared.h>
>   #include <linux/debugfs.h>
>   #include <linux/dma-map-ops.h>
>   #include <linux/dma-direct.h>
>   #include <linux/init.h>
>   #include <linux/genalloc.h>
> -#include <linux/set_memory.h>
>   #include <linux/slab.h>
>   #include <linux/workqueue.h>
>   #include <linux/cc_platform.h>
> @@ -85,6 +85,9 @@ static bool cma_in_zone(gfp_t gfp)
>   static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>   			      gfp_t gfp)
>   {
> +	size_t shared_size;
> +	unsigned long attrs = 0;
> +	unsigned int min_order = 0;
>   	unsigned int order;
>   	struct page *page = NULL;
>   	bool leak_pages = false;
> @@ -92,6 +95,21 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>   	int ret = -ENOMEM;
>   	pgprot_t prot __maybe_unused;
>   
> +	if (dma_pool->cc_shared) {
> +		int err;
> +
> +		err = cc_shared_round_size(pool_size, &shared_size);
> +		if (err)
> +			return err;
> +
> +		pool_size = shared_size;
> +		min_order = get_order(cc_shared_granule_size());
> +		if (min_order > MAX_PAGE_ORDER)
> +			return -E2BIG;
> +
> +		attrs = __DMA_ATTR_ALLOC_CC_SHARED;


am I correct to assume I can ditch https://lore.kernel.org/r/20260916115159.1938195-10-aik@amd.com now?

> +	}
> +
>   	/* Cannot allocate larger than MAX_PAGE_ORDER */
>   	order = min(get_order(pool_size), MAX_PAGE_ORDER);
>   
> @@ -99,10 +117,10 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>   		pool_size = 1 << (PAGE_SHIFT + order);
>   		if (cma_in_zone(gfp))
>   			page = dma_alloc_from_contiguous(NULL, 1 << order,
> -							 order, 0, false);
> +							 order, attrs, false);
>   		if (!page)
>   			page = alloc_pages(gfp | __GFP_NOWARN, order);
> -	} while (!page && order-- > 0);
> +	} while (!page && order-- > min_order);
>   	if (!page)
>   		goto out;
>   
> @@ -111,8 +129,7 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>   	 * shrink so no re-encryption occurs in dma_direct_free().
>   	 */
>   	if (dma_pool->cc_shared) {
> -		ret = set_memory_decrypted((unsigned long)page_to_virt(page),
> -					   1 << order);
> +		ret = cc_make_shared(page_to_virt(page), pool_size);


cc_make_shared() is "if (!cc_validate_transition() set_memory_decrypted()" and all the checks in cc_validate_transition() seem useless as just above cc_shared_round_size/cc_shared_granule_size were called, and then memory allocated (so page is valid) and so on...

thanks,


>   		/*
>   		 * On failure the encryption state of the pages is unknown,
>   		 * so they must not be returned to the page allocator or CMA.
> @@ -153,7 +170,7 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>   encrypt_pages:
>   #endif
>   	if (dma_pool->cc_shared &&
> -	    set_memory_encrypted((unsigned long)page_to_virt(page), 1 << order))
> +	    cc_make_private(page_to_virt(page), pool_size))
>   		leak_pages = true;
>   
>   	if (!leak_pages &&

-- 
Alexey

