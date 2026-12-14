Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797219788;
	b=2iJHQfQrWX8/8PDXM8xpkVfeWoivIbjV4YAkXoKKggpQirGEiCQp+3JGTLmxZPwOvpHR
	 W/NI/Ywmxcj8/oT+Db7tkn9JOBhoUX1cAijSgedXWsIW9hZovA9GCslYTyADqyMvR9BvE
	 5tuseiC8z5zP0sDSmrDi5C9ez4BgQN2mDJoPmWbQiLpZJxcE2hEzYL8YFv+Isc1zjALrJ
	 qdax1RuXHiEAsiwTe352Up8h3yYJjHnuPAZVtiepAmcsLwlZBGbL9eyFstKvcBY58mww8
	 wEHhLb91l1SBUK9Vb5FWdyK6HqdX5sA2WPfjuR2L+cAAfg+OJbtRU1HgF6wOw8fHcNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219788;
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
	bh=hBH15FMeL25dWCme0n0xXBzkloC3/WyFdIZslT4ypXs=;
	b=WkHqQ++iqO4bC0w9XKF2cvMl99JKp2vbAuQYYhma83doOHVzZ9SUQn2P01l2bzymOdyl
	 1Rit0LJBd2gtQY1AC5AQYyGJ0LpOKeZO4hNS2ES7IsldLFlrVLlgN7rB8pwHmYKQFqyQ5
	 k8+LzqSS+PNq2RjHNn7VNNpoW0u11J/6eVVrWH821BZHsR5FELxnonZE/+XVNh/pfOMSd
	 BzycodUjtyx/45uZ4uGscA38t0eYcWiZXfmX3WnPYppbEaouN92A2dVHTWEM4mDzS4owA
	 GI+vAu3F44pQkdFgHPgIWwM8lec5H8wWhkoy8ggQe6yjP2HqfXX+7VKZP5u7RWMKtrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=M33yHJip;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.44
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011044.outbound.protection.outlook.com [52.101.52.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E18606A327;
	Mon, 14 Dec 2026 03:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E18606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=M33yHJip
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j3M2ubzKsyZZA78VfoHa1a+VQVpV6fdL7FNMDBxT//K+DPTqdIPrD2FIOHz5yplRIFTTrdosnFV0p7Fk+G6pIxya/k+96jg603SKi2wz+lp+jQEfPYAdyWmGYKa7fQn+XKBUrdDjmAdOxAmeMGremNrE1vPSYAI4GiaImUWfTfNR4unWh8aS+SBgT+SsCvqjoGNQQ45E58IuxxlG+VvJVQLO0kJLWYxBpEJ9XfaCCUnJ2uWF8s9Z/QWgh0A4oiQK0lHCa5P7Km51ijwFe9QvylnEDlUoIaLqcrTkmnYiCa1sAfXtDvhT34jFfVrdpsMHamVcWLu9O7Yxp7zbX+uQGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hBH15FMeL25dWCme0n0xXBzkloC3/WyFdIZslT4ypXs=;
 b=vVyjrrpsdZ8xHuM0JkgMMMOxWo6W/U70sV0QdGFFa2ey87WASw4vIpO6AF+RDwnNLx2pcgBoJH3zk9ClXPFOzcNvIOehohleLFMrT/HBo1vUMkywNHTEa2p3ITtgHRLeCtL4lJpRVO2ZnpWMzDeaVNFODNek6Ie2X+Wp4cI+lK1hEVic+RCg8HCG77Q7V8EtJro+Z/11iga+KfSCMA3e2JiVARUXKvi9cln/teWqoayAHMhCRcGblNn1U2CTC+ebXvlHH7SWNDhvvoFA8n1xqk+roWRM+26eBesBk0PnjBAH1QzwuRYrlqWYBbpOaWRpfgCFyYfaTIrX1qwkUI6Zxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hBH15FMeL25dWCme0n0xXBzkloC3/WyFdIZslT4ypXs=;
 b=M33yHJipTzNrx9LpsSeLWnz8saBPyqUQFrftmji7ugog1bchBHs/R+yHQ6pcjMxbu8AJtab+Wi36BMH7auHakrAyYTfUFh17Zlfl3GhlCKlMPBpJIJCd8HhD9NCGbqrlgXS9C4RsGzSZkV8RjhLJmO3EfeOj8WZHcsegi4M8uUY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by CH2PR12MB4200.namprd12.prod.outlook.com
 (2603:10b6:610:ac::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 14 Dec
 2026 03:43:03 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 03:43:03 +0000
Message-ID: <61fc06f0-9c33-4c4b-aa76-007ed0a8a1ba@amd.com>
Date: Mon, 14 Dec 2026 14:42:50 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 05/18] virt: coco: tsm: Register the TSM class before
 device drivers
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
 patches@lists.linux.dev
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-6-aneesh.kumar@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261125081121.379481-6-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0188.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:249::25) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|CH2PR12MB4200:EE_
X-MS-Office365-Filtering-Correlation-Id: 0532e7ef-7ad5-40a8-5070-08df59945b86
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|4143699003|11063799006|261021121427099003|261021123027099003|261009223027099003|261022075727099003|261022105027099003|18002099003|22082099003|56012099006|261026140227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	L3nqHEK4D6S4XHQgZ6zFXBdtboC2mEHdgqh1+JmGL30aIe5M58a+29fmr0sV5Ct7XNN7VKhX5AHxI/9IgKO8ve0lDM0vqY1TBYBsbMLmk7rJsZ9vaVMEuzgPUDbMXWT4uAJ+63kymuJksp40ADniQ4CmEUMOBiYGkCY+A+gmeC3VIkGEX5WdUUfndf6tpoo9qAdXYage0iv8xU0WmkWS4GDMag6W3uCD3yXVEHAbK3RcEOYBWsVp7QpOfWRTew/I1BqpVak5fF13l0odopqUHwDYoXPL6DXhK6nOyda/05B8uFqVMxxxUYlvqkLb+GS1/iagFfhDjL6FqgdMfyyGhVBwHXAx2GzY9Fu5NITnDLw5mpriDVvoCs0mW3qoxmx/Pk3yy0d7nru7+2TsGZnknVqkbBGL3xJaUOmQdnVme6CIu6hvkX/geYOa9bL0ZQ//yKZjOk7YMwxszRHr1ojxEi59m2e62kuU82sVLVMcvUfULH+BdM9zlWSJD2ONm94gijyNDijcPW6ueVjMjZCrA3ZPBB74pfPtNDJv3Bz51mp6m5YPjIeIt6q7EGlkqkXHXM2YJjJGjMpji1G5mY306F3MvS/b6J/LwDfgdvGubZ2em/hKBJb6GcBEctN8svaT
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(4143699003)(11063799006)(261021121427099003)(261021123027099003)(261009223027099003)(261022075727099003)(261022105027099003)(18002099003)(22082099003)(56012099006)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UzFmOWhZVU5kUTRVNEpUcGxIMWEwQ2h3TjJKY2JUVFN5bUc4L0Uya0Y3VGZy?=
 =?utf-8?B?Ty9DTnlVK0VjN2JwNWtRWWhRaGFxOFQzUmdjNkcvaVI5U2hQbER6YlRqOXNP?=
 =?utf-8?B?Z2hkSkx5dC9IWldlOEVORFdTMU54UERvWjQxN1pZL3IxSGdzdlBsd2ErUndM?=
 =?utf-8?B?c1hFczY4WVUydVdLVmNGaE1sQzBnZkswd3JkeGdYelpaeDJod3FVTTFCWVAw?=
 =?utf-8?B?UGtObDJWaW9sWk5aZS9zeTJRTkhIaDdJbEJPY05HLzlBRFJ1Sjg1TlVpaWdT?=
 =?utf-8?B?UDZBWlN4aHhDUkd4SzZ0U1NrMFpRMytEQXNuK0ZjV0J2aVRtcjAybE94OVNs?=
 =?utf-8?B?Rk16MGVMS0FnQkprdis0Q2NaVG8yTkpCNU9TeFFOUngwNlQwZyt0QzhGT0xl?=
 =?utf-8?B?ZG9nOTdOa3NDdnBHRXhGK2VsMUhPN2xaN25GRXMrQ2s2cUE3eGZqd3pFODdi?=
 =?utf-8?B?OUc4a3h6aXpNT05tNE9DcEprNzZXZDhNdVR0bHA1OGxiZHJlZkpEaDBKTzBE?=
 =?utf-8?B?eTdTUkhlSG9BZDdyWEJzOWZrc1FWTFNoQUN5eHNtaXlvWmg1ZEoxZFdaa25V?=
 =?utf-8?B?NGt5S3RCSCtKYXhoR1YrNVhreHJtdm9uL25KazM4SDMrT3RmYXRZTVJSeXBK?=
 =?utf-8?B?eXB3dUNlU1pGdTY4TG5rODVYdlJ5VHpjbTBXNlMyajNUdkpCbWZCc1Q1di9I?=
 =?utf-8?B?SllwekY2a0FaNGJoYjQrRjdRY2VaZlZ0WkFDTk1RSE50c3AwNGxCL3ZZSnNF?=
 =?utf-8?B?NVRhTkNxVkpDNHJNMGtOTGgwRitTeUQ4cGVNVUxpM0M1SEgvSUNqdjBFblpG?=
 =?utf-8?B?RFRUeStuaXFDVDFQdE1KZ3ZHV1BveUcyZ1JNRXZ5QzAwTmJJaGNkeUxyVE53?=
 =?utf-8?B?WU11djgrZmFOa0hZakY5YTk0ZmtNZ28yTHp4RDJJbVB3dTRGcHBjb3ZyOEpD?=
 =?utf-8?B?NzFKYkg5dWZ2dDFYUnZDaUNyUFVGR2g0ZE02aktFaDMwcm1yV25DbGZGYkhI?=
 =?utf-8?B?RzkyTjMvcVFqMlZxVW56SFJrQlZIT1VEcU40c0tHSWRQR0UweUtwQ2hSNnl3?=
 =?utf-8?B?Ui9KUkt6U2laK202ZlR5Mm56WW1ZcE9WdVZIUmVwTFZrRS9xL24veklpanNT?=
 =?utf-8?B?L1dEZDBhbFYxODlRODhjaTU5NVI5RWVMaU5mMm8zU2YwTnJicjlBbTZ6blh1?=
 =?utf-8?B?Z2hvQjVDUDNubFo2bUZTeVY5OTlzU29vOFU5TW5lbFZUazhMT0p6bnl3U2dw?=
 =?utf-8?B?cTMzYTA4VUVQekNjSC9oOEVWc00rVE9BWEw2Y2Q2T2xUN21XS2VPaS84Q0xP?=
 =?utf-8?B?WFVubzNEUmtUd1dXT0xLSGhTMmFkNGx3K0U2VVpVQ3lTaU85ZHdBQlowL2Jt?=
 =?utf-8?B?N0FlelJkckdrYjB2Q1I1OW9xU3Z2TE41UHZhWjdxWUpEVFh1Z01vVnhtcmFL?=
 =?utf-8?B?TUNjeTlCZ01obElVbm9xbnFpa1ROdGs1M3dxbUFoeGh3RTNsVk1qVEhra004?=
 =?utf-8?B?ZU5WaGRqcFZ1TUF3WUhjM1JlNC9aRFpZd2tDTThEY3hFUndFcmRSMjJ3K010?=
 =?utf-8?B?NFpMejd0TjhpbUtuN1VqN1lOWSsrQjBNcDIzVTZqdjlER2RTQ2RxU21pR3gw?=
 =?utf-8?B?TnNRS0NkclNNTXFId1lDZmtIdU4venU0QkJGckE3bnR2TnA3Um5xZjV5Ykky?=
 =?utf-8?B?WUk5bDJwRUdUMXhPWFRzK3NjQnhRK1Z1RG8wbzVJeVN2eWh4b1AzV3YrSmVo?=
 =?utf-8?B?RTROT1FIYk9DS0lDVHFkZklhbk5QQjNZdDRVOW55WXlTY2JJSVByRjNOaEZR?=
 =?utf-8?B?cmVlZzR4M2VQN0ZRU2c5Tnc5RS9xVTYva2w1TU1DampSZkFhZXQzRm1XVXp0?=
 =?utf-8?B?WFdEUDQ0ZE4wVmVZNEpxQXRKU3pEYU9jd29HZUJIQkZHZmxQdEJFQnRyZzh2?=
 =?utf-8?B?bERwTkJsMHVJcGUyVk40Q3Q3SXc5MUQ1OHVsQXRYY01rVUhMY2xqSmgxQXNS?=
 =?utf-8?B?OTFBK3FYSy9GWkl1RDVrWWw0OUVFTURXMVBjeUEvZzhMT0IxSDVaamswQ08w?=
 =?utf-8?B?NzhRN1hxaElKQnlwQ2FvS0FpampqNWNPbXE1S2J1bXBoVTBDYzRvb3J2QUpo?=
 =?utf-8?B?ZzlHVVpYRDBSZXpTbDduejRldkZnRmRLSG1TNXY2Z2NBeU5QMFhuMVQ3aTAz?=
 =?utf-8?B?SWpERjJLUjJDWHRKbmh2S3NVaDM5dEV2THBydVRqalBXWFphZmFDNWVQY0c5?=
 =?utf-8?B?OWF4SmNIQVFxY0gzbXlHNlY3QmNISy8vT3dGODRsUFhDbHhRWm8vUzRHSFNy?=
 =?utf-8?Q?U96F3EOQCWOOIMCH/e?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0532e7ef-7ad5-40a8-5070-08df59945b86
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 03:43:03.7873
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: t2k+DFkpebflz2MXOdnswWdXgLB7n3dw2OuxXveUDZtNoy2zEt0hdwFDuWFqD9v7eTM2cOkyHEzz17ezgMSmRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4200

On 25/11/26 19:11, Aneesh Kumar K.V (Arm) wrote:
> Register the built-in TSM class with subsys_initcall() so it exists
> before a platform TSM driver probes, independently of object link order.
> CONFIG_TSM is boolean; remove the unused module exit path.
> 
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>


May be add a note about why it is not a module as it's been discussed before:
https://lore.kernel.org/r/976a20b1-9e40-4cff-ba70-5c58c98a340d@amd.com

otherwise

Reviewed-by: Alexey Kardashevskiy <aik@amd.com>

> ---
>   drivers/virt/coco/tsm-core.c | 8 +-------
>   1 file changed, 1 insertion(+), 7 deletions(-)
> 
> diff --git a/drivers/virt/coco/tsm-core.c b/drivers/virt/coco/tsm-core.c
> index 2fa746d078b3..bf09bb4546de 100644
> --- a/drivers/virt/coco/tsm-core.c
> +++ b/drivers/virt/coco/tsm-core.c
> @@ -115,13 +115,7 @@ static int __init tsm_init(void)
>   {
>   	return class_register(&tsm_class);
>   }
> -module_init(tsm_init)
> -
> -static void __exit tsm_exit(void)
> -{
> -	class_unregister(&tsm_class);
> -}
> -module_exit(tsm_exit)
> +subsys_initcall(tsm_init)
>   
>   MODULE_LICENSE("GPL");
>   MODULE_DESCRIPTION("TEE Security Manager Class Device");

-- 
Alexey

