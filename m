Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333629;
	b=lKywlBbVb7oKOSJ0XltGERqsnnn6XFM78U71QMKidBpzH+1qThmM8x4WDJr4Xr7DSdzy
	 agU2JvM3ze7xY+S6oOsgy50O/3twraY094epYCkZC/+m3wvmI8BBmwjv0M3igdsZ8WhLA
	 4kgN32q1uOP0Gv0asZtJW56Ztib3+k8K6lJZgRpUwjHv1elg5ZnBS6XBhJNzhR4STRUME
	 ZcyD5eL8c3tb1eMmIUSieWXFXUNdJYdZpnPRj1iieXX+PHcU49Ft/ojjasjriBg1dMdQ1
	 P9NkgehRYs1q4tgeulEEmosIPKAZkXsosZ/j044y0mdOFJRgFjT2utd/2plAW95o00w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333629;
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
	bh=Fpvtrddue9XigIDiDVN2JDO7Ku0fuXDGeJzW0K9Yi3I=;
	b=sorPP7nt7GoYpX2TKHjKvvu1Samb7QjlAovCkn7nNLF8sASHY1il+e6m0mJkir60tyZO
	 wtjvnoJjYxlnNsC4uB83Em6Fu496KpWe8Krs1kxqgZPPNYxx4L0KnGTk6YxLrALff9Nuj
	 gFhEnF8Oe1T/2/rGej+YXhZ+0LqtrG5XMA3hH9jBiOzUkh0nM60R21e/negM1OcgXYOfg
	 vgZ4/V5KXHKL5oNDVGZX9MeRa7f5n6FMqjJwzzY6t2cip9/WHegZZRJnWQrXizJu/ZHH3
	 o+0bp6Ha0RW8dnBLDEea4vSGdPwSbP5PM7+Osb5BawMCEWoSY6LK/6EBm3Y6SqqeZfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="nykh/bcM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.49
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011049.outbound.protection.outlook.com [40.107.208.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC6A606A32D;
	Tue, 15 Dec 2026 11:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CC6A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nykh/bcM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=awuFMlirSA2LWldEYGUN3Ti3yGxGC5CFtYmLJpeKPC5JoWy1E1m33bp9kvIHnL/m+2fScMWjvXI1JC4WQws6zZzGRVTmxQf4qqS5rMPPeo0PO6lXVwZIEEp05d7NMhmZLOKEjn7BgTxbLCw9J32md1tMageSTFKsuMrC89CJu4V2MMqnoVuAkklBFT3FkxoR3cVwAWXNVnEJIPefND83iWUQFYZ0L7LwBygvBlN9ozcemone0JhPui7ozGsunz4i3yNU00qumFln2SRHcDI95GKbZzqjXWERff9qxtlrcmO4Fj5tNzf0RVRyySWOfgvHg4YvHw/9hMiIcHdxZwcgzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fpvtrddue9XigIDiDVN2JDO7Ku0fuXDGeJzW0K9Yi3I=;
 b=aH4KtU4y+q/XMgecea8Q9s6BR8uz42cVCGkSgay1FDOqd/enXsEUygBKvAF8Yx8qNEqrYNwoXu+qF4lKb2k2H3kXGDjAErRTefTuXrlp/VHWI5Kenj5qwoTVVTZy09KMNucJ3mkL2Oa9+rOaeyIQ7sqPpwd0hyvXXcSl/ghUNf9H1ymfhqZFhWKt9B1weNlxyX5aDaDC6D8UXr2GYT4nAGeN+gyPXwQv4Fj/5OWm1TvdHbpthmxvnL0SAJPksEbLiGh+1s5eNogM5DQEhoZn3tl3Nl0OW+k74H4nVsT0kU5Zbt46nFJej6GhatzINIjZRGRoTIG7MjseRa91VpYsOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fpvtrddue9XigIDiDVN2JDO7Ku0fuXDGeJzW0K9Yi3I=;
 b=nykh/bcMTQ8TDg7IPsQJg1mCVCPwt6KB1Zz6wRIM6ed3rzjBr4/56uQrRGP71cu5OQWVfFoA6CmERvQsxbtMcOf4hUBzEm7egQ9elQ4kypl+su5AN1tulx+A1myNwdXBXvK5mFzDmck8MAX+av+nfu2Oxmf8UrDrHGtqK37141Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by BL4PR12MB9506.namprd12.prod.outlook.com
 (2603:10b6:208:590::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 11:20:25 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 11:20:25 +0000
Message-ID: <c8cfe0e4-7f48-452b-9dd9-9ccbfbf83e93@amd.com>
Date: Tue, 15 Dec 2026 22:20:15 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: "Reshetova, Elena" <elena.reshetova@intel.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 Dan Williams <djbw@kernel.org>, Leon Romanovsky <leon@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Jonathan Cameron <jonathan.cameron@huawei.com>,
 Xu Yilun <yilun.xu@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>, Steven Price
 <steven.price@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>,
 Lukas Wunner <lukas@wunner.de>, Ashish Kalra <ashish.kalra@amd.com>,
 Tom Lendacky <thomas.lendacky@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "driver-core@lists.linux.dev" <driver-core@lists.linux.dev>,
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "patches@lists.linux.dev" <patches@lists.linux.dev>
References: <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>
 <20261208133412.GV1074888@ziepe.ca>
 <8ee00526-4c45-40aa-9b36-c3282d4bcc6d@amd.com>
 <20261209130025.GB1074888@ziepe.ca>
 <f3377462-7e89-4d7b-ae1f-b09e43746726@amd.com>
 <20261211141017.GC2497031@ziepe.ca>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261211141017.GC2497031@ziepe.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P300CA0048.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:1fe::17) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|BL4PR12MB9506:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b8187be-da4b-474b-49c6-08df5a9d6a4e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|56012099006|11063799006|4143699003|6133799003|18002099003|22082099003|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261022115727099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4tHRBABtPQJGmoZ4VK8ZKDfUHuWWmU33+qbJyis3bH5sCROavMsncQCGpKW5rT1TGYDeGfIgOC1HBCkL8s09QI0T68PRRx0BKCPFUtFFgenlpsY6E6osDm86XlsfEOnyAypaLg12oW/FiA8B4OTyMmv+AT1aOLy7zthHf7J00hFq0aGGHZFJy6g38ZV0RZm/EeSbxtghIXtfpSATv6L9jUUa/q5BHWwJD/0dztKCSsKcg+5nYVEBFN05/mFATdcpAkBJUkvrX+5NDRyf0ZI1gAnZUhResvI1UsOOx4DC/jL3sFJbsymVhii5QvvM+3GUqo5a+6B4i5tG+LSAV0s1cvYVsosrqOutQTn6bQ/kX6/KQFqTAi84vjW/iU2gqFx6KI2DSutRoBYeNuM7ssCxuOelPytJLWkLyWO2Z4UjQYqHTiidUjlPp34thhodZddDNzXKavjxeKJIldeGkZp0JCs/RrcWM1dUwIJ0fUM/petxHLCNSBLarOb3EpPa7e5DCE2tHjkL4K01tfj4eCT9YtwJ0xI1HqrWzeKWisEbwqv4f0b16ViJaYk3onIxsxQ1zplR8x5Vkgehq9Jn3cV09WLACFQc2lEOsMuTrlBqeXDBzYpz7Nme2CKcepQ4odCZpStn5KwksZlGQsVrmpjCGWSqSZJ38i2FM5l8dkY16TI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261022115727099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UVUrcURraU80bDlPakhnTmkwRWZ0V0swY3dxQU1udUhDTHFhNDc4Rk5RU3JP?=
 =?utf-8?B?QjZCU0h3eVdVOExvb0ZvSUg5YlBma0xJSHJTWnlhR2JrVXdtdDFJK1dYZ0Yv?=
 =?utf-8?B?WU92WkNqKzhFb2VENHNIL1dibVhtQXNUeTVEQzU2OC9UTUJEQS9MVURRV1Iw?=
 =?utf-8?B?UzA0OUhrc3BjbXRMWGdlSEFaWXRaU2dpcDgvUW9ENGNjUnVQN21mV0x1ZjRy?=
 =?utf-8?B?cVh1RGE3OEd3R0FINTE0d2JBWDJ0ajVsM2treDF0VU1wbElueHZrRWd4dkZz?=
 =?utf-8?B?UU9XUW54Sm5ldDIwdjhhQy9zeEhyUDlDL0g3UEVRM1NQdUY5eG5WdXNFUUN0?=
 =?utf-8?B?VWR1a29pSWY4Z0FCc05va3ZPZVhPcnFUa3ZhSXloOVgxbmlpL2hxcm9XdE40?=
 =?utf-8?B?NlJoL0FLc0tFOEh1NFlmSjF3L0FXRGxaY3BURlo1QzRHclQzc2YrTjJKZmky?=
 =?utf-8?B?SHhuWWdJRnY1Z2puQWV1TU4wd3JsSWRIZGhsa0JjRm1Gd3BydzBPVnVwYXhM?=
 =?utf-8?B?bmRHMjhwSDFQSHJzLzQxTEwwZ3dSTTFGQ0Ixd2VaYkZKZ0hqaDFGVjR0aWZQ?=
 =?utf-8?B?bUpOeHlkNnl3bVdzc0RTWms2bmF3aE8yc0MrMjFhNXRrK3dZbC9KWDhFQWIw?=
 =?utf-8?B?Q3p3eWExM0FxazM4OUxwYzNrd3dMMkQ0d1I2THN1eVBIS3BPUzNoQ0VrQjBE?=
 =?utf-8?B?cHBJODdiNHdFMnM4MlBVN2M1WXJDNXVNTEk0aVo1QkNiVXYvR0pBTjlzb0R1?=
 =?utf-8?B?dmFUUHJHYWFjNUxmNjRlYWlGcUZSL3VCeVhSS1M4dmJwU3RwUS9DUnJ1aldV?=
 =?utf-8?B?SlJNcmVzZmk1UnVJLzQ2MXprL0hNdXQ4UVZtVkxRUXBMeVRhSldNTHROaXhW?=
 =?utf-8?B?TnQ4dmpwM1J0TTA5Zm8wZnQyVnQ5RUsyTThTT1djMFk0YVJPQWxvWUxXQjJr?=
 =?utf-8?B?amVoeXFHUnlteEc1SE1GalY4MFNqVnBnTnFyV1BnZWROQmdCbmQ0WndxeWFF?=
 =?utf-8?B?cHVvQ3dETVVBeEFZVkU2YXlpVkNDSUV4RHRRT292YjN3UlpjTXY3cnNqVDEw?=
 =?utf-8?B?YllFRzRlcXpNM1U2QlFERjdlaVN6UTduUnhrQUhSMnI2Uk9uRTRWOVVxWVpD?=
 =?utf-8?B?NzBRNUswaHVRYlVrYkx4bXVyUUExMnFlVElxSklqMUNUNnROSGdKWjdPMWpV?=
 =?utf-8?B?MjhTUTlUUXprMWQvY3hOVE5QZCtYWUNVWjQvanNyZ1FuNXJQUXVJS1duZnk5?=
 =?utf-8?B?TEVsanZjQUtnTnFjdlhGZUttblZvYVlkMnJIRjFvenJCUlFBWmhUQUh5N2Mr?=
 =?utf-8?B?WThCYm9mNWNiUnoxTnNNVjZqMG5Sa3lCQ1RiUi9adzduVFhjSFlIVkVlbFYy?=
 =?utf-8?B?Y2xXekRmelJDOE4xRU01OFhuVHZ4dU0yNGQ0K3lSZytoQ2RldG8vaHBPczJ2?=
 =?utf-8?B?UFhQZUcyYVpneUk2MUdNSVUrYWRleHhObXhsVDROVk9kalg0NzBaK3J2RzJm?=
 =?utf-8?B?dTZLck9yM2F3cStxZGtUcWhncCtHemg5ZENhNDZUR0l0V08vN0FlZ3pCdHdy?=
 =?utf-8?B?ZmJmSXZyYUs5TmhLaHhIRVR6MVdteURDbTNlL05yc2VsTDg0dVRVTzhVTVds?=
 =?utf-8?B?QisrUitCLzFGS0lBaDRodFdKcjZIalFiUWh4b1pHckgwRjljQy8xL2RicXNQ?=
 =?utf-8?B?dTNmU3NIdVpwaXE3WmNsTFlhTElWMG1OL1BaMThBUEJGUXN2KzlQN1FDa25G?=
 =?utf-8?B?QXkwVGNmeUhTOFlGRkJHK2xMM2NSUkxKbFExeCtNV2RYSXRCdFVoNGtSUEhY?=
 =?utf-8?B?TjdpYWtFanpwcDluUGllemY1WG1tQ3F0M2VVR1cwM2I1ZUQ3bGpKWmdkM1RM?=
 =?utf-8?B?cWxiNlNMWFlCQVFtZ25aY1JnQ0Q3cHgrMUdvU3d0Qm01QnNicEZtbnpiQ2p5?=
 =?utf-8?B?NXhLazBZd1drVVJOUHFIdHdBY1piY2l0V2c5L25YR1BJbllCRFZNNmNaUlZk?=
 =?utf-8?B?OW1OaDhERHJ5NEdBOXlxWVFERWdNRUozRHNiQjU1OEtRenBOSjduaHFYZ0tL?=
 =?utf-8?B?MGtqbVMwRGYrRkp0VEFoTkF5NERmcVhTcjZjaC9LY3U3dnFPOFZOeFZxNWd0?=
 =?utf-8?B?ZUVLWjFDN1ZrUjEvSCtFOG03NEZrazFCSXY5Q3AwY0VXdmxMVGRwT1poK2Mz?=
 =?utf-8?B?K0UvU3BEM01PZmpvMzJHK1ZOM04zb3JvclBLMmZUc3pQSGtiMm9wZERvOXV6?=
 =?utf-8?B?ZmZkcHAraGhUZlpaNVVlMU83b0lQcjJLSXE5M2lUVnU2VVBuTDhUWE8rZXly?=
 =?utf-8?B?bDRhbDhMR21sT25OWnRGam94K2FraU8rWGJFMUQ2S2pOZE1pakR3Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b8187be-da4b-474b-49c6-08df5a9d6a4e
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:20:25.2585
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yB+dzBAO5xEmj9PcS199theiJaCdQYw0xcK3g7tTzYWz8ibDWApHZomGo1uxgnYxfecibVQd1Jba9lV6pAZ17Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR12MB9506

On 12/12/26 01:10, Jason Gunthorpe wrote:
> On Fri, Dec 11, 2026 at 11:24:24AM +1100, Alexey Kardashevskiy wrote:
>> On 10/12/26 00:00, Jason Gunthorpe wrote:
>>> On Wed, Dec 09, 2026 at 11:35:18AM +1100, Alexey Kardashevskiy wrote:
>>>>> It is not multiple devices, nor is it locking "in flight" it is you
>>>>> cannot disturb the VM's context from the host.
>>>>>
>>>>> The host cannot fetch measurements while a VM is running if that fetch
>>>>> will cause the VM state to be mutated. Very simple statement.
>>>>
>>>> I get the statement. And the state is "digests". What I miss is how
>>>> the host can mutate the state to corrupt the guest. I am missing
>>>> some assumptions here or I badly misunderstand the specs.
>>>
>>> Guest triggers a collection
>>> Host triggers a collection
>>
>> Here Host should stop and wait until it sends the digest to the
>> guest.
> 
> It can't, the guest is not required to issue only one digests call, it
> could do more than one and the digests are not allowed to change
> between calls. Right?

ahh! I have not assumed that :) well, not necessarily, why?

In my case the "get digests" call is unavoidably wrapped into a VMM call anyway so the HV cannot be bypassed and always sees some attributes of the call (such as type) and whatever the guest provided for the HV's use in addition to the encrypted part for the PSP.

And right now, on the guest's type=="get digests" request, I am making the HV call "get measurements" so the guest gets a fresh pair of measurements+digest as I do not see the point of asking for just digests. Do we need to change that?

(I should have sent the GHCB spec draft sooner, sorry)


>> Because it is lot more likely that it is not Host but Guest#2 which
>> triggers the second collection.
> 
> WTF is guest #2? See my email to Elena, it is fully broken if guests
> can cause digests of each other to change.
> 
> Each and every function gets its own digests storage. That is
> essential!!
Then why bother storing a digest of something if you always want fresh version of that anyway?

>>> No way, the device is free to change its measurements on every fetch,
>>> you can't guarentee the digests will match like this.
>>>
>>> You must block host measurements once the guest can view the digests,
>>> or provide an API for the host to do a collection without updating the
>>> digests.
>>
>> I see digests as 1) a trusted component of the measurements 2) an
>> optimization to know if measurements are still valid. Correct me if
>> there is more.
> 
> It is not #2 at all.
> 
> The only purpose of the digests are to provide an authenticated
> channel for the TSM data that flows through the host because of how
> DOE was designed.

Correct.

>> When the measurements change on every fetch, why is the guest happy
>> with an old digest vs fetching the new measurements every time? I
>> struggle imagining such device and if we want to ... reattest it on
>> the go?...
> 
> Measurements are really only a point in time thing, you capture them
> and use them. If you capture them again they can be different, but the
> first capture is supposed to constrain what could be in a later
> capture.
> 
>> I remember your colleagues asking me if we can read new measurements
>> every time from the device, then the 2) goes away.
> 
> You must always read fresh measurements, the guest supplies the nonce,
> the nonce is random every time.

Right, so what is the point in reading just digests again?

And also the TDI report - some want to fetch from the device every time so no point reading just that digest as well, they want the freshest pair of blob+digest.

Thanks,


>> Anyway, the PSP fix I am thinking of now is modifying the PSP's
>> DEV_MEASUREMENTS to take a TDI context (in addition to the DEV_CTX)
>> and store the digest in there (+special case of TDI_CTX=0 to say "it
>> is the host's digest"), this should do, right?
> 
> That broadly makes sense and matches the API that ARM has so I'm
> confident it will get things much further along.
>> But there is this 'tsm provided nonce' flow we haven't worked out yet
> as well. Hopefully next year I will learn more about this.
> 
> Jason

-- 
Alexey

