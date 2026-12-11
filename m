Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796948683;
	b=A33h7XrdXMc8+nvTE5sTTVGVBxb2FNXqJ0klxej/0SfVr3uQ29Xoh1OCrR+xbUXlJ9da
	 6x95DVcyLlBhLBVTwpCQiOhui+fP4Qb/eP8reaCbmob/ZXT0moYaLwmymsIEaivn3nWNi
	 UEo9sK8RfE50Yn9aamSUWgNgsP4f0kloMuPj9Jyyy5S4UxZcFy3pmibQj5bLxFRfsFwsm
	 yEIIoyp7gYBzf7VuHw1Va4fpB9DaD+3/wr6cvt1GmHBE8k+q3/MnL4uhMsU1+fiSqYfSh
	 9Js8wgKEUZCyCH2WQ459Za6Cwg5KvfPyP+Dm+DY9DgP9ug0s5LIAs28YVnvY7xWNDcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948683;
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
	bh=C0PeF5S9mCPBtvvsISQ97lRobQj1v1dlu5t0E+OnL5w=;
	b=e16Jvwr6eNhaaifgx5wv0wCL2p/aTLagn2rMbCM1UDBYk6x3CRm4Q+Q2HEtreJA6fNpU
	 WoVs7FbtRrqT+7G0pBpvFZh5+FdcbVCf8i9XLjH1GNUBogQSSoJCaN56o936vrKf4IZMA
	 AfwVMFtwoBC4K9p2fGqLQjISIMOgHJLh3+5pxKwPv9a7idKKQJkr7ZwZAh0IhxoLBUKuH
	 C/rGO5BBzPr8DtwCFByB3yQ963h/R/f34Jnu/3XqEgjmXSpWVDx+jkl78B6Ww6hBDzto0
	 NEIPEzy3Nt1j2SZZUAoI60dhxbc2JPkqjbb+qdob0dhq5R6NYR+qvHe+dViI4NA+ckA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VThhvbs4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.62
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010062.outbound.protection.outlook.com [52.101.56.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2A3606A31A;
	Fri, 11 Dec 2026 00:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B2A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VThhvbs4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uDjG+qEEBhj6T2HTU9FBLu4e4Gz1KItpobcgSKzy81RwTthTTugeVXd4ph9OxOSHKiJ+kfaPWen+J8qtUcklPLAD7klHjt6nGjw54CqdWRIScqay17oNPlWQS7SLBvgFWzu/hVU4oYmU33+4gDxGEmkC/joYAJVhi2H0s+Ix90+PEnZy2HRojsPG8R5WftOzZJHFk6NjFz/ayzYK1ACY+jFVI6aSR4XGb+0HQZPt54TtenDOQ+A4x70bEfiGiZYEar8jpgmzUnNNL9IxIHH9ffwaKkk4b8P8G+CI6lfchEn/KHbdFqspf8PUW7k/pQys4PQs/0AElWScUBnUPMCyEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C0PeF5S9mCPBtvvsISQ97lRobQj1v1dlu5t0E+OnL5w=;
 b=Aie2pxsJWhXnSSMuudeCIGVwzAvh4j0HNsO18C1KQvVPNduoR/CPU+YnCmoh0YurthKHYErxMjcMvQdyViyBDVm5ZBsX1gewDTSIV88gR5A1Mk24RXnSqd9SVpaDGVglylOymoS4z0IHV+CFyGGKWWJlqgzrM1juJUA9Q5fRtdxuXA8Nbyk4olAky8vg+iEb1TujnbErP9AucVsfIUdZ8oowcY/jgPrvaa8TM/OBI805dS58ynqArHaqCgczPwhRJuzyLCpJuD+dKoEPPXGDgRE4jRWJQXSfEPoVFRyjHUA6kBKEAclYzHC/TaCFzbTYtKRizjoFaJC/QjBkdbG/oA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C0PeF5S9mCPBtvvsISQ97lRobQj1v1dlu5t0E+OnL5w=;
 b=VThhvbs4G1Tb4uZGJwLuiUvR3jhHeNNiA7UZTtOTeDXq6tnXTK8Iw5LomoTvhEzcKpT6rawM5cPK9zFs4d2hmNsThQAUaELoFmFlhUQsQrig+OD4K5+AUzmeI8pE0NKKeQNcHy7ERXaBDhiuczAY2eIktWEK+BluM8RSqFt09rE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by DS0PR12MB8561.namprd12.prod.outlook.com
 (2603:10b6:8:166::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 00:24:37 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 00:24:36 +0000
Message-ID: <f3377462-7e89-4d7b-ae1f-b09e43746726@amd.com>
Date: Fri, 11 Dec 2026 11:24:24 +1100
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
References: <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca> <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>
 <20261208133412.GV1074888@ziepe.ca>
 <8ee00526-4c45-40aa-9b36-c3282d4bcc6d@amd.com>
 <20261209130025.GB1074888@ziepe.ca>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261209130025.GB1074888@ziepe.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY6PR01CA0143.ausprd01.prod.outlook.com
 (2603:10c6:10:1b9::21) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|DS0PR12MB8561:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d2eb993-6f99-4287-ec4e-08df571d22e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|22082099003|18002099003|10067099003|56012099006|261022105027099003|261022115727099003|261026140227099003|261021135927099003|261028144727099003|261026121527099003|261021121427099003|261102123227099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	cFSR6g2OuDBG2kiqiQxmfG69DmwZTu960CfXhEpxY80mdkEwz50iEoV5vNtSHFelRe7RRQOTRj/r4tRAXJGjb+m/Yvbfxk/4j8MbxguZtz18YNxgksE6c2VTzahEZwgrOwnqMzqw3Den6NS+gsNxk8rULN3sBspWxwQMtiTcwDwoLno7ErG2AinUeBpTnqABvH5YRVQCUw/t2ldqmYourSP2S/mMiJr+FeAR/p/E9Xvjg8j9e5h0OkGy4lgJ/djDcSDN8to215ACJpLf8/UbFSufKKQyRSKs05+Sq+DNZgpNnj/qL12jgYN6W+gmoqEF+KrssOFJpqQgKMjmMPkfIPjP4FVICzuERYtf0TzTQCiumTlcLEAnNOaaIb3fths7N/AKhw3bsO5T4w/0xcZf0llPVVItPTluJIdxmQGb+eknFEJa+e+OViV4BehGVrq+Uk/1LXVlVda70W+lpVohXaYO/hmIf89aDc1V2xBqCH0KSM3IgLHTdHCNG2w4s8fYhzCtniVNOZLGQ66oQhyY78PtERbDvfIMzCAjAuixCtWyip3J7nc1su4r1gkPSPzsXU2v3mwwkRSVyg+iAtwzsL3NyXydUTpvTDdQtc09dhYhyg0KQdRam0Ri3yGCxRmutARvC3OY/VzWt8KMNulBpPxIdJSicPCUmlr3XECpEYI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261022115727099003)(261026140227099003)(261021135927099003)(261028144727099003)(261026121527099003)(261021121427099003)(261102123227099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SUtEQ0FRcEhmWDlMYkY3aDk3bnJTL1hRdTJJUStzeFdod0FhMVVzUkRzSVRl?=
 =?utf-8?B?WlA1MEJKVjhIajl2QjZ1bTlMUUtCc2J1NVpjeVhFM3ZmeFpuRjVkdkV1NVZB?=
 =?utf-8?B?MURDbllhZjN2N1RZQ09WMUJMR1AwSFlzb1dHRVdDTzYwVnpBejhkV0R3TDNX?=
 =?utf-8?B?YTVrREJ3eW9vK3VpVzJnM1VDdXFWUDRBVlFTWGtYaEw4VkI1eFBYcmJPOVRi?=
 =?utf-8?B?Q3IxMUQxdWlxRW9YdVFqc2d0WHpwU0w1a0FleFgrYlJlNlN0aGd0c3dOVFky?=
 =?utf-8?B?STlIQ1FtcWVWRzhyR2JuZW5aTlZoTXRNeWFFcElScG0xcVI5NTQwYXRSSmxm?=
 =?utf-8?B?Vm9BL3RRYjgvb3hqaHJEUFFZNGJaQVBoYllodHowUFJLY0F0N29GZUdZTkxY?=
 =?utf-8?B?TWlnMFdQZW94WTZLbS9lUkxvalVoZ3FhTU1oeTVLRHVVY1VPUDZTcndQQlNx?=
 =?utf-8?B?SnhKRXVVWDUzOGdDUTQySlh5SlB6SVN5Q29HUXhqaTZKWUVUNEQ4UWdXM0ho?=
 =?utf-8?B?eDdHcjlHaTZqN09vYjlNSFlpSWV3VzB1V3dLeUZ5RjdBaktZNGloWnh1Rndn?=
 =?utf-8?B?S29uankvNVdrelZhTHhWc3Ywd1R5cExCZFRzK1dJK0ZjOUdnb0xDTnlXOVRP?=
 =?utf-8?B?bGFDVlJsRWprV29HcW9JcWl2eXp1Q3dUVUFMYjhvR2Nwa3RDVGF1T0hjdzZE?=
 =?utf-8?B?WWRHUVIzdWNTbnZjaGl2QTI0c3NKcThnUnl0Y1Z1dTNQTFlvVFoyY0RvQ3Ax?=
 =?utf-8?B?b3JIcElqZVBtVjN5aXBJYzFPLzJ1WmRRaEdlSSs4dVBWOWg1ZXU5MlpiY2Va?=
 =?utf-8?B?K2poY3M2MkdsL2sya2NPTkIwd1ZvZWhXTWY3OHJ2QjBBVUd0VFcyR1RaNHVv?=
 =?utf-8?B?ajJGb3gxcGVSK3BGNjI5eXZpblh6WHBHaWE5YXcyVnVmbk5vMlJKU0Rna1RD?=
 =?utf-8?B?S3hLYVB0OXhoTUZoajg1QWg5OEg2YkpKUGNsL1Q0cUF0ci9SNDFyMlNmYUpL?=
 =?utf-8?B?SmY2VSt5SzNvdENBYytOSWhDLysxR0wxd20rQ1pZWXhGQjdpbFFnUEtrOFhR?=
 =?utf-8?B?Y0pMc1JmaGlKRkhPcEdWRkF3dC9GQU1UUGJ3YmRGMzVuaksxK3VYV0NWNldO?=
 =?utf-8?B?Nkp3dWZCeDNYakt1VDlHY0lSKzhYMGRoakFiVUxEb3NjQWVTRC9ub2IrckZR?=
 =?utf-8?B?cm1RWUxoVzBPck50dFdhYllLNDF6cjlkRzR6QzFLdnJYT2tWWnFENm1Lelpz?=
 =?utf-8?B?ZmdXd212SFVtTUc1U2J0QklrdUpXUkl1eXkyVnhwMjVzNjdOUWtXREU5K04z?=
 =?utf-8?B?L1hoaUNKY0l4STkyMGJDZlBRV0I0N3F3anJDRHdXaU1IWHVSejROUjdwUGt5?=
 =?utf-8?B?N2d2eXJGTk80L0J3RHlLcnhqb0VDQkQvUmlqNnpON0FHczRLSDRZWnNvYU9n?=
 =?utf-8?B?WmZ4K0o2dTNFOFpYNzBkVnhkT0pxSVY0NWpzNjFJTmxiZWt2WUV0aVhIVCs2?=
 =?utf-8?B?ZkNKYnVCbTJkZ1pGK0o0S3BoTXBCaERXQ1VsdXY0NTF3ZEh2V2s5VW5YYzJX?=
 =?utf-8?B?T1hkZ2cwSE5ublEzNUdudk8xeXprcHZXLzBFRFNJVWtFUEpBcHByUWVyQXJI?=
 =?utf-8?B?b3REQ1dZVHpkb3FyVXRFS2FzMnQyV2lhc1VaWWVuSFZqaUZqbXZ0VkFudFhV?=
 =?utf-8?B?aFNNNU1hYWVuYnQzTGhTVm1Td0lRT2ZCSWhhRW1Ybm1OZUtjTXZPU1JKbWFy?=
 =?utf-8?B?ckdKcXdJbHR5aXR6bERISVNHMzdwTFdxREFLUHRDRm9VcW5rR2l1MDRqUnda?=
 =?utf-8?B?TlovekFlb0M3dDN6V05hdE0weDZOUFBrSFZaQkUxMmljcjZDZTc4NkFMeEJF?=
 =?utf-8?B?WHQyUWlBc0RaUnREZTIySmNLN2dxWUh2dmFubGdnMTc4WSt5WFBqSHE2T1JL?=
 =?utf-8?B?bzlZbUhUSTRMakUrb0VZNnRsOGNSdG9TRkxsQmtWUjJKSVdaUy9JVW05UzFL?=
 =?utf-8?B?TGVNSkVWYkM4cXJiRkFBVnNFU1FpenQ5a2FlWTVKSTd3SmhHaWFBcGJjUkZ5?=
 =?utf-8?B?eFFKRDNGU2Y1ckoyQUNraGUwMGtJRUtQUm5xZEQ2ODM0WjlpbUdJc3IxbXJm?=
 =?utf-8?B?YWFUYy8wd0RrZ2t5c1VHYjVnT2o0S0xpREhFU0tNT2kxMEZsNURwODkxS0g2?=
 =?utf-8?B?RXAvOVBCaFlMdi9POEs2MjdVWStOTnlJNXNyUXU1cDJzTU5qa0NkWm1OeFo0?=
 =?utf-8?B?Q3NrUjJYYnNibi94R0Zxcm5nZnB0M2gxVEFJODd6UVRqUlg0aWFhTlZLK09w?=
 =?utf-8?B?NkNQNGFwZTRkdSs5VTBPdURESkhKOVduTkEwSUFiWFpLNDRTcXVYZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d2eb993-6f99-4287-ec4e-08df571d22e8
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 00:24:36.4400
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8BSceFnLIW20DcfRpvvxoxgz5ZkoZsysXgazeupgJ5kl5N7blxzMOt3G2xqwO7ZaKB+fL33CnmZWteiXRnrxkA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8561

On 10/12/26 00:00, Jason Gunthorpe wrote:
> On Wed, Dec 09, 2026 at 11:35:18AM +1100, Alexey Kardashevskiy wrote:
>>> It is not multiple devices, nor is it locking "in flight" it is you
>>> cannot disturb the VM's context from the host.
>>>
>>> The host cannot fetch measurements while a VM is running if that fetch
>>> will cause the VM state to be mutated. Very simple statement.
>>
>> I get the statement. And the state is "digests". What I miss is how
>> the host can mutate the state to corrupt the guest. I am missing
>> some assumptions here or I badly misunderstand the specs.
> 
> Guest triggers a collection
> Host triggers a collection

Here Host should stop and wait until it sends the digest to the guest.
Because it is lot more likely that it is not Host but Guest#2 which triggers the second collection.

> Guest read digests
> 
> Guest finds digest == host collection, fails. Guest is now corrupted
> and may panic because it looks like the hypervisor is attacking it.
> 
>> The guest's TIO_MSG_TDI_INFO goes via the host anyway, the host sees
>> the guest's nonce. The host sees the nonce from the guest and
>> figures out that it is not the nonce which it used for the last
>> measurements fetch (for another guest or for itself) from the PF via
>> the PSP. So the host fetches the measurements again, with the guest
>> nonce, this operation updates the digests in the PSP and the
>> TIO_MSG_TDI_INFO response.
> 
> No way, the device is free to change its measurements on every fetch,
> you can't guarentee the digests will match like this.
> 
> You must block host measurements once the guest can view the digests,
> or provide an API for the host to do a collection without updating the
> digests.

I see digests as 1) a trusted component of the measurements 2) an optimization to know if measurements are still valid. Correct me if there is more.

When the measurements change on every fetch, why is the guest happy with an old digest vs fetching the new measurements every time? I struggle imagining such device and if we want to ... reattest it on the go?...

I remember your colleagues asking me if we can read new measurements every time from the device, then the 2) goes away.

Anyway, the PSP fix I am thinking of now is modifying the PSP's DEV_MEASUREMENTS to take a TDI context (in addition to the DEV_CTX) and store the digest in there (+special case of TDI_CTX=0 to say "it is the host's digest"), this should do, right?


> 
> Jason

-- 
Alexey

