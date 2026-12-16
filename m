Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.56.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797447621;
	b=snynWXF0WsBnQtHZ39QhSa0dPPsrp/SaZzk2fe+kVtQnbpkvJ8fBwSpOamopFQI6HHc6
	 pgoRioyUbjrZsGmjJd/AEsq13JzLsfMDxJzdVylrUXrIfzk9E9fxkGQ1lb52gsIKquSJP
	 ChkwxHT7D2DL5DSydp+cNAA5H11da0q3ENNgoQzGR5Vn8jb4RpWRaZwPKd99RaC4Xjmiz
	 DEup8k83SY94qqQyhqcTRtNnTAhS4Po1A8BSJcdfxBiZAn4OX2RhAmCr6UDswd24ZVh43
	 N6vgewNDVZolIzgIPXclZew0VTsJS0F6G/7GOzypEFT2JqPDOEV6U+Yr0kZagXuONoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447621;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=ULa0XzBA+KCSlwLoYq0tbvIgHfKXwPOh1vTPOeT5zzw=;
	b=YJT7ahqSgmt2afimqB4CIGn/RfXV89S0iCv2wpGxVNNKX6R8hOoTRvtdlQZnJ3i3RSzs
	 Pywntbcdbk4LQ4pDpZbgH8h9N9QX/QTNW3YmZ6NqRAPhvRoJRZzkQxdkuwopgpDxAJ4gD
	 SSNayWTQp1U5AFvaYR1l9pENRT+Yh3oPb9/0lNzbOOsClSBhLeaK0LnEf6WJ0k9oFgYOf
	 Q8e6HlLzcDa53hE1d2eA82wfquIUeIDDqWmvxB3RPn72P3R0YixxaZvkpuj5h7FDGyyXM
	 8RUgE4Z/tLQWV0unpEVxu5TIqbqmFXd8fX1Bs2eFwRRDRArYnr1X0VYbXAE3WQ76GFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ib3sfYnH;
	arc=fail smtp.remote-ip=52.101.56.52
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010052.outbound.protection.outlook.com [52.101.56.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F66D606A332;
	Wed, 16 Dec 2026 19:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F66D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ib3sfYnH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K+JoUPsNjGxK8++aUbsoZx7m7Kau7UVtTTFcwlHjFxO3N9gACJUODMjpkDRc7IR8NyFA1rLHb8/Ibcn0FLxjb57Ix/oS5HzBXUMFO3Wq7NgAw8NteGyJMo4pJeEbxW/4ocahv5v9CPGj5SGAj0sKTTrRzkLryDD45a+kV+2FWpUCiSPdjzsLtW3Q0TOxs1HjFfyUAjgdbHZ89zPMjJ7EHAGhLUCm+5HKA4uw05yCuZHiLz1LQ7Bb6JrK/ieqzppnrlWxhZL1fponWnT0h8ItAdGDo3RgxNVSD4YuwuqqOpNqpjMB/gbSJvVFYRtJ+4TIeA6sMS6BFpTrtex5dDiE6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ULa0XzBA+KCSlwLoYq0tbvIgHfKXwPOh1vTPOeT5zzw=;
 b=C99CqLjzDdCV7dogPrYWGyp+YjIxGSgsLKM0C0psIKZ+jsZo0qKEhPA6QL2Jm3sb9g1qbY6f4vgCFvtRHMcvUDBfONdDTEHRMiW5R41uLNTxhLHgpxAS0pvyeYMgC+fC8r6fyYTm9TWcq6+djjStqHEso0k+FhgydNPsvRO92bVaFQj9lb+MqeV8MRPdgQBl5uB6DSqXRv3Nysvh+mZMAFcBGGGRm3LIm42NBb2E2E2BNgQs6caZxhnUmYiLSZOTulc9xDnVtRPcqiOuNDAqI6cq5qrbguGyizsKx8KxssF5PhSPJ9mnFsFuz0utzarXOXJvzTqD6op2ExbTt11s+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ULa0XzBA+KCSlwLoYq0tbvIgHfKXwPOh1vTPOeT5zzw=;
 b=Ib3sfYnHpeaELOFFWwrDfntYlD77yNyZrGOZMgGzwk2QwA5URQNtT47+1/LEW+UYLWSMAM0aUiziJaHTAdGUhemwAt30uGehzNixJI/3Ell/D56GYQ8saWJo+BuN/hQXg/8/uOrAWlGWjSpefmX7F3cqcgPdy0QvddkfSeycWO5NRpZt/SxBHOUJVD5tjzYoUdLiLZ7/E+e4aDoCP8ro5/i72mCGkkai2zgD966vlbJyy1z0NVu0Oo8K2Gs03kX4L0pTngxzU/PTPf03wIYb3r/Iw03GhlMzIb3xUA7XcD6VFXWUWrHoHVrtAct0V7+ChwVrgkBVb6xSUcSusGu0ng==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CH3PR12MB8533.namprd12.prod.outlook.com
 (2603:10b6:610:159::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 19:00:01 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 19:00:01 +0000
Date: Wed, 16 Dec 2026 14:59:59 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261216185959.GB4979@nvidia.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <c099624c-0337-49fe-8cff-efecb3d03f58@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c099624c-0337-49fe-8cff-efecb3d03f58@intel.com>
X-ClientProxiedBy: SA9PR13CA0120.namprd13.prod.outlook.com
 (2603:10b6:806:24::35) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CH3PR12MB8533:EE_
X-MS-Office365-Filtering-Correlation-Id: e4366926-d23f-4ee2-bc35-08df5ba6c945
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|7416014|4143699003|8126099003|11063799006|261021121427099003|261022105027099003|22082099003|18002099003|56012099006|261026140227099003|261026121527099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Izo5Tqi9NCfhwn6dYg1tXRufhe9fWJ9acYNouQbaYlBbuwmqyfuCYaXfycdFCEjYrvtfhJqnyBcF3j5T+wNMJSMmLN+ilSONFAbk0+OC5wusJSDb3Wp7GSROxF8jlczrawHreOxEasxPDcDGAqNAlckiClzXQkZfO7RdxiHKmq7Fqf4GSHXbuvyh4D6VurU5NuS/x9fniO0KCSCsR2ncLdWQAioZwEmT91wU+CM1+j/GMjRI2Q4mk7OCsCcWWcXk338gjjLO7cUDPg2bXnhIGzGLg4GcyP483qXJ8RzHMYvha7TfgrZDrqXH38Yg50cVkVIgmqCWmsg4X1EVrffHx0UZPtWGXCxB6c0bMkOQ1c2+WvJcE80hp6uDicTxlfMvqYHvfeYp8Hoyrb4NnxVCyHo4XKcCAvLeZui6JGtM8kNo1KwVXiDyXz15+rNZnjPI8+332kjSVa6dPXAolKCH77dLUF7hr+C9yclrngGJsH8L7lQenlv150a4DVA1FJQZi3NCsqIWk/GDonWsjd+WXd3wIum4AqykljxVOAVlvRoiAtqzOB5IbyMm3hJsqNXrLTzgfn8sCrvWGKWuLVXiEBlrXEv+We2Ir7aYk9L2WLcqaRFf9nLTBlKshwVlD6u0yDrtEvYnHB+bQJjXwYs2b9cBxJpObN/QSzRTmyMvqjc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(7416014)(4143699003)(8126099003)(11063799006)(261021121427099003)(261022105027099003)(22082099003)(18002099003)(56012099006)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cbMP4qikuaz4ldnhMVBw8TF/iPUKtEgkc57disuJmlHO1oRAxJwg4eXN4Ixk?=
 =?us-ascii?Q?DPqBTOdCLk86Lr7vKKDeZVEtnjXkh8/Upnp8xeSSbhUXsgY6/lpdIfxkZZBf?=
 =?us-ascii?Q?2CdYIPeuhnfYT+g+tXuqMQs4JII5dHuobceAKHvMGW9Z+kwEYiaJBYL0aHcu?=
 =?us-ascii?Q?0AyA8xOnsm09mS9eK7oepWPnKRAdmexypGkq+S1meg6RdWui8h/mv27BltwV?=
 =?us-ascii?Q?zHs4Nlz+xqQvNJ2pkYMPmb6tc1mYDx3SxHLM9cBYj2wAkDvYDrMOpTzdf/FA?=
 =?us-ascii?Q?ApuEps/dpHIR1YqN5yxSiGKDsQofvkVxBzQ5dHmVSSBNyAk+Uh1r21VgZwMf?=
 =?us-ascii?Q?E/Ql4iU0zq6j6PmjntWFgiHVsg3eIosUCCS7zRjY+KkF3Ch8iQ5dgvK2ymdM?=
 =?us-ascii?Q?X/gCgKOj+DD12Gdimna6bzNce1HkIUGsvugf0vnW++ZqjCeScLv+frf7sc1j?=
 =?us-ascii?Q?LamSfxxmBBlHzsCGze+RcYIR7UFsT9V3r/I+4waPCcnVMWjR3Dg80HxP/Dqh?=
 =?us-ascii?Q?AYZ6uCPfMoaNuq0v9/WbM3hUoG/N5lWfSCXV5tMUd+RUHfEJLR3lOGOPyeis?=
 =?us-ascii?Q?b6OuPtjSxiYLQ/PhPFPPX4NvUFRh0C1/HFnuguhTKW3FH2jkcVpOE1PIy6sh?=
 =?us-ascii?Q?l19HlCBHNEYvwdmiG/As5CMIIWWBYLvPVD2Xvgdi/W5ZCfA85pzfd7xOtnqm?=
 =?us-ascii?Q?2qOJG2+4KDuVIAmGdtyvrNAhIR9Udzc2JWdjRQPhw305LY3JjoXpQHlrzxVs?=
 =?us-ascii?Q?zfZ2Kn3dze39t9/fPhUpqz/2g8/5N9xMuaqis995+t+8Uq7QtCnTsLiem2XB?=
 =?us-ascii?Q?9bj69Tex5ANrfZSRGIuKCrVziDCgLcbWFcxQsXFhFL84v31pQog0wqVP43X2?=
 =?us-ascii?Q?Gwz7/gUYM2f/FZlYXc1MQKH0J7TQhLNKONHJ/kLFPo3TrY4cT+jAxGxG3qEB?=
 =?us-ascii?Q?mcKhMewtuudmb4ht2QaBzCdhjnU0l+0S53x6zcN/BhOeUSi/7n+0INM3mdoS?=
 =?us-ascii?Q?/2pcEj/A3Z9x4qPSPQ0LEmqz4YzsvfErjuUH5ES54vosigb3SRb4PFGtCrn/?=
 =?us-ascii?Q?mbsVl3SYKphfNH9eoiGxv4wu6d7640QHqPuetOSKmolCsYHySck9yYs28ASm?=
 =?us-ascii?Q?V8HCAB2HixjixrvokNb/fg6wVDYxKTHyFfVLcyO3PzIfX3/TvjcnmN624KQt?=
 =?us-ascii?Q?KMltNCL+fxoMBDT6ZTY2a9BQf+N174TPTTje+uRz381x1mfpYlZn3lVfxQL2?=
 =?us-ascii?Q?Ur6jHIfkXW9r0sm6QhreSTRgl5z/R7jQHMLA3ZjRLgDMhJsc2L6cde7yewP4?=
 =?us-ascii?Q?dSGaL5B5hBXcBqh/X4x9Pch2AyjcBrSplvxWq0com4r8Vs5oDalkpPwPrTVD?=
 =?us-ascii?Q?Cdg3BbAXd//tPxQ+8VSLGIoMvXq7xPPROSNm5BUf7u6exghBsXAkVYT82OsZ?=
 =?us-ascii?Q?eu4CG97Tlq2i5QiRIzLCwq4rM6uTKuMdxTv8OJJ4kn1w06MkBd+6SnfQtlQi?=
 =?us-ascii?Q?WZMoVQ04gMhvQIvTaQePG/AeVZV1LXhh84WPytyFynV01lIuyUAm4sONwquH?=
 =?us-ascii?Q?51LP72f8G/dNVUxTm1RrLJ+NPW6xm40xq1r1dLXvTvJOTfgKEn9pYdyWza+z?=
 =?us-ascii?Q?UpFd702+w3xnRlthCCLa2ROtabX3A946p0oM+PfgXTeS+ovJAZDCTqUWGQP5?=
 =?us-ascii?Q?eJGW8olrfJYxCa9qArkqHcur1C/V7MdR0/K2k+q6Kl9KUFUj?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4366926-d23f-4ee2-bc35-08df5ba6c945
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:00:01.0393
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5fza3sn+u4CKlRP4iSGad4JRno4YOHzEms7QJwElBrSBGSE0pwNAKirTKpfbP3MD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8533

On Wed, Dec 16, 2026 at 08:33:35AM -0800, Dave Hansen wrote:
> On 12/16/26 00:35, Aneesh Kumar K.V wrote:
> > Catalin/Jason, any opinion on adding arch_cc_make_shared() with this
> > zeroing guarantee and using that for CoCo private-to-shared conversion?
> 
> Aneesh, something is wrong here. I think it's because this series is too
> big and trying to do too many things at once. It's at v12 and on its way
> to v120.

I think you should try to implement an allocator API and come with
*simple* conversions in one series to consume it. It can be
ineffecient with extra memzeroing.

Then do the DMA API in its own series when you have the allocator
primitives..

Lets not loose sight of the goal, we want to remove substantially all
the calls to set_memory_decrypted() and move those uses to one of the
allocator based interfaces.

Try to go step by step to get the new interfaces and then things
converted.

> A _simple_ implementation might be to do the pKVM-required behavior
> (clear before convert) universally. It wouldn't be optimized for things
> like TDX, but TDX also wouldn't even notice.

I'm pretty adament that anything that needs this must have a dedicated
special purpose API. I don't know what what looks like and I don't
know if we even have a user, but it should not be abusing the very low
level arch helpers and assuming pkvm semantics..

Jason
