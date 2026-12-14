Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797234845;
	b=LPtl0KDsN/x5xZecmCyg5WQUMNgij9hKWXXCIXOzCSAit01WraiejXJRYXd8AVjPl67l
	 u5epGTqg8/rL7pZIk3lh/5eeXxc1QcqcHaf9eGwS12QtfGWOegsSvEGF0YV1Tq7DEMqWF
	 OJ3mMHWcZL2EqrMjc6+7Mp367vyEeWlu+/Iy+SAd5f7W5ASsZUmYF8D9mSUxHxGy4Thuu
	 Rzxf9Enz5JZbCA1NZKDTuvk9Ua7Dq+Wof7Sd4apS2G/6nvCFSSbtEM8d1QvqI1Iy39qFx
	 mHwZsBkqfHENLR6GFV3wf6aLidHkEe6o3sEZpvZWmCvZaGvOfmKZ4EAZxedQjWJ9nLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234845;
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
	bh=5ae8DmlBpwcfef/OK3YXZScvB1UsVzg2aE6pfBM3/d0=;
	b=PH+7YGKi+El+5R55sVq2vMaHSgTD54bImS5WxXo29zk3UksHnTMypeiYnSBaC0AQKdpu
	 eeZqZE62h7JamiEhDKkJ1svWkG1R1rG4RhfhILuvcvpVK4rmhBNoybeBs9nMV66Psyupi
	 9rcpqNShsrQiAPJNcEs7orYL7JEJxaqEAGLlpaAQkPMSKvEEkvrhf/cwzr4/FSELfqAXq
	 anXaBJ1GKUe22aQbe++JN4U9qHPGPY1o3F/JPXJvy2v9qZHvsY51qfmSJDhglvniGahwY
	 YW9qWGVsaBp2+t6apR1WrA3l+A3h7QVViB4Zm2AAcyuwRLiUS9GlZ3z/9LVVOf6MkUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NHW2MbKc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.70
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013070.outbound.protection.outlook.com [40.93.201.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B08606A327;
	Mon, 14 Dec 2026 07:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2B08606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NHW2MbKc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R8eY1XzXVsiuhJ3/p1wOcVFzuf/kmjycrlnXtAqBuMNUALD3M9uSaWk2Pk6DX01+WY+LCdFKNKYeQEduKEb3K8yaMiRMBlHMtK4O180onwWgxdbn7g9lwb/LDMvr9GwkLoJLVyeYdtF+wT9vZuIx9BLDbRA4EhJ081FkMdVo7WgwRB/JuSQARh6GaGyEe5//mKc3KtiQvfLIxB8cT3tzZPNZA0aPRTAng4UQ3bXgb4ofnYqKHVCmX/5mJD31ZcjiOtTxZoIVOKWMc9XA94vAsa3XYndrwPacju7YNRlz53T0svmzzqTuM4P6KXqy6kVAknprpF9XO8hq6NjJACUcpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5ae8DmlBpwcfef/OK3YXZScvB1UsVzg2aE6pfBM3/d0=;
 b=q1x8zBcg8R4wSbCSsYimsqPPcjOEb/KLkEEA/rev8Or0P/+R7F95C/Z+20HnfKwLpFol1n4CGf2K9LOSBbb8zqTkuAvkKd8L1B0J3rUgQ94lG3aZp6WhKkQtwzUVG6BhHhz5ln+LOeVMKUrulrVmOA7f0VG7XHvzD9kPjq+y0ga9p9Va8kRzszTkMRVAlqIU/QBKGk3MvSlAgWa+Kkh+P/ToZrrVMbqKtZHN8RY8Q+iaQBL3HXoQyfMIqgu8egkBc0l6xl7kV4uiMp3UYEkyaTQY0idIFeq1fOQLNREnPOQtejIuggs0riqG0qOiTuJs9u1ldG8auT20LmXBWW3hhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5ae8DmlBpwcfef/OK3YXZScvB1UsVzg2aE6pfBM3/d0=;
 b=NHW2MbKcFB5of1PftPtwGLPw1MUrVOdtPN61IJujFvIlrMK7KU+on/tZndhXze4o7bb0m9nCdLLQ+QTK6CpWKW5XosMaL6nhB2E0IwXch4/GxMGbADw96MG9SblDjPSQPLbcSyoIK8KMRtRNwzmovvq8mdUj5xsS5LtiIAqaCug=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by SAWPR12MB999163.namprd12.prod.outlook.com
 (2603:10b6:806:4e0::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 14 Dec
 2026 07:54:00 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 07:54:00 +0000
Message-ID: <52f7991b-59ba-4497-9988-1d11bac08cd0@amd.com>
Date: Mon, 14 Dec 2026 18:53:42 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
To: Jason Gunthorpe <jgg@ziepe.ca>, "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Jacob Pan <jacob.pan@linux.microsoft.com>, Joerg Roedel <joro@8bytes.org>,
 Jonathan Cameron <jic23@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>,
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
 Tom Lendacky <thomas.lendacky@amd.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
 "linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>,
 "patches@lists.linux.dev" <patches@lists.linux.dev>,
 Lu Baolu <baolu.lu@linux.intel.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203160113.GF1074888@ziepe.ca>
 <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204180444.GK1074888@ziepe.ca>
 <CO1PR11MB4835DF264E9146331CC14A738C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261208010423.GS1074888@ziepe.ca>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261208010423.GS1074888@ziepe.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY6PR01CA0037.ausprd01.prod.outlook.com
 (2603:10c6:10:e9::6) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|SAWPR12MB999163:EE_
X-MS-Office365-Filtering-Correlation-Id: 01a8df24-74ed-4989-2d82-08df59b76a2a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|1800799024|23010399003|10067099003|11063799006|5023799004|3023799007|56012099006|4143699003|261026140227099003|261026121527099003|261022105027099003|261022115727099003|261021121427099003|261028144727099003|261102123227099003|6133799003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	xfHjDF+cdNOs3zShyJtrxg/ymQDqNAGr8mH2c9CPOfiFeQjBiUggVCFM7acrERFtD2PPJhJ0S5fyx+qK6v6sYlh7bOVYqAjh5Eg0RHkvBiXn30Do908qiMGv3XUNiuwz3V+ZKfcUlcCyyGgw9Ef8VtlKsHmGeI8FcYBc5PpZbt6kkpTmaE21iEDv6T/p7B2F+rZl7xx52Qb0UWc3aUn18iSTZErgzRvW86HzJ/pz+Pqg3H7ocvmmMbVlHMJEWH4Ar94f1HxO4LsNMuaLmcjPgSMXBus9mpupaTt7wE6CYU7t3JwnU+WFjzBh/XdWjDiFNPqBO3dzSLaHHtnUyoogx8grma8PaPSsfdDO2KS+6KGHV3nm5N5uMjKb9bda/CPAhlPw9l8g3MS2JiF+puC+E99jX1tvNKGwFqYhTcrlCT3tg1c+rZ4h5w0kFdvf5YI5pADM3AQSRdzUiiKM33Hr7gCwfpVQciq+GOIES4FxBhkhmVZrnztAaxuhFuhDu7jqxf2BKHvYr5cwwXNYy7S+CSfo6gT1eDytVErXV92raDBS79zQBBywms3z+Nnk4iwR/1/6bjxPNLvxgdHq1lXdP30cFJq/uyj2zkMYvefVlyYgxF6PRt/6tN6mlkPBjQinQWwzva8EMmgeTZNOIPlS1nnldFsgzw5rcOnWipmNLRA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(1800799024)(23010399003)(10067099003)(11063799006)(5023799004)(3023799007)(56012099006)(4143699003)(261026140227099003)(261026121527099003)(261022105027099003)(261022115727099003)(261021121427099003)(261028144727099003)(261102123227099003)(6133799003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RWpOK2I1MVZBcHpyTFBkQWFkWFRMandtaGJDSVVIeGU4TGJydEZwVVNXdFVG?=
 =?utf-8?B?OEluZ2Y5NG5lN2pWblVVRk8yeVNQMm1ZcXplTVU1SlU1cVlJbi8zNys3YUgv?=
 =?utf-8?B?RkpWU2xpbldoeCtUTWlQaUJxK3NwWnlhT1ZRbXM3L2pWN0R5engrbTRGbkho?=
 =?utf-8?B?cVlocVM1RllVSnRScnNEWEZlajF6RTdaRkp3S08wZ3BYYWs4OUExMVdpMWJm?=
 =?utf-8?B?R21kSjlQcCtQSmMyNEdGNmU2dlhDUnZLYlNVb3R3amRSV3ZPSHVBN0srb0c2?=
 =?utf-8?B?OGNxUUxSNklrRzlvQUZGM1gyTUk2QjJCSndROFJXSDAxcGpodUJ2TEowR2s0?=
 =?utf-8?B?Wk42azFTRHhWdlJBMU51ZGg3UzV4cGZ3dHBFTVd6OTNXTnRXcmFyS0FIbHpE?=
 =?utf-8?B?WU5BaGtGbGFtMytKVVZHaWhBM041TzB0RUJZZGdSVmdzTWVJZ3FhbWNlbXJa?=
 =?utf-8?B?M0Q2RG8rTStlbmpXWHRKZ3IyNG43N2FEVy9VTloreS8waUFyLzUzYStRZlI1?=
 =?utf-8?B?TE5KdjhKdHZFdE96eGZFOXowNWhkazBFbHJqU0hmM1orTmFRV3NxM0ZMTThU?=
 =?utf-8?B?REhpbG85bDFiL0I4enB4SmMrcFoyaTV3cUovNFRsZ3kxQmU1eVVoOU1hQk9C?=
 =?utf-8?B?KzZmdjFockpEMVRLUUs3UVp4SnVjNjVPMU1OL0tjNTYzMHBHNjZKQVl3a1Qw?=
 =?utf-8?B?RXBEK2JNbXZRNTZFS2VYSXNPSmp5dmlwQU1HTE1RYXN3TUF0Q1BXczhnZFkv?=
 =?utf-8?B?NnhDUjQ2NkhKUWZVaGN5OGRnNkVtMzdCYmNjTWtsODMxakNOVHBYRndqaDZM?=
 =?utf-8?B?NnRtV3lBZXJLQkZaQVdkc2FQWUlrd1YzcUFCS2lpNEVyT0gwd3Zsd0syeVE2?=
 =?utf-8?B?RTJtWmFBZlVoYW5QL0NJL2swUGp3WU9mcUVuQjJwMjBUVGRYMWs1ZEpaRzI1?=
 =?utf-8?B?eTlPT3JOZ2FGbTB3SHUzTS9BcHRqZ2tOUGJzNWtmUmJtMDdyblA0Q1RtTHRw?=
 =?utf-8?B?cS9uN3R3cnZKSzUvZEFscUNXN3phREtJQ04xWDdXOGdEYTMvWE1yd1ZYaXg4?=
 =?utf-8?B?WGJRNHZ3dmxVek1rSFFvaUlxNE1RZHpjNytzT2RzZkVzNHZMTzZXTTVyZzE0?=
 =?utf-8?B?c01lLzY0L0E0NkhxR3NEK3lwRVFPYUNkTDVTZlFxM0FsRndlYnZJdU9LWGh4?=
 =?utf-8?B?QlpHZ3lWMEFxbWhDN0wzWFZ0QmVzV0tRc0d3NDdHc3kxOTlYSElXOGdVRGNH?=
 =?utf-8?B?dVVyNDQ3MmpsS1VOVW0ySTNzeWw0K09ZbndTU2ZzN2REbmtFZ3I5RFpxdGgy?=
 =?utf-8?B?OVF3MU1MZzA4eVlQcWZPcHRra2FGdThJYkdxSjlLWGhLVG5Rb3dQa0tsMGZK?=
 =?utf-8?B?QTZWSEVMOFg2cXpsdjduRHY1aUNGYmpXYktkSFVmSkx5OXgrb0N2WmVCVWM4?=
 =?utf-8?B?TkhpQnBtTnlnVHB5L1FCeTdjdG44THpYdTd4RUtSQUR5VzkyQmcxaWxGNVE0?=
 =?utf-8?B?c2JHWHRxVUE1eTZIZ202S1lRdW9pcEV4OVZYcjlLV25lZURjU2x3RmVnUHdo?=
 =?utf-8?B?ckJUWjgrVWhNWW8zM0VLZ1JhelpCSHR3TUtOa0J6akg3TlZad2ZVdGxlTDZ2?=
 =?utf-8?B?WGZLUWp6c0syb25VZjRTUk1naG92eUdESEdPRmJXZlh4T1FBdHhEWFJwejlY?=
 =?utf-8?B?VTJZYmk5MGFDc2RZNDFMajJSVTR6ZUJ0MTcxdm0vQm95NWNvQjF0Tk1PaGhx?=
 =?utf-8?B?blNOYTB4c3llc2V2UTJsTjFqZ2o3eWJ1RU50bWdRMGErSEhPWHhZRnd5Tmkx?=
 =?utf-8?B?ZHdrbmlHZkIrWC9FQ25ubFJQQ2NGei9QdnZOWE91cjkyUTBOTkZlamRRTGwv?=
 =?utf-8?B?eW1vUlUwbnBMU2pXdVpyZEl5RmdlTDVMQkEwbndSUk5tbVhXbmtkc2U3WlRi?=
 =?utf-8?B?Z1lpZ05DMzJLUHJrUjhaQkZTbXBNQ0NPZWgxa1VCZUJmbk5sbkRNNFVsUVZX?=
 =?utf-8?B?UUlheFVNU0t3WFRYbUdSTUwrMzVYZ3czQ0YwTUp5QXRQQm1JblNCNjdCbmU5?=
 =?utf-8?B?UWdUaU0xVUNFazdJSGlwa3JQbk5IVWhhaWdWS3cyK1lYTDdOREFUTC9tMnFF?=
 =?utf-8?B?aHZKRFNISnhCamcwZzNnNEJxOTc4UUdlSmQ2N3dSN0xlaVZBMU1sdS9mRXli?=
 =?utf-8?B?anhjNlQrNFcrM0YvL25kOG15ei90TGpEN2x3NU1BQ2lackRoVmZXb0IxZFZo?=
 =?utf-8?B?bC8vNThqR3pIdHJZNlljUFpiVndNakd6a2JDVUtTUGM4ZFZscnRMWkprQ0VL?=
 =?utf-8?B?eWpkS3F5dUJyYTMrb2kvdXhERGJ0S28xcFpKc1NhQUxMem5Db0xuZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 01a8df24-74ed-4989-2d82-08df59b76a2a
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 07:54:00.6001
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BNoB2Xq02E5c6/5HqoHcJfEXjatpELPo1bU1vfb4PfZAitBify+z+DmUKcxhnDtmzn+n4HRUfPG3cDQOXvp90Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR12MB999163

On 8/12/26 12:04, Jason Gunthorpe wrote:
> On Mon, Dec 07, 2026 at 07:03:41AM +0000, Tian, Kevin wrote:
>>> From: Jason Gunthorpe <jgg@ziepe.ca>
>>> Sent: Saturday, December 5, 2026 2:05 AM
>>>
>>> On Fri, Dec 04, 2026 at 03:24:55AM +0000, Tian, Kevin wrote:
>>>
>>>> I didn't follow the attestation part closely, so may need more background
>>>> to better understand the open here. I vaguely remember you gave an idea
>>>> about returning a ctlv fd in vdev creation, but not sure whether you already
>>>> covered all your thoughts there.
>>>
>>> Yeah, that's a bit separate
>>>
>>> But you can imagine the system as a tunnel,
>>>   1) The host gets an attestation FD it reports SPDM information and
>>>      the host accepts it
>>>   2) The VMM gets an attestation FD and it gives the same SPDM
>>>      information and maybe a bit more, scoped to the VDEVICE, not the
>>>      physical device. So collection actions on this FD (only) cause
>>>      guest visible changes.
>>
>> so this is expected to be collected only when the vdevice is unlocked?
> 
> I don't think it matters, guest can do collections whenever it likes
> after it starts.
> 
>>>   3) The guest guest an attestaion FD, and it shows the same
>>>      information as #1, in the same way
>>
>> I guess the info is closer to #2 instead of #1, as the guest must know
>> vdevice-scoped info e.g. the tdi report while #1 is purely spdm...
> 
> Yes, the TDI report would also be present.  In theory the host could
> see the tdi report too, just nobody will implement that and it seems
> useless. The extra things on the #2 FD should not be presented to
> guest userspace, which is why I pointed to #1.

In practice the AMD host will be receiving the report and passing it to QEMU which passes it to the guest then. No parsing on the host though.


>>> The attestation FD is reflecting standards based stuff, so it turns
>>> out all the vendors have or can align to it, in all three
>>> presentations.
>>>
>>> Then there are four attestation ops:
>>>                Physical                  Guest
>>>   prepare      VERSION .. GET_DIGESTS    TDISP LOCKED
>>>   start        KEY_EXCHANGE .. FINISH    no change
>>
>> 'no change' implies  no-op?
> 
> yes
>   
>>>   get evidence GET_MEASUREMENTS          GET_MEASUREMENTS
>>>       	      				TDISP INTERFACE_REPORT
>>>   accept       Load IDE Keys             TDISP RUN
>>>
>>> and the device trust sequence:
>>>   trust=full
>>>   bind         pIOMMU to DMA             DMA_ENABLE
>>>                                          vIOMMU to DMA
>>
>> why is DMA_ENABLE not required on physical when transiting trust
>> from none to full?
> 
> There is no such thing as DMA_ENABLE on physical. DMA_ENABLE is the
> command to the secure monitor to permit T=1 DMA.
> 
> physical uses the pIOMMU driver to enforce this.
>
> 
>> btw how does mmio accept fit in above sequence? I can't tell
>> whether it's relevant to attestation/trust or free to be done at
>> any proper point in tsm driver.
> 
> I don't know we had that settled, Ankit had some sketches.. AT some
> point along this path we have to validate that the guest understanding
> of the device matches the trusted understanding and check the
> interface report.
> 
> That can be done wherever it is convenient after we do accept.
> 
>>> I don't know how the VMM will relay the TDISP locked/run ops right
>>> now, but the guest/host side seems to be working out.
>>
>> seems relay is all via vendor specific protocol right now, though a new
>> discussion just arose on whether to standardize it in another thread.
> 
> Yeah, but it seems like AMD has a "forward encrypted RPC" as their
> primary protocol, so it is different..


The encrypted part does "enable DMA" and "validate MMIO" but TDISP's lock/start/stop is non encrypted and initiated by the host (via the PSP). Thanks,


>>> This is also convient because the session binding from LOCKED -> RUN,
>>> that proves nothing unlocked it, is contained entirely with a single
>>> FD under a single cookie, which seems much more robust than what we
>>> had with sysfs..
>>>
>>
>> btw there is one open (not sure whether it's discussed somewhere). Do you
>> expect this LOCKED state recorded in struct pci_dev so other drivers (pci core,
>> vfio-pci, etc.) can block certain operations which may change the locked
>> device state as defined by tdisp while a device is LOCKED.
> 
> I was not expecting to have to do this? If guest userspace does it
> wrong they get to be sad.. The driver trust level is the tool to keep
> the device isolated.
> 
> I know the host has to do things like revoke the MMIO, but what else?
> 
> If the host is buggy and plonks something then falls out of LOCKED/RUN
> then host is buggy.. AFAIK nothing happens autonomously so the VMM
> would have done it?
> 
> Jason

-- 
Alexey

