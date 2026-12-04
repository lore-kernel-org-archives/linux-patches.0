Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796418799;
	b=KmwSKAcd048Q3YTbazcN5lMpXRnKWoD4LLgFeWJmFH9LREmhF6ieI7FODk+fka5LK/F7
	 SCp7cRFsEFeyvJEAdco052680mYjuvJWTMu+bMV9eQSLREghefg1vqUFWnt9K7CPQHt6Q
	 k0uW2Ds2VeagYLvuX4IEadylt+ZR6Xj6Yw9DWPdAOdatB53JBC/nAS7RbvUXEomKer2y6
	 JkBHyZANhvrUW3C35xrt6xa81mgwBFVaxfkH+P4MgvrNasO/o9Rf+0c/ACwYnv1H8pVsm
	 +I11TNwN7BuSyBQXmSU43sAhxJDZVAUFNpGmJLzOEE5yBi9571uv+zFdnK+3O8LaAoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418799;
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
	bh=ojhkxQi5SqvKs4embytbthPaqb419umeRHVdfiMmEtc=;
	b=tlc1fDkbOPsZJaJELgPZLjNoQq1675JB+p1H4D2qIP/MIAXfKmCfQhFA91FT9ANziMdH
	 6wYIj5j75pHX74kMT/siD5mMjdX924mikIvaZnTpqNq3DPmygz4qIcYyW6YH+OHw1buQ1
	 U/DZAPmuO+6iDE6VYECytEGd86cl9JoSZJvypCAksMXCUPve7BR8l26xE3AdUGzqEqrkj
	 KJzQqlSlm98Tivk70D6SoR8stP2js/NBoZXAfriXIHiSHaIjABdHaN3WXCQKhpYGloyuJ
	 f6ee245JcL1tsCX/GTstcXFQzX2IulR1168u/P3aOqMLV+eGEgpVkyf3yyRZ4OXrTfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JeNvN6CM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.31
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012031.outbound.protection.outlook.com [40.107.200.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B326F606A322;
	Fri,  4 Dec 2026 21:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B326F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JeNvN6CM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VlzxyIINflz56Qzzwx6a7FFBRc/ljxTJdRTu2bbvdWXsTRnGlYcPvKzo8FQpz0NQkGJJ3e1RkLBdDI+nCg3qN9j+vXsN98DS34i97s/UmoBYWPewJh2lfJAYPqpJwIvJKN3d9IPb3RrEpoH34SC9rO0hFBCAeX81jTLUfO0u5boRLbiPBy8YJNTYFhthczX8/K4hNVb/d90FfvP5L5jQSkCH0aDaWESP52qCiAYlc23SZ4729tcAS4Ok91K+p3AAh9qFjaDDwz3ShWIjUbV2OJteM09x44ROsIDkJuwY/DwIWbLg6kWvWPu7ojTDa4ZqnwFL7Ql/yrtn8aTJrcJHzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ojhkxQi5SqvKs4embytbthPaqb419umeRHVdfiMmEtc=;
 b=U6KZTA9Tj9TNy6YKOX77LjRQc1DcAcgQinapmIHt0KrWUxakSkjzX+Nublt/JALqvSV9lpGz785MLAo7uIEQ92HG7u3F/v6SI9apdcn7W9Jj3wcKINF4t0gvjCeg1NC//GRX2j/lOhXWBA6fhsc1+tigCz89MrvHEBTgsoQi53yAs0JVfdrFlSCmfqICAtKlA5wuk0C0TDV2hM4+3bXumM/IkK9YBOtSDIvSU8wIt8vIDS6coOpj2S04E8KutF2+ha+gF+Gh6K4P45EimY+AJN01pozt02sS4zBd31q7Ql4duONJebMmfR7yQXcJZaEivwvDXKKWQTxUepiQkl5wQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ojhkxQi5SqvKs4embytbthPaqb419umeRHVdfiMmEtc=;
 b=JeNvN6CMBY/ZzzRg/WNGaU8mGbj8g8IR/NzfxjBYrc7mNhf5gwJ1K/e0tcjPj/X4zpY1t+H7xtJA/ko22qsjprWWFZCHyECgHfwmC1PDuDHTtuX1upg4IRCgWETGEmuThBD0qQjWg2zl8cEysGbdF/nM2DXVNE7be61IMTEOyiojtNWiTujwdhuVDlmRZsu3xZaejnsTVNRv97q9ymIoowTqTXT2yydiuAk4GUMpbkCkBmYcE9C85pO9wZQcov5L7hfV17i8kdKfx0MV77fXGV0Ot0BuBePjvPn6Gy4LweLr1OreLuMFZsyn64V0jEKVhNoWqOmM0s+Kf1cAAXHSPA==
Received: from BN9PR03CA0658.namprd03.prod.outlook.com (2603:10b6:408:13b::33)
 by SA5PPFD8C5D7E64.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8e3) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Fri, 4 Dec 2026
 21:13:08 +0000
Received: from BN7PEPF0000009D.namprd04.prod.outlook.com
 (2603:10b6:408:13b:cafe::8) by BN9PR03CA0658.outlook.office365.com
 (2603:10b6:408:13b::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 21:13:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 BN7PEPF0000009D.mail.protection.outlook.com (10.167.248.149) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 21:13:08 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 13:12:47 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 13:12:46 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.126.190.182)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 13:12:45 -0800
Date: Fri, 4 Dec 2026 13:12:43 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Jason Gunthorpe <jgg@nvidia.com>
CC: <iommu@lists.linux.dev>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>, David Matlack <dmatlack@google.com>, "John
 Garry" <john.garry@arm.com>, Pasha Tatashin <pasha.tatashin@soleen.com>,
	<patches@lists.linux.dev>, Pranjal Shrivastava <praan@google.com>, "Samiullah
 Khawaja" <skhawaja@google.com>, Mostafa Saleh <smostafa@google.com>
Subject: Re: [PATCH v3 10/13] iommu/arm-smmu-v3: Move the DMA API comment to
 flush_iotlb_all
Message-ID: <axMsy7Qj15USXnb6@nvidia.com>
References: <0-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
 <10-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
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
In-Reply-To: <10-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF0000009D:EE_|SA5PPFD8C5D7E64:EE_
X-MS-Office365-Filtering-Correlation-Id: 192832e0-df56-46f1-cc58-08df524b651c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|82310400026|1800799024|36860700016|11063799006|4143699003|6133799003|18002099003|22082099003|261009223027099003|261102123227099003|261021135927099003|261022075727099003|261021121427099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	Fi1Fb+Z+FxDf24N9ajZdDJi0YsSs0OwTjSi/6o6yhsMXav2yqP7U/h1n8cQizhzEUD0MK9qQM5BzPsFOLPE21G/q66vPQOew/qoN+ow+/4XjMoyR19vpbGwHSe45kUMVc3UKnpinn1ENEzyJ+e9FBanhK021BZ+10anYTzqifRzb9hHiCwdzZua21Gbp+sghTcMKeEZYKfyxgpvagDwP1pOqnMTfKpXbVFjAifp9P7Hqbus7GJrT/EQfDAzXocLI13Ezg6daEMtVpt6hV3kjbMAca5T/EYFnKQs8mPAw/vpx0vfTCG/naF4Y45crOcZ6KYHDNj/oKuznxuqdnhuzCZN3VkkThXH2q1CT1LVr/ftCaab5dM0+/EUtV33CRIa1xDC7tvL6+Pwf80zGb6mv9oIxX5DO9W4oxZcP6RVEAImUfRYsLhBgUl2+BR0ft+WUwS48cCofCPLZLeHKaHQS+Gm3qcNCKnTeVz54NFo9rThn7ojYOX0Mnfm7G+sgLofaPG9EHE2c3y+1zlhZSIy1+fmOTvKAxxbS6dDFhTyaSrdT7WTzyqG0xKMKRLjph56lvGbA92Kw5IVrhnez9nGsW3fAEyxsNTfKuKWD7HyBKaFNnMkgANM8X+VenOntiQSLc7NJeVnQnshSYpggiO1YGzKort/qSa1HgMKisRvjk7JGmq3JC6TW/C98ymWL6FSw3L/QMKtSVwKM7+1FjPzirA==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(82310400026)(1800799024)(36860700016)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(261009223027099003)(261102123227099003)(261021135927099003)(261022075727099003)(261021121427099003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+PjLcW2iBcyrytYbsAthzZWdz4MKO05gfck+PI2KS8PCJjBL+jJE2wmJf9C429sDASuiQ6FKHTIYFjpHEAVk02aW/R2/XzxvE/gLJnZGqpBOS0qYfTXaMjUheVt0+5P4xHLaYoskkM6D52eR75VqPVwBhjcXLLk/EpBkEzD2Xys67XKgMd6wdveClq5GDYoTzIUGvxxLMKLSUoIHVm5ghLa0GOb5B/2D87wqZhPxbjSZlmnMFrv/AJXNh7CVFWG1M39OVo2hN1QPl6MYUj7BJddlO9/1NgDHKB5Vfz85zWAjduXFzDuXAKZbNNnr9qSdwRIadKmAFUDsI2nSvc5vaLRyZTa3EZ7hyw9ar+0kT4IalHtaFS7gUtxUOZXwisBw/7QBiVbSMktRAaJ34j9WWvo3L5VxxlhSE7Y6KOOl31xnZdi2zv87HbHZkFPTnctG
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 21:13:08.0508
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 192832e0-df56-46f1-cc58-08df524b651c
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF0000009D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPFD8C5D7E64

On Sun, Nov 15, 2026 at 07:30:40PM -0400, Jason Gunthorpe wrote:
> arm_smmu_tlb_inv_context() is the wrong flush_all for this comment,
> it is only called during io-pgtable destruction not during the dma-iommu
> operation. Move it to arm_smmu_flush_iotlb_all() which is the flush
> that is triggered by the dma-iommu lazy flush thread.
> 
> Reviewed-by: Mostafa Saleh <smostafa@google.com>
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

Reviewed-by: Nicolin Chen <nicolinc@nvidia.com>
