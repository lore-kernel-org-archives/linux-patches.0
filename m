Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796665498;
	b=W9IHv9JG6np4lbzj2y2IJjjKr7cAmbQ/0IO5HuB/S+j2D4qThpu8BGKVHGdRn5ILoQWm
	 mVIUn2B35k/1f9M37C9yuXctp/wKNpJWUPtV0Z2RUiyAmMEggD50C90dD1KYhzEFGdEnm
	 KLvP+GFiyhLSIy0qxw4e1hnmsllGSJhSsr61cQJM829z0zqgnMc2RZ2t1ROLFA/MyzWuk
	 WLz1A/a/Mw86MQJlJiERA2zX+1s45Lrho3W/DAdUoCd2SFkPCatXuhkQ0yjdBsoYcQlb6
	 /Hl+VxnMmW/RXseKWYpejS6WUSFSSxhlCOeMEMtg46YlQmQzivFroNyX2vuOFVyYWlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665498;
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
	bh=7CVNFb5ZmgkBJCYidE9HSTtvDyQIwTbtBIWQCwMJvoQ=;
	b=FNCyeRX5T7XdeHqF2lrWeHijx8AG6Nf8/ygnm8LzzVK4owbrAqZQcNLwsFRiWeXfVjyA
	 2Vl3NYqr++lILvKGPR9SPuC92BLFC1HPRXcH4P2FTH5awOFo9jUNI42B2sv7aN8inOQ7z
	 iL3rzCYKaaxNCLn1925KRA62uKrzRUtTSp+N+I1vhPSmo1Mp0dsy+eEVg6/ghP0GIiTAX
	 4RgbYKScZc81ZiXxGdV/AFTG65cqiw1aUAwAv0FCrvDb4eFV+1xeQ8YLpVDujgtmZFIpn
	 l9n5CR2Qj73A3TkA7UuwJ1GfaidExhQaqxZesaHAQChQl7vX+HWcX7qEAxO2j5zJQDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lUjzkLre;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.36
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012036.outbound.protection.outlook.com [40.107.209.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B44606A31D;
	Mon,  7 Dec 2026 17:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lUjzkLre
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fPeKs57W/AjAa0ZTn1z82a/sKm9BVs7BlrTBB2QP6nzg8dm0/QtfyUzv5Q/zVRlZUGx2qgW6HGtgE95LNmLJRsO/9GxX/CS6gGJskoXZQGlligpYrS1Gvv+aYe2IuPbxryFd996/SB50JJ+6ceBn+porjzQAl1EgfOUadb4rbWwBSOEdjvP7dGxCtiAlf/hC16Yc8t5hYX8sebfDuvcWZPER7X+OCK5vYGuV3PVbcrYUOieDcvpR87E+V0uiqJsSOt83kbdkZuDXfmxrkZF8QLpYUVdddJFle2G60C+tZQq6US/TGneBVQj3QPVze8U4scVB4en83UVHcc3rlJyYxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7CVNFb5ZmgkBJCYidE9HSTtvDyQIwTbtBIWQCwMJvoQ=;
 b=NOU1J+o8kc3doP3VjwwB5NFtV2zX0kDGSc0gNVLjAvA6tpDcZmWR1s1AZY3kp9xFXGqXvkbFuUQsiID8Dc6bnUsmfsMf2ZLR0DJGRaBs7GjpXJCP1Xr4hm65SGJGrERmdTJCB7VwlqiQpUAcNtgGhQ2214v7HcYLmZ4vgDLV7vwEQs7G+AExvzgGHdDXYSZpkK3oWVgPb8G9EeKZ7G0ZG1ZHcAifwvmQwG8Ly2QUgtuX2616pb5EsTqMkhqJGBz2tXV6BvsFoeUcxW6AYxEysBaoL2zsftpenKPVFiRIns6KEy1bwP5n0MBkcYI1DRUuzyAZ3doZcMCeLidxcSB1dQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7CVNFb5ZmgkBJCYidE9HSTtvDyQIwTbtBIWQCwMJvoQ=;
 b=lUjzkLre8TYc3oNrK5yxDWQ00xZeUne0Qz+a5tTRjCLyzA21Cl/BLyeKqAzutR95DjMOI/7OU99MSNPPO2rBC0PpZW1DfiREUcQQbX5sNYxYMJ9wG7HTnDm/uwMMbNBEW+mQhqa6LX1QgEB6Ig/+TtQfQoAmrleqvsqgbsKKrqi+tIAGpKMDFN0Sf2xJ5ONemxVExxsaNbMgj7UfMcg2UTDpfiH9IzjP1njfGBoDg5JIlVYamwZmAxLxyIhjJQii9+9uCRAF4kcAvJqEVa66Q0rsf9X64AewccvhQSbEHMmE3jfZ9Y+P2Tmuvg35+7ZAm0IyENZIPaNnEVRjhe9DaA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by IA1PR12MB8262.namprd12.prod.outlook.com
 (2603:10b6:208:3f6::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:44:52 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:44:52 +0000
Date: Mon, 7 Dec 2026 13:44:51 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: iommu@lists.linux.dev, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>,
	David Matlack <dmatlack@google.com>,
	John Garry <john.garry@arm.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, patches@lists.linux.dev,
	Pranjal Shrivastava <praan@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Mostafa Saleh <smostafa@google.com>
Subject: Re: [PATCH v3 08/13] iommupt/armv8: Implement the iommu specific
 components
Message-ID: <20261207174451.GD17448@nvidia.com>
References: <0-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
 <8-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
 <axMr20tSwAkfO/8j@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axMr20tSwAkfO/8j@nvidia.com>
X-ClientProxiedBy: MN0P222CA0030.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:208:531::32) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|IA1PR12MB8262:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a62bbaa-cc38-449d-3247-08df5489cc4d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|18002099003|22082099003|10067099003|56012099006|261026121527099003|261021135927099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	8Y+P5XcXVIJSfQ476LI0AgYj6KhHq/ebPrOv9AIYdoNRLO0rZYn2/1lIUf5Sv1YFZbwTjGWsIoa5QrsZILD5zoAHe2r4M3PpGyg2Ef3xy/hU47/sCq1WkheRohKznO6E8mDnHni9cD2eyMpf2viSoqmNqqBFj0fL3yKLafB1tewZA8yGuevPvtmSGVlYJX+LSsQD217L/LNA/IfjD4GLgxoR9b1XTzCtYHBp+5u/JATlREI9zDYqszq+bh3VbvFZntewMtk1+Orv1wQiu8q9q9U3fyUZsrc/LfZh3YLED+3EuUKBd1VceS0l2svPfLwRTnCg5V4txCO+/+4MtvwiM5LpdEvZEt8QtehR74WpOea2VmGakwHMo1zZyMjsWXzGufxRnkg7sbGXAwL2q49AWOgJS3bk6q+SsjYOlslYdT/kYsPdKlAZOYTlzis6+bfoTfAFi+Iicd2qgkXsuf/FWUnbv8/VwukPiU6ozQpKaMIyXWMBb8pBu3d0xMEtS5vtL2F0u3T7PdknpFTQvaCOSLDwJgMUESL+45csFv4OE/hky9OMcvYQ8lLuw71DTpHoEkl0ldP96QVnAuapI0wl5at4YF5NRFvy8WKelwTsMQotTcPWM3ckJzbU4mlSWKf1QsrH2TxLY4e2l/H0TugHKhjtiEp6RWp9UxP1BGnt5Qs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261021135927099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nWXc6Tf43JS6aIcCrxw5iUC242U6aOeKfhBQ8HNWjw4Ra7roOitgtglqJgvy?=
 =?us-ascii?Q?lju0a++l+1siQCwHBe0ZFKM3QngO2swtctD5i0AqK4Q+GasZ4mxyQU8NYerG?=
 =?us-ascii?Q?/tJIQ740Hrv8GUGS2H0u8ownme/pue1N0Ck3tg/wW/T5U3OrxKqkTa2dCVYw?=
 =?us-ascii?Q?rBj4FMT1Cn9b74Z4/q+2+IIFaO3Hf2axfctG8XtCJRMUKapu4GU0iJPBn2nY?=
 =?us-ascii?Q?Nb40z2N3OHp9boFrRtHgFU6ClqpnhDZIHudVCaRex2f3dAhXLoGFhjQ+eNIX?=
 =?us-ascii?Q?oTQjVSfWq4xgN2L6LW7QFIWi1M6ooXqz93tjG7Lsk7bHRqUzml0t1WwE+rRa?=
 =?us-ascii?Q?DRU7PxhxIaALO6EyUw+1GGPwMmr2j8Iy/tURUCv21WLeu/8OcGKXveVMD9TC?=
 =?us-ascii?Q?TSj2WJtEIl+nVcrKLd0j5mOIhEUAD2RenmegoqIaYFcT9Qd7qfjckX4GvE4J?=
 =?us-ascii?Q?wj5oxWKSDWmP47NE9p2JUB3Xj8MzP7d2GPfCwtY5cfe/sDJuTuFM9SJjgc6B?=
 =?us-ascii?Q?CbVsZr368gBP8ztr88nnjfcjJ/Eve3gtTgnbS5WQOy/rEkUXZ5D8kAspw60C?=
 =?us-ascii?Q?j5mgnNJP3O8vMmnaJhbRMbRrVeVwgT6zNurZGYEWKdEXQgFwcot9nfmHX/VT?=
 =?us-ascii?Q?EMBuSXMYzOnAtmCf6LApc7T9cRAs0WPZOdtFJDsRqYdbipcirTNdHpL4iXyX?=
 =?us-ascii?Q?CvgBSnY18rCqFs8jjptSZhOC2prorWvRSnjjy9Z5fTl4Ii0Ccjrd/2QjrTQ4?=
 =?us-ascii?Q?ssnWYd+1sFigTHDx+ACPQRUwxzMveiCfTxW2OICxULVJHelUkaFCmvSfr3UW?=
 =?us-ascii?Q?FSKqDpe5GqXaaz13gQhLlaRTMozvKC//yKZ65bMiD4KGEdl35yMvCwmmFGGR?=
 =?us-ascii?Q?Kbj8lQNtfECEPDwN/jainXSwW6SF/iuYQZlaJEWWu50KcADiLITis/4oi42z?=
 =?us-ascii?Q?GUEjLkfiCpkOzvCtk2YbDsxErGNGQYPkDE3rAK9c+oIqLz30G7UCWp+FaXF3?=
 =?us-ascii?Q?jshZj1Y2J2qMw8mvpkxymBHEKpaiLDqe/eLByZ7KDZBDb+tB9ZH/jjrT5ymp?=
 =?us-ascii?Q?7atmETP6tiisG5FEnsmgzbEZM8HPU64oBAMNDcpATNl4Qzqro2G4SfNk//YM?=
 =?us-ascii?Q?iiFhcIx2WifEggd38by0h4NlwLBYngUFN18scLkxsGk59HTBCZxo9kl2kEI5?=
 =?us-ascii?Q?vhXGa86yb0KN8YISLkGOx3C28IJJmypqaYmuSsgA7StF9RBPQT8cNZsLD92B?=
 =?us-ascii?Q?hC8nqnz0LXS7kZztNHI41KgPvnmp98fgXcBIXg5zPec6eE0dl0gYoIhW3eCp?=
 =?us-ascii?Q?VD0dzwB1DBS4dajlXw+7g8q2uCof2yI8IKC8aZBso2b7cATmLLu7I/P7s1Tx?=
 =?us-ascii?Q?MQ9HYogGEZZSrr9qfu2JMJUj5iz6j3Sl8WAMrURN2kfgM1/p69xwg2x30Td4?=
 =?us-ascii?Q?UthfzFgyNnSvcc5y2LcCjXyF1MzYpRCgJJFYD/96HkTgjSnsV2Dll9PpmUWs?=
 =?us-ascii?Q?vJ97dAqQyw7E/Xq0wjSbryKcMLFPz54InqphOZ10hQo7H919gA38ga6umzrI?=
 =?us-ascii?Q?T1c7CAMw0SvPNx6JxwNmVUrU8dSspcXJjN2gWELAftd+qiEnUCBtG+Owoe75?=
 =?us-ascii?Q?AVP6M9QvMDyRBBMNv9Qyi53B1uJZryJN0mTWIHNY1W8myiZcVBasXNpOvIi5?=
 =?us-ascii?Q?/F0Utl7tUoF634NkLa+nHSZlfnGuD3IYeG6xRZTY2TdDLWMF?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a62bbaa-cc38-449d-3247-08df5489cc4d
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:44:52.6080
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EsgR2t8BDUpzunIuHeYQrBDpQ6vWtcugp6vjOvam3Q3pNTu55eJqja0hPbvLAYfQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8262

On Fri, Dec 04, 2026 at 01:08:43PM -0800, Nicolin Chen wrote:
> > +static inline void armv8pt_s2_validate_level(unsigned int top_level,
> > +					     unsigned int tgsz_lg2,
> > +					     unsigned int vasz_lg2, bool lpa2)
> > +{
> > +	unsigned int max_top_level;
> > +
> > +	switch (tgsz_lg2) {
> > +	case SZLG2_4K:
> > +		if (lpa2)
> > +			max_top_level =
> > +				vasz_lg2 >= 52 ?
> > +					ARMLn1 :
> > +					(vasz_lg2 >= 44 ? ARML0 : ARML1);
> > +		else
> > +			max_top_level = vasz_lg2 >= 44 ? ARML0 : ARML1;
> > +		break;
> > +	case SZLG2_16K: /* ARM level 1 requires PA >= 42 */
> > +		max_top_level = vasz_lg2 >= 42 ? ARML1 : ARML2;
> 
> max_top_level can be 0 in 16K when vasz_lg2 >= 52.

Yeah, I fixed it to

+       case SZLG2_16K:
+               if (lpa2 && vasz_lg2 >= 52)
+                       max_top_level = ARML0;
+               else
+                       max_top_level = vasz_lg2 >= 42 ? ARML1 : ARML2;
                break;

> > +	/*
> > +	 * R_SRKBC: For the 4KB granule, an initial lookup level of 3 is
> > +	 * only supported if FEAT_TTST is implemented. See Table D8-9 and
> > +	 * Table D8-24. FEAT_TTST is not supported.
> > +	 */
> > +	if (pt_feature(&armv8pt->common, PT_FEAT_ARMV8_S2) &&
> > +	    tgsz_lg2 == SZLG2_4K && levels == 1)
> > +		return -EINVAL;
> > +
> > +	/*
> > +	 * D8.2.2: Always use the S2 concatenated tables feature (I_TDMHR)
> > +	 * to fold a top level of up to 16 tables into the next lower
> > +	 * level. Since FEAT_TTST is not supported single level cannot be
> > +	 * selected here either. Notice that there are a number of cases
> > +	 * in the spec that require concatenated tables (eg R_DXBSH),
> > +	 * since this always uses them it is OK. See commit 4dcac8407fe1
> > +	 * ("iommu/io-pgtable-arm: Fix stage-2 concatenation with 16K")
> > +	 */
> > +	if (!pt_feature(&armv8pt->common, PT_FEAT_DYNAMIC_TOP) &&
> > +	    pt_feature(&armv8pt->common, PT_FEAT_ARMV8_S2) && levels > 1) {
> > +		unsigned int topsz_lg2 =
> > +			vasz_lg2 - (tgsz_lg2 + (tgsz_lg2 - ilog2(sizeof(u64))) *
> > +						       (levels - 1));
> > +		if (topsz_lg2 <= ilog2(16))
> > +			levels--;
> > +	}
> 
> Should we move the "levels == 1" test (R_SRKBC) after concatenation?

Yes, very good catch

> > +	if (pt_feature(common, PT_FEAT_ARMV8_S2)) {
> > +		/*
> > +		 * STE S2SL0/S2SL2: Starting level in VTCR_EL2.SL0/SL2
> > +		 * encoding. Table from D24.2.210 SL0:
> > +		 *
> > +		 * 4K:  top_level  ARMLx    S2SL0  S2SL2
> > +		 *      1          ARML2    0      0
> > +		 *      2          ARML1    1      0
> > +		 *      3          ARML0    2      0
> > +		 *      4          ARMLn1   0      1      (FEAT_LPA2)
> > +		 *
> > +		 * 16K/64K:
> > +		 *      0          ARML3    0
> > +		 *      1          ARML2    1
> > +		 *      2          ARML1    2
> 
> Is this missing (or on purpose):
> 		 *      3          ARML0    3 (16K; FEAT_LPA2)
> ?

Just more missed LPA special cases..

> > +		 */
> > +		info->s2.sl2 = 0;
> > +		if (tgsz_lg2 == SZLG2_4K) {
> > +			if (top_range->top_level == ARMLn1) {
> > +				info->s2.sl0 = 0;
> > +				info->s2.sl2 = 1;
> > +			} else {
> > +				info->s2.sl0 = top_range->top_level - 1;
> 
> Though it's not in the list above, top_level can be 0 (ARML3) for
> 4K, right? Would 0 - 1 underflow here?

It can't, without FEAT_TTST which isn't supported. The init function
blocks it. It is why it is not in the list

> > +	[11] = { .tgsz_lg2 = 14,
> > +		 .common.features = BIT(PT_FEAT_ARMV8_S2),
> > +		 .common.hw_max_oasz_lg2 = 40,
> > +		 .common.hw_max_vasz_lg2 = 40 },
> > +};
> 
> Would it be worth adding a 52-bit coverage with PT_FEAT_ARMV8_LPA2?

I left them out because we don't have any users right now

Thanks,
Jason
