Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797291661;
	b=pRYOQdtojJMIM70mtjrxxxWj5bNFsodiK4C0Rlno44xsw3uy4NZZEItjliwZHUwu0aYf
	 1sVoSnCZYqzeWA/130uOs3iQ6R6fpTyQ6JKhn3ZAmQhwdMqjEINg1o8pAYKHUiv3G7TxP
	 Aw1m6kKnO5VCt902kvH165Z5/Rax6iG0agAe29vCgA2v9iQGyiKHCw+5dQtwC4oR8U6y0
	 18U6/YwtayWGxi9YOs1KoNMcqER9EHVX0g+ndBtqnMCa14z94FWElMoP3r4muck/wFiuC
	 aXJS5MXowwXSRexuPZjnIoRrT7TAL9eXr1q1gZUsNcQEXUUXdQzm2NdagvWlSS8yjHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291661;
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
	bh=7S6AgSwHVL57d6GrQ1WQGxnfx45zHCszJ8XHRlnhSKM=;
	b=ZR/Yd1LG/YzH2rguu3lXkAhBKg0OKMMavgtZDMtp1NMr9vFWcF0/j3f2rC3MTHaHdSPl
	 3pXbKAVI9CDXiXhtuXNk4geVamuHgYHsDJWSVKfTGGY32lrzVGSa2BdO/eg0078GpyFgD
	 TrD6a42jPghcslT1tQy8lp3o7mvZWzEl4/DHPCgFAvRyh7ve/+pG6Z4yGXrlnL30qSkRh
	 3+q8BzWY+NTlIGolgdmElYc+QbkZuabcqmmx7gIqXo63u9AS1hAyRuzoCiD7HCWRgWfUY
	 O+9fHHMYSr2NlvjPX7uLEE23KHTqKk2lj/I0tLa1x82jq2ETTMzE6c9JUEBoTyaUFRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Bhr+uYs1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.55
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010055.outbound.protection.outlook.com [52.101.56.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D131C606A31F;
	Mon, 14 Dec 2026 23:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D131C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Bhr+uYs1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NDc4m1dgbWWMg1z0d42xXxvpU9zxkOrIupBSwKQE86yZ2SdiM06O/noa2+JAEYTDpFmhz2CPVBLakO/yev/LV3Yhu6uYxaaOqmF43ON825JbISzmBYFEUHaahxh1qkLnOMR2EsX51Gh9JcB3iuEHAfR4M2pnZP8q1I4eXtvqdYQaCuqG0+3GmDAPsF9jdfA3G91uGxcSJgI4tZFycmtjZxtXkv8MQQPrNePUlTy9uyB3bUZ10LTDaLXrJtxZbgmfQJLr4OOnBH+Zs8Mf1GOwHiCTHgNBCC0Mm5Qpz8tQksDTs2i8p+VRrloZRm7Fb0DDTcvdPnTPFbaBd/7oJPNtLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7S6AgSwHVL57d6GrQ1WQGxnfx45zHCszJ8XHRlnhSKM=;
 b=UXIS+BkgCWOYD8x4W0JgwvQRCo7WOURzsLsJNq2ViUP05+G9H5iphwYhs3hohrNqh6/q5COlAI3wAm/ykXoDn67pxMzEl0kDHcaNxmlAnqrCXzirFCmgjIVeXTEFYytVCCAR1srrDlB3PcB4HbVORQF8wKDfRiWy5a+Q+JQl+2uuiHxe1DtK1SG7WvAC1xFquu61J2OIMMtCBjzTqn9aOKTm/fQY6cYKQfKTtkX3nhOPJBWaPbUwGUwoKbQwLUOSL0cMBX2zMXBeKBcFhrBN35mspKBU/yoxgqNwFniuqqRkeprhwouq0ZQODDZYevI1g7Fhh8kWPjd/qYe4/nM+6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7S6AgSwHVL57d6GrQ1WQGxnfx45zHCszJ8XHRlnhSKM=;
 b=Bhr+uYs1Nm4IIe1Xw3eJTdY9Q904VIyQ6HFACK6Qi4QLdTxml5vu2bO+cz7Tqri5odnBSQEU8ZBmLZbJ1PDL4PmZR5KH61LcX/ZA1ROlN9iV8v1V5Oozx0cf8QNSqx4uRbgU/VdZYHSqg+bOw0rFIODNkysCXDZYl1AXb2R9wug=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by FT1PR12MB100801.namprd12.prod.outlook.com
 (2603:10b6:170:35::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 23:40:57 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 23:40:57 +0000
Message-ID: <d5170aac-868f-4a72-bec3-d68c7e8dbe2b@amd.com>
Date: Tue, 15 Dec 2026 10:40:46 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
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
 <20261125081121.379481-9-aneesh.kumar@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261125081121.379481-9-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0175.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:249::26) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|FT1PR12MB100801:EE_
X-MS-Office365-Filtering-Correlation-Id: 90b4e2d3-e375-410e-6c2f-08df5a3bb36b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|1800799024|366016|56012099006|4143699003|11063799006|6133799003|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261022113327099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nNpMQdmCV2v8NDIpFz6jI22tfzcwpHfZ/jhFxT46YhAVk+23PAlS+C/vMvhxoePJ8vgkbjIBdqMeXSVBFTZ7js8sDoWK5Cug7NXoBZGjKXUvjs5T42k0z5I9GvqCqXimPSu8s9P7M4B3zD7rS+LVQC1zQ9zgqSqjjLh5HEjCV7c9Ecqy8RtWVOeWXtrWqpD/7nCLcI+iRVcS08DbqBdg4lBf+QvALSFe67IuYy6EdROpNUol1GP+/mK4+IxqW+RAbqjYAHU0Z9vaF2XGlTjAy/g5ITtRnuD7IqnNIQD0AW5NsE2fXh7fkB5yFHbBoiQiYdoev9FYcK39jnFGzwNlR1wObXDr1xByWB7xS9y9TjgOSVop+oDwQQp8PaEkqXaMWKoJVsiaeCyct/nmzm9PUvLjJXL8tF1TuLUo5oF3HQG/3kW2gVtR/dqIUEUki/OtSaAIxUoyrGSnYzAOWXoGDQCl+7MEj1VPxi4fk5wsORPLBKrPLkCHyqBrxyaUPPciNIlzFCt2L+PBDyUEB+q8EFNVHX4gLNEV6r9mveIj8d8WNwk3S5/iK0b9hrG5zamyO2AAmgtW9IAFqfZGklFpvcVaruqvwyk1yRj1kEv1vhhG8a8wS4ShJ2laQ676yX1m1LyIHAb+I4uhiEggxt1JsAWjFOEohpNrVIUeOIIwINA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(56012099006)(4143699003)(11063799006)(6133799003)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022113327099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z0pmSGpoSnI3WExYb0JlczVxUmtmSlh0aFVWTFBCL0Q4OFY3YXlIWkhjOVRL?=
 =?utf-8?B?YVYrWnhhWVBxMldqbEhINlhxejUyWjlmUXpkSlpxOGxUak9zLzJES0Iwa3cw?=
 =?utf-8?B?RFpwOHVON3ZCTTMrTVA2ZElUMGczRUVNSjlmMlJ1YWNiUHJBUEMxLzFXU1o0?=
 =?utf-8?B?Sklnd0VYV1U5QkFFS0VFazRhbnlhVHJvcHlKK0dsL29UY2ZuVllnME5RbEFH?=
 =?utf-8?B?S0pJb1RhcVlWL21ITEZQTm1LRTVYeDl0VUU5bmI1NmFyd3VtaXIveHRNRUVn?=
 =?utf-8?B?d28yZGJSdHVFTW16THN4TURGTlNMY0hwK2dRSzZwMERxekpBUEhncGFtc2p1?=
 =?utf-8?B?eGoveXhHTVo5dHo1bXVnWkZlV2VjZTlGUDM2V0gwc0srY0hBMXUrNFd3d3Jr?=
 =?utf-8?B?dWF3Z2l1TTk4NDgwTlQrbUdoM1hyVlYxYUxrbTU4aUNDdlZZLzBvWGQ3Szgw?=
 =?utf-8?B?S2FQZmRlU2hHZ0NLOUxWejViRE80ek4yOXNWVytVZ1RCMTUwcmlzcU1NN0hz?=
 =?utf-8?B?R1pIMFpYNDU0Qld4ZWxlMEZkU0c5Mit1UzJBOVk1a0NLWlY0cVJJakZvSzVj?=
 =?utf-8?B?aTZKY200QkFjYmFXN2lWWjE3WUFWYmdOUXNVQkxkSE55UU5RVjg1QmhRSzZ5?=
 =?utf-8?B?b2JveVVLRVZCbVNVRXltcUVnb0w5aTFUczV1VkZRYVcwcktWNFpPdGpTRTE3?=
 =?utf-8?B?TUFvNTg5RkdaMFluWGkwVFo2czJxeERsMEhlRllsQUpyMTRTUG91Q0FKT0Ny?=
 =?utf-8?B?VXdLbXNQN2JkaWd2a1hKV0ZWWnZKRkc5cVlRMFVrTi9aNzBId1dJdWc5QVpz?=
 =?utf-8?B?N2lpeFZaSlN5RWgyU2NKWXdtOGFnWm1vRU56K2dUNjR3MnNBcXdQSEhkUWpL?=
 =?utf-8?B?YW5SUFVVcFdUQVNiV2JnTHphZUZ3d09WU3FWNGdUdWc1U3BNUE0yNjFKcE9h?=
 =?utf-8?B?aEZmWVpvOVcyWkxGYlo1S1phNFhxOHVrYjBIR3RsWldMNG9hR0FmRVpSOXU2?=
 =?utf-8?B?NnBDRGp1OHphalBvV1AzTmFENDNkT0ExRVYwTldnVVlYTnEzQi9iOFJLL3ZU?=
 =?utf-8?B?RW1oRXVSbkdET3JsWm9wRHFRQkZmdlJJRy8wczZ4Yi83bmF1SGVLcFR5QVFD?=
 =?utf-8?B?eGU0TEQzUVYvaVNDVGJtS2NNNHMrd1N0VktUU2NGMXhtME43VW81YnNPcHlZ?=
 =?utf-8?B?ZzY0SEFyb0JNT2hwczRINGpQcnBZYkFtT29YSXJBdTdwc0p4bHJYNUtyRnBq?=
 =?utf-8?B?aU85UXl5dDRvbEFHRlBMdmFtbXI3cjAxcFBtUEF0WWxpMVVLU1BFSVdxcy9U?=
 =?utf-8?B?TlJWcmJ0K3Jobk5naXlJZHFvWThmLzNxVzl1dkhIVENwSDc5SmFBSHFycUU2?=
 =?utf-8?B?a3VhdzJoUTVGT1Yxc3ZBUFlmSG5GdUVSdlg4TG5BcEZVdGlIY2piZmRBcjZV?=
 =?utf-8?B?aGxRMlJCL2NMZkVDY3BIeUg5T1lOcVA1RFUrTVEvd2xkYnVNemRYWjV5YXFV?=
 =?utf-8?B?V1JXUEthSXpjWXArNHZlWVNuRWVMdTY1aUE5RUFkOGFLaU9wK1dUWVk4Uy9V?=
 =?utf-8?B?alA4a0wwNFFqam9ZSmp2RmwrN212enY1VnZCV3FvTGdsTGwzNi9vSThXMnM4?=
 =?utf-8?B?bzQwZjVYQndObFpyWi9HdmtjVlp3M2JabHVFZUFwT081OUlMWkEyVm5CZVAy?=
 =?utf-8?B?VGI5NlpsM3BQR290Nnk1TTBlSzI3RTZyMjVycGxSQWFSbGw5NmRVU1VKV1o2?=
 =?utf-8?B?YmJvSEpsQ1Y4VGFSS1E4TE5SYXBJT1JyalV5L2kxbFp4aGhwb2RvQzFqVkQ5?=
 =?utf-8?B?bFlOc0tmRXhpN1MrUFJZWnBpV2puQ0IvSHl2ajd0VWMvR21oRXR6RlFXYTFP?=
 =?utf-8?B?T1JyOU5BSkhOR29FUGhDMlkyOW0yaW0wb2JuZVRLWW9SK0JSV0JpUjRKZGZa?=
 =?utf-8?B?VThZTGpXenR4eUFQS292QkxsbEN4SDhOWHJxTlpOcHgrR29qZWwyQ2tXV1pa?=
 =?utf-8?B?NkJ5RWdnT2VSdkxuWXZpT2lvdVhHNFlyOEJ4dytEb0ltV25wdEZ0a0hGY0N2?=
 =?utf-8?B?ekprZ0RXbTRrc2lCd0J3VW1pa0JyK2IvOGVuMjFMbDhHMitveENCeDBSbGhW?=
 =?utf-8?B?K3g1Y2VidzBkblk5OGlLeWxiZm0rTVlwc2drbm9yTlVsUytCZTJZckQ2azZ3?=
 =?utf-8?B?cnNzZm1RTnlMdDVIdWR6YW1TbDJobitJanBBcjYxb2lyQVRITlY2TTY5d0tH?=
 =?utf-8?B?bERpd2ZZb3MrVWs2d1M1cmdpL1g4WTV0akhqYXlmcWVtMTZXUytKcjR6L2xo?=
 =?utf-8?B?Y0ZYTVpIRFhWZzNNZnNOb0l0WTk5K2VMc1FicUVXOEhDbEQzdXhRdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 90b4e2d3-e375-410e-6c2f-08df5a3bb36b
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:40:57.0855
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LMbMeZrDndSLtKWF5JPlpscRrR9k1zfA/hWNDphJW241CIJJVztlwjZ99l9AlON52G1lE1hrBoNsQYTwQa78Rw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB100801

On 25/11/26 19:11, Aneesh Kumar K.V (Arm) wrote:
> Add IOMMU_VDEVICE_OP to execute operations on a vDEVICE using separate
> request and response buffers. Each operation defines its request and
> response formats, with response capacity checked before changing device
> state.
> 
> Look up the vDEVICE and check its supported_ops mask before dispatching
> an operation. Reject out-of-range operation numbers before testing the
> corresponding bit. Backends set the mask during vdevice_init().
> 
> This patch defines no operations. The default dispatch returns
> -EOPNOTSUPP; later patches can add operations independently.
> 
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Kevin Tian <kevin.tian@intel.com>
> Cc: Joerg Roedel <joro@8bytes.org>
> Cc: Will Deacon <will@kernel.org>
> Cc: Robin Murphy <robin.murphy@arm.com>
> Cc: Alexey Kardashevskiy <aik@amd.com>
> Cc: Lukas Wunner <lukas@wunner.de>
> Cc: iommu@lists.linux.dev
> Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>   drivers/iommu/iommufd/iommufd_private.h |  1 +
>   drivers/iommu/iommufd/main.c            |  3 ++
>   drivers/iommu/iommufd/viommu.c          | 37 +++++++++++++++++++++++++
>   include/linux/iommufd.h                 |  3 ++
>   include/linux/tsm.h                     |  1 +
>   include/uapi/linux/iommufd.h            | 33 ++++++++++++++++++++++
>   6 files changed, 78 insertions(+)
> 
> diff --git a/drivers/iommu/iommufd/iommufd_private.h b/drivers/iommu/iommufd/iommufd_private.h
> index 25236caf554a..b9a804adb594 100644
> --- a/drivers/iommu/iommufd/iommufd_private.h
> +++ b/drivers/iommu/iommufd/iommufd_private.h
> @@ -730,6 +730,7 @@ void iommufd_vdevice_destroy(struct iommufd_object *obj);
>   void iommufd_vdevice_abort(struct iommufd_object *obj);
>   int iommufd_hw_queue_alloc_ioctl(struct iommufd_ucmd *ucmd);
>   void iommufd_hw_queue_destroy(struct iommufd_object *obj);
> +int iommufd_vdevice_op_ioctl(struct iommufd_ucmd *ucmd);
>   
>   #ifdef CONFIG_IOMMUFD_TEST
>   int iommufd_test(struct iommufd_ucmd *ucmd);
> diff --git a/drivers/iommu/iommufd/main.c b/drivers/iommu/iommufd/main.c
> index 9a921b153162..44ac819b3f4e 100644
> --- a/drivers/iommu/iommufd/main.c
> +++ b/drivers/iommu/iommufd/main.c
> @@ -450,6 +450,7 @@ union ucmd_buffer {
>   	struct iommu_ioas_unmap unmap;
>   	struct iommu_option option;
>   	struct iommu_vdevice_alloc vdev;
> +	struct iommu_vdevice_op vdevice_op;
>   	struct iommu_veventq_alloc veventq;
>   	struct iommu_vfio_ioas vfio_ioas;
>   	struct iommu_viommu_alloc viommu;
> @@ -510,6 +511,8 @@ static const struct iommufd_ioctl_op iommufd_ioctl_ops[] = {
>   	IOCTL_OP(IOMMU_OPTION, iommufd_option, struct iommu_option, val64),
>   	IOCTL_OP(IOMMU_VDEVICE_ALLOC, iommufd_vdevice_alloc_ioctl,
>   		 struct iommu_vdevice_alloc, virt_id),
> +	IOCTL_OP(IOMMU_VDEVICE_OP, iommufd_vdevice_op_ioctl,
> +		 struct iommu_vdevice_op, resp_uptr),
>   	IOCTL_OP(IOMMU_VEVENTQ_ALLOC, iommufd_veventq_alloc,
>   		 struct iommu_veventq_alloc, out_veventq_fd),
>   	IOCTL_OP(IOMMU_VFIO_IOAS, iommufd_vfio_ioas, struct iommu_vfio_ioas,
> diff --git a/drivers/iommu/iommufd/viommu.c b/drivers/iommu/iommufd/viommu.c
> index 0dbd382eeb98..a3a22b0e7c37 100644
> --- a/drivers/iommu/iommufd/viommu.c
> +++ b/drivers/iommu/iommufd/viommu.c
> @@ -1,7 +1,11 @@
>   // SPDX-License-Identifier: GPL-2.0-only
>   /* Copyright (c) 2024, NVIDIA CORPORATION & AFFILIATES
>    */
> +#include <linux/bits.h>
>   #include <linux/file.h>
> +#include <linux/cleanup.h>
> +#include <linux/tsm.h>
> +
>   #include "iommufd_private.h"
>   
>   void iommufd_viommu_destroy(struct iommufd_object *obj)
> @@ -121,6 +125,39 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>   	return rc;
>   }
>   
> +int iommufd_vdevice_op_ioctl(struct iommufd_ucmd *ucmd)
> +{
> +	struct iommu_vdevice_op *cmd = ucmd->cmd;
> +	struct iommufd_object *obj;
> +	struct iommufd_vdevice *vdev;
> +	int ret;
> +
> +	if (cmd->__reserved)
> +		return -EOPNOTSUPP;
> +
> +	obj = iommufd_get_object(ucmd->ictx, cmd->vdevice_id,
> +				 IOMMUFD_OBJ_VDEVICE);
> +	if (IS_ERR(obj))
> +		return PTR_ERR(obj);
> +
> +	vdev = container_of(obj, struct iommufd_vdevice, obj);
> +
> +	if (cmd->op >= BITS_PER_TYPE(vdev->supported_ops) ||
> +	    !(vdev->supported_ops & BIT_ULL(cmd->op))) {
> +		ret = -EOPNOTSUPP;
> +		goto out_put_object;
> +	}
> +
> +	switch (cmd->op) {
> +	default:
> +		ret = -EOPNOTSUPP;
> +	}
> +
> +out_put_object:
> +	iommufd_put_object(ucmd->ictx, obj);
> +	return ret;
> +}
> +
>   void iommufd_vdevice_abort(struct iommufd_object *obj)
>   {
>   	struct iommufd_vdevice *vdev =
> diff --git a/include/linux/iommufd.h b/include/linux/iommufd.h
> index c15d80f611b9..d1fd7888fc91 100644
> --- a/include/linux/iommufd.h
> +++ b/include/linux/iommufd.h
> @@ -125,6 +125,9 @@ struct iommufd_vdevice {
>   	 */
>   	u64 virt_id;
>   
> +	/* Supported vDEVICE operations; set by vdevice_init(). */
> +	u64 supported_ops;


(Not) having hooks in iommufd_vdevice_ops seems like a more obvious way of advertising support for particular features, why this bitmap?

-- 
Alexey

