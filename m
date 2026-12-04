Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796418721;
	b=NU3XDmQnz8wmID6sX/gKaftcKT7mquOKQqUO/7P2ugPLYRIKF+JE3skJUFWVKvwc9GSm
	 yLKfin0/ISwuHL5tu9cm3LdWyqjOZh7KvvbCCbz+tvHvRVXq/YmWPBvoCjSAyMMmOKf9G
	 qRMIrpM0D+U559P7y+CxQO+eO1Ufzwv+nP8003J8fULroKtfwCcMhb9vYKn3sjAM7jOdZ
	 p1LT/tr6J67lgRr6pbaCay1EIVLbawDfv/QqCWl5AhYiKb2FnK4pdmRtLlk/nbz13j84g
	 RwKza7RjJL3fcjjOnrHN9qwcNnjpeFtptvRFiLNCto0vgbRBwv5bG3cQKO/wH8oTfxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418721;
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
	bh=qkA/NQvOCRSgM4lRAAw6L3kkuuQ6xbCq7xpDVEIsNb8=;
	b=ugkqumMc+P+cx6oVHNF79ZAxXBvEU1Zx+I4XCeuRYynPFXTyrpzgFGlX42wKuo7WycDq
	 MKnnW5k4rdi4OyDmImqW+ncm0nptsz9XSgmdgiC7pnPyLcA+lkOKiGXOBuhXrax/V/iXd
	 IAYCXI8Jyii2CqK3cjilQ+E3PvkcOFBl5uSfflwIth1235iW0TidKDz90RQmXnPhVrHSM
	 yCrzW+dBQ6sylr73ymXlRq7jbWiMkF8eaANnFDFpbPl/Zue4Y7+XaKE2MInsLBR4K+2za
	 ZrXpx5d06+XsQ0yQC/68eHMaajSs6JZXOZMdVUAclDo6rIAOdhuWVFHVixip4cXelmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=B9Iq+9QN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.51
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010051.outbound.protection.outlook.com [52.101.193.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB90606A322;
	Fri,  4 Dec 2026 21:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EB90606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=B9Iq+9QN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pr2UzPyw5E1U2XOx7Ju+COZZJFvQcJfHJKg9uD+oodaQGpIC8vcliibr4n8C9gu6B5G/UImFWBSRTyohpH9Z9JMmxAdcx+SEHY0sMx4Bl5oX1mRaplsa2s9bFRBw3FfY9d/fYNjur+Qh5nAK7VaZUIeyvMd4TmWiNXaEFxwiGc3VXXuqRrfAvBXiGG1Xjrxl0eYi/qFgYV37R869lfUciIknHMzphekvjXRsjQNgiwAdRLty77kAmVsAZ0Rtvn5RPd5FyBxbeyDeDwFEBvD4Bu3h3M2C2TgaIEp9QYJumErxF113Gn1U4K+WeeHLtbrOoAV1eONlGnZUiFdXeMASkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qkA/NQvOCRSgM4lRAAw6L3kkuuQ6xbCq7xpDVEIsNb8=;
 b=YleuSml7kK73UZmWUfMH3PMsizeSGvBMITTMv4H4QW0G8oKgLn5pbc2qa/Fc/476H76nIeiGlpzpLSBiZR7phzEskhCuWNrqa6JNQuSq/FqKYbQAXKwUYLg/CjpWW45Gm+dyJJXunGT3V4xEkFENPv6YGN8YI4GtUGES4UOrKPrFClTSXLnoN7yg5HWLJawicC0h22Zj+i4abCsM9T7h02+PqQogU/nKK6cu4wQYPDSh7ilET8ysN6TPr5EKSK5Ozi9dN1iXn9xNxmwACEDoRNkLDqiJHF13xWSPtBshzzOxQt3dGhE8I6zUUr3d6GGfWodH7O0kEZi0X0BXw/mYMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qkA/NQvOCRSgM4lRAAw6L3kkuuQ6xbCq7xpDVEIsNb8=;
 b=B9Iq+9QNNNrbl1UC3xj0GtvCLBAz9GsrzREd4RyAlF2ymNiczFphyLH0Nn0MdSnSJxdB+YtlJ3Z8RT1bRMqEsVpN/gfKLCoLJeufxYsD2iahPxF09Ljzhte6C/zuBDsPTdEyhdrEWKRiKzr7abwckppw5lIiYRQOp/Dq6DGiFvpNBGn7bQTKamMVe4y6ZP7Nq34UdCFtPC3OCIUaQ4oFAjUdyS5l+lQOaXeFufGoBNQOmjC+OOq84hp3WqBEv1udhUL3++xZVPbQr047QoG2nKklOw8tKQAH7cmVaV9EJzqorf5Yj8iIFvKzMQO5oIczllHC92JYYbvGPRdS+8taCg==
Received: from MN0P223CA0015.NAMP223.PROD.OUTLOOK.COM (2603:10b6:208:52b::9)
 by DS0PR12MB8814.namprd12.prod.outlook.com (2603:10b6:8:14e::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 21:11:50 +0000
Received: from MN7PEPF00000150.namprd04.prod.outlook.com
 (2603:10b6:208:52b:cafe::5) by MN0P223CA0015.outlook.office365.com
 (2603:10b6:208:52b::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 21:11:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 MN7PEPF00000150.mail.protection.outlook.com (10.167.254.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 21:11:50 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 13:11:19 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 13:11:18 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.126.190.182)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 13:11:16 -0800
Date: Fri, 4 Dec 2026 13:11:15 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Jason Gunthorpe <jgg@nvidia.com>
CC: <iommu@lists.linux.dev>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>, David Matlack <dmatlack@google.com>, "John
 Garry" <john.garry@arm.com>, Pasha Tatashin <pasha.tatashin@soleen.com>,
	<patches@lists.linux.dev>, Pranjal Shrivastava <praan@google.com>, "Samiullah
 Khawaja" <skhawaja@google.com>, Mostafa Saleh <smostafa@google.com>
Subject: Re: [PATCH v3 09/13] iommu/arm-smmu-v3: Remove io-pgtable-arm from
 sva.c
Message-ID: <axMsczqsF0CkoIXr@nvidia.com>
References: <0-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
 <9-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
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
In-Reply-To: <9-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF00000150:EE_|DS0PR12MB8814:EE_
X-MS-Office365-Filtering-Correlation-Id: ec4090c7-314b-42cf-0cab-08df524b369f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|7416014|376014|23010399003|82310400026|261102123227099003|56012099006|10067099003|261021135927099003|261021121427099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	LBSzPvDrcOVr0yT/jyCjNp6w8bpHOOpciWBUZ76Pi1gvfthXqNx0fDYyupXRxjQmGi3KX818PypMnnWI4NQP4PDDWS3EoipNWKL6Yml8rgnYTJyosYirSZl2LNVz9vveRKYndfA69LIJDl382DuiYd7YNuBxc5UWj2/5As50FFE+dcquyL5ib/MwL7VbzYxrurEx6uQyLpNRuBXraaHvPwSsQ6et6P8VOUyvABGZDISsI9fo1CVZqxUmq5cZXaLic1FHHVAlzg0wg9KUste9nNLZtbjOXj4N0ijgUOhi6pkmTyYMkKBFZeMRqBMtqpoYk4jLZbbVyjIjXjCWxIu3+IJJN+t1wW7feOlQoHiaT+B3nXjGNp71MK/Hmf1HbLC/Cx0wFUs+y77dNAJ8i6vrsctSywsQeNeF2LIgi8Ql2NtBlc79ltc6G4v2J3X4CbURYwl2ANCfB7VFkRrwD9EDAJ8F+LwCqYVoB2+k6QZjYZ2lbF8l/im2Zj2euhsLNEwquAJm9DektNXT1T5sCsxBWb5epMZNK2pvQZsO1k+Y5kSYXE24PawXyu/I8ZxELSSGJUwqTdsHMVSpybMpTO+d6Pr5CK0otQlhqlCIq2lKAf9C/ENEDhMMRB5KumVIrSaVRWPHaYjpUvqrEVbEaMPo1ExvUO54Ao13OrUgow7+LHvEITRiHmFevH7azf4dCFqZbEjTcHKH34TLGjTePsJuug==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(7416014)(376014)(23010399003)(82310400026)(261102123227099003)(56012099006)(10067099003)(261021135927099003)(261021121427099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BpEG5waPKI6IPPrLuv0gH7KkU6dRzQyaD5wUpcz99Zk6jRyDuWCPPG8SKFzK9mNg5KjE3spNAYf7uMqAztzoqJXgiXgbb0sRrlU4bj6YxBQtLEgrBYoP4EAUz/DWxd4fXLvDLkOJQ/fDwqaXHHXnmolUzcXTCgYTMkAwd0DNkeeLxm68DQ6UkBae+mfIBcafTk9z1boL40YjbqyaraE9/FaftNwlSWryvp3ZNhjg+2I2jRqBeZiOEgLR7FKLZmNh7AsJAZ2Jnv8oJwj4LxuAG9wZlvNMNRKSAPx7MwudaHHGFXwMu/ETNTmEck2SAn908n2MLV/HhZt1Yht0uTfs3mMVa4vyCCuTpDDTJzN7x+jEFKFQmNBBw+TQJk+4Ofagu2ew93cRyHitOKYtrsxV6uHw9MdufT4+8wfK67AlrZw2A1UOoscJC1nIVmxqmWh7
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 21:11:50.0371
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ec4090c7-314b-42cf-0cab-08df524b369f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN7PEPF00000150.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8814

On Sun, Nov 15, 2026 at 07:30:39PM -0400, Jason Gunthorpe wrote:
> This is only being used to get some STE constants. Use the same constants
> from the arm architecture code in sysreg.h instead.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

Reviewed-by: Nicolin Chen <nicolinc@nvidia.com>
