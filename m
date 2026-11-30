Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796078707;
	b=ooKpu5x+D+21ooZNMfP66N4+MHfPGR2wElM0bwYHeM7fnLDooxzlI48cfkIR6nRNKjfg
	 6iTZsp5eh0p0qjHhMb18fBforn4TVmFcu244CQXr3+HYOUJCZEwdcHqEgV5DND/srqA0O
	 i4Q1C1YBfO5L8EZQvsLDCkhqnxVbQYYfDlquZlvQLlDAR2/H//TPN/tpNbA47blqukOLp
	 FGZgAGfEwpxZH3MGrtEXcf0fOCyeiV4eGZZoUbiNfctt5lMO6YldXHaBUWlsAronZ9iOf
	 rAP6Srzhay+nLyEvuSiKdcKl+F+BZx5M3043ubI2nNIsFWb68ow8lpkFHSGrGHPPe/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078707;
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
	bh=HR8nKCFftd7vFOl9Elh3JY0GNmXCathn4exK3VcO7Mc=;
	b=38/1IqaiF/6wzMtYKNAmS19Tgiccrk7zxdy6mY0rzX31L8B8VnaZfFU6FdWPZVyB9sbg
	 1D5sGc7BwsUrFhUo4qQrxMNnI5jCgwcbAeOB700fhyjmPsTsM1CbZf/VXZbT718k1GGuV
	 xs4A8rgWPng1aJ49+4N4j7IjsS1Snv5hzzximc6snGrU28W/17UkwihCN+4MoUb0N2ivq
	 GJLbBn47bFpHgOXDA6M1pZed5Qds+m9GRUPG4qr/BW0U+Qe9BnyPsI98LX7ol7QBbI09C
	 8kSywnU5qG9jpCQx8aTDqkDEFeiS+Y53zqTiHTTpBDErlAZKWGnXy60bjffIrJYbnuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HEqBVi1H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.40
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010040.outbound.protection.outlook.com [52.101.56.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B69606A320;
	Mon, 30 Nov 2026 22:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B69606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HEqBVi1H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gJ6J997wGP5Y1ILRkCgR+OOOw+zuJlQIT0/etc5+fjIvJyg6cf1uwls8PPHUh2oKxKJl/Z+2H57Uvd6Hb3MdlBWuBeWcsdei1aYh9mrv4QpZj0eQ/szZPLRYxUDkvKWApdLmdk6z/U/g9UCOz77XKraNCjtw4bLmZQgxpQePrcP1lvZAuQpFNn4Lum8vhWlr30yU1/x751z++PI8Brdj8eE0SSm0xAXWKhN7Tfh8xfjxyBOQ4NuPitdiSg86smcKlhNXfVBqbgl7TpduYR0VbiRpy8JONM4qV2dU86OsWGdQ3Xykjk5nQU2s9k0U+63BpqTRhXrHowxfYTaX+ppscQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HR8nKCFftd7vFOl9Elh3JY0GNmXCathn4exK3VcO7Mc=;
 b=tBfNnnciftMqpyQSHMxVoGwxBmwS6gUL5SEgVTecr9RxywYfKuZWJUyAGBTMqBZHBdmMwOMdEfPCCUdG+TD/bLUvyevdN63JKmIY8FqmpRQHnbvnhas5TmNygVawTWpXMzHLJghH9vdc3oqK1en2Ct0Ma+FETyGbzTKO/2tmBFf+G6XSuPSUjFuVWlDD2IdkJnDbZ5dUW6tv0vu50uKKJq2DwjKirG9biqqj/8VHuGsNVfsqxw1gVH/11NdBsLZkhmsyRIS0Pf8hGZnCgAtJB1XJt/Ej+FVgsMEKQEWa+6QDs2rOg8FhtUtdaqSrWkMr/tey76a9qT7966tHtDpZKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HR8nKCFftd7vFOl9Elh3JY0GNmXCathn4exK3VcO7Mc=;
 b=HEqBVi1Hv3yvAEkaXUtXk/HpFkzDWYyA1oDq21XQj9voEGYAzRjieqGdi4J9SpnAj+DtrJQK5ZvIkjsyLrFVBjQqyvtpTmlWeNxr3yNO7d6D/NjG8tqyxpP5/FRWR1L7oAPXydCVVOppdM0cCnIkNa3r1RE5tkbkXRhibP1N+RtEq7M3hlYfRhxAXAZTR0YOvhxnG2nl53GRCpejS7Y0mgIjXcQQj0aB7KbWIgEa7hfhZ+Ju7H2BscvOAR/QeqcK2JoGL7QjKqdEI2GlxMjHK6C4Ym5JMpQJvhmToSDEjPY93jz9qeS0D6DzUj7/KY5lASnVqjLQiEu1GiaXYz9zeA==
Received: from CH0PR03CA0267.namprd03.prod.outlook.com (2603:10b6:610:e5::32)
 by MN2PR12MB4207.namprd12.prod.outlook.com (2603:10b6:208:1d9::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 22:45:02 +0000
Received: from DM3PEPF000265BF.namprd03.prod.outlook.com
 (2603:10b6:610:e5:cafe::4e) by CH0PR03CA0267.outlook.office365.com
 (2603:10b6:610:e5::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 22:45:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 DM3PEPF000265BF.mail.protection.outlook.com (10.167.23.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 22:45:00 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 14:44:33 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:44:33 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.126.190.182)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 14:44:31 -0800
Date: Mon, 30 Nov 2026 14:44:29 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Jason Gunthorpe <jgg@nvidia.com>
CC: <iommu@lists.linux.dev>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>, David Matlack <dmatlack@google.com>, "John
 Garry" <john.garry@arm.com>, Pasha Tatashin <pasha.tatashin@soleen.com>,
	<patches@lists.linux.dev>, Pranjal Shrivastava <praan@google.com>, "Samiullah
 Khawaja" <skhawaja@google.com>, Mostafa Saleh <smostafa@google.com>
Subject: Re: [PATCH v3 05/13] iommupt/kunit: Skip test configs without
 supported features
Message-ID: <aw38TWmjLf6MzZO3@nvidia.com>
References: <0-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
 <5-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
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
In-Reply-To: <5-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BF:EE_|MN2PR12MB4207:EE_
X-MS-Office365-Filtering-Correlation-Id: b38db505-4366-4e25-782e-08df4f339116
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|7416014|376014|23010399003|82310400026|10067099003|56012099006|261026121527099003|261022075727099003|261021135927099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	OsinrDI9uVnXEcFFRk9R7s5oDVxzz+s/DSbE/UgNCLdJyMfw1vXvc4eeoKiS+pByv9guwZNhAFu1PX8JIBNOHsu2wKv6TNhfU4R/I5lecvnOXBJ8amDicMW4LLk+m9oor3VYMuGMWnKJfdXXkvGbUipoWWYHCkyg7w087WaFsmibBC9+ls1j/a5IQzYc2Y1DhSuzvOYDGAZyOb/GGLTN3/HGDnq/0a/4Fo2/fK0dDZn9hgiitgU0PaLQEUlDAMKrd0kmt3X3qNkAeA2bNAzWZFiKzY/MIpry2nR+C58mn7nvZ0Kcn9OFmyWUkSdRj+Sw3BWsqmnGVL1YfpTpzWEwZTYV0+tqvFNbqqmt5Yl8Gncu8xp5LGllYchfeb1dzEj4mb4Jnp1CUVEsinM3j5vBRjaGfgO1IUm045iADKp/huGxlu484ftyIP6tS7nT0l5F/Dc/rRd69dLKusA5OedIEV0+4dCOkKyCXGLstyr4eotblkIc5IjObboqTOuUB9BOSbHNdLpsl0XGmpNq4EGrd4KCu/xzVow07I+OX1ZJ67lLQAg8MdC7Fh+FL9RbjH5L0q+GM6gSF2A1NofmDSxMws+O6o/wrd+byOfjPFCjGZktf1EMqlmT0J56jWQdeqXec7H8Z1sMwDCElmqQXWRWWRIUIDgrhlm+sT+/DVEm29zdQzvRjku5h+HWKZfC5kR4
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(7416014)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261021135927099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+eTJZWvyfL+eu1lWY0+4sa0W3C2Ry2pnEgDMWOt8wBaE1fiLw2M/AbSTewpW+B7sRKkhJg5pF7XL/oEu+mt1zThJ3E2pR/t2F7tmne9e0GA3CDdQvaU0OX8H5ClEK9N+SiqQWYW33Zsm7rhkeDIIguzgIcj+wJK9qb/ruMM/owPS0pDPIMxTPQpSi0WzSfLpR/dsKv25uPbI6fiL7vNOt4zYcbRwD26B02NsyBZHFTK7C9OaPCpyFO6hueGTvaJl0UoV8an5/CamBI94W194AGHqp0xQe2Jr12aZIVhQD8Jgst4SlNXxZAE0HrNpoQxS47D7ciuLYJ3emzedHvieO37izk84M0spDP5r1hGv1RZpruSlVR0XxpfA4+lybYeMIhVevLqfn7TkqAftM1H0JVba4F4A+3ih81UH/G9ufNZh0mq5SEM9InapXoWjH56t
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:45:00.4764
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b38db505-4366-4e25-782e-08df4f339116
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265BF.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4207

On Sun, Nov 15, 2026 at 07:30:35PM -0400, Jason Gunthorpe wrote:
> Some of the tests configs can test features we don't currently enable,
> like TTBR1 on ARMv8. Instead of blowing up, skip the test. When
> CONFIG_DEBUG_GENERIC_PT is set all features are force enabled during
> the build so everything can be tested. That is the normal mode for the
> kunit.py runner.
> 
> Reviewed-by: Pranjal Shrivastava <praan@google.com>
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>
 
Reviewed-by: Nicolin Chen <nicolinc@nvidia.com>
