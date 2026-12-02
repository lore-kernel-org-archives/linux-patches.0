Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796190456;
	b=mPAJqqZForRaxQsItvNAoCUwmxurp6bbrw+zsaXq1ZlUlff803bZ5TzYzpf0lkMHhcPR
	 BPNvcWdEF732V3nCujpduBLpsBMSr9mmOWbKVVLuf4hKMsLjJcNXVTOKRSCEd72Q7satY
	 aKdVzCMhHHw43jIsAyFDtJbMHyZ3HzSuHmnYOAcbIjCsMzF/NxYljtvIZI9H8ebFKl+i9
	 mmNpg6r758sO9/GHndmqsDIjalopNyQZIo+DKk288PG00Km6y5dJD8HFAyGYOciavYhwo
	 6yqKpGrXMYOVxvzD77cnCW2iMQRW/dfF2XFNSqgKgejosVuS43F15SGQYdSowAANuKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190456;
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
	bh=ETvPTeHsrW7/ida3m5fLC3KJt0ImIartxGB4lexg820=;
	b=Nf7hqdiTsOGdEl5WqnTUH9LLISwZneaFSF+QOCrff56hVUfdDVMU9uwig77to0xrpkDH
	 qHhDa7zaoyvIMRprfvwv/v1oQrKUbPEl0uW4qyoJ20TeWi3L2kClxBkNpjz6k5DgeHDcT
	 J0xxLgqFPNNQw207NxndZivO7Wv6Z3WMDoa5tpeFosAfRKdyiphfjzeRF3U2R7xWjV33g
	 iR3pHy+XzsEwcAQkUqWcVRLMdNVXnjpQ5BdeHLsHBGdJMHc2eLQPDO/FSQyT04a2Q7z3r
	 HpPBb0UYLt3LoswbaLPIkSC6uSJMzNVklrDA+Rnd93O0Id49snzewqCCH1Ipjx4hWfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KGJdFRFh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.67
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011067.outbound.protection.outlook.com [52.101.52.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF98606A32F;
	Wed,  2 Dec 2026 05:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF98606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KGJdFRFh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xtlpLSTGMS5qrkvvYueMXCJH877xxhIcsJOm/o7ehTaMGwy7MkHtV4ESex+Gow9oWHi6daGQxhOl4yogGkIpevUrdHUGx+2mOW5R9hXIoFXWKd1NlO+gFkzWBc53Pvy/wNwC5GTJNXnWG0FpI7azpvXsDBhz/gc6mpgysyMzjr9ljbE46Xb1xhN51sMx4BQBfoopxd7duIggV5c+aEzpq0FunNNrdaFNBp/nNUR9BwmL/QyUwZFm7tJ8/bxnBExuW9Tt/Uxm+mnd8kmh+sY0Sdyk7TBCSVfYgkorG/IEVZrS2DuXWaVzx9sSzfdxzKTZTeTZ+0m5pF8V5vp7OU3acw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ETvPTeHsrW7/ida3m5fLC3KJt0ImIartxGB4lexg820=;
 b=qmHbb5VAq4Grcda6ceckRLEzz2q0NtMpOF434u21aHJb3x65L97FOazPi/+ofZ0oBimDWegOrxVZsm3uF5rhD3cz6QBoSpqE5jn8lkqzOYbtl0x6jWLMyMA+1SzhmMTF22iCbeg9FMnQ0UgV2GFEHXfEDIoDiyP4VgyuZoQA5k1LktZpIIGm6xsjWV3vb1+Ot/8lkGtcDorRq6igUEchzA1O0ZNUiIFwtH3EYK+3+LD30Qxfp9YxdLCGY7TGOOv3VJIubUt7VMhucECG568g3pQZJ37BabP53djEcSiqFX3MiYfl/eS5IR6/jqJDN3/xcLvF0cRJB6czEdQ8bR7nvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ETvPTeHsrW7/ida3m5fLC3KJt0ImIartxGB4lexg820=;
 b=KGJdFRFhtRSFRzTx746qrY9WOHpd8h2so1348dD+d3EGC8qsMGz2uv5+VpOB2qn3c7M56xjfjNOyWFz4avuJ/ggruhfinXtseoq/0dP21ypuaYjy/MAfcgR5y/1wmI1vRiIMGn9lfeYHM7oFWvGIOZuFo9mVGkL532ihyr21K/g=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by LY0PR12MB635447.namprd12.prod.outlook.com
 (2603:10b6:408:3b9::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:47:32 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:47:32 +0000
Message-ID: <ba690c83-50cd-446c-b5a6-73e7d04b9e07@amd.com>
Date: Wed, 2 Dec 2026 16:47:24 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 03/10] PCI/TSM: Let TSM drivers discover the CMA DOE
 mailbox
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, linux-coco@lists.linux.dev
Cc: Dan Williams <djbw@kernel.org>, Leon Romanovsky <leon@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Jonathan Cameron <jonathan.cameron@huawei.com>,
 Xu Yilun <yilun.xu@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>, Steven Price
 <steven.price@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>,
 Lukas Wunner <lukas@wunner.de>, Ashish Kalra <ashish.kalra@amd.com>,
 Tom Lendacky <thomas.lendacky@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, driver-core@lists.linux.dev,
 linux-pci@vger.kernel.org, kvm@vger.kernel.org, patches@lists.linux.dev
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-4-aneesh.kumar@kernel.org>
 <4279cc50-0e05-4d86-ac12-398adcfb6091@amd.com> <yq5atsl59usb.fsf@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <yq5atsl59usb.fsf@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5PR01CA0052.ausprd01.prod.outlook.com
 (2603:10c6:10:1fc::12) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|LY0PR12MB635447:EE_
X-MS-Office365-Filtering-Correlation-Id: b5c3d227-e4ce-4aef-fa26-08df5037c267
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|4143699003|11063799006|18002099003|22082099003|56012099006|10067099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	+AJCA4MuuZQzy1VjZvIBqMBCqtCaBJlfaMyL0ZDVNP11OohxwqurboYTTtLvETRFGM+nUqmVkklHgqmoYIszP+gDn/xlwfGqk7kiOC/vlba3zHIS57MksrEijGv8oTZcMFN+FWgL+OWP67IsGzoyAKcLzc/fHwBnRDDGhYiECnYmudl/9gx5xmndrYoyWzE1h6bLwYrTrOC55Q0J021ILv0LSmrpbdqLqROKGUsLJApQ4t9437g4ooV2AT/el7KF8Ix8EUZyJ2CJex/51Z8uHlO9z4y1wmqVS+FdMzZb2v4t6CJ6FIk1AS2+Sy5yDQrnXe0KkRLUpykd0gY2bJGvzU83zcSUmWquzUmTW7x1WKjV3Ao2LSjNvyaKU9qSezi2fBr9x5xCntwiI/WPb5qTmXlwmHo74Iy9WvGtMX1Wo1iHKRKxllDMvf7LioGum0eHD/Yf3K17cmkeCUqdKC7RZICm2KfTarPRGH8MdoCpSZgGIDN0Y6SohebF3J0/HjkVMIcxZleEGA9J8r9VwIemJAFmcfC76Zsxz5HW1JaEtRPsWLJZci5/rpx0v3nF5y63JDWsAbS1Y5x+fRU9qvFCGLBGOP158x+QgdHq1hBA5eEV8A/pKGY32YaqmJ2IoHo0TF8Qr4ALhM6mUF2mXivmDDHEhmZrYdqgC8SCwEHwpoU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(4143699003)(11063799006)(18002099003)(22082099003)(56012099006)(10067099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?amVXZE5VY21zVlFjZVljMENNNDJRc0JQeTdrRnNSOFkwT3VFc2tGbERvZ2lJ?=
 =?utf-8?B?a05pWGdzd2hhQTJBaDRTQUpVK3ZPdHQxT3V0KzFVWUxWZXQ1THVVcVhGdDJx?=
 =?utf-8?B?dUFxcENOK3lRbytGV29YVmE1ZjNlblZrdkpPNWZpWWtTL3hLdVc2ejdKajdU?=
 =?utf-8?B?cUtvanVVUnhaanVPWTB6ZW93SC82Mko0LzlLNG8wR2lrN1JSNjZqNFFtRmoy?=
 =?utf-8?B?RE9INWtWN2xSNUhkeXBLZndnOUpsbHJzMXJFMFdJdzJDenkzQXJCZmQ5cDM3?=
 =?utf-8?B?THI2OHVzWkFBY1l2bm04dzlVaitkTS9wZEFiUmpKQUR1SENwaG1FUkpQcndP?=
 =?utf-8?B?eVFSUHl2L1VZK21LQkx2bDdWbHBRaDc1SzZEQllEa09yQWJISHlHUHZVbW93?=
 =?utf-8?B?c1BLZHhJQWEybVFyd0Y0UW5oNGt5bm9HL084bUJzOFFCVUpTQmRrWVlMeWhw?=
 =?utf-8?B?QlpUWGVxbHk4SEwvVE1zaDY4T25HOXN3MlorWWZpVkdnaW8yL0RhcHNWL2xM?=
 =?utf-8?B?d1ZxQTlQb3QrdW9mRm04Y2ZlajE1VlZya2htSGZXYnRzTlZZYi80Rlpub3A2?=
 =?utf-8?B?NEhnWVIvMWc4YTd4ZVZIN1UvMWtFN1dvaC9GK3l5T2pvb0M0U3dYV1JKZWZr?=
 =?utf-8?B?d2E3N1J4WlBKRkRHL1hodDhoUk4reDRmNlB4RU9OREp3YVgxSnQ5Znk4bE82?=
 =?utf-8?B?eTBBWHpQMXA5eFNGeW44T3RtNW5JNFFaRkt2U0FQdlhCQXdYMDk0MVZ4REc5?=
 =?utf-8?B?WW1GbmJ4eFgxY1pTY2VlWFBUeThMdlBKTERtOTRkNGdaK3FYZFNYZVNFSlBz?=
 =?utf-8?B?SzU2TExMT2k4MFJPTU9xNFlGb29BazdwamhnZUJCQlBxTlVLeUE5VEFnaTlX?=
 =?utf-8?B?TGFVZHFJOXV3WVJMY1ZWMmdNeE1OakEvNnNqK0c0Zks1SG10L0JsWURoOFA2?=
 =?utf-8?B?eithSWRWQzVPYnNUa1R5cGpocXNDMzN6Z1NhdUVocGNZTzBrRGErYnRoRDVV?=
 =?utf-8?B?ckJkcHR6M3FaMDl1OVZKVCtsVGF0R0UwZGovS2tudXM2cVlkaEdDSi9RTENI?=
 =?utf-8?B?UFFEQWU5TmNMMVM0MjVRai8xdG13dHhGSnB6ZFgwVjRzcHB4S3B4U3JSN0s2?=
 =?utf-8?B?MCtUU0hiWGVaMS9ocnZwcSs1WTNOTVFqY1F4d3l5blQwRzJKSmVBYVc1d0pT?=
 =?utf-8?B?OGVoZmFEZnY5UzVxVXYzOTg1dFd1Q2t5YjR1VU0yc0c3UTk1YW0zSTZPWjRr?=
 =?utf-8?B?RlY2SkorWmtSZkliS3V0WmR6dlE1VXdSVzJNNklKaUs0QVV3UVc2dXpPK0sr?=
 =?utf-8?B?bWJBejlLU2RGSmNaTFU3YnVLLzJHUHkxK2NoVHMxcFhYRDd2ZjBZV3BTRGJy?=
 =?utf-8?B?TE85WkNKM1BQZWY1Y1ZTa1JvbnZKZloxMUV5K1NjY2lORmxIZExCR1hWbHpD?=
 =?utf-8?B?bG00UCs3bDZnYlBGYlMyelFTUUNDSnlYVXc0czE1blJBeFk1L0dFQUJWSGlr?=
 =?utf-8?B?eHdZZzdVVkE0aWJiT2N2R2lvenA5TW5sQUJQR0xNUG5xb1ZkUVZWTllQTFdv?=
 =?utf-8?B?OG5VSTJYd2Fua29ETE85SkNJbWNHQWt0cGU3c1ZHSk9YK0IzYWplYVlHUU1S?=
 =?utf-8?B?Tk5IOVdsbEoyNnE1dm0zNzRhY0pJU00zb3R3WHBQMHBRbVllWnpoTGdyRUNW?=
 =?utf-8?B?c0UzcU1Tc2dYcjZQTWU1dG92UURsclJBTm9yZEloUVR3cm5QRmZQTllodjBH?=
 =?utf-8?B?YWQ0d0xwMWhiZXdXSDlDWGVQaWNPblFpSFdBU3FqTDVubVRrMjN0dG5UeUdL?=
 =?utf-8?B?bGFaUUk2dWNwUzZObTFwOS9zeUlTM3RkNTNQaS9SalhVbjBzT2orVldDQ2NE?=
 =?utf-8?B?K0dLUHZITEx4MFZnMlZDQnpqQmhkTVMwQXRKeWtJK3U3bkQxVTZoVWpmb1VK?=
 =?utf-8?B?UDVXM1M4amFkL3dqTjR2alNUQmVwL01EYlRhVUErMHg5WSszUmpieStqRW5p?=
 =?utf-8?B?TXNkUkZjelplc1haZFhxajNmK0VRNmd1SVErZ204VXhIVThwN1U3akN5TW1F?=
 =?utf-8?B?OHYrbCthTjVkYkpQQkRyMWMrdDlDVUhGb1BwRGdOZTBXL2ZhZE5YTWxGZlVB?=
 =?utf-8?B?SDVJWHZmdTVobHJhS3FsTFpFNTZuK3pCWldWTG45TUtXejBsUmRIYk1Za05T?=
 =?utf-8?B?dnZLbFloYXF1a2FuMTg3cTBNVFZ5cFU3b2d4bHNNdjNUaVdwZUN1cm9KUGts?=
 =?utf-8?B?YzhpUy9iclErL2g5cWhocHg2aWE5c1c0ZDNESGJiZEUvZlBzM3dLVlhYSlJJ?=
 =?utf-8?Q?qOuU0d0FE+OsTJVO9o?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b5c3d227-e4ce-4aef-fa26-08df5037c267
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:47:32.5993
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eQ6PjLMqHpiK/vgpfObG8sfMXmCIs3MbbeZk4Myym+DtGr5nouLjCRB/n5F0Y0I0cb2mFUJ7YtTGrBPakl4Ktg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB635447

On 25/11/26 19:31, Aneesh Kumar K.V wrote:
> Alexey Kardashevskiy <aik@amd.com> writes:
> 
>> On 23/11/26 19:33, Aneesh Kumar K.V (Arm) wrote:
>>> Move CMA DOE discovery out of pci_tsm_pf0_constructor(). An external
>>> Endpoint requires a mailbox, while an RcIEP can use device assignment
>>> without DOE. Let each TSM driver enforce its own requirement.
>>>
>>
>> It is DOE of a PF which will be passed through (or its VF).
>>
>> The AMD hardware has such devices too which are still PCIe so I'd
>> think it is the same TSM driver. imho this is quite common and needs
>> to be handled in the common code.
>>
> 
> If this is common across TSM drivers, we can move it into the common
> code. For the next iteration, I will implement the arm requirement
> there, and we can resolve any architectural differences later?

The patch is about (not) having DOE, what other ARM requirement do you have to handle there?

> 
>>
>> And the patch does too many unrelated renames, a bit harder to see the
>> actual change.
>>
> 
> Sure, I will drop the unrelated renames.
> 
> -aneesh

-- 
Alexey

