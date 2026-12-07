Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796673508;
	b=fczQHhhYeurcSf84Kd8Chk7eeLpoCkLRf8vIPmZbU20GeiwxuUTdHOhLiKQtGONXI8w3
	 8Qvf3JgXQ/4Zk2MN7fxUTgQBoAkSlNHS8ggmFWktsyLZr6+rsBlUP0/HuZG5IWMWkIRRX
	 EYbXyWS6JtQscesIHg8EMIBtpAGSTXgUJ4q/7qiTgC6M+qgDgD8YJOO1/XjONGrKoH7Cn
	 ziqid6SBJIquO8rhAhCp5buhBSg4gVfkx3zfKgCjzvAgEg4wdhce32JAzKyA2KxqTac4W
	 l1YFX2ScGp2SuYoS6sfSIZKSS1r9gVtI0oK4O/gDy1qeJejQFxgiBlXxFDiE2fxVQLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673508;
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
	bh=u3JTn6DFxqiJlz+L214MB5tz7En5+WGOao+JE1FVUDE=;
	b=NQAG89gDnLJflWMzw6nFGOHaNtTeB1YB4gdpLw6XU1wWdGepfCtyuvmn/BLBtm3QLC/i
	 Bvt9Vw8oALYfWfeQL6fgXu9hqiOFKJqjjUuLFH6xpYbMgxzcr0UuHSGSfa2Ruwl2BJK+p
	 TX6FUL165yig25WRta7uyVFCC4rnffBgWVCiDmN0X6jjMLzozumfdz99uGJsu+aSdr3Nf
	 Jj4auLkaXPrIwFrdlmbMTc9WpT5GZf38OYLdtqXjEVMlun5W5hmzLXc0f+RhwuuGPZDff
	 K8Wco8RnDn4jLD7j/Y9FsgBOVsTZ7SCUN1Ly+LGggme4apRyUlkoUTUM68lzlJQiHhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PfYiJmVN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.5
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012005.outbound.protection.outlook.com [40.107.209.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F246606A31D;
	Mon,  7 Dec 2026 19:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F246606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PfYiJmVN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dOb9YF98x4gNDKmDGjUVUv6+9qxgU0TDKfJAX3X+w9MlDzwmT35C2gwcKbRVzGRliBEcf+0PbCwQokaT1exFuW/wfS0PQcSTyTmy15Mpri9KMtifrJ6WbGyaJRbkARygeY2jYOCm1L2oeTCU3q1UEVT/FiTA9PvZuMq4HVYdltdUaG9oWLjKBeXrHM4pPA6biNasQiUuCqMiytSUzvy2+2HOCh6m0CB2KrTwpdfC79mgGLM4zfgda8hdFlBshvvZiMvhEsuUKPh/DxxAUFHrta4zhG3WI4Qfth6shlwdtKpBmkk4CVcuu35lFQkD/QD70+PwHMPkAH+c+0DxF25cOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u3JTn6DFxqiJlz+L214MB5tz7En5+WGOao+JE1FVUDE=;
 b=S57wQiA858L5dTHkQkauW0czInlQuTpfRsjaRlPFcjgbxwlNtiwK8jF1mDgoIJxKO4XJGD8vuVXLMjOIW8UsjSNCg0L4OjrvPTci9f8MZM5mk6/UswLSpCNALO9AEsVr3ZrPKkw1hU7BLaNZP4hbXCUPRrEDaZdceIzqEepXqPY42w4NnnpxQlhY0/lZSlSAZsGnS5n/8McRifSqXisNnjk6sHGPy9LaW2oK05f9wZAnmrXMbkP5syxQLSAlNfNMiecJudelZ/9Ndp8TSjdw5nXQ8H1M3XiqP5eh88ZTELIv+etoOfzm6dPSoVipZVoDBIN300+fziIJWr4U4ZUjvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u3JTn6DFxqiJlz+L214MB5tz7En5+WGOao+JE1FVUDE=;
 b=PfYiJmVNSB7tI0g+kYMUf7xqZ7PYot957jxd0MNwtBLLKkrK1jH/sw1Z7dFC8/fN1sVIjA67dUZ/5lX0mjmvHPffdXJFLm/3Euzgfdak0xRWNTozJlbON0e8OchGfeEiIGu8yNU7NqEU7xeggN/vekGbffOYt8zU3F0JrUZbZ5bOdLZ/DwZIU3Q/F+i/SpLu1PTTMV7oHqIijcEKM7qcehA2rtri73pb4PF3F5V0HBhxQ14vJJXSIq/YPNk4LR8mqucIumrXOfHcNhkdARb6Rp4Ltgu/pxeWvAI0VCOEP70JuSEmvsiNLPhIHl/tthdiLxHdCouKkhg7fGCSOHNRSQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by SA1PR12MB6677.namprd12.prod.outlook.com
 (2603:10b6:806:250::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:58:22 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 19:58:22 +0000
Date: Mon, 7 Dec 2026 15:58:21 -0400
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
Subject: Re: [PATCH v3 06/13] iommupt/armv8: Add the 64 bit ARMv8 page table
 format
Message-ID: <20261207195821.GE17448@nvidia.com>
References: <0-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
 <6-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
 <axC0v8xs5P4cxh6e@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axC0v8xs5P4cxh6e@nvidia.com>
X-ClientProxiedBy: YT4PR01CA0101.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d7::17) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|SA1PR12MB6677:EE_
X-MS-Office365-Filtering-Correlation-Id: 38e82e0c-6944-448a-1957-08df549c729f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|7416014|1800799024|11063799006|4143699003|261009223027099003|3023799007|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021135927099003|261021121427099003|261022113327099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	l15RKDAkm41at3A1vnpUrFlBeTi3zAszpMd0zphWKbFFIgoAnw56ev090cBYO7T8OSnqZouJseIeXz6wC6iBgXMtJR7v5LaDQVhhwq5w6cRP0OQKlvyTSrQ5pRP3Oi20JSpo7XTsaMlU6MF5vyAB2p1aK5ZERt+uisSIPKTYohoDH/Er2fXAbXnmJX0eNOpSiFFZn1/cLkNgF6cuQoQjYASlArya5T4AksKVSTPq+5w0wWTidhRU5ZZxfjs6PVDDMn+syu/NZam1csfZnnCeLeQpEdNm9aeEO6LYbj0hEKvGDpV9kV3qiSntrCBETqxJKXQSgQkWHCzvlRC55Ky8jLi1JTXnAupJMGehqE2fgxE/ghhX0bJIBpZb0VPpjaIifrGu/5vLlIUup0kfqRKmoFbtZy5sDR5kODIGaCqrSUSz1kxpxRhZR1aU5t4EIRor7VCN+wukzQC+Nk81JcmWuGNmAIUpTPfIToO4N9tnJoKccPd4ICuikjlHhetZd2Z1JHv4fi2o2CldfxNE9JoKQivb2Xpbbl8EE9vrJrzROh07FGnKwhon7PjO6GGOrH5aAExM68R3yZqERYnk8PptyUPoCR9668MABzn9j2jMm0hewjg5D60aCV4e3ZcuAei5ykqfLGehwLiCdymBEQonqnnsXUbOdpT70cSK8MpLs2Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(7416014)(1800799024)(11063799006)(4143699003)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021135927099003)(261021121427099003)(261022113327099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RCOvBYSxFO6Lh9v8rISZAMfWe81o+LE3OtnIAaPTEa4XU2SwdgiKKlJj8gAK?=
 =?us-ascii?Q?k3ZF+6k0lySEhwn+a0e2vEyjSDFSX7jCvkmSe15HNoS7ulMYc8/3B33SORim?=
 =?us-ascii?Q?9/liZOxC7mnfylsGTMzYfTBqb+C6O56XwFLDe1OslmSIXa20/BBOibVaaify?=
 =?us-ascii?Q?RFmNwsiNKbbef56522bfEv3sp4AStNWBLTNwSoty+cQBNEoE8sau8BegsA8N?=
 =?us-ascii?Q?8O+bZrNagVy2C71j6rHIIavdbhl5z9e5tW68jmoynbSqcHkhOVjrewNiy/iQ?=
 =?us-ascii?Q?CNxWdKL5iqOxD1uKBBp5OYUZdDoPMMOt9Wpnw56n45RSqLm4J9dXWRgmthDH?=
 =?us-ascii?Q?c8z+NmxCz1/T9jlOOXRH+Vc6qjoyAk+J6O6TnxKqufsugmrl0N84YJruG6Ej?=
 =?us-ascii?Q?AeFlS357RIgaCbh/SgYh6dJrBJuxawyyt8CtcVYDq+aqB/oCo1VonxVKsNr9?=
 =?us-ascii?Q?iMyLgPym0rIdkQllVkx7BSRRmlx4Pijf7BljJq1MR0cNa/jReYGu5e/Obuhw?=
 =?us-ascii?Q?hn9K3L0t3jTMlRFgKjtCDZoNNPvXbMXaAObQ4gTstJinAX+F54b3u9jbtOdh?=
 =?us-ascii?Q?fVBFzWvtP/mSsAxQfEOLOpNu8C0kphp7qF4YOrpNk3zLuWlhpa/pXIHnvd40?=
 =?us-ascii?Q?DaJpMGAZhWfaLx13PblRolruihSoU+Jfiphkt4PJGW45CFeh6yief1ozh9TL?=
 =?us-ascii?Q?gtYjiZ7qkUQ0CeJjXEWufDbo2Qw8NebKqTG8uvAnQPlVZ1Af4EFNmtdTYsPG?=
 =?us-ascii?Q?RJykGYSDMYgLICQkAJj6y4wno+K3zii46r7MgiGUrGOZlogmubd6smh2uwlD?=
 =?us-ascii?Q?CVXcrJENRAEgXofD57BKGRWB0RWnGeY2BsXfFaryRlkyRsdAZrjlF0KLk/p8?=
 =?us-ascii?Q?wd0YjWZZKZEfbMc2MuihFeoarwQWWDZsvJgXXhI4lvfbyO1H2uZDucAJtfCs?=
 =?us-ascii?Q?O7EnbHYDmHa1VbVi1wyfZ3xptI9kvXe/w3/GYtQ4UeDEBSJYXAGe7PTCVq3f?=
 =?us-ascii?Q?JXpUbAAdeZd1uiMeHuLwehzrWc7vCuNRmRoqhFY+1n9ra67WoqjYJSWy1mZb?=
 =?us-ascii?Q?49Y4FDLRPcnfSoe2Vc32V4BPgbc0/jqowC+QNlg8aEMezu0OuZ5Ow3E5kvn7?=
 =?us-ascii?Q?bCeVnxvj5r4nZiguwyO/VFj9U4aNQQIjmnGo0Wi4zLclpsX6+X544vB/r5IQ?=
 =?us-ascii?Q?kXzL/mNpEw0xEcHSWpfGQjuKDS2uFD0Db0+VxrBqtvHzlVO/3B3B3JCxcrhP?=
 =?us-ascii?Q?W0QZJv1wF2q5TQKbcwncdfd1Ye3PGnk78lp8KqgEgkWOhDLtZPOofUuxBQwy?=
 =?us-ascii?Q?NLvfxNKE4ZnSa//DO0aHKZGn2UgdcTDgSvOzrPFEMGD7PT3iDE4ZFzUK10SU?=
 =?us-ascii?Q?wgjMdypWbcnFLqcQg9ygTd8gTCqSmaU8e6uh+qjWTgXXMlHXo3DQJ8jrqGJL?=
 =?us-ascii?Q?EM03bFgy2wiz/nicahrSF79Zn7ojG2SmR+OYN23T3gfL2fS4mzx9M23wxiwc?=
 =?us-ascii?Q?3t3bKtQpWIcY0D5n6sEGcNkQHFqLI1qPkMpQIquey1ygSnc4u1HEVtnfoOHv?=
 =?us-ascii?Q?nFDEcsXUVrUcv4Bc8kGpbY+TI2jLdkJZ69ifxt0KrD6Z8J89/7RuI8Aw3FN2?=
 =?us-ascii?Q?L5AyS/J8+sqEcWFVieCptu7ec2zTNkHkG0qd+BW0jVzb5Mtz2nYuQKQgHozs?=
 =?us-ascii?Q?DVZHBQYeUC+BRKOiDcY+TRUyAgj5AOoKw0K8EZJ/Ooh0Vf+I?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38e82e0c-6944-448a-1957-08df549c729f
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:58:22.6163
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SxlCj2FxoW1Ap4EcnGVuWVUAfJLjeq/H56m+oVgqJKOGC8yHjMsvB6vo4mOoba9q
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6677

On Wed, Dec 02, 2026 at 04:15:59PM -0800, Nicolin Chen wrote:
> On Sun, Nov 15, 2026 at 07:30:36PM -0400, Jason Gunthorpe wrote:
> > +++ b/drivers/iommu/generic_pt/fmt/armv8.h
> > @@ -0,0 +1,485 @@
> > +/* SPDX-License-Identifier: GPL-2.0-only */
> > +/*
> > + * Copyright (c) 2024-2026, NVIDIA CORPORATION & AFFILIATES
> > + *
> > + * The page table format described by ARM DDI 0487 L.b, Chapter D8
> > + * "The AArch64 Virtual Memory System Architecture" (VMSAv8-64).
> > + * With the right cfg this will also implement the VMSAv8-32 Long
> > + * Descriptor format.
> 
> Nit: M.d is the latest version. See if it's worth asking AI to
> update it and the session numbers in the file.

I wrote this years ago at this point, I will attempt to use AI to
scrub everything to the latest spec reference.

Actually given how many little mistakes you found I'll have newer
models scrub it again.. I did this excerise earlier asking it to check
what I wrote against the actual spec text.

> > +#include <linux/limits.h>
> > +#include <linux/sizes.h>
> > +#include <linux/string.h>
> 
> It seems that these three headers aren't used.
> 
> > +enum {
> > +	PT_MAX_OUTPUT_ADDRESS_LG2 =
> > +		(PT_SUPPORTED_FEATURE(PT_FEAT_ARMV8_LPA2) |
> > +		 PT_SUPPORTED_FEATURE(PT_FEAT_ARMV8_LPA)) ? 52 : 48,
> > +	/* See armv8pt_iommu_fmt_init() */
> > +	PT_MAX_VA_ADDRESS_LG2 =
> > +		(PT_SUPPORTED_FEATURE(PT_FEAT_ARMV8_LPA2) |
> > +		 PT_SUPPORTED_FEATURE(PT_FEAT_ARMV8_LVA) |
> > +		 PT_SUPPORTED_FEATURE(PT_FEAT_ARMV8_LPA)) ? 52 : 48,
> > +
> > +	/*
> > +	 * D24.2.195 TTBR_ELx BADDR:
> > +	 *
> > +	 * Bits A[(x-1):0] of the stage 1 translation table base address are
> > +	 * zero. Address bit x is the minimum address bit required to align the
> > +	 * translation table to the size of the table. x is calculated based on
> > +	 * LOG2(StartTableSize), as described in VMSAv9-128. The smallest
> > +	 * permitted value of x is 5.
> 
> The spec (M.d) defines 6:
> "
>   D24.2.208 TTBR0_EL1, Translation Table Base Register 0 (EL1)
> 
>   BADDR[47:1], bits [47:1]
> 
>   When TTBR0_EL1.BADDR represents a 52-bit addresses, all of the following apply:
>    - Bits A[51:48] of the stage 1 translation table base address bits are in register bits[5:2].
>    - Register bit[1] is RES0.
>    - The smallest permitted value of x is 6.
>    - When x>6, register bits[(x-1):6] are RES0.
> ".

Oh.. I copied the comment from the FEAT_D128 section which is always 5
bits.

Yes it should be made 6 bits then.

I changed it like this:

	/*
	 * There are many rules explained in "D24.2.195 TTBR_ELx BADDR" the
	 * worst case is we need minimum 64 byte alignment, so just stick with
	 * that and ignore the cases where only 32 byte alignment is needed.
	 *
	 * SMMU S2TTB additionally says: In addition, a 64-byte minimum
	 * alignment on starting-level translation table addresses is imposed
	 * when S2TG selects 64KB granules and the effective S2PS value
	 * indicates 52-bit output. In this case bits [5:0] are treated as zero.
	 */
	PT_TOP_PHYS_MASK = GENMASK_ULL(51, 6),

> > +/* Common PTE bits */
> > +enum {
> > +	ARMV8PT_FMT_VALID = BIT(0),
> > +	ARMV8PT_FMT_PAGE = BIT(1),
> > +	ARMV8PT_FMT_TABLE = BIT(1),
> > +	ARMV8PT_FMT_NS = BIT(5),
> 
> NS belongs to S1 only.

Yes, I moved it, and moved this to another patch for aarch32 support
since we don't use NS right now.

> > +	ARMV8PT_FMT_SH = GENMASK(9, 8),
> > +	ARMV8PT_FMT_AF = BIT(10),
> > +
> > +	/* 64K FEAT_LPA: OA[51:48] in bits[15:12], Figures D8-14/15 */
> > +	ARMV8PT_FMT_OA52_LPA = GENMASK_ULL(15, 12),
> > +	/* 4K/16K FEAT_LPA2 (DS=1): OA[51:50] in bits[9:8], Figures D8-14/15 */
> > +	ARMV8PT_FMT_OA52_LPA2 = GENMASK_ULL(9, 8),
> > +
> > +	ARMV8PT_FMT_CONTIG = BIT_ULL(52),
> > +	ARMV8PT_FMT_UXN = BIT_ULL(53),
> > +	ARMV8PT_FMT_PXN = BIT_ULL(54),
> 
> The bits for UXN and PXN are swapped. And S2 doesn't define them
> as UXN and PXN but XN[1:0], 

Wow, the compare test passed with this too.

> Perhaps move UXN/PXN to "S1 PTE bits" and add an ARMV8PT_FMT_S2NX
> to "S2 PTE bits"?
> 
> > +	ARMV8PT_FMT_NSTABLE = BIT_ULL(63),
> 
> This doesn't seem to be common but S1 only.
> 
> Bit-63 NSTABLE is only defined in
>  Table D8-50 Stage 1 VMSAv8-64 Table descriptor fields
> 
> not in
>  Table D8-51 Stage 2 VMSAv8-64 Table descriptor fields
>  Table D8-52 Stage 1 VMSAv8-64 Block and Page descriptor fields
>  Table D8-53 Stage 2 VMSAv8-64 Block and Page descriptor fields

I moved it out of this patch as well

> > +/* Number contiguous entries that ARMV8PT_FMT_CONTIG will join at this level */
> > +static inline unsigned short
> > +armv8pt_contig_count_lg2(const struct pt_state *pts)
> > +{
> > +	unsigned int tgsz_lg2 = armv8pt_tgsz_lg2(pts);
> > +
> > +	if (tgsz_lg2 == SZLG2_4K)
> > +		return ilog2(16); /* 64KB, 32MB, 16GB, 8TB */
> > +	else if (tgsz_lg2 == SZLG2_16K && pts->level == ARML2)
> > +		return ilog2(32); /* 1GB */
> > +	else if (tgsz_lg2 == SZLG2_16K && pts->level == ARML3)
> > +		return ilog2(128); /* 2MB */
> > +	else if (tgsz_lg2 == SZLG2_64K)
> > +		return ilog2(32); /* 2MB, 16GB, 128TB */
> > +	return ilog2(1);
> > +}
> 
> In "D8.7.1 The Contiguous bit", I don't see the 8TB and 128TB
> being listed.

Hmm my notes are this was something FEAT_LPA2 added..

But I can't find it anymore, and I sicced AI on it and it can't find
anything, so I must have made a mistake trying to read it.

That gives a new top summary table of

 *   generic_pt | ARM | 4K TG          | 16K TG        | 64K TG
 *   -----------+-----+----------------+---------------+----------------
 *   0          |   3 | 4KB (64KB)     | 16KB (2MB)    | 64KB (2MB)
 *   1          |   2 | 2MB (32MB)     | 32MB (1GB)    | 512MB (16GB)
 *   2          |   1 | 1GB (16GB)     | 64GB       NL2| 4TB        NL1
 *   3          |   0 | 512GB       NL2| 128TB      NL | -
 *   4          |  -1 | 256TB       NL | -             | -

> Also, should SZLG2_64K check level == ARML2 or ARML3?

Yes, to align to the revised summary it is:

armv8pt_contig_count_lg2(const struct pt_state *pts)
{
	unsigned int tgsz_lg2 = armv8pt_tgsz_lg2(pts);

	/*
	 * Table D8-104. R_HMQXG: the Contiguous bit is RES0 in the 4K ARM
	 * level 0, 16K ARM level 1 and 64K ARM level 1 Block descriptors.
	 */
	if (tgsz_lg2 == SZLG2_4K && pts->level <= ARML1)
		return ilog2(16); /* 64KB, 32MB, 16GB */
	else if (tgsz_lg2 == SZLG2_16K && pts->level == ARML2)
		return ilog2(32); /* 1GB */
	else if (tgsz_lg2 == SZLG2_16K && pts->level == ARML3)
		return ilog2(128); /* 2MB */
	else if (tgsz_lg2 == SZLG2_64K && pts->level <= ARML2)
		return ilog2(32); /* 2MB, 16GB */
	return ilog2(1);
}

> > +static inline u64 armv8pt_sw_bit(unsigned int bitnr)
> > +{
> > +	if (__builtin_constant_p(bitnr) && bitnr > 3)
> > +		BUILD_BUG();
> > +
> > +	/*
> > +	 * D8.3 Tables D8-50 through D8-53: Bits marked IGNORED in Table
> > +	 * descriptors and "Reserved for software use" in Block and Page
> > +	 * descriptors.
> > +	 *
> > +	 * Bits [58:56] are safe for all descriptor types at both stage 1
> > +	 * and stage 2.  Bit [55] is additionally available at stage 1
> > +	 * (Table D8-52).
> 
> Per Table D8-53 Stage 2 VMSAv8-64 Block and Page descriptor fields,
> bit-58 is only available for stage 2 when VTCR_EL2.AssuredOnly=0.

I'll add a note

Thanks,
Jason
