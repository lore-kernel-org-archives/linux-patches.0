Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797226718;
	b=SjwskmI4eixl97m24Y6huu4IzId+KZanVSqjlmDtMucb3d2xxvPdUgdJ40qrJMufgiKI
	 kVe+bnM18iCe5tofjAqIXByF9nOMx8DSMvPBhPw/Jmffd5UBuhbVhjOpthG2Xv7Zd6FPB
	 hoc6gIBUJ65lGLy1XAGCuka3+Ck7gM9E/vszxyGUpDOAq3vWT97Z/EZocYyW+ml3pYwYE
	 ZBXtm9ka51yhRgGO7DX+kEn4eGzW+i9fmPF0iljp0lXquRkTdiotXXL356Bdax/h0vODT
	 M+6mccbcjCfaysrCaFdRXGX9EeDv4A+/E6vZI8V0OP9ZNhrEtQs1PoRzQGIpUEnb4nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226718;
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
	bh=uZCurrXQzTmiEiYJIjYhpXSaQEyIUwXIuav0kutNujg=;
	b=DnOdtIwQR/ZKwCNjo1nDigf9dEr/P8JgTQ9jkxXdq48yCkElHPtIorlCBxWUMMYeqOYD
	 WOV7Cj1eKARqSl1Qnm0zI2pCHpCvaiLBhWd9yiWZrU6lCVS+0vR33U8PboyckQzdKLdom
	 cTaOjw+spkOmGjvdkXK+Dbi/Iw8U03XnrL6/kr/+n25KRN3ePg6VVmYgfJBfGi73NP9iK
	 uedfy/YsrVYElkfEr4YCzdcNxzIUHT9Qku5RJj7331MvA+1p3rAIpuwxdA8RweCLzPKA/
	 caBBam0BNdXO0NIvdHgNOgFOY/05Ysl1QD4K+m8pRNlf7D0M/fFomAIxEa5vrbvzdxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bhHfWFQz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.48
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011048.outbound.protection.outlook.com [40.93.194.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFAE5606A327;
	Mon, 14 Dec 2026 05:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFAE5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bhHfWFQz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UC8LCh8SL9kcyJgNJggTqrglAPPFrbRvUU9QEbYOBIKYP6T+MpHtbRx1itTlvsAbJ3DqLKTdL1yOIDn03UsBER70lo/pOQN9hfLsa5QmHG16RiftiO6lj2Whmuh4Qfrb1xq0XQWpUd2dWBuWIa7yS1LZMbJn5BvOKWjGQB+rU2EFbJgvZJ57kl/uumQKkgqEUqcKon1zy7b9mfTe7NTE8XNn5tf1SDDBabdHEp+SRHK/lbR6a1jc6FdohSx8EJhBEOmAIaA4I7hhnHUMRLMTCTxQlO2Boi13zvx74Wkght6r2gK1FqwhkqcNCJG5v/4wpC+zZwLs9IRpvQMgie5XhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uZCurrXQzTmiEiYJIjYhpXSaQEyIUwXIuav0kutNujg=;
 b=ibg94Gu/tw9WMHTdQ9RcLZ2GNsiAzn6dDLp0dSGSP9+28VfKO9NT0PCX4ek8V8AYz9EVZTwaF5F6e5sFOHtZPRoG/VoBrTchru0aucreWp0Zk+P8tR8x6Lpj24O4bAqIu1jHjRKteYOkCYLfsxYSREOyNo3qU0uHohQNp8fq+ifAeYH2lCDnLa+NASfVkzA8BYJ1mIE4WJKTTAEHKLhfCigY78bSM9C6nzVNtOWavtwa5Qf4PAvPAHGLDr4ZoCLEH42e5nK6Hl2CuyEaTSkNH4b5PCoR0oRonswXKvP39Kh/Ordpx/CRVlE2Jn0mz5xUin/aWd1cZfC+BTqAzA0Asw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uZCurrXQzTmiEiYJIjYhpXSaQEyIUwXIuav0kutNujg=;
 b=bhHfWFQzQvpw+w9KYms7fwwOWsxaNUhlswnb+prjTgRPpdgZCGONbFVVBAzYzj//eAun4aYTZgQ6alttqwZ3H4+Uqs7OA5pwMfrQX/MN7Tv4uuCjLpN0CxRH4flAv4cyQ6OhO3MQeWI9ZoNAJCkFea4opb5dO2mSe9lGW2yGY8Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by CH1PPFDAD84AB72.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::627) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 05:38:33 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 05:38:33 +0000
Message-ID: <d3e6a6b0-1aa1-46a4-bf7e-d46d6e8a3d47@amd.com>
Date: Mon, 14 Dec 2026 16:38:21 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 06/18] iommufd/device: Associate KVM file pointer with
 iommufd_device
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
Cc: Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, Kevin Tian <kevin.tian@intel.com>,
 Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
 Nicolin Chen <nicolinc@nvidia.com>, Robin Murphy <robin.murphy@arm.com>,
 Samuel Ortiz <sameo@rivosinc.com>,
 Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
 Steven Price <steven.price@arm.com>,
 Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>,
 Thierry Reding <thierry.reding@kernel.org>,
 Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
 Xu Yilun <yilun.xu@linux.intel.com>, Ashish Kalra <ashish.kalra@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 Jonathan Cameron <jonathan.cameron@huawei.com>,
 Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
 iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
 patches@lists.linux.dev, Jason Gunthorpe <jgg@nvidia.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-7-aneesh.kumar@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261125081121.379481-7-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY8P300CA0013.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:29d::6) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|CH1PPFDAD84AB72:EE_
X-MS-Office365-Filtering-Correlation-Id: 86d11161-65c4-4cc8-50f5-08df59a47ddb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|366016|23010399003|11063799006|56012099006|4143699003|3023799007|18002099003|22082099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261021135927099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	sPfkCCEZ3YBd3N5r61PJR7NYbfmcD20uycDI50buLlYFJVQVL+rmCwVskO3jLLpE2N9zRVZjM0mGls8JvMOG7OB//ZpH96zbEq9bhhgX1Cad0jHwS8dpE+3Zs9r5NiY1lX08bMlKwgVIzs0BqekueM1tTqqzflcyH8CbK6D8l+LEiJMPUTXoUg7/0lW6Clfi8jU2QYZYDWR4z21bwBxZKtCJwAQMY4q62W7Se1EvuL/UShk0rNPbZshiBM8ZZC92jstuh47Y/zJHDRpUtZu/AOB70ra8ccevrAZAycXwgHn2CC4PKs3HRc0fsEaPvvWFXv8MfKT9xsCS+LWgH/sZ/8eLWQBE8WmVKWC9QzGdX5AGnCtP82RXGlJd/RZyy1DFA/yjkhZL+GX/U26gBEdFy0NfaUKPgerFmjML+3H4j9EZdzJiy3HtVbbxNBaJBntg6BJNszwJArJ2oF9+kly/6E3zUXXaAq3L6XlEf9r4PNcBREXcqBQ6xvcYvmw1Uy7GNCSB+z5Hq1AVSI/3IfkLpU4hGv0VKzryqj83FxKeJJwrF3Ay0dfu8JJX9PwnZYaNCo7NK4VDMVMcPOpje/4e8f09eofpmqJQcVSn11I3uShr021JESqNU03aqGg7IObED0nF/HtnXTww7tpPx3ubQgkd8esOYHONg/V5xTcSeeA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(23010399003)(11063799006)(56012099006)(4143699003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021135927099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UDlkZEYwenA3VEtYTFh1ZjBYc2RsMm5TREJadTZob1FJVWNWd1ppcCt4S001?=
 =?utf-8?B?cXdOczNJYmJncGNkU3YvdjZGNDdHejlsSjJkRG1QaGdibXFHb2tUa25GUXVW?=
 =?utf-8?B?UkJOcG5PTHp2L2hleHBBY3dKVXZqYzhKTmljTTlFeTVMVmFZK0p5dFpnQVU2?=
 =?utf-8?B?cXRRQ0Qrc0xOb0pMdk5TdlRQbVNjNlZtZjFZTERTcUVyczM4OERQbGpydEQw?=
 =?utf-8?B?WnhiY0ZwZEpoT2UxblJrR3lFT2RNUVkyNTBBd1hDNzk0bk9tRnlqb1lUSDlH?=
 =?utf-8?B?dnVPU1RSQVVUSFlqbVdiWE5UMGRkbVpaV0FmVzlsTDl5MTc0Qms0QmhzSnlK?=
 =?utf-8?B?cVNlSDVhaVJzcUlmemljR0ZvK3RjcUNOSVN4MHQwZ1A1czBjZzNRVnBzWG83?=
 =?utf-8?B?RFpBT1ZTdXZ6RUF0L1RMTnJTUlZ1YnNEampBS1l0SWdyR0RCbTRYWDR0Q25w?=
 =?utf-8?B?cmQxVnlMeis5N0N5QTZvdC8zRUFqd0lQdkdsR3ZHVjkwWEhBU3ZiRGdpVnNr?=
 =?utf-8?B?bURuRmxIZHV5S0ppcDVIY3ZTeUhLSUxlV2s0ejlFVExFck5yVi9Hb1Y5TXFR?=
 =?utf-8?B?dCtqMndqTDBobWFmYUdVVkppR2FIRGpNQVpuNkYwaEFFd2F0enJJVGJlNmsx?=
 =?utf-8?B?bVdPWG1rZysyaERPcGVtNGMzWGxoeTNoZ21aNVZYZW5hZVdrTXdDNUNjaWl1?=
 =?utf-8?B?OG90WlluV1dObzBybFNZaGN3eG93REFwNE9PQnBVTkVOQ21xc0NLWS95M3RX?=
 =?utf-8?B?eC9CUWRJdzhBVUFBUUlGNnMrSDg3SzJpbW5hWTR6SWM4Z0szYzY5Q3NwT3da?=
 =?utf-8?B?VUdRQUZGenhQMndkNXlidmpEQmNDV01xeVZyL0cxUzRDeGJIaDhEVjVvd1BF?=
 =?utf-8?B?YVRJbWE5dkoyUHloTlcyamQ0MTNUYXhoaEl0WkFjemo4dUQyU3BhRHVYQkVt?=
 =?utf-8?B?UzdLSUJxQXlSYXNaMmtvM1lnNVVvMit6Y1hZRkt6d0lmVnRuMmd1WmE1V0t4?=
 =?utf-8?B?MzlabTg0cGdZOUFZbzdScnlzZDMxU1o1SklEaGJMUDFUd1lXVDI0N21qWUlK?=
 =?utf-8?B?Yzh1ajdqMGQ0c1A3UksxUFFlZVdkajBFb2IxU3N1RjRmYUw4VTFFemJVa0NQ?=
 =?utf-8?B?WUdFZk5zLzh4Z2dDLzNCQ0l4cnlKUk51QnJwcG05YUN4WXJVazU0cUpiV3VN?=
 =?utf-8?B?VDYvYkxZZGtBTW5qK3VsaEhabEZmY3dNS0w2amRzamllSVRiSzM0RW9iRWxp?=
 =?utf-8?B?RnhnUUFZSHp2UWhnTjAxNi8wbTlBZ1pOQTdoaEFKa08vQXRIcG5ITVN0K1lw?=
 =?utf-8?B?RHBUS09vYXd0UVpJaXgvT0EwNmtuQmRsTSt5OFgzWUZab3VRbml0dm53NmE0?=
 =?utf-8?B?cVNSeUFWLzBtdVFvbytjYlFnT3MvUjVuZDFPTjlYdzBiYTMxZTZnSDYvcTZ4?=
 =?utf-8?B?aitBZG5BZFRpbVF6NnpGRlhEK2w1dGxSU3VhaXQ5TFBiZ1FFbGIzNGgvcnJt?=
 =?utf-8?B?K21Ta0tEOXk4U1FrcnpMbWJPWUNnMndRbVc0TWplQU1oNnBZbXg3NnpOVXFY?=
 =?utf-8?B?ZWJWZHNtay9wd0Z4ekVpa0tPRlRTYmZzeXZCb0sxdjhOVW1ZcUVwZHZxczdi?=
 =?utf-8?B?VEJyUk5sL1pkNVI2REFBUUNRRHRRNGdDdFZWWU50Rlp0eTdOcDlQN2V3eG1h?=
 =?utf-8?B?SG9YQlpQWWMvc0Zrc2dRbzFoVlljcndyUmN3M211NnBpMGZBZnhRUFhWVHhB?=
 =?utf-8?B?Z1A5VnEzNk41Wis4S2NzVkhvMlIzOEhOaEQ2b2RXTVZiN2JpdlRwOHhuckdw?=
 =?utf-8?B?amY0K2ltT2pOL1ZvVVEyZDNaZ2RIa21Ebnl4SjJWcXBNU0tjS2JHWmI5eXk0?=
 =?utf-8?B?UmRHTDRQK2hQU1dTbWNPQVJuWXlrR2tuRE90OG5TSGxDYTk2bmZmaTJHQmNG?=
 =?utf-8?B?Qm9ic0hxNEVIYkxTeTFUN3A3SWU1YWpOK1g1cmRnelpoWFE5dnN4NUlySyts?=
 =?utf-8?B?L0NRbnZma3ZFaUd5N2pnRk40OWtFb1hBZW1rUVRZWlRJaVZBamJHOXY4MEpJ?=
 =?utf-8?B?cURXTXRXUDlmYVZ0bVpYNzE1MXJMeGdqZEo5cU9lb25UTm9KZjd3WlB4NURH?=
 =?utf-8?B?VDVBU3hxbkFrWHhWYktHcEFUK2crSXpaVms2REpTc00wUWJPQkVSWmswU3VQ?=
 =?utf-8?B?RGxqTUY2YTJaUHNySDhlUk1DcmdWVVVvbHA2VTNHQnFManpHcWxma0kvRHE5?=
 =?utf-8?B?SVR2cGZCeHFzNUZVZnNIWXQ0RCtzUnU5b3ZzcFVuRmR1Znl6aU9ITGlsbU5I?=
 =?utf-8?B?MkhXempCczJ3ajd1eTIvdWRRZDBJcmxqWEtQS09xVHZwaGxJMUR1UT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 86d11161-65c4-4cc8-50f5-08df59a47ddb
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 05:38:33.3669
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H3gQK6ha97OEnq6nsPWX+XJke/vWs5ShdrmSu84uMVYqq6vBspIMJDcuwQkvTqWg8N3tOYFVLVJwVbh3bULUew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPFDAD84AB72

On 25/11/26 19:11, Aneesh Kumar K.V (Arm) wrote:
> From: Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>
> 
> TSM vDevice support needs access to the KVM associated with a VFIO device
> after the device has been bound to iommufd.
> 
> Extend iommufd_device_bind() to accept the device's KVM file and store it
> in the iommufd_device. The KVM file reference is owned by VFIO and is
> already held for the duration of the device open path.
> 
> Reviewed-by: Kevin Tian <kevin.tian@intel.com>
> Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
> Signed-off-by: Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>
> [nicolinc: fix build error in iommufd_test_mock_domain()]
> Signed-off-by: Nicolin Chen <nicolinc@nvidia.com>
> [aneesh.kumar: Switch to use kvm_file]
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Kevin Tian <kevin.tian@intel.com>
> Cc: Joerg Roedel <joro@8bytes.org>
> Cc: Will Deacon <will@kernel.org>
> Cc: Robin Murphy <robin.murphy@arm.com>
> Cc: Alex Williamson <alex@shazbot.org>
> Cc: iommu@lists.linux.dev
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>   drivers/iommu/iommufd/device.c          | 7 ++++++-
>   drivers/iommu/iommufd/iommufd_private.h | 2 ++
>   drivers/iommu/iommufd/selftest.c        | 2 +-
>   drivers/vfio/iommufd.c                  | 3 ++-
>   include/linux/iommufd.h                 | 4 +++-
>   5 files changed, 14 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/iommu/iommufd/device.c b/drivers/iommu/iommufd/device.c
> index 1b0bdf57ac8a..935f42616a65 100644
> --- a/drivers/iommu/iommufd/device.c
> +++ b/drivers/iommu/iommufd/device.c
> @@ -295,6 +295,7 @@ static int iommufd_bind_noiommu(struct iommufd_device *idev)
>    * iommufd_device_bind - Bind a physical device to an iommu fd
>    * @ictx: iommufd file descriptor
>    * @dev: Pointer to a physical device struct
> + * @kvm_file: VM file if device belongs to a KVM VM
>    * @id: Output ID number to return to userspace for this device
>    *
>    * A successful bind establishes an ownership over the device and returns
> @@ -308,7 +309,9 @@ static int iommufd_bind_noiommu(struct iommufd_device *idev)
>    * The caller must undo this with iommufd_device_unbind()
>    */
>   struct iommufd_device *iommufd_device_bind(struct iommufd_ctx *ictx,
> -					   struct device *dev, u32 *id)
> +					   struct device *dev,
> +					   struct file *kvm_file,
> +					   u32 *id)
>   {
>   	struct iommufd_device *idev;
>   	int rc;
> @@ -319,6 +322,8 @@ struct iommufd_device *iommufd_device_bind(struct iommufd_ctx *ictx,
>   
>   	idev->ictx = ictx;
>   	idev->dev = dev;
> +	/* VFIO holds the file reference while the device is open. */


This seems to be tue but annoying - here whether kvm_file!=NULL or not depends entirely on the userspace (QEMU) which must call KVM_DEV_VFIO_FILE_ADD and VFIO_DEVICE_BIND_IOMMUFD and if it does not... things will keep working until something requires KVM in IOMMUFD and fails in rather weird way. Or it is totally okay?

Anyway, for the patch itself

Tested-by: Alexey Kardashevskiy <aik@amd.com>
Reviewed-by: Alexey Kardashevskiy <aik@amd.com>


> +	idev->kvm_file = kvm_file;
>   
>   	if (!iommufd_device_is_noiommu(idev))
>   		rc = iommufd_bind_iommu(idev);
> diff --git a/drivers/iommu/iommufd/iommufd_private.h b/drivers/iommu/iommufd/iommufd_private.h
> index eb2e85b27e42..25236caf554a 100644
> --- a/drivers/iommu/iommufd/iommufd_private.h
> +++ b/drivers/iommu/iommufd/iommufd_private.h
> @@ -509,6 +509,8 @@ struct iommufd_device {
>   	struct list_head group_item;
>   	/* always the physical device */
>   	struct device *dev;
> +	/* VM file if available */
> +	struct file *kvm_file;
>   	bool enforce_cache_coherency;
>   	struct iommufd_vdevice *vdev;
>   	bool destroying;
> diff --git a/drivers/iommu/iommufd/selftest.c b/drivers/iommu/iommufd/selftest.c
> index 25387969ab75..b17cca7096b6 100644
> --- a/drivers/iommu/iommufd/selftest.c
> +++ b/drivers/iommu/iommufd/selftest.c
> @@ -1071,7 +1071,7 @@ static int iommufd_test_mock_domain(struct iommufd_ucmd *ucmd,
>   		goto out_sobj;
>   	}
>   
> -	idev = iommufd_device_bind(ucmd->ictx, &sobj->idev.mock_dev->dev,
> +	idev = iommufd_device_bind(ucmd->ictx, &sobj->idev.mock_dev->dev, NULL,
>   				   &idev_id);
>   	if (IS_ERR(idev)) {
>   		rc = PTR_ERR(idev);
> diff --git a/drivers/vfio/iommufd.c b/drivers/vfio/iommufd.c
> index e9893d34d07b..3beb1b1bae36 100644
> --- a/drivers/vfio/iommufd.c
> +++ b/drivers/vfio/iommufd.c
> @@ -123,7 +123,8 @@ int vfio_iommufd_physical_bind(struct vfio_device *vdev,
>   {
>   	struct iommufd_device *idev;
>   
> -	idev = iommufd_device_bind(ictx, vdev->dev, out_device_id);
> +	idev = iommufd_device_bind(ictx, vdev->dev, vdev->kvm,
> +				   out_device_id);
>   	if (IS_ERR(idev))
>   		return PTR_ERR(idev);
>   	vdev->iommufd_device = idev;
> diff --git a/include/linux/iommufd.h b/include/linux/iommufd.h
> index 3087f5b2def8..b03ce0187454 100644
> --- a/include/linux/iommufd.h
> +++ b/include/linux/iommufd.h
> @@ -59,7 +59,9 @@ struct iommufd_object {
>   };
>   
>   struct iommufd_device *iommufd_device_bind(struct iommufd_ctx *ictx,
> -					   struct device *dev, u32 *id);
> +					   struct device *dev,
> +					   struct file *kvm_file,
> +					   u32 *id);
>   void iommufd_device_unbind(struct iommufd_device *idev);
>   
>   int iommufd_device_attach(struct iommufd_device *idev, ioasid_t pasid,

-- 
Alexey

