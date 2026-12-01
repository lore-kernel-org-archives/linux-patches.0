Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796146403;
	b=EgnNGfOBApAHakYmzCyQk6bMX0kTBXa1MqPNV6hg90PcU3DGIO5qG1UlWY2qEv+8OShT
	 laIuACSDV8j1Bfwj9zn8mCR2GnIMXV1A17Xu4YwMHiHRETlxdd5eOK+WMRQzq9fi+uDRh
	 TjIYBvBGwfrscQGijIZ+eFAZ+tWHKIzMKcu7tBBiV6cslr8LOM5Qe3QobiLl2B5G8zJZl
	 I2DgKGswgSUqw48Gmx7QO6nKUonQq5Z4A41nv2DGaivxHFxvf/o74Bh05cFhQfaMzjnOw
	 wwwEMiGMRE+nKzHdi6V2bvdn4Cljr189M98W7UE2EMhGnJh1BctzmBmWj5Nja7Zdmlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146403;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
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
	bh=EcH19RU7HqhB7VcnUyscDbx4uAIhT7L7XozNh5j473s=;
	b=APPd6YLj9fsIzDaJqbfezHcIbfcaVPgr6GyDyhEBylfp3LF7upcjlSRvfLnzMNNsWF3c
	 0oyXlYvlcv4FaYhwOTJUn5AzlOU/SRkALBaBo7liSxDZ4ghjOT/ozwKVki6w6fLZE/BU8
	 EvgqbZJZB8mHQ1EcIiHQRF5OJGxW74fyFy11sTEMiO2YPjSQXJpE/Kg2pP1v2JuG6WW7f
	 q0L2Cw58mAn7fw+IB5unCaYGYlKCfW7FkeHXxQPapImDDlFHQ+MTdHOOBq5HNpP9JXDyi
	 HmLnHaBpYrwW62kaywOjTIOXeBRqEpla6yrXYMYXZwFgtKSV+R8QRiKNHfNmZDRjL5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bllSsPd8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.30
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012030.outbound.protection.outlook.com [52.101.43.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11342606A32A;
	Tue,  1 Dec 2026 17:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11342606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bllSsPd8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iePJ+rzNKS1DleI+uZniTdJeQ18VaiO3rvgRMgEdX65TgaQHApxX2w3lKVLrbsq4P3q+ic/cHq626XHWLKn/MfNO90ccaD8Huf06pcuY5K1c/zoO+Hv0s+SWG7zuAXyHny6SniB7noUR3n6EvCB7F0+UbYtsblbVTQyNF489aXr+jY2QOj6OvI9xOFHETy/9NLnXyQzxFs/46+OwrziCn7pWRdLxxMrY/YNH2Nm3Kft4IY+Z/g1tcAsrbjD+bFfXf08sDfA+ycGMJHSPS7mVkEwGwuCf7+ZPVMQ2rT+gIZ0YXX0Q/jWopCeJMItiXbwoDeeOTTS0Rh29YUYqA8OpJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EcH19RU7HqhB7VcnUyscDbx4uAIhT7L7XozNh5j473s=;
 b=ytDG/GG3e1TsxGnboRdR0OUUoA483EujLpJYrqkzRzIvoBoPM3UkKdrZ46GGXCMZxFuIkwIOBBXQcRedYuFJAAnmEU8wH5hcD2vfNrXugM00kZf7goYcCpJUbQKkulJemRF5V4HpF6pIHHmO3TFob00/0+FX3rz6bSmezK3E9CE58oqa03XPTbdlVQIJ2aTg7XBGGMmrZWu7qVd9TKu1/5aCPSNry2ZiTzTS9q+T0I3UNPFAPqCTCMVu2gTvtmYcI48x3Izx295whNvYlEOnz5KlzIciD37x2yFHMtxoXYviQotVnnd6+wRDFoS7PrwSYqiQbnvdZtulkLaXKvsxAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EcH19RU7HqhB7VcnUyscDbx4uAIhT7L7XozNh5j473s=;
 b=bllSsPd8ormhB5mmMJ+hAmP8AE3QEC8mTwqNZxYvuNM9YqSie1GW1Gxs1smcpKazYoH4ADtm2vx/M1ZAJ80NUjxlBUpVUqUMnk9JfMNuW564zwI53MbDB87eD2JdboVsf3Og0qwSr0FZGel6NbjXJvdCSdgufulzWVmcw2qAuXo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 by CH1PR12MB9597.namprd12.prod.outlook.com (2603:10b6:610:2ae::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 17:33:15 +0000
Received: from SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46]) by SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 17:33:15 +0000
Message-ID: <0a43b342-fd9f-4f04-8fd7-45e52a4e681d@amd.com>
Date: Tue, 1 Dec 2026 11:33:10 -0600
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
 <20261201130704.GE114472@nvidia.com>
 <b319c17c-e439-4eb5-a3ba-caef5f7b5c04@amd.com>
 <20261201162018.GF114472@nvidia.com>
 <cf199d40-69c8-4c73-9e6b-26c507b8fe9d@amd.com>
 <20261201171102.GH114472@nvidia.com>
Content-Language: en-US
From: Tom Lendacky <thomas.lendacky@amd.com>
Autocrypt: addr=thomas.lendacky@amd.com; keydata=
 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
 WiyqywZI5g==
In-Reply-To: <20261201171102.GH114472@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0PR13CA0039.namprd13.prod.outlook.com
 (2603:10b6:610:b2::14) To SN7PR12MB8131.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8131:EE_|CH1PR12MB9597:EE_
X-MS-Office365-Filtering-Correlation-Id: b5e11414-05b8-410d-1c7a-08df4fd12dd0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|10067099003|56012099006|261026140227099003|261021135927099003|261022105027099003|261021123027099003|261026121527099003|261028144727099003|261022115727099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|5023799004|4143699003;
X-Microsoft-Antispam-Message-Info:
	zfwGTw2z8hugPhCCxGXgtCitBkxtHIBjogTm035jYZMy92emcRRz71c7/EenaGR/2sTtcligo2Mhyhybbr0M17Y8JhgGJlEbQix1rK5N9/kzHnmNJAAbAq754FxqCEqd/pftiX0NWYGWujrWoXacHnSdqueRAgzx1qVQmmRfIagHMR/UA+puPumGtwIUYH6KqmCqkP3bWieIiZeZbLra1jqzMLBuoK2A99MlrDkYWYFPGnwuGdx8oCIQgLN4Oowb8siaC+T2+uCoDhH5R3Qf8TO4OxvgINnkmPj4iXSjqj0vz0AGaAwTn3pQkMFAfHc63TlO/66nCggljMp+is9PSiPNSr7R/qcrd76bhiqgYijslXcwH0OlAX/niOSVlCFVqJGT7NSJlw+aAlCRwmdmMdS4Y/SdcBgrpFGs0iQbvStNSxHPHsEvr9pWi85+ojQUVCua96zP/mNKfBYT7paSXbC42gzbCSfHtClCwoZWPmbhXHm3uJ7Q07Nv95yq/qq8HfF0vqBNpMf8rxxJVk8R4LvciRABSMTEy2fevdICzKyd+LcTuE5c0J8nSIbLdN8Z9sLgSWRDljJbfxKfArrmKkceZOgzSGH8gqUAAxYMZPzQQVRuSeap1IBgdlOBb+x4DybMEBfzs2HqR053tFoo/PfTs6hAU+3ul+kNtJOAPIs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8131.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(10067099003)(56012099006)(261026140227099003)(261021135927099003)(261022105027099003)(261021123027099003)(261026121527099003)(261028144727099003)(261022115727099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(5023799004)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RUxycEwyUzhYQnU0Zk9YNllTS05OQVVLY0Y4eGIvVFVQM05NeEF3T2V2N2Zr?=
 =?utf-8?B?ZVNhY1oySURqeXJIRGxZbXZ1MGdJOFJXMm0zSS9mZEdTa0ZUdW5oN0JsTklq?=
 =?utf-8?B?L0dpTUJkR1dnV0tLOTVuQlRaMS9lc2liRjM5S001Z3c5WW54L1llZERqSXZG?=
 =?utf-8?B?eUNNYWFJV1NJUFU5MlBvMHlRSkxRMkJ5SWMrRjBMMlliYXhuL1E0NCtGRDM2?=
 =?utf-8?B?WjFVMENJNGhTUVdROGw4RFhYU3hWVk1BVFZpc05nMUJueFBKWEVxOU1TemV3?=
 =?utf-8?B?YVBRVzQwRDV4MG95NWtzdURuOHprclhaVlN5OVV5eEcvNzhNM2wxR2t1dk9K?=
 =?utf-8?B?emU4a09mc01rNG1aUWRMbDd6S3BhYUpmVE5BODQ3Nkd5dU5BK01DQ1RPUk5D?=
 =?utf-8?B?S3BnQ0pwNlE3NXN0VE5pNHpweXl6L3dJT3p0SWRXcTZubzA4eDF1U1dNSUxT?=
 =?utf-8?B?eUJmeUtrYlhjMkpOK1g0aEY1S3EvcXo5QS9PUHhqaytYemdmSmFTZk56QUhr?=
 =?utf-8?B?bHN5LzgxRVJCM29JVFIrcTBiUEtGbVFHSU1TMEd2cWUvSVZuc00xd3ZBVitM?=
 =?utf-8?B?ZUZZWHFqZWJ6VHVUWjdvS3VwUW5aVk5TU25XR21sUEU1N2l4VDVIRmg5RE9O?=
 =?utf-8?B?T0w1WW04MjZZZnpScXNFQThLczF4OUhSR0FEWFZSck5PeCtpWnlLOUZ0Umgy?=
 =?utf-8?B?bW0reiszb2ZiWGN4M1dOeEEvanJzVGZ0Nm1jVXZucHFhNVZuQklnSFgyWHJj?=
 =?utf-8?B?UGRKbnMvd0pwYSsrdUlIRHdZWGRtZ1ZqTDE5RmNSZ0M4SVNKbE1YelZMc0tt?=
 =?utf-8?B?dGRGOFYwM052TVNyaE9ueTcxbk5oOHhFZWFMbTJLUWhHeGR2d2IyQnd1SDFh?=
 =?utf-8?B?eGUwSHQwTUJPdFNhOGhiNUo3anRDVkZJWkt5d3U1NDU3ekhPZ0pxNi9aUkZh?=
 =?utf-8?B?MCtlMWNRY3lJOWlYL3puV0pISFNUdHVJRFV6LzNCdUJId1NZWkNqVXhudDZU?=
 =?utf-8?B?ZktpSE04eThzbjMwNFJRRUVtd3N0OEZoY2NKOVJIUENOOENBcFE1VFkvcnNj?=
 =?utf-8?B?RmNyWjVRVG1VVGpnWHVMMExETStIYUJ1UDk0OGdlaXlSQ01EN1pkZ0hXd1ht?=
 =?utf-8?B?RXJ4d0YwaUgxVitCcFE5R24yVWZRUTVKSXN3eEpnUlh2MEJhQllyY1FDaWNI?=
 =?utf-8?B?MmNVUUN0Z0R6TjZGSktwNmFPOFhXd05XVU5LRHdUN1pnM28wVVIvMmhQM3pK?=
 =?utf-8?B?UmRxbVFSUlllQ3hrVkp1OFZWRlhNY0VQMGxyL0RwSkZ0QXN0OXhUZFVjd0dq?=
 =?utf-8?B?TldhT2hFR1ZGbmlqWnphYWg2aGpDMFhhNjh1Um1lWXdUdnJKbno3azJLSitB?=
 =?utf-8?B?NVByZDk4YjI1a3BBRFU0b0llM3hHd0RZcGdkaUF6alJwcVBXOS93bHVQSGVy?=
 =?utf-8?B?TkMvclNnT2xQb1FXbk53SXFBZVhzbmhid1BXN2pOOUFkMUdEbDVqZ0lqSFUx?=
 =?utf-8?B?djZscnY1QjBzdVFBWnZuQ3pzQjU3NGtJUm52RXFkMnJzTWtqNmJnR0JGUHVB?=
 =?utf-8?B?TVJybk9LMjNIMjVvQkZsaEk4dTFOTHVMajMreUFmaG1BcmZQSmxYM1A3L2Z0?=
 =?utf-8?B?VzkwcjZLeW0wL09MTHBGSU1rUjUrUFlpVExIZnpseVBpeUNIN3BGMmQwdnlP?=
 =?utf-8?B?eWhtM1ZRMllGYllVTVBvdzU4OTNHbUh0Qk5BL3VyS2k4R01zU0hxM1MybkY2?=
 =?utf-8?B?N3o5WFRBYUZKTHcyRHlLczIxK1d0SDRPaHlEOWdlb05ET1pILy9DWEF0S0E3?=
 =?utf-8?B?MGxlRG9nNDVER0NKWkZNTk9nTUFoN0x4Z3lqZk1HT3ZnVnQ0d016S1JMN0xE?=
 =?utf-8?B?c1ljc1VvVHkrN3c3RnBhK2sxTlIrR3c3TFdHdzF3RmtYcExObnVCZ0dCby9S?=
 =?utf-8?B?cGdTejZ4dVVENlNzakxibFRGV2pLUHh3eVlhMGRvMVpFRjkxeW1wemxLcjlH?=
 =?utf-8?B?QnQ4MitUdDlkMnZBYTZPMG9yNm9YeDhBYUVvTENBVlZLWXVOd1FpdmE1WVhh?=
 =?utf-8?B?Mkd5WVRaL2cvcmQrRzAzZjRWUjlvemtlRU9BTzZIRUQ4aWRSLy9ORlh6OElC?=
 =?utf-8?B?NEN0UXIyMWplRmptK25xUnV6TTI1V2RVV1doTFdtUVJsUGdnRXE4dVRuL0ti?=
 =?utf-8?B?N0xZTGFSUUtERDIvcGZQL0tqWWVscStYb2kxYVpnd2FJZ0F5cENacHJtWWFy?=
 =?utf-8?B?YVVnSUM4M1dtRi9rRUx5cU1vNW8xSE4rczJlVTRxekxLL1VQWGtobm5zc0s1?=
 =?utf-8?Q?64ssgsN+UEeQvlMi4R?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b5e11414-05b8-410d-1c7a-08df4fd12dd0
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8131.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:33:14.9402
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9Z0aIYst2mBNT13cKLwHSffpqAaHnh36e5ICZd44yk35T71IOsyVcRIUO/2QZdCTGYKUQv2uhykLfUqoVTK2Gg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PR12MB9597

On 12/1/26 11:11, Jason Gunthorpe wrote:
> On Tue, Dec 01, 2026 at 10:38:03AM -0600, Tom Lendacky wrote:
>> On 12/1/26 10:20, Jason Gunthorpe wrote:
>>> On Tue, Dec 01, 2026 at 09:46:18AM -0600, Tom Lendacky wrote:
>>>> On 12/1/26 07:07, Jason Gunthorpe wrote:
>>>>> On Mon, Nov 30, 2026 at 07:05:53PM -0800, Borislav Petkov wrote:
>>>>>> On Mon, Nov 30, 2026 at 08:52:24PM -0400, Jason Gunthorpe wrote:
>>>>>>> sev-guest.c is the driver for the Root of Trust inside the PSP accessed
>>>>>>> by confidential VMs.
>>>>>>
>>>>>> "The driver provides userspace interface to communicate with the PSP to
>>>>>> request the attestation report and more."
>>>>>>
>>>>>> So "and more" is no more?
>>>>>
>>>>> What do you mean? The weird misc device is still there, but other than
>>>>> the symmetric key derivation it is already all absorbed into
>>>>> tsm_report and should be obsoleted.
>>>>>
>>>>> Is there some other "and more" I missed?
>>>>
>>>> I'm about to submit a patch series to support the new SNP_GET_TPM_INFO
>>>> guest request, which would be obtained via the SEV guest driver. So, yes,
>>>> there is more.
>>>
>>> From the docs this looks like perfectly fine attestation evidence. It
>>> is a blob signed by the ROT after all.
>>>
>>> Returning it to userspace should definately flow through attestation
>>> subsystem (even tsm_report can do it, I think?) not AMD private
>>> ioctls.. It is exactly why we are investing so much to build a common
>>> cross-vendor framework that works for everything.
>>
>> So something like /sys/kernel/config/tsm/report/tpmblob? Both outblob and
>> tpmblob take a nonce, so would we want to use the same inblob or a
>> different file?
> 
> I would imagine you use one of the mechanisms to change the outblob?
> It is a signed report so it should go that way as a single request
> with dedicated inblob sequence to specify the nonce.
> 
> eg you could give it a GUID and run it through the GUID mechanism.

Currently the service_provider is used to route between a direct guest
request and an SVSM-based guest request, so the same mechanism could be
used to add a route for the TPM request.

> 
> With the new uAPI it will be cleaner..
> 
>> Or would it be better to be a separate configfs directory, e.g.
>> /sys/kernel/config/tsm/tpm-report, with inblob and outblob for consistency?
>>
>> Does TDX or CCA having anything similar for a pTPM binding?
> 
> I have not seen anyone do pROT binding into VMs yet. I'm aware of
> conversations but nothing concrete. Usually people are interested in a
> quote from the pROT, not just a binding. Is that where you are going
> too?
> 
> What is the use case to share the pTPM's EK to the guest without any
> further interaction to the pTPM?

My understanding of it is based on section 3.8 of the SNP 1.59 ABI. Given
that, having it be part of the current /sys/kernel/config/tsm/report/
seems to make sense.

I can delay my series until this lands to build on the new file location.

> 
> If you imagine further pTPM interaction then maybe this should be its
> own guest attestation driver to represent the pTPM.

There is nothing further that I'm aware of.

Thanks,
Tom

> 
> Jason

