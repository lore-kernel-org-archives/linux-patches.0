Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796256988;
	b=IDfJcOdJ7yoW4UFLlkImErALQKZFYx9OUOlHmERtS+VxW2EJC5lllBk87v2pe5acIMmQ
	 560UqH26eBTHdLvBbTmLi2V+huS0oF/o40vlG2t/plWSbnStqbPd0Xwah7KI6lDbv7u5e
	 tuncCsTchB9pa+ly3aOM/TiFil2Is+NmdcKkD1MI+LKzfGcPxWTsdDKp2JcdLn3yxTt6v
	 UUAh+R6ft/FAIvmSMrPvueoepVIljQ/u/HnQ0jfzEfvI9qMSmcSOmCcLet5vRm3utVksr
	 veOfqwnMmPujNxdcoxtpwYAhxq7nbpHkcM/ZIFv+vpTqN5ZjWMOrBqrm5Triw1FB1JQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256988;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Date:From:To:CC:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=6gzz7fr6vBuB4eBVVMJ/v0VhaJ6UrVSDC6ubJ/S36Ds=;
	b=bH5i/Ns+PP+UO1FmVpY4222LzM8sCfLYBFASeOL4IPeya/VxBAOE4rHFL5TWzzmYNtFC
	 VmWwbgx6PoZtXiV6OexCadN26k4mH2P9SB0JOrdiTN/uFQo/9D/ohFfFBZjyFV5pAH9ld
	 Lfbf5N2oSrxFnTwZJwP1S97US2m1APJPk71fRURV6z1BlUdl0LtNs9fNFE2iSDUzAKu8f
	 ouGrSlXilOcbS4Mr67PUjRYAmXCriKif8nJgsL9kDJDzWkM3mFElO0CCkcr3/lWmGcmHC
	 qPBJ+Jh7rS+ULdM7tgc+Fzhay61km2e7Wm/LeXNnsQSuljfqf3AAajISxW7WqqxS0YA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Vf7j+dSS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.65
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012065.outbound.protection.outlook.com [52.101.53.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983CD606A322;
	Thu,  3 Dec 2026 00:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 983CD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Vf7j+dSS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tt4DJdE9SRa3/NPYVfCdV5JmdW/jyTiD8JYS4uW3vGbM32ApkdNUDSenbaLm6u5i5WMrf+4On1BB631Hxh1eYBq/SdE78a16KFVpOwfL+RnIiJDZp5Kw17H9khqjtkCTlcSs9nukVca0gcLPFCYfVKAZ+nCh3KBO8n8JKVW0K4g4FuzihfZz21F2/MkVAFYFyLHKP7f88OkJ5U+NI3e2mIUPJpO2Ip3G8w+f7fUam6TuXhb9lOfrE9IwUBiOH4rK3ZqZQCuKEsLyMGY8yNCRDrx7zIZ7nuZMQqcQoU/9SQiGoUIdRmmN6iPnDBRwMGtng37ekDvrIP9AMBhPbopbeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6gzz7fr6vBuB4eBVVMJ/v0VhaJ6UrVSDC6ubJ/S36Ds=;
 b=p+4M9r76UXsyFVMBalHY5W3Wpmbk37nELyZ3FfPXEDTVmanlDsZQKhZt9yibcQ4UnOxJflzNCWu5QZfhZ+8uVE6VNRHWxynKduIeUeVrj+RJwkp1GzaOflolm0JmOnvCv4Owz7G7+jrwzP78oU0XohOw5C62uD+Jv306ppPPFlBaY+YBRO3k7aBVJyPnL1XUZoEcVKEyc6PJqCFPEKs6cZz2bnyzk0wfndE31/gGTuFk9jrUgY2T4wW238XkJQ0QhxJvTiwCP6Ky3rKBKU8Zr+N3AZZdmHlzw9MvVsKBqnj0xKGTqrM1d/qF6xFuF1A3UsJiMLtnhdyQ0mQ7pZaKbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6gzz7fr6vBuB4eBVVMJ/v0VhaJ6UrVSDC6ubJ/S36Ds=;
 b=Vf7j+dSSUO4otkdTz0em/GPo4GXTw4igquKy1rJsOFE+ihy1DsHtKPjIsvLwojZAF3DosVrQkBTEIst5OVvvkYsiSR18AgyBn26QjI6bEvC6wqeKw9bE9SZbFj9WdB/PgwW4vqqJfJVBenK/nVBBBp/RPIaqSeVDpteCKTjeTCqXrB3IFnb+LNTB5QECVR/+0lPXqszO67EYzyTq1ciyVohvFauPEcPEu56uTknPhAIXIyCplyrkBDpp1x8jCXUP6ZjGnJ3SAa1kzXSWZN6iXtkJ6dQwueCTr9l+kwdekiFIsst7SWOBDxNJBWQNCnI5i+f26Xk+cMuThc5mxajUyg==
Received: from BL1PR13CA0179.namprd13.prod.outlook.com (2603:10b6:208:2bd::34)
 by MN6PR12MB8513.namprd12.prod.outlook.com (2603:10b6:208:472::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 00:16:21 +0000
Received: from BN2PEPF0000A895.namprd04.prod.outlook.com
 (2603:10b6:208:2bd:cafe::a1) by BL1PR13CA0179.outlook.office365.com
 (2603:10b6:208:2bd::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.5 via Frontend Transport; Thu, 3
 Dec 2026 00:16:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 BN2PEPF0000A895.mail.protection.outlook.com (10.167.248.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 00:16:21 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 16:16:02 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 16:16:02 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.126.190.182)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 16:16:01 -0800
Date: Wed, 2 Dec 2026 16:15:59 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Jason Gunthorpe <jgg@nvidia.com>
CC: <iommu@lists.linux.dev>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>, David Matlack <dmatlack@google.com>, "John
 Garry" <john.garry@arm.com>, Pasha Tatashin <pasha.tatashin@soleen.com>,
	<patches@lists.linux.dev>, Pranjal Shrivastava <praan@google.com>, "Samiullah
 Khawaja" <skhawaja@google.com>, Mostafa Saleh <smostafa@google.com>
Subject: Re: [PATCH v3 06/13] iommupt/armv8: Add the 64 bit ARMv8 page table
 format
Message-ID: <axC0v8xs5P4cxh6e@nvidia.com>
References: <0-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
 <6-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <6-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A895:EE_|MN6PR12MB8513:EE_
X-MS-Office365-Filtering-Correlation-Id: db4c4757-bf98-4743-3cd7-08df50d2a8fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|18002099003|22082099003|56012099006|10067099003|261026121527099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261022113327099003|261022105027099003|261021135927099003|261009223027099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	2j/Q3xKZvn3QFvpYIScJ/HKeesTCK5ZrGF4vAmpYLuDB/TZZpeTDJyzQVoZk2s8JEewVKatxvMwdg3Te2kZcO+WXyYtT0YazXjT11kChAHqgOcutGlLDQ4opSxHno/CSLe0XaaX02SUaW6iwYdrUQPBU/qlcdCWzLVQKh9fz269Q94UHTDZcctGkH0oVyUsi7ydRU4I5ZP7SxEqSlBNk8OxkkNS3tei046i/NTrMX0IX3bB7Tlj66FHzZI74rddLcdwhIN012bPRA8KIVuqYTUiCwJ2FECqEWr+atWX3/+CMm1W5AxHM6L3dbQUfcgVk5c3BhXAzcdxQvo4fxhc8KtJX454BlU8QtTLxdD0mbv851jBLvUES+CJru8/3E+g6N9bew32O+rUkdKOxDs5TNjTaTroKmP/CbSoZfj6kUTCSy1qO2MS6NDAuEaErFikwD82JzN39onL+HY48UqBpmEndz05KpKpESr6rFJ1SnNXQNYVCUsBhf3d8KBXIqBgTpFJWAb+O8qbPl5Qv9pZJxFXP4YSKsmQABWcxlgOCfL/szG/qy8wRAvXeoayUgcjorKQWd9BlerCIMHa5esly5YrJriFwrAe+26m3D8KN2VoTyVgoI9U8FIEdfGOrQMvUVcysUCuENO+AU48XR+42g7o40Zyw3wZbSRqycb7+vnXouzB2u35T+bZzXBExQXzWBks1S1LJunF5uZ412lEnLA==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(18002099003)(22082099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022113327099003)(261022105027099003)(261021135927099003)(261009223027099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	oPSeLATTdfhM+ji8x7tdn72nKqVCZxbt3LZSQCNnEgakpxr7EJ9FAi9rNncEoloazxgbLnjqnbKz1exrMN3GGxCPjguHgwAIbyzRPSVbfvcr6tcnkXBDu+HH3MrGm53RgqgUkpu5hxMkm5R6pN7jdwkDYn7MNYykuGW10hxDV+fqqzvj+Iy5vzXJBcljiroIu2gzP8PuTGv8y7Kkb+dn1LeEmqwxOCQ5gEnSK8InNjAyil7L7ii5fQhxWHdA9EA/9wUg31mhUHy0KbY1LCxJpwR0CW9lHiBSgisVdzkUJfSrzBgOf5ITw4NGFVef2CRg8Ki5YwwlDG2e+WpjwrligFSrp1dPAR346Rq7LA3hKerlScNnYi014CYrHgSahnY2YUi0ttc1y1fpeRmzsLM5MnWQ1ag44PJB3BQfyrM82lAc3cEtNgoCqjUOnd2fHcFt
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 00:16:21.6512
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: db4c4757-bf98-4743-3cd7-08df50d2a8fd
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A895.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR12MB8513

On Sun, Nov 15, 2026 at 07:30:36PM -0400, Jason Gunthorpe wrote:
> +++ b/drivers/iommu/generic_pt/fmt/armv8.h
> @@ -0,0 +1,485 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Copyright (c) 2024-2026, NVIDIA CORPORATION & AFFILIATES
> + *
> + * The page table format described by ARM DDI 0487 L.b, Chapter D8
> + * "The AArch64 Virtual Memory System Architecture" (VMSAv8-64).
> + * With the right cfg this will also implement the VMSAv8-32 Long
> + * Descriptor format.

Nit: M.d is the latest version. See if it's worth asking AI to
update it and the session numbers in the file.

> +#include <linux/limits.h>
> +#include <linux/sizes.h>
> +#include <linux/string.h>

It seems that these three headers aren't used.

> +enum {
> +	PT_MAX_OUTPUT_ADDRESS_LG2 =
> +		(PT_SUPPORTED_FEATURE(PT_FEAT_ARMV8_LPA2) |
> +		 PT_SUPPORTED_FEATURE(PT_FEAT_ARMV8_LPA)) ? 52 : 48,
> +	/* See armv8pt_iommu_fmt_init() */
> +	PT_MAX_VA_ADDRESS_LG2 =
> +		(PT_SUPPORTED_FEATURE(PT_FEAT_ARMV8_LPA2) |
> +		 PT_SUPPORTED_FEATURE(PT_FEAT_ARMV8_LVA) |
> +		 PT_SUPPORTED_FEATURE(PT_FEAT_ARMV8_LPA)) ? 52 : 48,
> +
> +	/*
> +	 * D24.2.195 TTBR_ELx BADDR:
> +	 *
> +	 * Bits A[(x-1):0] of the stage 1 translation table base address are
> +	 * zero. Address bit x is the minimum address bit required to align the
> +	 * translation table to the size of the table. x is calculated based on
> +	 * LOG2(StartTableSize), as described in VMSAv9-128. The smallest
> +	 * permitted value of x is 5.

The spec (M.d) defines 6:
"
  D24.2.208 TTBR0_EL1, Translation Table Base Register 0 (EL1)

  BADDR[47:1], bits [47:1]

  When TTBR0_EL1.BADDR represents a 52-bit addresses, all of the following apply:
   - Bits A[51:48] of the stage 1 translation table base address bits are in register bits[5:2].
   - Register bit[1] is RES0.
   - The smallest permitted value of x is 6.
   - When x>6, register bits[(x-1):6] are RES0.
".

EL2 and EL3 have the same piece.


> +	 * R_KBLCR requires the table to be aligned to its own size.
> +	 *
> +	 * SMMU S2TTB additionally says: In addition, a 64-byte minimum
> +	 * alignment on starting-level translation table addresses is imposed
> +	 * when S2TG selects 64KB granules and the effective S2PS value
> +	 * indicates 52-bit output. In this case bits [5:0] are treated as zero.

I think 6 also matches the R_KBLCR here for 64-bit alignment?

> +	 */
> +	PT_TOP_PHYS_MASK = GENMASK_ULL(51, 5),

And here, should it be GENMASK_ULL(51, 6)?

> +};
> +
> +/* Common PTE bits */
> +enum {
> +	ARMV8PT_FMT_VALID = BIT(0),
> +	ARMV8PT_FMT_PAGE = BIT(1),
> +	ARMV8PT_FMT_TABLE = BIT(1),
> +	ARMV8PT_FMT_NS = BIT(5),

NS belongs to S1 only.

For S2, bit-5 is MemAttr[3], and bit-55 is Non-secure (NS).

> +	ARMV8PT_FMT_SH = GENMASK(9, 8),
> +	ARMV8PT_FMT_AF = BIT(10),
> +
> +	/* 64K FEAT_LPA: OA[51:48] in bits[15:12], Figures D8-14/15 */
> +	ARMV8PT_FMT_OA52_LPA = GENMASK_ULL(15, 12),
> +	/* 4K/16K FEAT_LPA2 (DS=1): OA[51:50] in bits[9:8], Figures D8-14/15 */
> +	ARMV8PT_FMT_OA52_LPA2 = GENMASK_ULL(9, 8),
> +
> +	ARMV8PT_FMT_CONTIG = BIT_ULL(52),
> +	ARMV8PT_FMT_UXN = BIT_ULL(53),
> +	ARMV8PT_FMT_PXN = BIT_ULL(54),

The bits for UXN and PXN are swapped. And S2 doesn't define them
as UXN and PXN but XN[1:0], 

Perhaps move UXN/PXN to "S1 PTE bits" and add an ARMV8PT_FMT_S2NX
to "S2 PTE bits"?

> +	ARMV8PT_FMT_NSTABLE = BIT_ULL(63),

This doesn't seem to be common but S1 only.

Bit-63 NSTABLE is only defined in
 Table D8-50 Stage 1 VMSAv8-64 Table descriptor fields

not in
 Table D8-51 Stage 2 VMSAv8-64 Table descriptor fields
 Table D8-52 Stage 1 VMSAv8-64 Block and Page descriptor fields
 Table D8-53 Stage 2 VMSAv8-64 Block and Page descriptor fields

> +/* Number contiguous entries that ARMV8PT_FMT_CONTIG will join at this level */
> +static inline unsigned short
> +armv8pt_contig_count_lg2(const struct pt_state *pts)
> +{
> +	unsigned int tgsz_lg2 = armv8pt_tgsz_lg2(pts);
> +
> +	if (tgsz_lg2 == SZLG2_4K)
> +		return ilog2(16); /* 64KB, 32MB, 16GB, 8TB */
> +	else if (tgsz_lg2 == SZLG2_16K && pts->level == ARML2)
> +		return ilog2(32); /* 1GB */
> +	else if (tgsz_lg2 == SZLG2_16K && pts->level == ARML3)
> +		return ilog2(128); /* 2MB */
> +	else if (tgsz_lg2 == SZLG2_64K)
> +		return ilog2(32); /* 2MB, 16GB, 128TB */
> +	return ilog2(1);
> +}

In "D8.7.1 The Contiguous bit", I don't see the 8TB and 128TB
being listed.

Also, should SZLG2_64K check level == ARML2 or ARML3?

> +static inline u64 armv8pt_sw_bit(unsigned int bitnr)
> +{
> +	if (__builtin_constant_p(bitnr) && bitnr > 3)
> +		BUILD_BUG();
> +
> +	/*
> +	 * D8.3 Tables D8-50 through D8-53: Bits marked IGNORED in Table
> +	 * descriptors and "Reserved for software use" in Block and Page
> +	 * descriptors.
> +	 *
> +	 * Bits [58:56] are safe for all descriptor types at both stage 1
> +	 * and stage 2.  Bit [55] is additionally available at stage 1
> +	 * (Table D8-52).

Per Table D8-53 Stage 2 VMSAv8-64 Block and Page descriptor fields,
bit-58 is only available for stage 2 when VTCR_EL2.AssuredOnly=0.

Nicolin
