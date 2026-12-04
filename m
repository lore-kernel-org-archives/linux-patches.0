Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796348362;
	b=zwPKqiTiIp3w4mY4ci+Hax/0HQI2uSatkZGzxRtdMEMPDGj8O29WDqZGuLm4cnnyiFCW
	 mwWlJaqChMPmcRWAz+hBOhsiw8u8cxHKNVqUgUsE5JDqHFeh11Kg8+e45zjkVETZxdMCu
	 QT4BMiqwluplP0V4//rdP40RIUF8lDFjMQTXhklz6zfS+hqYqxGs8KnEcqJE0N1m0JIE8
	 mcDZfIYAGlybvv0GjcLUYiXCcdKYm6IziGlHjvf6cmmdGMeWgTC3+nrHrTK81sm0mJuhI
	 szL4zbictSpfCwwxgh58fF4HB2u/pSvBrmpAko/qNHStLUQX/iHHI+GRQf73SeWjKrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348362;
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
	bh=FMvwni83Fx/Qyl7zZGIUIY5FW7bkpirh9MIPGJnCbAw=;
	b=yi/xx8zzmq1OM/DbtHlhavX4zspezqbuEy/ndRaI/ai1QvNFC1vSzS62wOTPUmHiKm/V
	 E5Xu4S8UhUInNDv/cJq8/JrbQZ9d1qY4Iqf62XZWO9uSMvI07nvHMeyyC6JrLg21zSb38
	 TL8SNoIEaFv2mJpvy/AsOnEYdpbmUsnHKJZRAz328F8F3p3i1SKaMG4s5Vstz/FGjKAmQ
	 E05cBmPitNmxmQ+H34Ua2kSiaObX5sFOrIoiuGlCnvX+oWGMSsn0Piebv3SSqxUfw9K8z
	 F9Ib1OCSmWKVCoggPnOK01K9JasrqHtQZePlBcBmtUlSRdXz65xLxc9jkPKDQxxydCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e12RBlTL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.35
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010035.outbound.protection.outlook.com [52.101.193.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52B9606A32F;
	Fri,  4 Dec 2026 01:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D52B9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e12RBlTL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YrdwlUOjAoKk+QX3ISOqaNNegcamjicon9fWHuQRx52Zyxzh0Le8l7eyTPJUBF8nwNvcs31yi0Sn1OwOH3Ewzq6UPegy6ogVwSpfGfuZTSIjIo0rWOf7g9aUN7XYnheyAivnxmQPE/fWGzsftKFDpaiQTfoIsf2FNhYTMvlk9LSoz9j589Tvc/uFORN4bhrVjkd4bFQS0APPea3/wiMGOgat002QIrP4iTjVfqAIPoIdywYYtOwCb38FGu/uu/A4hoxMbksVoES/uLcijflqulzMYxvscnh/+TPyG1eZUz5lfDqThBFCV8w27y+UTshpoU/c/cQk9LZ4ctcRXDjHTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FMvwni83Fx/Qyl7zZGIUIY5FW7bkpirh9MIPGJnCbAw=;
 b=WiGDeCWJkPmG4XOQOCjXahdb4OL9i99alL8ifZ+NZmRmTjnzFaNDae+WxLdRUgIw6wDpFtEUhbc8g8r06rJvBicuuyxn/JPhh1H52DzoWxkebpudjGktP6x3Z0DAcjyDrFZEkYoLkuRqTnaoHsHpkJ2l8sPI9lwinZu07hIthNvZMr25fQc/tRI+HPAGVXw51R4G+6Mk+rySm4fP72JI7U/x5Wekxc7De5mii4dQT/RfUG1rbp7gwZBhm8YCZRCNd1mSUKU8HtFVkZjHYXfOPHcArKwkbiy8jedsrpo5llBVbovVAB8tABKDqTJwPozYxGJjFk4EYFdKCmInr5dE2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FMvwni83Fx/Qyl7zZGIUIY5FW7bkpirh9MIPGJnCbAw=;
 b=e12RBlTLn5oKFz3IT+EoY82fMIohItVGovKhVND7fJOol8GneMWSgqwMUcBO/EXETSS/fwYHtc0AI8EnVUU/x7QaRIzqlYTMGOyrlApc1NIn4yCXVyspzqg5/5rkEj/KYmyL8WQoA3lEoPTwAZ0+9Qd557IC9pXfWc1QWAPBIzrclQBfqkV/hjbzhM8f97DzQVVCJ2Ij05el2r/EEdf1daC+JJIbFxfAaau52k6FEbACyqizbnfy1iklXUdAxJqS1s/KImYW1maR8mc2y2rQobHc+Gikv1TJ3ZHzLt+Jf4VTybbjbA+hJn66L1EaOIUauEaMfNXIelBQntMbzCDrHQ==
Received: from BN9PR03CA0480.namprd03.prod.outlook.com (2603:10b6:408:139::35)
 by CY8PR12MB7660.namprd12.prod.outlook.com (2603:10b6:930:84::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 01:39:15 +0000
Received: from BN7PEPF00000092.namprd03.prod.outlook.com
 (2603:10b6:408:139:cafe::1e) by BN9PR03CA0480.outlook.office365.com
 (2603:10b6:408:139::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Fri, 4
 Dec 2026 01:39:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN7PEPF00000092.mail.protection.outlook.com (10.167.245.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 01:39:15 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 17:38:59 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 17:38:58 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.129.68.6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 17:38:57 -0800
Date: Thu, 3 Dec 2026 17:38:55 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Jason Gunthorpe <jgg@nvidia.com>
CC: <iommu@lists.linux.dev>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>, David Matlack <dmatlack@google.com>, "John
 Garry" <john.garry@arm.com>, Pasha Tatashin <pasha.tatashin@soleen.com>,
	<patches@lists.linux.dev>, Pranjal Shrivastava <praan@google.com>, "Samiullah
 Khawaja" <skhawaja@google.com>, Mostafa Saleh <smostafa@google.com>
Subject: Re: [PATCH v3 07/13] iommupt/armv8: Add DBM support
Message-ID: <axIZr9pckXy4llBS@nvidia.com>
References: <0-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
 <7-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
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
In-Reply-To: <7-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF00000092:EE_|CY8PR12MB7660:EE_
X-MS-Office365-Filtering-Correlation-Id: 9855c5d0-c059-48f5-bc5e-08df51a767c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|7416014|36860700016|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026121527099003|261021121427099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	phZyb9GafvUjXp7EXJby5x+FFuA5uNk+8I4qRZDjWpwYEBgULHiea+inNy1jL+JCdI3e4Pkm68RcxtOmWsrZH79bpT4mTi30D5tyyXL5huByoL+DOzVXQwxoxr1tSsZQJ7DjSKKESTU7SQunu+x87QHiHgCAtmxXFEyMuS9YJCalE6iEhVqp5Jj+gAUfocKuvQ7mYQOP3C35MQwQ1ulUUA6zPZNySSpelSEz4zQ46A5oZVN5AKkYBFyNDth9iNpvAOfF/wvgFV3Ne8vPEyY5XNIffASeQ+pWQ8CaoCV4pwwHelhH12JU7v95gL0QyHoxqSctKRN+l+ixHQMQx0Ljtu82154K17PFzQr2nWVphOcT0v5HnShoA6DvjQIs9T1LrHUwKiOX1w0l3JjDa8uJZST5SPKNB/+hgxN1vDFBmt+yqCeEmHC0SFOTadP5EA+WwcZGGMqEl/Hu+8sA+daWFXyBjiOvcBW6hqAE8BHUO36e6NButOy/Dn2d4Cl9wfPoG5aqVLVDJmlyihXgWCgsjGi9y61SN8oe6J+DtA5OFx91Ym1VZ2ti24E+oF8ObpU8822XVxjbwWnrS1irNtYnjy1EXdEM0q6CDDN41b7ZpOTF85VQ6ktojBB65X2NtFAmGqY8f0B1XwTR5cFjfRpGh0KO3qp3Y4EPqrxXuFHI74Z0OxYWCaaDGHb1OpxRTRV5
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(7416014)(36860700016)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261021121427099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NS3B3YsE33MET5YRv1i53z4ncCbP4mbNWCnT4J2+JlH0N1WRJwfLcU1oCQO4mIzmDINTUXn8XMYkF/JO3d4sv73pfJarYJYwhXjw3Jtov5BjfBH/b16uuaD+6xQt9TZRFyRRvPBiIXIlTfBVQNK7moa65c7zEP+04BNFTqYSb2EKBf9qHVqCkfC5r5p/4uGtdYsDUfF8dBxCZgSFoxFxL3MkTnpX/PPjulpSFSRH5J/WNctfCBUJVASpiN069VPshhF4+Btx2G9oO6Dw6NFcp01sQCM6kdVrYxewWKKAMn8xip/oLBHeo0PMb/7bmv+z7YWDAKw2/Kg7QBhx8onwMaIJq84WFoEgWd2HLbho5MOF2f7VJhdb9rYkHbLHxdZC6UsEZdcN5DvnBDpQwek441nfpY/s8bBwFzTKaKgGV6q2kgNrP7FrCQcSuUop+Vs4
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 01:39:15.0238
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9855c5d0-c059-48f5-bc5e-08df51a767c0
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF00000092.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7660

On Sun, Nov 15, 2026 at 07:30:37PM -0400, Jason Gunthorpe wrote:
> Provide the functions required to do dirty tracking with variations for S1
> and S2 formats. This follows the same scheme as iopgtable where the table
> starts off dirty to avoid any HW updates, and once dirty tracking is
> started it will be cleaned.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

Reviewed-by: Nicolin Chen <nicolinc@nvidia.com>

Two nits below, but they are ignorable.

> +static inline bool armv8pt_check_is_dirty_s1(u64 *tablep, u64 entry)
> +{
> +	return (entry & (ARMV8PT_FMT_DBM |
> +			 FIELD_PREP(ARMV8PT_FMT_AP, ARMV8PT_AP_RDONLY))) ==
> +	       ARMV8PT_FMT_DBM;
> +}
> +
> +static bool armv8pt_clear_dirty_s1(u64 *tablep, u64 entry)
> +{
> +	WRITE_ONCE(*tablep,
> +		   entry | FIELD_PREP(ARMV8PT_FMT_AP, ARMV8PT_AP_RDONLY));
> +	return false;
> +}

Could this be "inline", matching with armv8pt_check_is_dirty_s1?

> +static inline bool armv8pt_check_is_dirty_s2(u64 *tablep, u64 entry)
> +{
> +	const u64 DIRTY = ARMV8PT_FMT_DBM |
> +			  FIELD_PREP(ARMV8PT_FMT_S2AP, ARMV8PT_S2AP_WRITE);
> +
> +	return (entry & DIRTY) == DIRTY;
> +}
> +
> +static bool armv8pt_clear_dirty_s2(u64 *tablep, u64 entry)
> +{
> +	WRITE_ONCE(*tablep, entry & ~(u64)FIELD_PREP(ARMV8PT_FMT_S2AP,
> +						     ARMV8PT_S2AP_WRITE));
> +	return false;
> +}

Ditto

Nicolin
