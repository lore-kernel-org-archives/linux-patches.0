Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797866273;
	b=CISbZOTs1Uo94qOK2NzjbAK5znv4pi+WD4Ws24xEso4lGVVQFs+h1/X8xAARW0MNe/Y5
	 lKJ5hmUraEgLm/I/ldjA8I16uGTUOMH9h0OP+YFhuHIZoQvNzgWqDf1Y+TX7OuZcUJEGB
	 tl0t2MOVpl2rxvlzAu1zLUMuHypbkXto0qI84eDzVwWtS7cYZbV6e8QlOYZqjHwrbx0yH
	 d6tknKr7B5pZL61lkrroyrf9oHx4fdjsbwfPTqPZ44Y5YRz1D5jk5/1IznjNIi9XFVFcc
	 ocUDKfWWMDPrIURoK2+ai0weYmAd+vy4+lirvwEMnWGMQJ9jm/jA0HaKLQ31WpPzzBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866273;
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
	bh=Gt6sWl9FvhiHB3UlpbHCsNTb4/RD+Ua0c7gzY8+39l8=;
	b=am5bpudmgRtIwI6SU49FiTi/Nis9x3lIOfPKwXzkMjcdHMKDN1ALihCPG7HGJ27bEEeW
	 Vaeo9NXzR1KXu4lVPCOxGl86NIXlXZnmwD6NROff+BQpzJ4m3xiJju7E7UIZf7IxtqOI+
	 8L7eMajsk0AqAfySwQSk4pKy8RMnhDSHQoBIR4PJmWV37wjfWVrASH+fpcIYXoj/4TrwA
	 u0oiX9jpaTXEvPYtCY0Fd0HJIO/CMunP11kXmXWXDQ2hqViUTPgP7OB2zrRzkUxVa6nLH
	 sg3xiKfgawTi7f1DnmujZsauLg/4enfiYsbYiyW6j8TogOtBTbaY/I2Wz7cM+qg3JuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PwjVnFjQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.8
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010008.outbound.protection.outlook.com [52.101.201.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E8E606A333;
	Mon, 21 Dec 2026 15:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E8E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PwjVnFjQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WBqLOOFelSc124KefYeSJ1JdqNqmlb9cttJdnLSmjlpG1PN4qQOWD4+Jzw+V9Nh+KNe9OoZnZvqlBJcbonX6UwJe9Od97OPivvp+SrtO36dHzoOfD5izjhh79/mG9z2lPsCmyDV/jRCyKYi0JfZQRzDeAv2b3ADeR7FBPi1lmDKrlUvIYZcOT6wkhi6KhLG0DnAGsy0r7OFfS3ZtWOhFt4AtW6u9PFxvBXvILSDslWXKh9uUIiBu1YMFiYywVqpCzI6dWXqN4MRaz1IhM6he7HNOxhSa2vXoFNJlqQJGy8HsA9QZrXpXvLc7WuqZAb6aKKrqZkkZEIQ2T4VgGDwhvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gt6sWl9FvhiHB3UlpbHCsNTb4/RD+Ua0c7gzY8+39l8=;
 b=ILMDwBQC39UxU7EhKfXL7GvXgMKhIOmBgDAJgbXycu14dRpVkhu84lOGPfyhJVqqOJRpWXXjF9bYFCGF67K2aSxUGun5b5DBuNraG7E+7uHS3OE0hYrZ1tjU0H8rvNwY9ztpqCBpXtUe5rsjZQ1HgQGOf2LyRQgR33HYoLQQwbdfa7zpIALm0hGNp+EQ3sJwFItW1reZ+M2T7Mo9WEgF2Auso5MOFugl4S1pwDWZxeRtpH+8RZPiqu84RA7KNvaFzn2eHSgpGIXbL2uofA8z9hhuxsGGyORGOwOEtbEuXQnFWNkb4tvCzvB1U3a75jB8h7fTxDqVVDlwCj86pWRUAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gt6sWl9FvhiHB3UlpbHCsNTb4/RD+Ua0c7gzY8+39l8=;
 b=PwjVnFjQL0LJF+OqV8UzMAie49Be2GLf/JHLxDLsWltEURH934VSH3Ukx3V/9F1FHFRA0OM/Mdm83vNPrlpZ29ZNfHs0aHTUb5+Vb7WXaQiBvNuOsXnckDWvGMRuPiLaBxzfNBs/D5S26Dqq5om7FJGuqDD3CIvVn6xphDQMsxkTCB+aLY/82cNs6CJNoAc1HhSB6cn8VnUytmGW+rBcLq7Qj5dS7qZzlJfXmmmCPdm0lQQNjG/GSltE93062m2JOU4NTHb1vk+d+CIX6+/MAX37OaNe2jC89Rmw7+gXvfHBguXUFEqMQUdvzWd8PKrOpxxaTKO8PCxAv+/Hx7in9w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CYYPR12MB8962.namprd12.prod.outlook.com
 (2603:10b6:930:c4::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 15:17:45 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:17:45 +0000
Date: Mon, 21 Dec 2026 11:17:44 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: Dave Hansen <dave.hansen@intel.com>, Borislav Petkov <bp@alien8.de>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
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
Message-ID: <20261221151744.GD130723@nvidia.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
 <bb45d726-52d9-47c9-ac91-9083bd88bdfe@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bb45d726-52d9-47c9-ac91-9083bd88bdfe@amd.com>
X-ClientProxiedBy: YT4PR01CA0439.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10d::12) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CYYPR12MB8962:EE_
X-MS-Office365-Filtering-Correlation-Id: d561d89b-09d1-4cb8-6ae7-08df5f7590d6
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|261026140227099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261026121527099003|261028144727099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	Qb8cyMAxzimRKjj4ASRPmF2ZhnmWhU6/Qk0E0Ce0Zp3ROIyuOM5+1UnGhMYRTIGec715done2i57eix8xTuvDd0wKDq0ugFjbTZgezq9f2nxk3YwPuDV0pjFWdJ5IHfDHCVe8CDJBxZVl1O5LZbXGnQQzt2ucNyQqLIHewiRwjbjkgSaWaGa2LGEMHxtIBSnZciqLPl8QmadUfFqqpX+BNUvYIusj0RVKyHVNX8h/0vTVoicjsWXrdcrijBYFd/ZjgAt40tGwPbUX77W3Q17/fsulS78BnG25JYB0mebnxamimN2KR+K1lbX7k1yPIPP2ydwGWGEAYN+ZDrr7/V6awI18GBp+GkEbypzI9GMPvdB2+8qOCsZdus5Q05dEI6PkdYvoHXVV0O9AgJSu3UousNx/4wB7nNqd+7nr7b104F9gqQVrohhFgOOVq1Qmls209jmlHRochoImLEqr1YKV0b1+cZvIeCJeCx1nrU3SSMCc5qgeVYkhHhLsCo8Oja/RleydWQk3yASS/XSTRHsZs+PArXySpQZINEPjKWcKE+yngOQiPj0QN8+O6OeSLj7TG2JuOb9SgNRm4et+A3jRVIc31HFyTj5dsTJ6PgKS/kRcrAaLzWxFlFcenzXANa6yv+1ExlJ4ZRJR0mCnK9nhCGEYLJKabzq9qJtACFJS+A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261026140227099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UVY2jIx/vnJzp2OrLsXqgQ3836tWJ2ImWEc9JuXUU2yFKRzHdLE0f4Y1vhUM?=
 =?us-ascii?Q?66oWS20/r8Ge3wvhyk0yHqml32YlmmX0Ge4pDikq9WFc5e/DDzFO1uJM32QO?=
 =?us-ascii?Q?EzKUqN21JnQPrVe1VdqFouin5sPVj51ZRdfB7IAjj83CI2UN07atqHh0dHsY?=
 =?us-ascii?Q?BFK/+7gC9lp8vjWFXsdHW0PNPTODok8fVhmQqopR3U4PcA+/G660CXUUobVP?=
 =?us-ascii?Q?GSrVO53p54eBrkwnj7A9zmOlh79S094gzd9AtM5N8WDV753SupORWMVqVDXr?=
 =?us-ascii?Q?K4QSFmG7rs73YMOw2Jj9sIZZz+0lNalvfjw7T0SxtxXP7ttSwbT+Ghbch5nP?=
 =?us-ascii?Q?3KWJu53Gd0vdSoqOSmWSL9srxG5em2KYWLTISjTKF0BZaPElu4GlER7RXTwb?=
 =?us-ascii?Q?BTq7hRNSOAeP1V/tjTFvPihgvon0TqOVm1ABYVW6GTMredC5eAb4Y5+OHhxr?=
 =?us-ascii?Q?pdP6RBmR81hFqkVgirNk7RNs84d9aWiQ/VGE42Di3/nLUMo36GPmSfnqkRaJ?=
 =?us-ascii?Q?8fjZphv0fKPxYl+IBE1GRbLJoPUGTDl0gZeSfdJ2JgonY2RxEVXe/CWwwKPc?=
 =?us-ascii?Q?asAtMulGpT+5Ama4ikKaT25c4DzTZ78VjU2HPStu9DBkh9NYSiFckfsgwDkx?=
 =?us-ascii?Q?TIES2kimSOfuRl52APKEpMMZOTNowa3E2U5NPfJ7zRKWKL+I5EBRfEeNqdmO?=
 =?us-ascii?Q?UPkDZES0d34j+H6+RTzjvD0mWbLHkcaJdi5R6Qtl20lcp1y+/G2VYTFdykZe?=
 =?us-ascii?Q?jU0iNMCYw9fYw/QoX5bcpM1fZpOBDr9F6CzrBt+gc6YdTtWCNTWR+nlk3TSz?=
 =?us-ascii?Q?tBxhrZdYnFIRHRQKTcA77+o6GXUoHPOz+3FqdS0in4BZNGWnQlfxv/iTSsYf?=
 =?us-ascii?Q?1B7CsDSi9UW8mtAV5jXCqXirCz7hDPxOxpZqI/X59izv7UqLYDIY8EVB2tNa?=
 =?us-ascii?Q?+DztiJL3d7u/Ou1FEKocSXQIQ/uL1uR/WQ2XSW7IApbmGnxQDV0aD3wMLgEf?=
 =?us-ascii?Q?zsXhGKiMnq9s1LOuxZuu5lA6dmDAMUObwp1O81ec50XY/qaQ6RDk3kIxGUaF?=
 =?us-ascii?Q?6yDtxSkuSUZDuXdjY7E8eMZ57vfWTa0i2e1I79LnIlqjjr7oEdof6AWCfxh+?=
 =?us-ascii?Q?9zsmUBSKIl4XQQ7kBC+CrSoosz7Bqx+h32uYrrMfwQJAYT0+f6bVRHfikvey?=
 =?us-ascii?Q?kspdrEcllrAG8Dc6b+2cZ3GVl4L7au+pKLuqjSndqRSkLa08ALCUtjNFst8W?=
 =?us-ascii?Q?eO1dUifR5Ve0rhxyJlGzG3Gggs3skuYRVih8dOAaOZRKmOH7/pLw/OOuYeop?=
 =?us-ascii?Q?P0Y8dutNTRuGjpXXnL3fnO6bMQEUoklHvC19eIFWxzf+0rG8lX44/ZQt5gGM?=
 =?us-ascii?Q?muZpu8sUVqn6/5tG6vhpTZmyG9n+Qi8vizo0PCTPGvV0DXBkQzA44ftT/oN7?=
 =?us-ascii?Q?Zc/GIJDZq7tlFxmu0DpFs0Nq0y47QuEWTX5dbBrBdwDdeLWLENksUXs14+UP?=
 =?us-ascii?Q?S3VXRzv80fLGaFt45+Y/fxsWMVYNQIOm/bqx+g/uiP/0ccb6gnimC51kP3AF?=
 =?us-ascii?Q?ux5OV6zWBA7C3wIE6ODsVOCk+OyDy1konrYCiGV/EeLgD0GD3I1tm9GVKxbc?=
 =?us-ascii?Q?abC0K/c4H/3Yul8WrZgs+UBxzSQzZ3BgZ2W1uOLMD53gslRY+XPul41JH0NX?=
 =?us-ascii?Q?DLkLORlwQlxUcs7M28/W/oepLDn/WxPkKxYrvZOySnFf/Mfc?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d561d89b-09d1-4cb8-6ae7-08df5f7590d6
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:17:45.6864
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v7thSSuuLaiu3y9ZoK+XgJNHGfE5hLLgqGH0L6n9HjQvCcoOvue0ssEocuKGon1o
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8962

On Mon, Dec 21, 2026 at 05:27:28PM +1100, Alexey Kardashevskiy wrote:
> I'd add that there are two distinct cases for zeroing 1) hiding
> secrets or 2) getting guaranteed zeroed memory. And 2) did not
> really work but everyone knows to not trust __GFP_ZERO so we have
> memset(0) right after conversions all over the place.

What? That's not true at all. GFP_ZERO works in the kernel.

When we have an proper allocator API For shared memory places will use
it with GFP_ZERO and it better return 0'd memory back. We can hide any
arch optimizations here about how many zeroings are required inside
the allocation. For now we should zero during allocation and zero
after set_memory_decrypted in common code. Does TDX require zeroing
after set_memory_encrypted too? Or is it safe to read from that kind
of memory?

DMA API as well, I didn't look at what Catalin was pointing at, but
the end result better be that GFP_ZERO to the DMA API gives back
zero'd memory too.

Jason
