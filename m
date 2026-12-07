Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796619170;
	b=rsNzIsxHyRNU2Fsqz1+1nw7ubcMPgzexGFW4Ui1TcL7JklMjkIw2kPyjkSRetluZYayG
	 QKYTELvZRaBFQvg7wyHctfIRl2GoidjNhbD8g7va4EmV7SWxj+cUU8eVHrzQSJq0IDQqt
	 mDx31IuTcx+GVA+JdXbGMGChum164xE727szEpZ5hAaSH//v6Y2Ktm3e5Af1Ocvbzwq22
	 7LPhZZ+CRBS1AGoNKsTPknk8cBtU7aZ+vunNhgFplwcpRFBmUA8YMMDVYksptC9DCAkio
	 LXzw5hIcIA7uVBLF68wG6KN5ri2TNi7LcDOhwQ6S2A02ipsCa1AUttV0ab7g/9RUCrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619170;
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
	bh=yWZWwfmgIikWx2UvHwPet9PbzIvpXNaqm40r1sSAh4I=;
	b=gY0IUtMtmIodIbmM+pGNQgK8Oo/7Kt5J9AeYRJPeBuM6U7qwq3ETnP5wimnCmag/5W3v
	 FzYI6rnRGxu0z6rvDI4XXWrTVaM3X0CAT23yfz+HE2R+mOMGUBadJcxGirUXCwTRAqYpO
	 4vg+b02YpMy3WtQJgp9+1AG96MmYuXHK0EWY5BsTH5kY3ICWr3uHDnzS2xxFpeXzrNqRR
	 bjoElL8ySnc2MyDUHtiZZzLw2022UnQs7pZ7zByMy7l9sUNfkWVVa9828L0y3lM8df5Ws
	 uxqWhVffBWtwJM2tpcZbg/OqJJs9ysu6jI06oQKy2xF7sJEAtb4MFGHiPWbHK75FRmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ikN2Yhd1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.21
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010021.outbound.protection.outlook.com [52.101.56.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B10C606A321;
	Mon,  7 Dec 2026 04:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B10C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ikN2Yhd1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IRgzcj6IG7QU/zkDZiWQmneXRqwl+8WIxwGd+94uFap8W6U4v1LXaKjYUnd2euXj3PaTxy1aWTRDa2j+nSN7yQ1FwWkzf9xy6lNeXda8fyUG7b766SbArhUsdJnTAoMXZ2kVJP4yHmTp/4LnKl2ZoItZQPVJ1+PEA/HBAlo7IrZbQaA4veoXvoKK0gvujqDam9PR9LHbEQvo2kiVYQFXMvRfrspu1P/UVcAEjMT4lgjhi3lnmiGk4ZLVEUpqMlyu7gRLPb97uLVlXdqTJ35gqv6eLRW2RcC8X/O+4TJDXH2xmt+R9UpKYux7H+5Vq0AZ35ECtnVuIq5PtS/mGRPirA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yWZWwfmgIikWx2UvHwPet9PbzIvpXNaqm40r1sSAh4I=;
 b=hn8T2bs5YhV2eRRrmYcDFNM2oWUArdazqGRSHjZSQQ9/k9o+heryYzAeF/ZtXmed1WKCzlvB1MZgAAp+OVh9JYfe4gor4ci09YiP9boyvoBt+3if6KBtNbIPwkIyL5+/53PqsnPyIVEkPIccndeeO0cLgFwPGsJJZZUidUUaH9yUu2bA3MXt4YTzzSVIevJPGn/tkT8xuKfKxcpBu3TlOtsln3oBbzIAEDFI/KHmSSvI3dp4jEe6sy6t5QfxAwcIaS2deccUqfd9V0GVPa307BwxrEoWd50F6nebrK6+DlbcgQibc/Y7yFf68s1Xl3Gml/u1OUmqdl6C6D2iRHDXYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yWZWwfmgIikWx2UvHwPet9PbzIvpXNaqm40r1sSAh4I=;
 b=ikN2Yhd1mCISXaZOac2qpI+aO1aEm7t5ecPhM/mEWiGvYpSIeBeD2RTNOm4sj74rifzxHq2nMLcBFZ78HVstQq6htnox6tR1AtPmW1F50glRhz+cr2aco41givDUxPyMlvUUEfAmEzRrzz+bJV88nhg2Btl2Kipz6KOI0x7b9oA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by CH3PR12MB8660.namprd12.prod.outlook.com
 (2603:10b6:610:177::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 04:52:42 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 04:52:42 +0000
Message-ID: <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
Date: Mon, 7 Dec 2026 15:52:34 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
To: Jason Gunthorpe <jgg@ziepe.ca>,
 "Reshetova, Elena" <elena.reshetova@intel.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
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
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca> <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261201133245.GE1856591@ziepe.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0026.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:202::19) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|CH3PR12MB8660:EE_
X-MS-Office365-Filtering-Correlation-Id: a82e00ae-9ee1-484f-4a66-08df541ded4f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|11063799006|4143699003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261026121527099003|261022115727099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	btKtPHimM5wUyBPPhhtjd4bAOpPV2MAnBtffNaD76SYmw3anqDaemvKXttnKSrfBn/+BofQm92rD4fNPTKpxC6qyjtErqtohDH+RSuZJ6j/hYyG0SDfCKi5e8Q0vgSaQIteDg7j/jWTuA1ra5BM5PxUIe/YkBKMi2BPBEEc7fhLKDNC9jAPJXq6bAx/ehOrIzjtthuwLqi6Avr66S+uCB1OJ2HBteHs9r4ln+/h11nk3YiQkdl96W5KpAlZGuIlfYp+mdOLg6qNxqr3psEn6Hz7N5pR4oUnvW43gMV8qBfYiYCJ8+RkUr4/SLvfRi+8Wob2d/rD+2pnL+a0fPxq6dEa+ODAm1BjjZNxD2kJgsMiBn/BicLZJgE0b+WFo19lcNIxBQzQcZIZedw5NmfSB7PUkdArPiQ+g1wew2dZ/7WnXU3PwzSfwZnkNYkZgHTMzMk47rPREmgEJW6yXgzC03PFafeTpO/DHZhROH/XSJ0cBMMlA/4SibmTP0214cMQA8AMBhFwzg7mkTc9XRxhskw7N74vcCGyXb48yRx8VCQkUUb5MQgTb8q5OJvVf6vSXNS8Xz9e03XwL0bi7Vi4tUFuod6gwIVskos8IlGW1b8/ORFpHD7bq9bPFu86TRkg4B9Wo8KuMuK5xFMsBwwCyz9TPSbYoP8kHma+74G7A27g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261022115727099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bjJzdUtCSncxakdCUlhmNnNtYklmYWN4UjUzcHJ2aFc4cHVPWUkwYiswNXFm?=
 =?utf-8?B?eXpsQVNrc0xud0RrM29YMzJJMnljQlQvUk1pVGVOaFpZSkdGTWFtSGFtaysy?=
 =?utf-8?B?UllYMEt0MzZYRFVzVGg3aGl1ZklSNUNKVzVqTEJQMkZRWC81V3hBaFNocStw?=
 =?utf-8?B?TEl2ak1ZemZFVnZIenM1Ty9xNTVtdDdidUhMcUttZk55RVR0ZHVabC9UTXNL?=
 =?utf-8?B?Mm82N0p0VXFobll3dGVuTUFJWnc1VGNUWENoZGdldGNFd2JxSnNFb0taeFZH?=
 =?utf-8?B?T2FRU0g2MElFeHhuZmZoWHMrMVE5b2czLzgyeHp3TWxFSnZ6UDB1eEVHYUZh?=
 =?utf-8?B?emxrQzExNEVlNWkzcXRiN0tKVmxwQ0ZmRzlJSjIxcmM3VUhiNFdKTW9qSUdG?=
 =?utf-8?B?TzJqc3k4eHhqMlhIMHZMOUI3dm01alY4T2NTWlRQamFtZzc2K0JlZ3UzVjgy?=
 =?utf-8?B?YjhNdjZqRk5wWUxpMlowQkdwV2N1cjRFUjJ1eWJIUkVweG5USVJuQktDUkIx?=
 =?utf-8?B?eVozaXhydXNkQkZEeDQzYTdCYWxGNlI3bUJFYVNVODJXMThJUlpIQjZpbnBa?=
 =?utf-8?B?aVRuOHFhazk0WmdTRXhaalpIMWdmOHlTVklkY1dCaVJuaXFZYzgxeithMGd5?=
 =?utf-8?B?T3NSRExFZlBSU2VqbFlWMmxFdzVzeWxzcTNwaU5zWU5GSE50TVpUcWlpYWxa?=
 =?utf-8?B?RVZsOTZ6Tis5VndiNkxoV250aUhlZnQwUWZIUzh4c3c5KzUzam1ZYUdqVU5T?=
 =?utf-8?B?UFVON3Q2S1N0WkltMVNrNzh5bjVtRnJvMzVYYlVsYmFCSUxYZnQ1ZFJ5OXBX?=
 =?utf-8?B?Mmkxc2dXS0tvc0dPL0t1djdLVHFUc1UxeTVaOUFKdktDOGJ4SFV5MXRhaWQ0?=
 =?utf-8?B?VmV3dmtoRktMZWhLRFFwZUxrUUgxcS9EakMxRC82cUgvcS92aWJUY2dzNGdk?=
 =?utf-8?B?dkE4dGF5S2Vpa3Bsdmg0bHdMNWZkSk5DYlRGTTRxTndkeTFtNVNyU0tXZ0Jy?=
 =?utf-8?B?SUF4R1dTN1NkeWRxbG1Yd2hlRkVob3JYRzZIZjRXQmc3VmxBdXFiMFRnSUp3?=
 =?utf-8?B?blQ4RnZ6UC9tZjlyTkJiTzU3cVk2aWt3bVl4REFiNGdXT2VvYjg2QlZmUGVM?=
 =?utf-8?B?QzBteVA0VWltZlE0UFZEWlVVOWhDZ0pyVm50ZjZLQTlpMy9mZ0xneGM4TzRK?=
 =?utf-8?B?RlNNb1dmVW5oY1pzSlRlbDkyb0hCMGh3R3FqZ0F6djUzQjJzWkhXRi9PZTY3?=
 =?utf-8?B?YkhVVzVINXdUM3hLTUR3aE01d2h0VkpnNVQ5ejNyT2luQXh5cDhlVFdldEM0?=
 =?utf-8?B?d2h5THg0VitQb1pobndONjl1VXIxNUovbDJTWmhYRGdydFZzZ0ExcFFtcHFZ?=
 =?utf-8?B?Tk8rZm52WmhSVXlYbWlJWGR3UGs5TlBvWWxUV1NDOGhWV2llMVZvbHc1Zi8x?=
 =?utf-8?B?Vld1c2tlS1kvK1lScEJsbklHeE9SZE5KWFFtcElTN1Z5UmdHMEVTdEF6TG1q?=
 =?utf-8?B?MkJ3djlnT0xrOUlnK1dPZXVVWTRZUkU0R3dvNEE3WWN0WXFFT0dIMGVnSjVt?=
 =?utf-8?B?eWZVY3pRR2d1SWxpZWFZMGZkOW1mdFZYVEVYSVVuTFd5Vy9zS2dVcGRwOWFm?=
 =?utf-8?B?TU5JOFBsNFBhWHRBb20wWHM1TW5LWXIzWW5uMEpITGxmaWJkQkcvVGk5UktR?=
 =?utf-8?B?ZDZJdFRBSDRXSnFPQ1YrWUc5NFVSdW42S2hIKzlzbDU5Q3loZzduZ2g1VklF?=
 =?utf-8?B?VjBLblp5MW85N3lFVi8xMWR6Rm5ZV21NM0t0em1oUkpNRE4vbkFySkZPaTlm?=
 =?utf-8?B?OEJDNzdjZ0phRjJWMWdKU3J1dzMxdjhiV213ZEVxVXR2N1ZJNzVLQlRMVFJo?=
 =?utf-8?B?REZsdXpmUVZabUdDVFJGM1NtN01NQUdUOWtxMktxMjVacmgzUzgwYTVXYzZs?=
 =?utf-8?B?d1NUc1RpWnMrV2E1SjI2amdXZlVjaGVIMmEvTmd0b3MyeVBpVGhpaUpqZU02?=
 =?utf-8?B?NXJ5Sjh1dXgzTnY3Sm43a3RKczdMTGRjcDFVR3Z6Yzl5OG9QYng4MWhwNlRZ?=
 =?utf-8?B?ZW5TaHNEQk56WGlnWHRBaVUrTjRMZjhrdEgycnQxY2JmcCswSlQvRzI1YkpW?=
 =?utf-8?B?L0VpSFpRWW1yQ0JRRTIyMUJGVXR4UEhsZ0QyQndVNnJTVXR3L1hRLy8vZmhk?=
 =?utf-8?B?cEpMaUxBUWdweWxWMC9OUkJhUjgwZmFBb0REWDAzMUVXVkJsbDhjdWwwYXBD?=
 =?utf-8?B?MXpSazk0UjcwNEJEcWtrQVZoRFp0T0R5R2c4eU9FSkpJdTRScjNiNEpSZ0JV?=
 =?utf-8?Q?kSA2jbHveYweUibjzU?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a82e00ae-9ee1-484f-4a66-08df541ded4f
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:52:42.4648
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EbHwJn9BFnM471uRJahCd2diKRxKqaUUI/plKV/JQlHxclJimCyxXBbhFkrajqSEZwxS00E0/l4+0xppsJNvsA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8660

On 2/12/26 00:32, Jason Gunthorpe wrote:
> On Mon, Nov 30, 2026 at 04:18:28PM +0000, Reshetova, Elena wrote:
> 
>> I have a question on this:
>> "Independent host audit must not change guest-visible
>> data; current CCA has no separate host-audit measurement operation."
>>
>> TDX is the same, i.e. there is a single command on the host to collect
>> measurements from the device with a supplied nonce
>> (RMI_VDEV_GET_MEASUREMENTS in your case, TDH.SPDM.MNG
>> (GET_MEASUREMENTS) in our case).
> 
> TDX is not quite the same, RMI_VDEV_GET_MEASUREMENTS requires a realm
> to exist before you can even call it, so it is impossible for the host
> to get measurements at all. This is obviously broken and ARM will fix
> it.
> 
> TDX at least doesn't seem to have that limitation, but it does have
> the issue that the TDH.SPDM.MNG always changes guest visible
> information.
> 
> So the TSM driver must block the host from calling TDH.SPDM.MNG once
> an iommufd vdevice exists, to prevent guest corruption. Intel should
> correct this so they can have full host audit as well. I imagine this
> will just be some simple ERRNO return.
> 
> AMD seems to be similar to Intel.

This "similar" confuses me. On AMD, the host calls the PSP for measurement for itself and for a guest (and there is an additional guest request for the digest), nonce is generated by whoever wants the measurements, I will need to take care of a race (because it is 2 requests to the PSP) but other that that - host + guest or 2 guests - the measurements fetching works the same so existance of vdevice cannot be a blocker.

So, a silly question: what is that exact guest visible information which corrupts the guest if the HV reads the measurements and changes that?

Thanks,

> 
> Jason

-- 
Alexey

