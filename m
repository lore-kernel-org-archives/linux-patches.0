Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796305631;
	b=0RpUEjAzzuX5I9P1bhZAYJ68HXJj/Ry/KVZkX3nmJd9Gs+tcHoBTMUjcT4fjsCIjFK6W
	 QaisJkCfj6g+AHeO2qhfN+QHatXPkdWRkStuStZr85+m1Kle2Na3HKVv6K3udvdrhEeOi
	 z5OfpVr6DOFziVByeew+MbIi7W8CJckbLqS1MR/wkwAjXfJdz471v1mi4vdncT93cWxeW
	 m4E3VJ3znWCCHIAtonet9zvaGPv78L9dLHE9IV96zJBoXoupIJTYIYxlVL4jSbYO6Vsge
	 55WJu3r/GNKfbn6dsKkVbHiYUVqDvgs9Mi6BgRIGeTkRzzqyXROHOChgdoj/iQTm8dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305631;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=VbXFW7s+sLwzO+2TtrPM/+MUUqn0X1rZQiuOmDlaEr0=;
	b=cVJRNWjz3NBIv3Qjc//kCTwthHEp0a1EKG8FBiv85A64wWPSEdYPZuq8x+sIk1kD8KKN
	 FiVnD/r7JmkKqJ7Qj3dz0mFuySvWoifuQGg055+zcxNJnAcPC8O5xKL3X8HKFQUe67T10
	 MjGOuq4H+lMGLEKr0zXzO7n3LiH5vKbpDHb7WfPB7015KMyTZ3VW3AISiJ/4/cRlahCGX
	 51Biz6uTPl99/9NEvQNqk9kuROyrhfI19SxXZkpauM8Zllr6ImjxZVzNIwJOCsZvlllrC
	 CNTloKnMm4SQK+dX9BgzG/V5aDVMx0UFT6k+JZuScGxuuZw26p6qQKuXgtmhgVzb1VQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YPjHMQlG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.17
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012017.outbound.protection.outlook.com [52.101.53.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300F4606A33A;
	Thu,  3 Dec 2026 13:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 300F4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YPjHMQlG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q9IjGjdD3Xn/x/7wkPU/ZFN2HRTA8njlVjnxj/exiDSObn4QECFWIOtUTumt1Sqf+mCCmQddYsZ3Tls9WfVaStoKZEKyU8Mo1HH0dtxLrmXU1PcT/Np1JIS5YRr11in0JIXBTa3OJJp1ZwXh8RHnv9FT8C0q6QSLxGIOmhNbYJ4AaaSyOsGvWvknNNDkUebUgUzzVl0lbjw/rtmZu5Ls/l+FqairzoY+zlh/ideH7PTIlY4OxkhpLdxlm+rJc5c5ChJjh1Jr9oFai4jBuwAu6tXUsKKgFDWOrQqSSryoYEaVRWnS9w7UyTWkdyabkILH10XbVDXc+mnsOK9djhvu9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VbXFW7s+sLwzO+2TtrPM/+MUUqn0X1rZQiuOmDlaEr0=;
 b=ehU4K7dZN6jASEquaQ2aE746IEl7VnpJ0FfNnt5Nklil0UDo2LNZ+VN5mlPsHGgIdh2zqe7AIHCus97ELVDGN/YyIcYDuIozXn0PK7Vg3k4MHBKazYphJIRJPAXEygpZaYd9Jx3oCzEK1PzinA0wwssaevYM4IX5eB1DpC7k4lJxTBIQik0T6ZXe9SessbIc2UsdAGG6kKetYHE1UxeerRhZd/Y7zW8sBy1ifFmawr04F6ZoOrcJy0mdENzgDZFmXII2q0wWYT7mz+qdmFM9hmYj6sPPIPdg4emBelstQX++M3jR/fZxga0m9D7+cxgl+q0YkFjDbQmpRe/sIEM60w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VbXFW7s+sLwzO+2TtrPM/+MUUqn0X1rZQiuOmDlaEr0=;
 b=YPjHMQlGAv2bAoELeXfAXZ5xJG9sxjoNIrZ1jGef8lIEdJHyc06aYlN/HuucUvsOrIm6yRv41Z6TFq13o0Aznoh98+QSoJwxRrmeXJafC39tFbt28HQMGvchVhGVyFfJCGhQ517kst29M76aedgk2Ryz4bmwzUMEp2HDfJ/+5/nFRtgvOEy8Yl7ZPiaNucag72PzJ7rcFY3SJWS4T+1p1gy9Hq01OIYhDdjKVUzPtW7K55xXWsWQntBeEPW/BcGi0h6mRYQLZ2Um+iy9Qkq66ZQg76bgXbHGQYrUCQZvhjDUh1HnXcNb4LjxOh4f/NFA4BBmm6uIAY71VzMxFU+0dw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CH3PR12MB578402.namprd12.prod.outlook.com
 (2603:10b6:610:34a::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 13:47:03 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 13:47:03 +0000
Date: Thu, 3 Dec 2026 09:47:01 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Samuel Ortiz <sameo@rivosinc.com>,
	Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
	Steven Price <steven.price@arm.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>,
	Lu Baolu <baolu.lu@linux.intel.com>
Subject: Re: [PATCH v10 09/18] PCI/TSM: Remove the legacy guest request
 interface
Message-ID: <20261203134701.GL868208@nvidia.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-10-aneesh.kumar@kernel.org>
 <SA2PR11MB4844593AA0FBB3F61577767F8C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5ay0a63hfe.fsf@kernel.org>
 <CO1PR11MB483595B98783ABE4A12A15FB8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CO1PR11MB483595B98783ABE4A12A15FB8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
X-ClientProxiedBy: SJ0PR03CA0124.namprd03.prod.outlook.com
 (2603:10b6:a03:33c::9) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CH3PR12MB578402:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c289d8c-4e4e-4c04-ac62-08df5143e978
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|11063799006|4143699003|6133799003|22082099003|18002099003|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	1VtJ986YX2TrzNYauclSAuRGBTMPn5xooM836XRkAxjhDJAQOd7CJ49VwlgTxDEu1h/b+6DQ58tVjvOHEg57zg8FuoWMVvxx9xR5cEwh0Omk98j0y03LUFvcEWlMZj0QC92r1wxru8ALdZU1DJriiE7sn3hnJ7mLIlAjjVtv6r9E//lHfoU7vhbKivXm5xj5xZDOQxgg73oXzi1qLhgu4ieYDJK1mxUNqwkMUxkUjFolZrS32Oyo6iXTmbs9gQAdJjcnxfnecUe3rZVyJWwO/7fS6u9WP3RyknuSXNURTNFim17jcZ6RPgJoaQ4KIwYYd5zNuGmX/Ih4tw6Zx/Op7RxN7+EMFN+kuL1cLwbB854E0pQLZLTGtychzuJ4vhw9+arCzKMfTeKil1/dXiv4IzqngjF4Anmn9wCebTwt1b+9/ivJDA5y/mM6D3PLe6LaQnZ6w8hEMYLPL4AZEmrfRV2zpG7qqxMoh6S35zr7IvzAfby+sB6sJ9RNhf6yiBjsn1Jf/oLsKtpqaZ1ccl7Me7BI56axYBrkWsL/OmG8/W3+AWXIcgiwKMq85DQC8zq8J5Mkrb3XaC5l32LFcYTDndFNDNgckZp/Wq/LqA7ZeQ3FYmtoX1tfSSgg7i6H748I1ItMLPS5wlmDU075ppi5GLJHBF18DpS6yrKXg+QN3T8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cFEwtHAA3J44rz16jyfPcC+QaHlQZz2ja8uD5KwQJapPspXoiuzocHddA59O?=
 =?us-ascii?Q?2IlQxkKvaUp0seuR9g/8LSbv5G9yjFvhbKSS1bX+qNIhTTOSpQlRolCs17S2?=
 =?us-ascii?Q?bb8qpYCV1Ymuj7TpAq/gscKcn3m6AD1CDz6rQGkGmxW9+eeg4eUEz9XBwhYw?=
 =?us-ascii?Q?aTWScZgkoWOAgu0ZE+UO0Fo3F7Y70qOjJfmkLuFi3O3Epfb7zohevioNcYLC?=
 =?us-ascii?Q?eF00GBgTuhlzJanq0u+IDpu8NkKWokR8d0MH4YDTjyVvNAlLAilUW3mleca5?=
 =?us-ascii?Q?HM3KgdIUqp+wZcZomM/uaEsxJuCc8rNqTt7DDa6dw2zmOjwiS1sTIQA6p+M/?=
 =?us-ascii?Q?0QPlmMTEal+OEKz/9RLl3kD1n3zewvurWYC2u0fMReVwGBHbjCJVEiN+yJU4?=
 =?us-ascii?Q?dieL4V4/69amoeshvt5zPkEi4V/prkX4xBk8/Rc2pDU0Kn0dJ8WyMa6wLB7P?=
 =?us-ascii?Q?wdJpeSbxyc4SrK7VCrFX6SqPXrsbX57hcd6s2v8sgaT0YRV3GqeBON3TwIJ4?=
 =?us-ascii?Q?Dtu6V40HdqDMO6OIigbnUsG4lTPHO653J00W/X8fuhsTIvcVMr5rs6u2hktI?=
 =?us-ascii?Q?zSE26YjTNNzKFVvUqYTM1tsa3Yi2rwrvYhqpMQbSKUSIlvORurSMdzl7c0m3?=
 =?us-ascii?Q?mzZvbHApzJQr42As4RmpbXtg05w/IQwOoGmgJXobGaLrJKgDvhjgR9nO3Y34?=
 =?us-ascii?Q?we/cYvP92CjlK05dlXU4ZdTyA5mt4AcvbHDFalZQJ/q+dsafm0MSAIIgaYWq?=
 =?us-ascii?Q?Npr5npk9iyTHE6xKtHMxJN2Ocr8btuvqLKHLlNa9eqaKZpAegMYELuk33pb5?=
 =?us-ascii?Q?m9j1rHrFj5gqTEZOqsvPYOlyJrvI0hoULdGrt9nM1oaR+G/NE+rUAw8CSgYM?=
 =?us-ascii?Q?mlshrXfDXJap9JlxWzUVMgox01HHEtkIN7RW+E57XmvPbeaA4ASlP6JgA4rQ?=
 =?us-ascii?Q?7RHIMUAkaYyrTlXKA/dSTfccJxXoXGPHnuSxXIZkqXXM2AcZ6tKc9M/6yGJj?=
 =?us-ascii?Q?8QyP4JaP/M7wwFHXHlj6DiCuaq66+OUokjkGOD3lyc2ltmiWzLy7HxFuIIdn?=
 =?us-ascii?Q?xeftbIMtKVYIaWfVV/1AqZw+I/j50ajL8Ev7JaKiJqP188oktNJXFBALyVSX?=
 =?us-ascii?Q?1I5V6mgsVHXBqfh/yGk3igrB9tjfrrN8M9P9qWMa801uQO62+J75DJ1Z43h9?=
 =?us-ascii?Q?d8vqLdTdMm6O/dBlrijN8qYXuHnXyOYHCCuAd98lIrM6CHD25DvaIdhmp3td?=
 =?us-ascii?Q?QNcgpWP2dPLbPl8H+4iToQExSXb5/v3OgNjUEEHhVwERmrmql//Zdtc3uaG0?=
 =?us-ascii?Q?EQcHhMhftZ74tyBMVyMZYP6oMqW0+quWmluOJQTcUCSagogdXJLPvfsTZvz5?=
 =?us-ascii?Q?bbZRd0wrJPqOCCORBCRtWozk+032uKHZWEeLHfERP9zc1UANYjoZyHpB2ekw?=
 =?us-ascii?Q?5NhkTi+bz+9Uz0ljHAO5rPpTih+GMulpXvN5T3rIkHhVxFUsuuE6uXZ+NpxM?=
 =?us-ascii?Q?8S+TCAC8FvXlZ4gnyI55CHWLxGyfPKlqiBE8G1RUgtnbfxtRv321cG50wdTj?=
 =?us-ascii?Q?ghhvI6UB60gPEUDfsRD7pBWlQ0PhJ532BlvJAbySklBVjMzBLPZ2960S6MuW?=
 =?us-ascii?Q?pW3hO6sVtKv0m/Z9Fg3i2AK7WRtD0VuffQc8oy4zmKzzEOZzKT6CR5Y4OnBI?=
 =?us-ascii?Q?oMmHryiVhV4vlvEo6r0r0crLjop663wq9Q2jhJeMh5p8dlaQ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c289d8c-4e4e-4c04-ac62-08df5143e978
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 13:47:03.2422
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lkSSnPtQXEJjCI6H7X8wxvTWZLvfuBAHfJRlbRVtWjeBr8AYQH5nKsbNQ9+Wqi0M
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB578402

On Thu, Dec 03, 2026 at 08:27:59AM +0000, Tian, Kevin wrote:
> > From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
> > Sent: Thursday, December 3, 2026 4:19 PM
> > 
> > "Tian, Kevin" <kevin.tian@intel.com> writes:
> > 
> > >> From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> > >> Sent: Wednesday, November 25, 2026 4:11 PM
> > >>
> > >> Guest TSM requests can now be dispatched through the IOMMUFD
> > >> IOMMU_VDEVICE_OP ioctl. Remove the PCI-device-based guest request
> > entry
> > >> point, its scope enum and the corresponding PCI/TSM driver callback.
> > >>
> > >>
> > >
> > > IMHO since the legacy interfaces (this and bind/unbind) has no user we
> > should
> > > simply remove them immediately from upstream kernel.
> > 
> > Are you suggesting that I send this patch separately for immediate
> > merging? I'm not sure there is enough urgency to justify that. Why not
> > remove the legacy interfaces as part of merging this series?
> > 
> 
> Honestly speaking it's a mistake to merge code w/o an user. It's dead
> so removing it is always welcomed, especially facing AI pressure on
> reporting so many bugs nowadays...

Yes, but we are in this spot and so I think we should have all
concrete agreed replacements for everything before pulling the
trigger..

I'm felling like most things are settling now, maybe in Jan?

Jason
