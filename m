Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796197169;
	b=4o7i51K7dIWqo2gC/fRYXsx0VT/XD3B8bp0ivADRcKA942DWIezaYMnqI27QSBo60cTP
	 1XN4K+gyV8DqGtGNJzpGSVgqezvJ/dQa0EevzQBvqkXv6rK9JDpkbmx+PLs9nhZE+iZ5Q
	 yeR8NjiSbHfLKtIZT9BuvqU6f8hLPCu5kX6WZTxtP7FxUvLMCBRX93rakSye24NXISmZf
	 NTL41lkqP+mlI5XjnfBMdtZ6MutKEzwrGgDXoxvNicwPm20HlVgrTlqLzyfM5ehmdpQBf
	 EjepAC5Cvm0hhi9pLVbU9ZUoOmqqWfS9vfMXadEFoCBfcdFEwprZ0rRMp+5vwle4oDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197169;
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
	bh=IJwyWcY1B1w4xzUhBork6EqBqFqXI9WXW6gtDoMPkd8=;
	b=IVp7FB6r+TZ2UGrrrETCdK7lihram+Jl8J3BK2Rd3PkTDZBsUW2l1ua0+kPS/Ucopj1H
	 qyjosy4rV93tMXS2v3V86X/N6IG1su9rvHheljHNcENi0kxf7OW4Wo9e+IUSjtdozrZ3S
	 QSwH1v5Xi0MMyospe7EnwIxkfH0a4fKdntl1w07hzUo/izHCXnzjJiQO6aZhHEZMM7yVE
	 Lk5PiJVd8gCLC/QyVb86I4rjjaNujjA4VgH6kJnr3TfYNXhXjRz4dLJ5iptxlMr4SCRie
	 g0cMcq3GNXicrm9K7RftJwSkUoY+owmVQizKaSqZju5we/FLPtJXjvTePj7HzsrpS1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MG9N2XOG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.69
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012069.outbound.protection.outlook.com [40.107.200.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E517C606A322;
	Wed,  2 Dec 2026 07:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E517C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MG9N2XOG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y9OzYxqMe/Soykkcl74LTHVpg2EJmDPEsrNqZWY5mVo46xISjO7M6+j6FqksqVnQWea3lMHF+p9zaXCNT+foB12kI184RmimPNTa9Ae4lWWuqNp2hmmz+O5cod3FmRp/SFy0LB4A4AxSnAcGgIMHKaW27P0sSmop62rt4B0OgOYJCiVsSat/6Gi2BL/u50octC5eqO+frkDXsNFoCzv4DNaaNbzeB/28edbmJMRRTwV8ksUdhEuUMOqHbAnQnSURPy9q460xx5sVkrEs4jbRFEHsKGeYx0jNZdJC7aM/Iki3EutgwUtD7c8eDIhjRBdths3z8KbDUSOH8JlEfJP7Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IJwyWcY1B1w4xzUhBork6EqBqFqXI9WXW6gtDoMPkd8=;
 b=QHDBZzhUrvP4egfKCflVm1k+mIuiDBECnpZzTHYjukzUYndkyQS9JzH0e/olnBy41sy0pS/uawDsYp7pWw/6o/bob8RF/dkQIxHsrnd95IqeAja7MQ9moaCu7ustIhiIg7Oy2p6BKNBKYMfXlAcgUm26hJAJMeqzbH32TU5R8euBNQ4FlVT21IpMc4cGlP2r0kDhzVLpm6BMEp8+5PCuwKy+xIjydEynBD5gz6eey8Pss9V+J7sj+vEwaHRBvChKMcchiyNDhXuTKVzvPmle7BnCjVtpZ2KFF0Nmk3JSn1uTdQ3GzjlJiYJsXuW7GmhbL1a+AW3PEbpp7g75393csw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IJwyWcY1B1w4xzUhBork6EqBqFqXI9WXW6gtDoMPkd8=;
 b=MG9N2XOGRqSmNiDlK9bEpP2NllrYEWaVC2YZ9MbJgaVAG4788VZXzrFpnApwwK3HBPtOsVafR/PjqsMN3pyffI4iHIibgL6F7QCIHfpoMQZUnRh1dHtBCq9eYwSaldxbzFisuk/YEvsy0BMA2MQMvaJkqwnisIESIiPuGqFCU8E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by MW6PR12MB8914.namprd12.prod.outlook.com
 (2603:10b6:303:244::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 07:39:24 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 07:39:23 +0000
Message-ID: <a3b0e0f7-0bbc-470c-8dee-4a468cff9dbe@amd.com>
Date: Wed, 2 Dec 2026 18:39:15 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 04/10] PCI/TSM: Defer TSM vDEVICE allocation until
 device setup completes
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
 <20261123083337.2731019-5-aneesh.kumar@kernel.org>
 <5e04323f-dfdc-4956-acee-bcc09926726d@amd.com> <yq5aqzg99uio.fsf@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <yq5aqzg99uio.fsf@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0031.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:206::6) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|MW6PR12MB8914:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d6ee47d-c17d-423a-8eb3-08df50476220
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|4143699003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info:
	sCw3qGonWkrEBuz/XIss7bsHrDj+QFk6Sac24cYlMafmbdBpiRrctW6fZ/RaDGEnDsuKJEBixLnTRh+KtQEpcY/1roOrbMc+F+/p8ShnZVnIxWjR8re3FAerKgNtmPpPgpqAvWuykEbOlYsQ6x6k6wHugrhtMYpnAJ8B6m5wmLZ+ACm+FCGA65+yG5Gpcl732cNaSH1aLAFnb78ZBsPsoxsKhK5keZd1eY97QMYIkm1ny6sOCZyrl7WiSR/mx5xBvGqjZpouzhKDxfjlz8eV0JamppUoI2IR91HbIjxNa8Ei264XnhhQbQEAW+/yPregEDUCPDlHQQmtKPkpoyjk4KVew2LVXmccp3bQrzgqUyeVz7VAsbds6Fq9ZRTp6mbYzBSrblldbsEASnqSan0MZm72x6h2uD/u1TgArMJ0ePb6vjlz5svIBdUUbUY6eduza9lDR0eW7pCNnmcVR4CWWyCBFPEKIEoBTdaMLElQufBCutBGmaKygl/LGRFjUD2IMGSNc61kASakvoc2Ky49uaU/p4wOpIAND5fQ7XQ+CuDlSJ7qCp54TqCTY1XBC2S8vl25XkyuiIwKauEAhm4yyYqDfqlBBRuMDNhr2NJpCQ0XrXCs/ytmldM3ZRLxbvH0cBC4foAGTVKWzOWIQ/vO+eh61661/uVIQnAbPM3QiFw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(4143699003)(11063799006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b05qTFA2T3o3NTlvL1RwMDZGTWpnczN0Y3drRmtpa2lwRVVqeFAzNTQzbjJi?=
 =?utf-8?B?UXRKKytvZ0hnT1BXcVdHM0RheXZyWUgxeEJhTmhFVDZTVWc2bE1reVBpaVZI?=
 =?utf-8?B?aG8weEF0QUtvWUxJWUduMk5DV0R3UXBRZWo1RUYxQ211V1lLMGdLVVhNVmpD?=
 =?utf-8?B?aENpZFNRa1FuSEc4WEpFeGV3NkdHTjdSS2pLcmxvSlpuL0tnaEJWNVhWYmpm?=
 =?utf-8?B?NVRNbG5GcjhaNllVQ3REU05zRGxEaFNRVUNoODNGVjgwWVpDaDJDL3FrR3ZC?=
 =?utf-8?B?R1l5SlJvNUlnN0xpYS96Q1dkUjN1MjdBbk5rSk53M2ptdlFDcTVETFAySnJL?=
 =?utf-8?B?U3FIWlE3cEEwb2JWOXVnZ1M2WDBXZEZIOWhOWGtKZEc0VzNGZTU1RHhHQ0xU?=
 =?utf-8?B?L3djWndMUzA3bXBldzNqN3lVcmRKTXF3eTkvenkzK0N0dVhmd0NiVmdDeWJh?=
 =?utf-8?B?V1B6TlhrbEZoZG5BbmttV215TEF3RU5HRUlOUnp5NnRoYTRmYld4dDdURjBz?=
 =?utf-8?B?NEc2RlY2V1daZkRid2orQWhLQklvdm1TVDhTQXQ3N3g3aG1qUUZ4MlFuc2M4?=
 =?utf-8?B?SWJtb0Y4NFA2SzZxSC9WWkZCT2J6RUNkVk9IZWY4M3dPTjVGVnZvd2M5VC93?=
 =?utf-8?B?c0tFQkkzL1BEakFrMlZkcVNZMGVpdXgwSjJwYTZSdGdQcWlUZ1luYnoyVnA5?=
 =?utf-8?B?Rng0Z0dWdndrNkIzcmdic0tuQmUvazZ0dTlDWGpOaUdsbnRGZmxNbXZzanNY?=
 =?utf-8?B?c0I2eDkwS0orc0VmdEpoUkM2emNTTEVCWXpibEhkNi8wQWF2Q1ExVHNaRU5z?=
 =?utf-8?B?cCt4MURBNEc4dXNDQ2pZSkZFL2wwNlRQVk53elI3cGlKc01FV09KdkVtd0xI?=
 =?utf-8?B?SlpjNS90RGtuOXVGS1BJZnI5NVJaUmprQ0t4bEExSWpzTXF1a0wvbW9Ud2tT?=
 =?utf-8?B?clo2NGViOWJ4UVMvSGcyWi8vdjU4VFBxMU0ydXN2MjFZVFAvOXdVV0hkMmdv?=
 =?utf-8?B?MTRqN1cwZEhmTlFVTXdPdXljc05RWUpZN1dkS21VTG12ZG11amFIQkdGSVpG?=
 =?utf-8?B?ZGE5N0Q5UUFlbDJ6ZDJ2YmZHSVRNSlgwaHZ5cjIyUU1yenZaeGkyRUc0TURN?=
 =?utf-8?B?NWMwZWdoRWtjTVJTbkVDK2phSjM2K3RpRnd3VVYvdmtWOVRuSkxuTXZKcjg3?=
 =?utf-8?B?eitEc1F4Z2FINGJEeW5JQ2ZvcmNqaVBXeHN0SmtTVzRmME1hWnhLNHc4Zktt?=
 =?utf-8?B?eUkzWGRQZi80eGFTaUxoWDFyMGQ1cUZQQ0Y0cklCbkJHanQreUp5YjVWL3Nn?=
 =?utf-8?B?ZzZKbDhtbWFiRythUlpjbURwN3hHZEhRRmljSWh2emlaaVl1YS94RmNQRkph?=
 =?utf-8?B?c2YzTW9xWVUzN2dTbGJQV2t0ZTZxWitvMHdiVllsRm1acmlMczRnSklmeEpZ?=
 =?utf-8?B?RzFFcTZIVHFtVkxxOG5aWGZTTGVaLzd0d0tmOU5iMXRHbXJqRWhaN0Z4SmlB?=
 =?utf-8?B?L0FEM1B5NGJVUXJNb2RuaFQzZVBaRkptQlZlN1duM0trc3dDZUxHRWpkc08v?=
 =?utf-8?B?OXNzbnpHdVV2Z1haY1ZWeWRCVmwwU0RoVlNDN1VnMlZuNkZwTk9qb2VPSXVh?=
 =?utf-8?B?eUlHRVM2VktBbnhVTGsrdzE0UXh5Rjl3SG4rcEZnYjhOK1BhQ2JLUUk5RFlz?=
 =?utf-8?B?clZ5ZmRWbDFNME5pQUpRVjlWNWtQT3pBYTNqa1NleHgrYnd0QW5nUXF3UWU5?=
 =?utf-8?B?Vlk2eDlMamUvbHdTU0xCOEFzSUNYRzJHbC9yQS9iYXdYU3FvUGhoK0Fjb1F1?=
 =?utf-8?B?b0hxTHFhZUtkcGltWGFXSjRGUHZ5SHJFeU1mNnFja3ZldGRMYXg5R1B2NHVM?=
 =?utf-8?B?ajFHWkNsWEZpc09kT1dWQVhIQnN2Mk9yTHliMWp1Y2tuSzZqZVFjdkpwU2ds?=
 =?utf-8?B?TmxvNmRnN0pVWHJ4TnN6bDFWOU9GSGxBeEVaZS9DdklWRkVXNVh2SW8yZ0tQ?=
 =?utf-8?B?SG5iQjZFOUpQOU9nOHRXNWFBV2VZKy84QzJFNWJYRUZ5K2ZhQVBOWFdzSFRp?=
 =?utf-8?B?TkVySzk3SGRhNTV3VVZRWnhVSFJDUmluYk14MTNGVWpYamZ1YlMzZzVidGZ0?=
 =?utf-8?B?NnB5cnFKNVJVN0Q4QWRtN1pTNG5DcHFabXlPTDlLaHB3T25FaHhMYTFFRmFO?=
 =?utf-8?B?RkFacGtHcU51OFAzdGtFZUlmM2x0RUxsaXBuRlFrSkxjY3dYN05KVFhOc1RJ?=
 =?utf-8?B?SEd4c1A4QTdPYUp6cnVhZ3ZMZXE5cWhVVEhaR1pXMktqMDNGM3k5WXBmRXRy?=
 =?utf-8?Q?cgYr4CBKWSPaPHX504?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d6ee47d-c17d-423a-8eb3-08df50476220
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 07:39:23.0677
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o3uevxIOkXSTrm+dOb3TAhXxjKZ0g9ZQDvyJtwHOLdAtFzw9L4F75MDNcujTPAybA/vTc6+t2V1E1u5hMlWsjw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8914

On 25/11/26 19:37, Aneesh Kumar K.V wrote:
> Alexey Kardashevskiy <aik@amd.com> writes:
> 
>> On 23/11/26 19:33, Aneesh Kumar K.V (Arm) wrote:
>>> A successful connect does not necessarily complete the checks and setup
>>> needed to assign a device to a confidential guest. Authentication and
>>> userspace evidence acceptance may still be required.
>>>
>>> Add pci_tsm_pf0::ready and pci_tsm_set_ready(). While ready is false,
>>> pci_tsm_context_get() returns -EACCES, preventing TSM virtual device
>>> (vDEVICE) allocation.
>>>
>>> Initialize ready to true to preserve existing TSM driver behavior. A
>>> follow-up CCA patch will clear ready during connect and set it after
>>> evidence-accept completes the required device setup.
>>
>>
>> If the host is not yet happy with the device, it can simply not pass
>> it through to a VM, what is the value of doing this blocking in the
>> kernel? I'd drop this one. Thanks,
>>
>>
> 
> 
> That is what this patch does. If IDE setup is not complete but the
> device already has tsm0 attached and connected, pci_tsm_context_get()
> returns an error from cca_vdevice_init(), preventing the device from
> being assigned to the VM.
> 
> static int cca_vdevice_init(struct iommufd_vdevice *vdev)
> {
> .......
> 	ret = pci_tsm_context_get(pdev, viommu_tsm_dev);
> 	if (ret) {
> 		if (ret == -EOPNOTSUPP)
> 			return 0;
> 
> 		return ret;
> 	}
> }
> 
> int pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
> {
> 	down_read(&pci_tsm_rwsem);
>   ....
> 	pf0 = to_pci_tsm_pf0(pdev->tsm);
>   	mutex_lock(&pf0->lock);
> 	if (!pf0->ready) {


In addition to spdm-authenticate (which I understand), this pf0->ready is also going to make it compulsory ("follow-up CCA patch will clear ready during connect") to do evidence-accept which is not required for pass through. It is a couple of ctlvctl calls but what is the use for that on the (ARM?) host. Thanks,



> 		rc = -EACCES;
> 		goto out_unlock_mutex;
> 	}
> 
> }
> 
> -aneesh

-- 
Alexey

