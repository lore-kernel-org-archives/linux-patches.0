Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796139986;
	b=mVZeUmBL9nH/CSh/otYjnvR4BuXU6/vKd2WT006C5Gnm07KqgjzDETy7aMnAwXU7V5KV
	 p9BXREKAQEeZTLPByBcA+AZgOvSZIj7BdpqvSdFAWs4tKyWLHT2UbMqGHZ3/PgqJcmqkf
	 vSIxXK3ZiYBxjtyJWqGUtdbuouQrEwolRzKJKYdbwVFz7RwMiS8NI5ILqwqa3ZJTyvNyq
	 mHQXz09gJz9ptZQoHsXM/OcJ2BgPt8HYwpTX7n0tWVxbJ9RvYC7gvoXJJ2T/vlPlI0SY2
	 zQ8SHgfhSegPOzfRMC5V284QURhktgO9eRaBtFLawUN5S3j8p8FSG5Y3cd1UnJsXGrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139986;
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
	bh=iKXOBNKMGlM2SNsu54W8igoNTx3/ubPrvNEpSklU+1w=;
	b=HKjoX3PANKLO9X1WGZasnDHyv/9e4bUS65TB6UHdH03PGtCaFVbT9mTwfs6BelPzexmR
	 /WtBNPUYWtW+fJzdHhozE3bUVLCSmtPKnAlI+eirxQrOCT+uc5m0vlJA9GMqKjOhxqpM0
	 b3ECGKGY3z37Eo1zbaUFrWUCvk41/x+G4j8+94xSXywIywPuPvqQybO6zOcHLVE2SUMJY
	 D07ojhloTKUZplVWgZdA+pltK3U9FjrPWcdfapfbsPFthvBWIaTXJJkOehv0Eb7mT816G
	 rnR/wbCZC4LR3ti+ivMq7OpS2L77SeTjF0Fv8E8C4o5gFAkIS+bKvEbBf0K1U+/tgrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hOsq8vaL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.54
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010054.outbound.protection.outlook.com [40.93.198.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49BC606A330;
	Tue,  1 Dec 2026 15:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C49BC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hOsq8vaL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Br0Ani0e6EEICS57IoYxPv6uIM+cRY0g7zrCS9pJzyJR3/Jv6esyPqzhAchBifIH9u8khwH2H+kzYdkBrOlrAxysNC9rR6prCCeUFf71q/tXIzJ8qKFRHuh2I/sXAJfVB3Gnk1aSYPqk92m6B4ZL/4OJnew0oj5U8OB8+G8HIYSuAIfF3lBnvKYEWDdTkIYzcsaM5RF8L25bK1bKMs0YhnlyGTb7JRI7Fsp1bkK+6bZnVkl/orQmDa2Qr0qDwfJpolPwwq+VQoVIFpx1WIgZ2ajuGhrIsY5bcUM0itOgcid82LKt2kuIgyjJnUfx6QirFs4IC16PNig2JDnxNRaAiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iKXOBNKMGlM2SNsu54W8igoNTx3/ubPrvNEpSklU+1w=;
 b=gn/bM+eT0M9ExyLia9njy4Lu2RDqnzX664PERMuxrKceXWWlv2Hxyk72Ots2YVsOOAk1SLGAlzl98Oa4v1CIDdiGPth1KXaf5bf6WINiUdsZh98Xyfdv6kWgpaiz3wktH994a8rr4ifGvygzeEB4cRIiPrnRijejfp2+m/FA2IPu8WScV4zcUuFb+zsGn95iPk7KaVRbeOxnMa4oZW/sL/6dwg2FUV13lYxuBPJHGSoZtivxiOf1ex/b5MUeMaE07hKoB7W6zws5HZnB08lMKdtfEcuLmxg5S3z3R1GMCbHxvc2SmpgxYzLY0YrkVKr3nRgPQBX25tgu0Ik4UkHlxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iKXOBNKMGlM2SNsu54W8igoNTx3/ubPrvNEpSklU+1w=;
 b=hOsq8vaLl0OE8CTq1ee0jcIBFgoyXKv34m6KymGIcGMYrlbGqR1IIODkTMQF57W+pxygcvgfSkiG8dM9UIsnEK9YymxBiBNB3qxjo3locWELV0Mr/TxVr/mMAP9Mz5FZQgjoiI0FPkDhzQwcl1hp0KAzAi5JzQQVqT0M/1mRrCc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 by CY8PR12MB8411.namprd12.prod.outlook.com (2603:10b6:930:6e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 15:46:22 +0000
Received: from SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46]) by SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:46:22 +0000
Message-ID: <b319c17c-e439-4eb5-a3ba-caef5f7b5c04@amd.com>
Date: Tue, 1 Dec 2026 09:46:18 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH tsm 4/4] attestation: Move AMD SEV Guest tsm_report driver
To: Jason Gunthorpe <jgg@nvidia.com>, Borislav Petkov <bp@alien8.de>
Cc: Michael Roth <michael.roth@amd.com>, Alexey Kardashevskiy <aik@amd.com>,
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
Content-Language: en-US
From: Tom Lendacky <thomas.lendacky@amd.com>
Autocrypt: addr=thomas.lendacky@amd.com; keydata=
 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
 WiyqywZI5g==
In-Reply-To: <20261201130704.GE114472@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DS1P222CA0004.NAMP222.PROD.OUTLOOK.COM (2603:10b6:8:454::6)
 To SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8131:EE_|CY8PR12MB8411:EE_
X-MS-Office365-Filtering-Correlation-Id: bdf95b3e-e9f9-45a2-771d-08df4fc23f95
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|4143699003|18002099003|22082099003|56012099006|10067099003|11063799006|261021135927099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	gCKbKze50E7Cov/5dWLIjX46qvc0yr3C/peBEYljG8J7uIJtQFK0fmGFY+oGkutkSuuiCu21LITtlPd9q5sUWtrqqbjrzp65VEPzVXUZmRjUeyzlkEnxj/kWr9c/a9KC4bIZscoxP1qjhCUt7TJgdB6aUO2Z8/i05EGA48HhdwhXUm2CGAVWxO1XwcbgnKWflyr7rH3jI1dSX1xzQ1xyElotoI+QVfzJUgzq6ruh2PB6TbJgvULuAEeoolTfN5pfgpbckhWHeyicafm76u7ndoqQ7MxMjBqZXrgEhk9WWXTRzD1Vx3QiXWVOhQREzS73FBwxVWZXQ4k6lJxY+UlR5lt3qzmxhe3X5fb2NxcId1CRiTMm4dgFJvklenQTyQMOAZqbbvL0d8XNmjXuiWKHi7C8JjpTWg9dN9QpCgmz3HRkGAZl2Jqssk29ZM98vSMlGwSmgHXkgBEY3xeyORzFgbRpNndLbVbnwQlnLvXfRB/+E94GIf+hr9oEcH1Ynll8+2EuJw7G/prfihUPPv7Qkowv2XeG0Esm6P7s8rkBWPnwJdb7e7/FjYI+LjqRRiAm+fgpsDNSdpr2vDDyS9lF4M7cUeQxnOB2sW1MW6H3Zloi4IdqrTxHPTeuuS/dNwAn6fP3vwzwU7NrefLLg3Ioel+a1iENp6RpFg5s5jzB2do=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8131.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(11063799006)(261021135927099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TzVQYXFEYkV4NDdiaVBIU0JsNnp4c3pobXZCYUszZzVGdnhyZ2NpU0t5YWlD?=
 =?utf-8?B?VmFsWWh0NjV4TngxSjZrNTNNeldQTGdVMnQ0MFpFbXl4V0c3b1pnWGdNSHU1?=
 =?utf-8?B?Z1NMRmVRZXNOdUdrMWNFWGtRci91SzZPei9DWDZocUxYZGFFWi93UVRlUGhl?=
 =?utf-8?B?OG1oQy9sRmk3Z0dFOEpjdlU1T09CbFNqWnBLZFdtalpXODVrT0piaDEwL1k2?=
 =?utf-8?B?TkhxN3Q5ZWpoNU1XMmFxUEdhM2lpVXRCSThaeVMzZnM4ZFl1Y2o1TGZ1bncx?=
 =?utf-8?B?TzYrRlJyZzNwR2diVmlCMjhTeERFaWRacVdWN1ZJU2FGeWpRTVR1WThkaU9O?=
 =?utf-8?B?aEc0Zjc2c01XSHBQQzQwMnNhVFM2Z1F3R3BJYnhoRVA5V0RERTJiSlNYRDdm?=
 =?utf-8?B?Q01LUkNEOGxNTS8rYXNpbTJkMjZVOXcrbkJSODhMSVhFRFVPd3dMNzl2dllY?=
 =?utf-8?B?NGVKKzNtK3BoMXk5cFcrQTVoK3M2Qzd2NkFoSnkxcUg5TFlRS2JtYUUweHA4?=
 =?utf-8?B?cEMzRE9RUmRqeTdLZTJEVGg5V08wZXNGOTl0ZjdzUHJSTHBQRldpOW8yUVVx?=
 =?utf-8?B?MWZoOW9yeUEwSE1GTExlY0kzK2hraldtNmRTcklUMjM3cWMwQko3K3VBalhT?=
 =?utf-8?B?blFra0dDb0U5Um01bFNzR2k0NEhFU1FRSGl6Y21RN0ZMN3BIbEh5d1hmWE9V?=
 =?utf-8?B?MXlqUDIvQlJyZGtLcEJ4ZUJJU3ZvQ2ovZTdQQlBpRGdYa0wyc0lFeVZLSlc4?=
 =?utf-8?B?QTE0SFZ4Y25QcFJ0YTkrbjA5bDlZeVZEbHZUWVlQWjNIOHJTVGs4Tlhjb3ZY?=
 =?utf-8?B?WVQzekdPRURTUU5HTTlVeC9TQkFrUHhrUVpxMDRjQlQzUHFwZGdIT2liK3lX?=
 =?utf-8?B?bysveUdNYXRLMzZNMnE4TDNMSU9kclZ3bncyWGpWeHI0K2x6c3g3TS9VZWpK?=
 =?utf-8?B?dkQ4WW9RNVFxTlhjdE83Q0RxU2pxcDR2WTFxSUVLR1BEWEZXVG9CUHRVbmZP?=
 =?utf-8?B?WnBwclRTcGNYUXdLYWJJdjlYMXNNM0crSlBPcWhGYlFNS0tCZVVwSnEwN04r?=
 =?utf-8?B?M2ZaRnVZUzFuUHBxWk9GWEd4ZFNRUitIZk82SGs4WmlHQ3ZMWkoySThhakRn?=
 =?utf-8?B?dkNKMm5xRDFkb2ExVzVoNXZlMjZvWGFhTHhUTTVRMndTTTlnYXNiaENTWnh4?=
 =?utf-8?B?RlZGYS9wZWFFUmZHWFFzbXJTTkZlMGpsbzJObFpqTmJ6UFlkeXpmOURxM2oz?=
 =?utf-8?B?TFlXSElKR25xdGlHa2R4SVRqdFNwS3hoY3N3MnFSbHJYRlNDT1c2VmllOVJy?=
 =?utf-8?B?b3dpaDNXajBYclBWbktVMVBpOVZhWDBrSkFYTncvZCs4Sms4alNRQlNUNWdm?=
 =?utf-8?B?ellWTnRFdm1wN2pBOHB2M2phUjZ4UU5WbklWUGNRb3lrQ3VrdHlqcm1Eell6?=
 =?utf-8?B?ODY2ZWMwTitRNzIrVE1lZ0czUUs2S3oyRE1GSFFhMkxMbFgxQU1VUTQ5SUlR?=
 =?utf-8?B?dTZKSUVQekNBV3BjaU1OYkc0bU82ZHdFZ1BwOGdJWG9WK3dONXpkeUxMRXlm?=
 =?utf-8?B?R3N0b1g3SWxndHZRREw1Qnd1TGJlaXZYV3AzSWswSDdNOXBLaDJNQkxzeDVu?=
 =?utf-8?B?bWkrV3ZQdEk5ZUNkYzFXZG1ERFI4c2RDcUdnNEIxOHphOG5ZU0I2Z1h3K3FY?=
 =?utf-8?B?blJOaWR4MW9iUHZZKzNFcXJtSHBwa2plVENNeHRtNnM0d0FWQnVmZWRIZkFM?=
 =?utf-8?B?Y0ZxZURQd3l2QnZBeU50dHFsVDI5VzhINVppL1hYdldRcXEwRittWkJobnJv?=
 =?utf-8?B?Z2xNcm9tL1NlRTVjRlJudVNqUGU1WGNwTFY0Sy91SUxicWVLcDlYRXhTVHFQ?=
 =?utf-8?B?a1l1ME01ZTQ5WldPaFk1anoyTThrZVBOL2tWaHdXU01IT0MyVHh3T3RzdHNs?=
 =?utf-8?B?RzdCbG05SU8xNm4zQnJHRVBzTE4rbi9wZVUvTjRiZm1KekVuaGI5RlJCS1dV?=
 =?utf-8?B?YXdYaFFJR2xKa1UvcGlCSDlUL2VtbEVRZlk0eTROSFhXTURreWsxU1Q4OVZm?=
 =?utf-8?B?Q0hFVmdWS2djSTZXS3ppMXYxZ05TTGJMSjBQeXlrYndmZ1k4VU4zVVdjWWJr?=
 =?utf-8?B?VG53NDM2dGE3R0Y0cFBOS3JFU2VzQjFOOGRGTFVDRzVwY01PdGw3dE8weG84?=
 =?utf-8?B?Z0krUE5xN04rSEJ5SlI3cHBWQTZGN0p1VjR6NDRFbm5IMU1jbXZQNXdlQ2tD?=
 =?utf-8?B?UCtIa2JaMWVZdjd0bFRmbWNwWnE1UnNZMFMrTERCUXYrZXZTcU9IQVIvYWJq?=
 =?utf-8?Q?R85K+iIKQoOr/BojHS?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bdf95b3e-e9f9-45a2-771d-08df4fc23f95
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8131.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:46:22.0903
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FkyDbEi/DwAibHlG/BSBedz/ChLS/RJA53H37SLhaf5C1iTnZTKyyFdOA5v/z3OdePyUHdtrmigI/0XPZPZjEA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8411

On 12/1/26 07:07, Jason Gunthorpe wrote:
> On Mon, Nov 30, 2026 at 07:05:53PM -0800, Borislav Petkov wrote:
>> On Mon, Nov 30, 2026 at 08:52:24PM -0400, Jason Gunthorpe wrote:
>>> sev-guest.c is the driver for the Root of Trust inside the PSP accessed
>>> by confidential VMs.
>>
>> "The driver provides userspace interface to communicate with the PSP to
>> request the attestation report and more."
>>
>> So "and more" is no more?
> 
> What do you mean? The weird misc device is still there, but other than
> the symmetric key derivation it is already all absorbed into
> tsm_report and should be obsoleted.
> 
> Is there some other "and more" I missed?

I'm about to submit a patch series to support the new SNP_GET_TPM_INFO
guest request, which would be obtained via the SEV guest driver. So, yes,
there is more.

Maybe just move the attestation support from the SEV guest driver into the
new file and make the SEV guest driver dependent on that code.

Thanks,
Tom

> 
> Jason
> 

