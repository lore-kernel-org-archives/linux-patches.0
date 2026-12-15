Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797308527;
	b=hX7/sv1KGtWBonTVIepmzn5l1vCVvM3CGroaaD2T6Yz8btfeieU9a0M+6wueakRUPEgk
	 b/B1JQRc6ccbkpjufzocHGpd/E3siX2pn8xsr0aORAKjo6SDtJCQs9XUJOcfvQ1yg0MR7
	 +XunRWFzaxMKm22G71Hkm/DUwoXtQj5Kks3Jy8bZwUL4T3nZRVlRU6wjt4wapuJNkzxhA
	 awlqCWG2XMFspJ0YtI4+ltNAVlPD3NCHqAUCsi6yTOvJCuRIydJm/DnWQyKvqU846K/vt
	 EziL8NE1m+9aSHCmmPlKGhTQpDsF/x218Ayxv7p5MnkC08kfULnThD2X9M5Yj5J/XtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308527;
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
	bh=NjxvnoHh+a3SPUYFOCDpDmZgQ2PpuhEgOJiwAbDKcbw=;
	b=kPsk//YNG5cyoAtOCv8zGgbhEJ4hXS0SPrItrRkqWK50bCniScytpqZ7KzzRoLrBHjHK
	 1R9EihDtvtgiXLCQlpCKfJQsEjb0jtPPtHGzyYmdlsRhgE4vCl5iAiHzXjK5a7Qb/LIDB
	 gpsvJE31WvFCc4N2Qd6Y0p3eoDeYE53XqAkugA3jVVFTIesz2GyeecTulB12soKgVpJGI
	 Cvk2uI1L5YyZ2veGsQSzpWV55tJMoJXkk/HuaTq0C93xAOggyKc4ixRSP1zq6TpT5sZJ+
	 Cs6OTCA92n6p3ymoA4itmmPfp0UAJQ3bMXth3HQUjzyu2FrxiuhMoILuWwCfKKM8/+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eFxz77+c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.57
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011057.outbound.protection.outlook.com [40.93.194.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5612E606A31F;
	Tue, 15 Dec 2026 04:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5612E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eFxz77+c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CEpZJ2PnzMAZSmvJ3RUaTWToMou5JaK9EofQJFnhiQUSFn4F8Drbv/ucMtE6oFLdPp6RYBKzag382IuDn5UjkNNK5Bs+c2agT/g+nYuc3aruFCLm1/fTU6OdBWOASzlFKx5u68FjiyMAo8sjqEnaWiurgwGQqe+o/KThnrls4/6Ya/Si7Y/aw9hhHhoxGdJ8weuuagpTzfU0mfxXl6fBk3lfpi8ia+ggEqFwyty35IWt7NKcm51eGG7KyCTo6FvNtUAJwXkE9LvNQussS6GImkiN914rX2qjiuNQmdUbwNyshacV1szdL7+55c9QD5e8WNvD/FeNyPpE5a1Ybj49VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NjxvnoHh+a3SPUYFOCDpDmZgQ2PpuhEgOJiwAbDKcbw=;
 b=v9hCSgMHIrVjnX2yER+7IIQuXG9RUdtnuQPKFImif1B2H4Gg71Y/Y+VKB1l07WlR2ivNb8Ix+voVNzJ4UOfqkZvaGZ9ixtTN4XLUMqC3ZNUOZH5BrzzxS1ca7JPIWtLlHmKGig8dnXoPb6TUrmfiSd0rBGEpNovgVlK3m1zspye3RH+qflzTOA7qQBnlCZzM069/iuHGuTJhzUOAdZK5G0yoBGIJUc236xTZkCgXR5A+9bietYaxkeog7YHdbuqBtEPAIOjfv5R4pz54FvokAsrBPYRzgONlPmbZDkkYhlrMesd88XpPoSYUU9GYrqTAwvYxR0eme7mL8/199MnJ/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NjxvnoHh+a3SPUYFOCDpDmZgQ2PpuhEgOJiwAbDKcbw=;
 b=eFxz77+cgTPuaWp2R7zi0r0/9wobMX4ys/7uBEqkekA+UYFH8vLqKtZEQA9hzkfvvnOVVesbI5prNZROgb807gGF7+QUQdtAW0uTokuXbS3dzcZ9Cc4KPwcYD6WVWoEpFhrBXO7/HBM4lfBGf2Rn0k6N74S1Sd74CWS9tdmxJAQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by DS6PR12MB777192.namprd12.prod.outlook.com
 (2603:10b6:8:411::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Tue, 15 Dec
 2026 04:22:02 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 04:22:02 +0000
Message-ID: <3c5b5405-988a-4f46-9d2d-528cd04c3199@amd.com>
Date: Tue, 15 Dec 2026 15:21:50 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 12/18] iommufd/viommu: Select vIOMMU operations before
 allocation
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
 patches@lists.linux.dev, Lu Baolu <baolu.lu@linux.intel.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-13-aneesh.kumar@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261125081121.379481-13-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P300CA0079.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:247::23) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|DS6PR12MB777192:EE_
X-MS-Office365-Filtering-Correlation-Id: d46ffe58-8bab-436c-3513-08df5a62f7d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|4143699003|56012099006|11063799006|6133799003|3023799007|22082099003|18002099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261026121527099003|261022075727099003|261026140227099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+sA6+hqAqKLd423ll+v/GmAl3JFNOHSSFkSYzZrR3u0Ml98pscBO/d9SU1/x3IQUUiFrjgI9QyH3w9uOzYRWY/assrmaDzfNfdVHpLsk1hUWlfPlmY2iXG/CCdjVYcHSiNRdThZXeCxAOiIPLe3sG8H+U/n7hiKdazq0Hy/Tb5pWiGavhaW46H/n/GkNGm0LO5EIO43BZj5KVEMtlZmp6dOIGsEZv2/epogw3ZlWj44kdkJDNRNUMYcF0FmELrVFKz4LYi5LD+vfHHQ92rcO8iZIsEX+yYvyge9Pi5VHZ09VnrbnSG1SLM+VU78yJ4B5Oh6cosOhPwHWAqlor/ENX1WQMuBBXWyJKs5Etp7zPPNQpEohj++3onb0HbApaZSn1iE1di44Jd67Nk+OoBAPVJJflWYb9ArQ/65mJtMgxUrSE9kDHDaESQGCRiPBT0Oqx2Xc9JQPe+9frGZ2svNEdLJcFdwdWQmctdo5IjU92Kazgiy9r8NlcWXmY3GWLpwjsDR0QdB7vdMwx29WPYY9EgPFkHYV2INFXnvjcNvM0lg/XvPGREpkIRjwBBBnzk8TmmRx3KN5/aLOxPqYIukjJW1r2lfICQ9vLKuiIzZ3XLhOvedN07noq1yWItK5eCLHqPCvGrn6EgjRpJ6Bx/TzguF5FxgwY3J5G5wRUGnkDXc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(4143699003)(56012099006)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026121527099003)(261022075727099003)(261026140227099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cTZ5VlVGVVNoRCszN3QzSXY3dzU0NzJCMjRXVm8ycHJZY210UjhVbGhURFUv?=
 =?utf-8?B?SmYrbTRBcnM2amJmVzk2RGFrU0NUT3k3SkJnL1ZObzNteXdzQ3E1eWNpRVBZ?=
 =?utf-8?B?Ym10VkNBOG50SEtHTkptVVpvZVMzbUZpdG81SmRoZytYTG15RkV2RDFTZ0Zq?=
 =?utf-8?B?bmRBWHFsTGo0eS8vcWhzYW41dkhVZ1p2Yys4Q1BTWTc2WE5GSDVoaWJaR1pM?=
 =?utf-8?B?VFlrTFMwcURhdUZoRDJ2OFNnOW1TdXJWbmpuaEJ2b3U5eHV3WUIyN3FPV0Rx?=
 =?utf-8?B?RFVaTVlka1dOM0VVS0hKZ3N1djdKdEUzYnkwc0tIMG5QQWlBSGM3aGdmeldy?=
 =?utf-8?B?eWFrRWhlSG5TS3FNSW1PZW1TV0RLdEI2OGVpN04rMlg2YnN3ZnpPVHUxcXlH?=
 =?utf-8?B?RGZJdDJWTkpLNFd1S25KZkFJcDhJd3FKUDNsYWZnT0dtSXJPSUdDcDNsTmJj?=
 =?utf-8?B?cmFrbWZEZzNQN2lxakNCS0F6WTZlUmllenUreVBjZUxBZWRCdHdtSW9Gbk15?=
 =?utf-8?B?SjRQc2JoUEo4M0J2dXAwTUN4amx5dmwwSVByaWIzR3ZKbjhRb2M5bEJya25B?=
 =?utf-8?B?anUzWk1mQ2NPY1ZZM2JvaXB5Qnh2WnV3VWpML1ZJeXNsS2lYbEdIVHE2NmJ3?=
 =?utf-8?B?SEc4YzhjSUdmeVhvdGwvSU56NUNtaFRrYnpPNzQxSGdXOEw0OWtMa1dITEoz?=
 =?utf-8?B?WFc3R0JxRnp2MXVNbk1nUlRGSGVET3ZCNTZWcnlWTXBHNWlPL3ErejRCMkY0?=
 =?utf-8?B?WDF6UkVKdjl3MGY2SE5YQVlCaUdCeG01d3NkalFrbVVvMHR3SC9aZG9yTXBR?=
 =?utf-8?B?V2xsdm12TEF2bVkrUVNUZjk4ZFVrQ1hHQ3BkdjY1MFhKU1BVdUdLdlNYM0l1?=
 =?utf-8?B?WWJuZTcyemZPenFVMVNxaFo4WWMzdXdNL0JodWN0aVFESzFrSEJoYTNkQk11?=
 =?utf-8?B?ZzBTdVJQQitZRmdMNkRkNit1M2lyU29kcTlTTzl2cE10ZkJYeDh3azdvemY5?=
 =?utf-8?B?bnZMZXlacmZWVS9PeVdOTjZXNUYzZ0NTRDFwem5mcFJ6L0JoampwcnBvSlNH?=
 =?utf-8?B?ekRTWGYxazhOVHdic1B6cXZyNlU0bk5EbmtYVzh5WDAzVjNDSG1iWFA3dFlD?=
 =?utf-8?B?cnExcTJsRUpLLzhHeVpPWW5MWFNJQVM3Z2NYL0NETk5Qd0ZRRHBsUHZReWhy?=
 =?utf-8?B?azlVcjZRU05wcStjTzc2TFJGMG8rQjJxZ0Y3VmJXTXc4eVNtZERTUEZXZjFZ?=
 =?utf-8?B?Z3RjdnVISGRQMmNZanFiSmlhK3Q0STczbGhJakl5R2hrY0crVGVVUFRveU9p?=
 =?utf-8?B?a1NXSzZBa21oZE9yZVNXZWorSUVGRHlITEd4cFZVU1ZBZHV3SEdUUnQ2MWFW?=
 =?utf-8?B?NXRHbnIxRERHanh3NHFCWXZEUDdRVk9WZVB3OTIvYnpMcHRoNzRMRkNiaEdj?=
 =?utf-8?B?elJCZVFLMStScVJHeWE3TExWdjN0a0ZaditiM2wzamlXQ1AwZzJCWjhMWEwv?=
 =?utf-8?B?Tnd1eW1UQmhzY1FSNUNueDI5bjlTcEdEVU1rRjFOSkoxb2hlOU1hTlNOTEkr?=
 =?utf-8?B?MDhkSjVWbXVvTGJwODI5MW9TQ1lFUXZ0U2lXaTRIRWZyRmlNdW9JUHlLcklV?=
 =?utf-8?B?c1daNFNxTUZ1MU4zV1NtWGdlVnZHbHBEVTJieWFuWlZFZUhQNlZaTXphamtM?=
 =?utf-8?B?WlE3alJPWEFXcE1XWEVYb0NMeldXQUkzekloeEFzalBDTmFTOXBncnZJZnVo?=
 =?utf-8?B?Y2FBMzdPTFRLa1gvK2xIYnFVM1E5bC9HYlJtS1lxRlVDckJPRjVJK1dpZlNv?=
 =?utf-8?B?V2E4SWRZUXozZzJtTktsb2RaY0dhakN1Tldma1ViRTFVZ3R5Q0dJeFdJeDZa?=
 =?utf-8?B?RlFscXZIU1pCNVdPc1ViU0NOeDg1dkFwdVJWK0s2KzhiMERiQjBmZVdROTBz?=
 =?utf-8?B?c0hrVWlvS2VINTNqZlkwUHU5M0tYSW9LUXhvUm5kd3lOWUtFSk5CSTBYblRv?=
 =?utf-8?B?eUdERUlmaFVrVFAzV2ZyS0tNQnU2MXNmVk5VeWFRWUNPbG5ZdWE3N2lkcERn?=
 =?utf-8?B?ZkV2cERvOFNFQnlBVjQxWnhNVU4wNTNWcjhCSFpjS1c2N0R0UmMxQWp5MFds?=
 =?utf-8?B?eUlBSmE0ZGQ0QmQ1Sjdob1VTRlFLZGU0OUxCbVE2YzU1ZWQzMnA0Y1BuSWN6?=
 =?utf-8?B?RkhmeWovUEdLbjF0dlRYdXRWS3U0ZGlmMzhKTDJWbnRxYnZoRVd0Y0p2RjM3?=
 =?utf-8?B?RUpBOHUvWGw3SlB6UlZjeG11WFp3eDludFFVOGUrVXVQYmVVdlBkQzVHOW9T?=
 =?utf-8?B?WWNqdXRNVjhNbDAxUHNqS29abXdaRTE3bXZRZ2ZLT0tRVFhIN1Mwdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d46ffe58-8bab-436c-3513-08df5a62f7d6
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 04:22:02.3967
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uAEkj+xlWkvsqN5uh2U/J3SBEEe1653sHwKav742kbB7a0WnHVy6w4nUA5XI/H0dGWIJZHahqoEAwPDbX7Sm3w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB777192

On 25/11/26 19:11, Aneesh Kumar K.V (Arm) wrote:
> Physical IOMMU drivers currently provide the vIOMMU size and
> initialization callbacks through iommu_ops. The initialization callback
> then selects and installs the corresponding iommufd_viommu_ops.
> 
> Add iommu_ops::get_viommu_ops() to select the operations from the
> physical device and requested vIOMMU type before allocation. Move the
> size and initialization callbacks into iommufd_viommu_ops. The core can
> then validate the selected operations, allocate the driver structure,
> initialize it, and install the operations.
> 
> Convert AMD, Arm SMMUv3, Tegra CMDQV, and the selftest backend to the
> new interface.
> 
> The current code requires a valid parent HWPT before calling
> viommu_init(), which selects the vIOMMU operations. A later patch adds
> an operations flag indicating that a vIOMMU type does not require a
> parent HWPT. Selecting the operations earlier allows the core to check
> that flag before deciding whether to look up and validate a parent HWPT.
> 
> Temporarily disable AMD vIOMMU allocation by returning NULL from
> amd_iommufd_get_viommu_ops() while the vIOMMU interfaces are being
> updated.
> 
> Cc: Joerg Roedel <joro@8bytes.org>
> Cc: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>
> Cc: Vasant Hegde <vasant.hegde@amd.com>
> Cc: Will Deacon <will@kernel.org>
> Cc: Robin Murphy <robin.murphy@arm.com>
> Cc: Thierry Reding <thierry.reding@kernel.org>
> Cc: Krishna Reddy <vdumpa@nvidia.com>
> Cc: Jonathan Hunter <jonathanh@nvidia.com>
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Kevin Tian <kevin.tian@intel.com>
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-tegra@vger.kernel.org
> Cc: iommu@lists.linux.dev
> Based on original patch by Jason Gunthorpe <jgg@nvidia.com>
> Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com> (For changes in iommufd/viommu common code)
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>   drivers/iommu/amd/iommu.c                     |  3 +-
>   drivers/iommu/amd/iommufd.c                   | 18 ++++++---
>   drivers/iommu/amd/iommufd.h                   | 11 ++++--
>   drivers/iommu/amd/nested.c                    |  4 +-
>   .../arm/arm-smmu-v3/arm-smmu-v3-iommufd.c     | 38 +++++++++++--------
>   drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c   |  7 ++--
>   drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.h   | 16 ++++----
>   .../iommu/arm/arm-smmu-v3/tegra241-cmdqv.c    | 25 ++++++++----
>   drivers/iommu/iommufd/selftest.c              | 32 +++++++++++-----
>   drivers/iommu/iommufd/viommu.c                | 32 ++++++++--------
>   include/linux/iommu.h                         | 20 +++-------
>   include/linux/iommufd.h                       | 14 +++++++
>   12 files changed, 133 insertions(+), 87 deletions(-)
> 
> diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
> index 41ee4ad1dcf8..2b318d8c82a0 100644
> --- a/drivers/iommu/amd/iommu.c
> +++ b/drivers/iommu/amd/iommu.c
> @@ -3265,8 +3265,7 @@ const struct iommu_ops amd_iommu_ops = {
>   	.is_attach_deferred = amd_iommu_is_attach_deferred,
>   	.def_domain_type = amd_iommu_def_domain_type,
>   	.page_response = amd_iommu_page_response,
> -	.get_viommu_size = amd_iommufd_get_viommu_size,
> -	.viommu_init = amd_iommufd_viommu_init,
> +	.get_viommu_ops = amd_iommufd_get_viommu_ops,
>   };
>   
>   #ifdef CONFIG_IRQ_REMAP
> diff --git a/drivers/iommu/amd/iommufd.c b/drivers/iommu/amd/iommufd.c
> index 52300b867c1f..dcbe80fcb8c7 100644
> --- a/drivers/iommu/amd/iommufd.c
> +++ b/drivers/iommu/amd/iommufd.c
> @@ -32,13 +32,21 @@ void *amd_iommufd_hw_info(struct device *dev, u32 *length, enum iommu_hw_info_ty
>   	return hwinfo;
>   }
>   
> -size_t amd_iommufd_get_viommu_size(struct device *dev, enum iommu_viommu_type viommu_type)
> +static size_t amd_iommufd_get_viommu_size(struct device *dev,
> +		enum iommu_viommu_type viommu_type)
>   {
>   	return VIOMMU_STRUCT_SIZE(struct amd_iommu_viommu, core);
>   }
>   
> -int amd_iommufd_viommu_init(struct iommufd_viommu *viommu, struct iommu_domain *parent,
> -			    const struct iommu_user_data *user_data)
> +const struct iommufd_viommu_ops *
> +amd_iommufd_get_viommu_ops(struct device *dev, enum iommu_viommu_type viommu_type)
> +{
> +	return NULL;
> +}
> +
> +int amd_iommufd_viommu_init(struct iommufd_viommu *viommu,
> +		struct device *dev, struct iommu_domain *parent,
> +		const struct iommu_user_data *user_data)
>   {
>   	unsigned long flags;
>   	struct protection_domain *pdom = to_pdomain(parent);
> @@ -47,8 +55,6 @@ int amd_iommufd_viommu_init(struct iommufd_viommu *viommu, struct iommu_domain *
>   	xa_init_flags(&aviommu->gdomid_array, XA_FLAGS_ALLOC1);
>   	aviommu->parent = pdom;
>   
> -	viommu->ops = &amd_viommu_ops;
> -
>   	spin_lock_irqsave(&pdom->lock, flags);
>   	list_add(&aviommu->pdom_list, &pdom->viommu_list);
>   	spin_unlock_irqrestore(&pdom->lock, flags);
> @@ -73,5 +79,7 @@ static void amd_iommufd_viommu_destroy(struct iommufd_viommu *viommu)
>    * struct iommufd_viommu_ops - vIOMMU specific operations
>    */
>   static const struct iommufd_viommu_ops amd_viommu_ops = {
> +	.get_viommu_size = amd_iommufd_get_viommu_size,
> +	.viommu_init = amd_iommufd_viommu_init,
>   	.destroy = amd_iommufd_viommu_destroy,
>   };
> diff --git a/drivers/iommu/amd/iommufd.h b/drivers/iommu/amd/iommufd.h
> index 62e9e1bebfbe..0d8e7c0902cf 100644
> --- a/drivers/iommu/amd/iommufd.h
> +++ b/drivers/iommu/amd/iommufd.h
> @@ -8,13 +8,16 @@
>   
>   #if IS_ENABLED(CONFIG_AMD_IOMMU_IOMMUFD)
>   void *amd_iommufd_hw_info(struct device *dev, u32 *length, enum iommu_hw_info_type *type);
> -size_t amd_iommufd_get_viommu_size(struct device *dev, enum iommu_viommu_type viommu_type);
> -int amd_iommufd_viommu_init(struct iommufd_viommu *viommu, struct iommu_domain *parent,
> -			    const struct iommu_user_data *user_data);
> +const struct iommufd_viommu_ops *
> +amd_iommufd_get_viommu_ops(struct device *dev,
> +		enum iommu_viommu_type viommu_type);
> +int amd_iommufd_viommu_init(struct iommufd_viommu *viommu,
> +		struct device *dev, struct iommu_domain *parent,
> +		const struct iommu_user_data *user_data);
>   #else
>   #define amd_iommufd_hw_info NULL
>   #define amd_iommufd_viommu_init NULL
> -#define amd_iommufd_get_viommu_size NULL
> +#define amd_iommufd_get_viommu_ops NULL
>   #endif /* CONFIG_AMD_IOMMU_IOMMUFD */
>   
>   #endif /* AMD_IOMMUFD_H */
> diff --git a/drivers/iommu/amd/nested.c b/drivers/iommu/amd/nested.c
> index f1c7987fc585..a4d856689e57 100644
> --- a/drivers/iommu/amd/nested.c
> +++ b/drivers/iommu/amd/nested.c
> @@ -90,7 +90,7 @@ static void *gdom_info_load_or_alloc_locked(struct xarray *xa,
>   
>   /*
>    * This function is assigned to struct iommufd_viommu_ops.alloc_domain_nested()
> - * during the call to struct iommu_ops.viommu_init().
> + * during the call to struct iommufd_viommu_ops.viommu_init().
>    */
>   struct iommu_domain *
>   amd_iommu_alloc_domain_nested(struct iommufd_viommu *viommu, u32 flags,
> @@ -198,7 +198,7 @@ static void set_dte_nested(struct amd_iommu *iommu, struct iommu_domain *dom,
>   
>   	/*
>   	 * The nest parent domain is attached during the call to the
> -	 * struct iommu_ops.viommu_init(), which will be stored as part
> +	 * struct iommufd_viommu_ops.viommu_init(), which will be stored as part
>   	 * of the struct amd_iommu_viommu.parent.
>   	 */
>   	if (WARN_ON(!ndom->viommu || !ndom->viommu->parent))
> diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3-iommufd.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3-iommufd.c
> index e68b46485095..ab02e8b72ab6 100644
> --- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3-iommufd.c
> +++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3-iommufd.c
> @@ -533,20 +533,29 @@ int arm_vsmmu_cache_invalidate(struct iommufd_viommu *viommu,
>   	return ret;
>   }
>   
> +static size_t arm_vsmmu_get_size(struct device *dev,
> +				 enum iommu_viommu_type viommu_type)
> +{
> +	return VIOMMU_STRUCT_SIZE(struct arm_vsmmu, core);
> +}
> +
>   static const struct iommufd_viommu_ops arm_vsmmu_ops = {
> +	.get_viommu_size = arm_vsmmu_get_size,
> +	.viommu_init = arm_vsmmu_init,
>   	.alloc_domain_nested = arm_vsmmu_alloc_domain_nested,
>   	.cache_invalidate = arm_vsmmu_cache_invalidate,
>   	.vdevice_init = arm_vsmmu_vdevice_init,
>   };
>   
> -size_t arm_smmu_get_viommu_size(struct device *dev,
> -				enum iommu_viommu_type viommu_type)
> +const struct iommufd_viommu_ops *
> +arm_smmu_get_viommu_ops(struct device *dev,
> +		enum iommu_viommu_type viommu_type)
>   {
>   	struct arm_smmu_master *master = dev_iommu_priv_get(dev);
>   	struct arm_smmu_device *smmu = master->smmu;
>   
>   	if (!(smmu->features & ARM_SMMU_FEAT_NESTING))
> -		return 0;
> +		return NULL;
>   
>   	/*
>   	 * FORCE_SYNC is not set with FEAT_NESTING. Some study of the exact HW
> @@ -554,7 +563,7 @@ size_t arm_smmu_get_viommu_size(struct device *dev,
>   	 * any change to remove this.
>   	 */
>   	if (WARN_ON(smmu->options & ARM_SMMU_OPT_CMDQ_FORCE_SYNC))
> -		return 0;
> +		return NULL;
>   
>   	/*
>   	 * Must support some way to prevent the VM from bypassing the cache
> @@ -566,19 +575,20 @@ size_t arm_smmu_get_viommu_size(struct device *dev,
>   	 */
>   	if (!arm_smmu_master_canwbs(master) &&
>   	    !(smmu->features & ARM_SMMU_FEAT_S2FWB))
> -		return 0;
> +		return NULL;
>   
>   	if (viommu_type == IOMMU_VIOMMU_TYPE_ARM_SMMUV3)
> -		return VIOMMU_STRUCT_SIZE(struct arm_vsmmu, core);
> +		return &arm_vsmmu_ops;
>   
> -	if (!smmu->impl_ops || !smmu->impl_ops->get_viommu_size)
> -		return 0;
> -	return smmu->impl_ops->get_viommu_size(viommu_type);
> +	if (!smmu->impl_ops || !smmu->impl_ops->get_viommu_ops)
> +		return NULL;
> +
> +	return smmu->impl_ops->get_viommu_ops(viommu_type);
>   }
>   
> -int arm_vsmmu_init(struct iommufd_viommu *viommu,
> -		   struct iommu_domain *parent_domain,
> -		   const struct iommu_user_data *user_data)
> +int arm_vsmmu_init(struct iommufd_viommu *viommu, struct device *dev,
> +		struct iommu_domain *parent_domain,
> +		const struct iommu_user_data *user_data)
>   {
>   	struct arm_vsmmu *vsmmu = container_of(viommu, struct arm_vsmmu, core);
>   	struct arm_smmu_device *smmu =
> @@ -593,10 +603,8 @@ int arm_vsmmu_init(struct iommufd_viommu *viommu,
>   	/* FIXME Move VMID allocation from the S2 domain allocation to here */
>   	vsmmu->vmid = s2_parent->s2_cfg.vmid;
>   
> -	if (viommu->type == IOMMU_VIOMMU_TYPE_ARM_SMMUV3) {
> -		viommu->ops = &arm_vsmmu_ops;
> +	if (viommu->type == IOMMU_VIOMMU_TYPE_ARM_SMMUV3)
>   		return 0;
> -	}
>   
>   	return smmu->impl_ops->vsmmu_init(vsmmu, user_data);
>   }
> diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> index 100b34f07032..62dd769f1f6c 100644
> --- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> +++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> @@ -4597,8 +4597,7 @@ static const struct iommu_ops arm_smmu_ops = {
>   	.get_resv_regions	= arm_smmu_get_resv_regions,
>   	.page_response		= arm_smmu_page_response,
>   	.def_domain_type	= arm_smmu_def_domain_type,
> -	.get_viommu_size	= arm_smmu_get_viommu_size,
> -	.viommu_init		= arm_vsmmu_init,
> +	.get_viommu_ops	= arm_smmu_get_viommu_ops,
>   	.user_pasid_table	= 1,
>   	.owner			= THIS_MODULE,
>   	.default_domain_ops = &(const struct iommu_domain_ops) {
> @@ -5761,8 +5760,8 @@ static struct arm_smmu_device *arm_smmu_impl_probe(struct arm_smmu_device *smmu)
>   
>   	ops = new_smmu->impl_ops;
>   	if (ops) {
> -		/* get_viommu_size and vsmmu_init ops must be paired */
> -		if (WARN_ON(!ops->get_viommu_size != !ops->vsmmu_init)) {
> +		/* get_viommu_ops and vsmmu_init ops must be paired */
> +		if (WARN_ON(!ops->get_viommu_ops != !ops->vsmmu_init)) {
>   			ret = -EINVAL;
>   			goto err_remove;
>   		}
> diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.h b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.h
> index bb048e08d613..d93388e8eefb 100644
> --- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.h
> +++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.h
> @@ -931,7 +931,8 @@ struct arm_smmu_impl_ops {
>   	 */
>   	void *(*hw_info)(struct arm_smmu_device *smmu, u32 *length,
>   			 enum iommu_hw_info_type *type);
> -	size_t (*get_viommu_size)(enum iommu_viommu_type viommu_type);
> +	const struct iommufd_viommu_ops *(*get_viommu_ops)(
> +		enum iommu_viommu_type viommu_type);
>   	int (*vsmmu_init)(struct arm_vsmmu *vsmmu,
>   			  const struct iommu_user_data *user_data);
>   };
> @@ -1321,11 +1322,12 @@ struct arm_vsmmu {
>   #if IS_ENABLED(CONFIG_ARM_SMMU_V3_IOMMUFD)
>   void *arm_smmu_hw_info(struct device *dev, u32 *length,
>   		       enum iommu_hw_info_type *type);
> -size_t arm_smmu_get_viommu_size(struct device *dev,
> -				enum iommu_viommu_type viommu_type);
> -int arm_vsmmu_init(struct iommufd_viommu *viommu,
> -		   struct iommu_domain *parent_domain,
> -		   const struct iommu_user_data *user_data);
> +const struct iommufd_viommu_ops *
> +arm_smmu_get_viommu_ops(struct device *dev,
> +		enum iommu_viommu_type viommu_type);
> +int arm_vsmmu_init(struct iommufd_viommu *viommu, struct device *dev,
> +		struct iommu_domain *parent_domain,
> +		const struct iommu_user_data *user_data);
>   int arm_smmu_attach_prepare_vmaster(struct arm_smmu_attach_state *state,
>   				    struct arm_smmu_nested_domain *nested_domain);
>   void arm_smmu_attach_commit_vmaster(struct arm_smmu_attach_state *state);
> @@ -1337,7 +1339,7 @@ arm_vsmmu_alloc_domain_nested(struct iommufd_viommu *viommu, u32 flags,
>   int arm_vsmmu_cache_invalidate(struct iommufd_viommu *viommu,
>   			       struct iommu_user_data_array *array);
>   #else
> -#define arm_smmu_get_viommu_size NULL
> +#define arm_smmu_get_viommu_ops NULL
>   #define arm_smmu_hw_info NULL
>   #define arm_vsmmu_init NULL
>   #define arm_vsmmu_alloc_domain_nested NULL
> diff --git a/drivers/iommu/arm/arm-smmu-v3/tegra241-cmdqv.c b/drivers/iommu/arm/arm-smmu-v3/tegra241-cmdqv.c
> index 710a4c694b94..83968116615e 100644
> --- a/drivers/iommu/arm/arm-smmu-v3/tegra241-cmdqv.c
> +++ b/drivers/iommu/arm/arm-smmu-v3/tegra241-cmdqv.c
> @@ -892,11 +892,15 @@ static void *tegra241_cmdqv_hw_info(struct arm_smmu_device *smmu, u32 *length,
>   	return info;
>   }
>   
> -static size_t tegra241_cmdqv_get_vintf_size(enum iommu_viommu_type viommu_type)
> +static const struct iommufd_viommu_ops tegra241_cmdqv_viommu_ops;
> +
> +static const struct iommufd_viommu_ops *
> +tegra241_cmdqv_get_viommu_ops(enum iommu_viommu_type viommu_type)
>   {
>   	if (viommu_type != IOMMU_VIOMMU_TYPE_TEGRA241_CMDQV)
> -		return 0;
> -	return VIOMMU_STRUCT_SIZE(struct tegra241_vintf, vsmmu.core);
> +		return NULL;
> +
> +	return &tegra241_cmdqv_viommu_ops;
>   }
>   
>   static struct arm_smmu_impl_ops tegra241_cmdqv_impl_ops = {
> @@ -907,7 +911,7 @@ static struct arm_smmu_impl_ops tegra241_cmdqv_impl_ops = {
>   	.device_remove = tegra241_cmdqv_remove,
>   	/* For user-space use */
>   	.hw_info = tegra241_cmdqv_hw_info,
> -	.get_viommu_size = tegra241_cmdqv_get_vintf_size,
> +	.get_viommu_ops = tegra241_cmdqv_get_viommu_ops,
>   	.vsmmu_init = tegra241_cmdqv_init_vintf_user,
>   };
>   
> @@ -1289,7 +1293,15 @@ static int tegra241_vintf_init_vsid(struct iommufd_vdevice *vdev)
>   	return 0;
>   }
>   
> -static struct iommufd_viommu_ops tegra241_cmdqv_viommu_ops = {
> +static size_t tegra241_cmdqv_get_vintf_size(struct device *dev,
> +					    enum iommu_viommu_type viommu_type)
> +{
> +	return VIOMMU_STRUCT_SIZE(struct tegra241_vintf, vsmmu.core);
> +}
> +
> +static const struct iommufd_viommu_ops tegra241_cmdqv_viommu_ops = {
> +	.get_viommu_size = tegra241_cmdqv_get_vintf_size,
> +	.viommu_init = arm_vsmmu_init,
>   	.destroy = tegra241_cmdqv_destroy_vintf_user,
>   	.alloc_domain_nested = arm_vsmmu_alloc_domain_nested,
>   	/* Non-accelerated commands will be still handled by the kernel */
> @@ -1312,7 +1324,7 @@ tegra241_cmdqv_init_vintf_user(struct arm_vsmmu *vsmmu,
>   	int ret;
>   
>   	/*
> -	 * Unsupported type should be rejected by tegra241_cmdqv_get_vintf_size.
> +	 * Unsupported type should be rejected by tegra241_cmdqv_get_viommu_ops.
>   	 * Seeing one here indicates a kernel bug or some data corruption.
>   	 */
>   	if (WARN_ON(vsmmu->core.type != IOMMU_VIOMMU_TYPE_TEGRA241_CMDQV))
> @@ -1364,7 +1376,6 @@ tegra241_cmdqv_init_vintf_user(struct arm_vsmmu *vsmmu,
>   	dev_dbg(cmdqv->dev, "VINTF%u: allocated with vmid (%d)\n", vintf->idx,
>   		vintf->vsmmu.vmid);
>   
> -	vsmmu->core.ops = &tegra241_cmdqv_viommu_ops;
>   	return 0;
>   
>   free_mmap:
> diff --git a/drivers/iommu/iommufd/selftest.c b/drivers/iommu/iommufd/selftest.c
> index b17cca7096b6..c6a1126cf8ae 100644
> --- a/drivers/iommu/iommufd/selftest.c
> +++ b/drivers/iommu/iommufd/selftest.c
> @@ -767,7 +767,19 @@ static int mock_hw_queue_init_phys(struct iommufd_hw_queue *hw_queue, u32 index,
>   	return rc;
>   }
>   
> -static struct iommufd_viommu_ops mock_viommu_ops = {
> +static int mock_viommu_init(struct iommufd_viommu *viommu, struct device *dev,
> +		struct iommu_domain *parent_domain,
> +		const struct iommu_user_data *user_data);
> +
> +static size_t mock_get_viommu_size(struct device *dev,
> +				   enum iommu_viommu_type viommu_type)
> +{
> +	return VIOMMU_STRUCT_SIZE(struct mock_viommu, core);
> +}
> +
> +static const struct iommufd_viommu_ops mock_viommu_ops = {
> +	.get_viommu_size = mock_get_viommu_size,
> +	.viommu_init = mock_viommu_init,
>   	.destroy = mock_viommu_destroy,
>   	.alloc_domain_nested = mock_viommu_alloc_domain_nested,
>   	.cache_invalidate = mock_viommu_cache_invalidate,
> @@ -775,17 +787,19 @@ static struct iommufd_viommu_ops mock_viommu_ops = {
>   	.hw_queue_init_phys = mock_hw_queue_init_phys,
>   };
>   
> -static size_t mock_get_viommu_size(struct device *dev,
> -				   enum iommu_viommu_type viommu_type)
> +static const struct iommufd_viommu_ops *
> +mock_get_viommu_ops(struct device *dev,
> +		enum iommu_viommu_type viommu_type)
>   {
>   	if (viommu_type != IOMMU_VIOMMU_TYPE_SELFTEST)
> -		return 0;
> -	return VIOMMU_STRUCT_SIZE(struct mock_viommu, core);
> +		return NULL;
> +
> +	return &mock_viommu_ops;
>   }
>   
>   static int mock_viommu_init(struct iommufd_viommu *viommu,
> -			    struct iommu_domain *parent_domain,
> -			    const struct iommu_user_data *user_data)
> +		struct device *dev, struct iommu_domain *parent_domain,
> +		const struct iommu_user_data *user_data)
>   {
>   	struct mock_iommu_device *mock_iommu = container_of(
>   		viommu->iommu_dev, struct mock_iommu_device, iommu_dev);
> @@ -827,7 +841,6 @@ static int mock_viommu_init(struct iommufd_viommu *viommu,
>   	mutex_init(&mock_viommu->queue_mutex);
>   	mock_viommu->s2_parent = to_mock_domain(parent_domain);
>   
> -	viommu->ops = &mock_viommu_ops;
>   	return 0;
>   
>   err_destroy_mmap:
> @@ -854,8 +867,7 @@ static const struct iommu_ops mock_ops = {
>   	.probe_device = mock_probe_device,
>   	.page_response = mock_domain_page_response,
>   	.user_pasid_table = true,
> -	.get_viommu_size = mock_get_viommu_size,
> -	.viommu_init = mock_viommu_init,
> +	.get_viommu_ops = mock_get_viommu_ops,
>   };
>   
>   static void mock_domain_free_nested(struct iommu_domain *domain)
> diff --git a/drivers/iommu/iommufd/viommu.c b/drivers/iommu/iommufd/viommu.c
> index a3a22b0e7c37..472381b96a8e 100644
> --- a/drivers/iommu/iommufd/viommu.c
> +++ b/drivers/iommu/iommufd/viommu.c
> @@ -33,7 +33,7 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>   	struct iommufd_viommu *viommu;
>   	struct iommufd_device *idev;
>   	struct iommu_device *iommu_dev;
> -	const struct iommu_ops *ops;
> +	const struct iommufd_viommu_ops *ops;
>   	size_t viommu_size;
>   	int rc;
>   
> @@ -49,23 +49,26 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>   		rc = -EOPNOTSUPP;
>   		goto out_put_idev;
>   	}
> -	ops = iommu_dev->ops;
> -	if (!ops->get_viommu_size || !ops->viommu_init) {
> +	if (!iommu_dev->ops->get_viommu_ops) {
>   		rc = -EOPNOTSUPP;
>   		goto out_put_idev;
>   	}
> -
> -	viommu_size = ops->get_viommu_size(idev->dev, cmd->type);
> -	if (!viommu_size) {
> +	ops = iommu_dev->ops->get_viommu_ops(idev->dev, cmd->type);
> +	if (!ops) {
>   		rc = -EOPNOTSUPP;
>   		goto out_put_idev;
>   	}
> -
>   	/*
> -	 * It is a driver bug for providing a viommu_size smaller than the core
> -	 * vIOMMU structure size
> +	 * It is a driver bug to omit the required operations or provide a size
> +	 * smaller than the core vIOMMU structure.
>   	 */
> -	if (WARN_ON_ONCE(viommu_size < sizeof(*viommu))) {
> +	if (WARN_ON_ONCE(!ops->get_viommu_size || !ops->viommu_init)) {
> +		rc = -EOPNOTSUPP;
> +		goto out_put_idev;
> +	}
> +
> +	viommu_size = ops->get_viommu_size(idev->dev, cmd->type);
> +	if (!viommu_size || WARN_ON_ONCE(viommu_size < sizeof(*viommu))) {
>   		rc = -EOPNOTSUPP;
>   		goto out_put_idev;
>   	}
> @@ -104,16 +107,13 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>   	 */
>   	viommu->iommu_dev = iommu_dev;
>   
> -	rc = ops->viommu_init(viommu, hwpt_paging->common.domain,
> +	rc = ops->viommu_init(viommu, idev->dev,
> +			      hwpt_paging->common.domain,
>   			      user_data.len ? &user_data : NULL);
>   	if (rc)
>   		goto out_put_hwpt;
>   
> -	/* It is a driver bug that viommu->ops isn't filled */
> -	if (WARN_ON_ONCE(!viommu->ops)) {
> -		rc = -EOPNOTSUPP;
> -		goto out_put_hwpt;
> -	}
> +	viommu->ops = ops;
>   
>   	cmd->out_viommu_id = viommu->obj.id;
>   	rc = iommufd_ucmd_respond(ucmd, sizeof(*cmd));
> diff --git a/include/linux/iommu.h b/include/linux/iommu.h
> index ef5043752a36..f27064917df7 100644
> --- a/include/linux/iommu.h
> +++ b/include/linux/iommu.h
> @@ -46,6 +46,7 @@ struct iommu_dma_msi_cookie;
>   struct iommu_fault_param;
>   struct iommufd_ctx;
>   struct iommufd_viommu;
> +struct iommufd_viommu_ops;
>   struct msi_desc;
>   struct msi_msg;
>   
> @@ -669,16 +670,8 @@ __iommu_copy_struct_to_user(const struct iommu_user_data *dst_data,
>    *		- IOMMU_DOMAIN_DMA: must use a dma domain
>    *		- 0: use the default setting
>    * @default_domain_ops: the default ops for domains
> - * @get_viommu_size: Get the size of a driver-level vIOMMU structure for a given
> - *                   @dev corresponding to @viommu_type. Driver should return 0
> - *                   if vIOMMU isn't supported accordingly. It is required for
> - *                   driver to use the VIOMMU_STRUCT_SIZE macro to sanitize the
> - *                   driver-level vIOMMU structure related to the core one
> - * @viommu_init: Init the driver-level struct of an iommufd_viommu on a physical
> - *               IOMMU instance @viommu->iommu_dev, as the set of virtualization
> - *               resources shared/passed to user space IOMMU instance. Associate
> - *               it with a nesting @parent_domain. It is required for driver to
> - *               set @viommu->ops pointing to its own viommu_ops
> + * @get_viommu_ops: Return the vIOMMU operations supported by @dev for a type.
> + *                  Return NULL if the type is unsupported.
>    * @owner: Driver module providing these ops
>    * @identity_domain: An always available, always attachable identity
>    *                   translation.
> @@ -729,11 +722,8 @@ struct iommu_ops {
>   
>   	int (*def_domain_type)(struct device *dev);
>   
> -	size_t (*get_viommu_size)(struct device *dev,
> -				  enum iommu_viommu_type viommu_type);
> -	int (*viommu_init)(struct iommufd_viommu *viommu,
> -			   struct iommu_domain *parent_domain,
> -			   const struct iommu_user_data *user_data);
> +	const struct iommufd_viommu_ops *(*get_viommu_ops)(
> +		struct device *dev, enum iommu_viommu_type viommu_type);
>   
>   	const struct iommu_domain_ops *default_domain_ops;
>   	struct module *owner;
> diff --git a/include/linux/iommufd.h b/include/linux/iommufd.h
> index d1fd7888fc91..5f5c67b24134 100644
> --- a/include/linux/iommufd.h
> +++ b/include/linux/iommufd.h
> @@ -148,6 +148,15 @@ struct iommufd_hw_queue {
>   
>   /**
>    * struct iommufd_viommu_ops - vIOMMU specific operations
> + * @get_viommu_size: Get the size of a driver-level vIOMMU structure for a given
> + *                   @dev corresponding to @viommu_type. Driver should return 0
> + *                   if vIOMMU isn't supported accordingly. It is required for
> + *                   driver to use the VIOMMU_STRUCT_SIZE macro to sanitize the
> + *                   driver-level vIOMMU structure related to the core one
> + * @viommu_init: Init the driver-level struct of an iommufd_viommu on a physical
> + *               IOMMU instance @viommu->iommu_dev, as the set of virtualization
> + *               resources shared/passed to user space IOMMU instance. Associate
> + *               it with a nesting @parent_domain.
>    * @destroy: Clean up all driver-specific parts of an iommufd_viommu. The memory
>    *           of the vIOMMU will be free-ed by iommufd core after calling this op
>    * @alloc_domain_nested: Allocate a IOMMU_DOMAIN_NESTED on a vIOMMU that holds a
> @@ -190,6 +199,11 @@ struct iommufd_hw_queue {
>    *                      does, it should set it to the @hw_queue->destroy pointer
>    */
>   struct iommufd_viommu_ops {
> +	size_t (*get_viommu_size)(struct device *dev,
> +		enum iommu_viommu_type type);
> +	int (*viommu_init)(struct iommufd_viommu *viommu, struct device *dev,
> +		struct iommu_domain *parent_domain,
> +		const struct iommu_user_data *user_data);

The "viommu_" makes sense in the iommu_ops hook names but not so much here in iommufd_viommu_ops.

I do realize it is still better for grepping but I find myself ai-grepping more these days so dunno :)

otherwise

Tested-by: Alexey Kardashevskiy <aik@amd.com>
Reviewed-by: Alexey Kardashevskiy <aik@amd.com>

Thanks,

>   	void (*destroy)(struct iommufd_viommu *viommu);
>   	struct iommu_domain *(*alloc_domain_nested)(
>   		struct iommufd_viommu *viommu, u32 flags,

-- 
Alexey

