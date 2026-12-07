Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796673494;
	b=3Z6YlNGQuT5kKVuG7nWjDfNabo6Qkhb79SDOKls9PAeLrEKipxeIf21kEp8XKNBnNP1/
	 EqhBURwiZTd/6VX5hyh6W07uPol6p2TeEoo5tez4sHqTw9CrnlFWAxXl2y5hlJHwl4jlq
	 k2Z3sCGXhf4/DK4NZ3vfpMt2Ic7QVVkfFGGDmikHnB0NF/zo/cLX7154d7dNYIt7cey5A
	 tCgjNI6cV6DJ6FPAFEv3i7are/ksvlpW+Vf3YmnNxP3mkNGeWlRH8x7IilkQr10BDg/MK
	 WkJFB3Nz4+PTctekUrXAYIAKMeELhAb7CqqnjQmmyOBXMlhK8kdS8jdEBPjR5m9wM+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673494;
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
	bh=CgoyERRD/KDnZYxL/UMIE7rnf7wZDlM95zQl8/TtNm0=;
	b=h51JRdx3wVsUsBdjzz+piocpH8TXrIyI4spFaJQmIVFZtvmLZNupi3imeiT/gpvm3OMq
	 ixkG7oxVvbosa0IWIuQ8L9N5OPuUVw8+fh4uguQUWWuqnI7yWnJagkCG6Td8Xk41Y5fVR
	 lLcON9Ykg7JEY6ASJYWuS2NNAXYuqAgCfVVOMVoSstTiyAuMe13aVAl6RR0LzirgdpOIt
	 kH7I8uwsc9MaEf2KdAejT/YKKfur1ON/gf3QVdoNnYd+/XAz0FQbD37szfK+Mg6zlgrJ+
	 lSPlZ0yN3CXk8tBWnSguKPeSveWJk+o88Mrkn/Ohrq5IDuaKnnWj8+kbVuWYgb1mfqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TxtTUW3Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.68
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012068.outbound.protection.outlook.com [40.107.209.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB3C7606A31C;
	Mon,  7 Dec 2026 19:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB3C7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TxtTUW3Y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PFeAJ3o+Y5OGoPoTGh6P2MPwM85qK+KXpp0l4i/w+3VjYGtMkkQ3RQ3rL1vGExxNb3yrBIQ0R4rf23+EBGEMtjx83U2pBA4mjgiDJqBW4jPGUrg/Gjf8dSNFT8K0VpZ1FQp1rGFdELIUHhYcP1w8d7MN/JZWDu4OpzNRsULUYKO8lMjZe/tz5iBx0PHt5CIfIR7eOr9Hj7fInbWczmx+i81BjleQ98PGoHeV7XMDUfn6mb1+UAw16PCwrsVCy0YZ/iUJJ/gjVTtRENzWB/ZfsRm5p4oF/K9bhQibjW27MPs9dhLpNP/H65R2e9d0Yl9KqqfSgACHhF+Eut2yXONvMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CgoyERRD/KDnZYxL/UMIE7rnf7wZDlM95zQl8/TtNm0=;
 b=sWzsc+pvux1rZpzdDK1bJKrbT6o9Os7ROszFD4LVnVLzKeNp43zFR+z5jYrfPFoE4U4p4pIbhsfEw+d2jqcHWu6rorubipzM6FXhH6iMHpTnrrfhGOmOK51MHGfHLr9n3kg5Nrx64lnNDIbNrzLnlUpTLGCnKiJn+ZSdzihEZXa3u5VtJH8f1G+tWI9lYhWkKua1nxYhHoig79XLCT4xe4z3A9LgUoweU6gTQ5zQI/Cc8O5527N+/zdKdi9k92wBS0M0snKS55ma8Y4miv5t86l2Ew101f294NeBOBjpW9hPzrwGWJ26uNkgRIShWWpPO4vbWHOWZTgqpnYwkte0oA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CgoyERRD/KDnZYxL/UMIE7rnf7wZDlM95zQl8/TtNm0=;
 b=TxtTUW3YmMWDGyCr9LBggXXuARplA6yCFYnZbQVYgWGJUqKDM/CbnCKs3WNTOEomAQ2FDD+zV2wNl7BHuBKUpJ9pVj3VqpkGWGZXut5IWVabpVdUQYimHoyAUfQ6f4voChlPhLCTx7INPpgaTaUxdo3tcUe+VN9KDC0YolnYbeWNzgqhCj0fyac4mYD7tomC13/umnzLcUGm0Rcgek20tgEN2WywlXE6mlcTDxTewTlgWzr4Omrn1KFEXhys103ajgqtiyVyGEO1NjuNYFzCuuKZohXEAG9et4g8pDmI8XdTEn2MA64+jAxkf2j3gEkopuXHiFapU/nD79MyZzHNSg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by SA1PR12MB6677.namprd12.prod.outlook.com
 (2603:10b6:806:250::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:58:09 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 19:58:07 +0000
Date: Mon, 7 Dec 2026 15:58:06 -0400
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
Message-ID: <20261207195806.GA243473@nvidia.com>
References: <0-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
 <8-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
 <axMr20tSwAkfO/8j@nvidia.com>
 <20261207174451.GD17448@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207174451.GD17448@nvidia.com>
X-ClientProxiedBy: YT4P288CA0090.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d0::23) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b59c8a54-66f1-4bf6-5b41-08df549c69ce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|7416014|1800799024|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	Eg7DV1aKGbR8KYoWLZncopNMfwP54B+8jXb6JFNmG5AVFnW6VgqmnCmsd/89qokORTZPBzTrZp3OyTITiGS5gtnQAIzCtgAAfJWqM/fNdgPEA4YXHvSBmZnaTSisF8NdG8DgLK3Xbi1UhNz97wZm/Bcv3Lxv1RSQQ5cILEhDBsv4chtT3iRAuiQMICAqAKlDlL/pBn2y7tiHejXBWI7xIvwc12Q6Pq13YV1eSpYvqmu4Axsr0uqYnhDkNkXtUgmCBPg8cXJWXJQng9txvaQTPjsh13FR07j77QzvA/9MLv9811cPpA4sjHiz1/bb9bovoGMUxGJM/Eg/noaME9bJdztZ07OsMZrlOc3ZL8QIdTvOdZmd3povULMA2armXnobgAQOvRZ76YShU5smelMRk13NCM0Qn0KEQ/4khGg9mlIHO7bMPH5S21Nq4EjlOdKO2i3Jn0+fWy6xOqpVuVEin31KkH6V8NUa1+QN7CarTQNSH/EKofVZ7NoXTWIrkmahZAL82Aw/BkrZY+Li6iozFinr8RklScEE+Wqo32N8xwdnqxLDRqH41LBzt3FN3IgqSqNoMf+upYcUa59ZquOUiLQsGMdEu1SxVxF2/5gXFmHg3BJyQHMhk6Ar8xmWFJ/1fPZb9XX+bSw3zfuaVh01cZouYJPlrChlXHCsLrRF47Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(7416014)(1800799024)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tc8VqV2Ojn673vo3JWRXw+D87bRGwxcGerPuHFCYz3EPqvPUSfrUWkLqikSf?=
 =?us-ascii?Q?Ukiu6LFicCZnIgY+trZ+sYrpUhvPhi5R9Sb7ojA+9dyZ0plPSJMO8o0IHvH/?=
 =?us-ascii?Q?+QVK91x0OhvaLMQz0IRbbWrYv48JrDuhlekNBm4Q3B1Gtl1LmIWqHxS3iIf+?=
 =?us-ascii?Q?I3thQ+dM8aalLmE3di4JusnTkAfoArQiv89p/FQCGnD/Coj883YYQWkruNGq?=
 =?us-ascii?Q?81kdlJ2I7iwZlVQKeS2ZjO6ri5Am6qHq4TdakqpH2VfYVBcjD7NJmWo0A5Fn?=
 =?us-ascii?Q?5FHSvT6qqnH+r0L8ol46teImQNoMHd5xa58g22I4v3MOBiTuppfVk6Sf2SnX?=
 =?us-ascii?Q?btV2bn3+8VD+DHyyqShEDuqabKTNF61UWYJPowUIIkK4YKR9NZvTM21gjPy2?=
 =?us-ascii?Q?xB5p2sRI6xLBJ/ECgqu1xUlyXF+8/YHXYAnuIfIaH0wmmMzUj0DLlGLUKWrW?=
 =?us-ascii?Q?R4kqVV7DMAHG9gcPjA9dytEobE84IJRDzN2ZEuQAe+I8R5xKHw6qaU1Omriq?=
 =?us-ascii?Q?e8a3ESbuoppBeIqsTyLeUPKEjSjiFuv8gWvB3utvUWjAgafux47QN+RHZk7X?=
 =?us-ascii?Q?3/S0aRtisqQSrCRhj7sr40mVF5Bosk8VvXKHKnEgCHsC9TSYzTIHlIi32Rc0?=
 =?us-ascii?Q?c86wvyN/ZebRHHoRO5KN1VJwIO8ItMGjabIVRwxFgV6qSvbk4koqcXl85TWd?=
 =?us-ascii?Q?xlksk4DBBdMesgL9OhitHEqZXlYKM2GuWkw2qs+jmXXjw9xu05Xx8TO7wnrU?=
 =?us-ascii?Q?7Q2yAAoUdkDwQr14wqMhfLr/k2CV6SIRMGXpxeu6mlJtzuyXRKViy0FcE8N3?=
 =?us-ascii?Q?Q1AdvfPRZ5SNnovfQG7PCvBnh5++tvuQduJ87asATE3WEVkV5EeUpHj8Yalj?=
 =?us-ascii?Q?IfikYwr7AxpsTkBWpD8krvJZnbLNuea6hHczxJmmoWPCeKtCPJb2EGu8o8H+?=
 =?us-ascii?Q?+E6HweMKh44bK2Ziqi2tC1Nm/NVky50deljzQ+zFDDluBFtTzHv+B1q4Fikt?=
 =?us-ascii?Q?jqoLGErra3qqHwTTL7QPQQ+RLIR2tGhFmoZoykp5XvPEsyjze8mj2J54hcFC?=
 =?us-ascii?Q?vjK6GTZCDdehqobwwlbS0oD0VW3BSDqadNOJOoc6cqidoOCBOycy80Jk7VKj?=
 =?us-ascii?Q?YnYWl8kNP0Zh+imtnkgG5SR6IzyUiS5F39Rp5yS5foAmtdAHGnrwP4BeHVeU?=
 =?us-ascii?Q?Wn0T8jl344CVyy/HxJPBatx8WNxNqXU96yNSpdp2g09fPMAGTIY9y9LcpZZs?=
 =?us-ascii?Q?sdCsfydfK1m/SgO0KGl0M3nFDe4P606t2zmPU/J/hYWHCDCeZGQONoXOb/HS?=
 =?us-ascii?Q?H/oFMkn0sy/m301N4THunlDliLocvHJS1U7prrmWStlEROVnm7+SZ2QPapSo?=
 =?us-ascii?Q?M5HeC6OBm1beyxQNTllYvuGo/BHTGW+n7NRiHhgWqvLudrrtcm16XWh3+wuN?=
 =?us-ascii?Q?IBgKKV92D6uRX36FzoJE4sYwml/pLviJbLnRBp6/fUj5EGWuYpfe7vAzTM4L?=
 =?us-ascii?Q?dmdksEY+oottt5wlxBBxfZqe5gSbAQsQI6pd8uYvcswK/MskDWf4NdF92XWD?=
 =?us-ascii?Q?4L0nimFqPP8BId16JbyVGGoS6ZmfJAEHEFAC3CaII5cWWc9ZsMJQ/4WG/y+z?=
 =?us-ascii?Q?fiBb9BnEEyEZhAGMzqqpx03qK1pkqwMUaMCFYLhRLSc+z777gwab5E3mRfnn?=
 =?us-ascii?Q?cJDq3Qtu5cTmKeEguNNjLwRXYBr7Hf8hLAje7GwWPyRwwGtt?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b59c8a54-66f1-4bf6-5b41-08df549c69ce
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:58:07.8433
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BjzulRhPpLUbQ4or/X4tkQql+ZpfdhAMOW98Y89ODyWCssR0pAKzC+OqRMNqkT4p
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6677

On Mon, Dec 07, 2026 at 01:44:51PM -0400, Jason Gunthorpe wrote:
> > > +	/*
> > > +	 * R_SRKBC: For the 4KB granule, an initial lookup level of 3 is
> > > +	 * only supported if FEAT_TTST is implemented. See Table D8-9 and
> > > +	 * Table D8-24. FEAT_TTST is not supported.
> > > +	 */
> > > +	if (pt_feature(&armv8pt->common, PT_FEAT_ARMV8_S2) &&
> > > +	    tgsz_lg2 == SZLG2_4K && levels == 1)
> > > +		return -EINVAL;
> > > +
> > > +	/*
> > > +	 * D8.2.2: Always use the S2 concatenated tables feature (I_TDMHR)
> > > +	 * to fold a top level of up to 16 tables into the next lower
> > > +	 * level. Since FEAT_TTST is not supported single level cannot be
> > > +	 * selected here either. Notice that there are a number of cases
> > > +	 * in the spec that require concatenated tables (eg R_DXBSH),
> > > +	 * since this always uses them it is OK. See commit 4dcac8407fe1
> > > +	 * ("iommu/io-pgtable-arm: Fix stage-2 concatenation with 16K")
> > > +	 */
> > > +	if (!pt_feature(&armv8pt->common, PT_FEAT_DYNAMIC_TOP) &&
> > > +	    pt_feature(&armv8pt->common, PT_FEAT_ARMV8_S2) && levels > 1) {
> > > +		unsigned int topsz_lg2 =
> > > +			vasz_lg2 - (tgsz_lg2 + (tgsz_lg2 - ilog2(sizeof(u64))) *
> > > +						       (levels - 1));
> > > +		if (topsz_lg2 <= ilog2(16))
> > > +			levels--;
> > > +	}
> > 
> > Should we move the "levels == 1" test (R_SRKBC) after concatenation?
> 
> Yes, very good catch

Ah, not quite exactly it turns out there are some other interacting rules here:

I ended up with this:

	/*
	 * DDI0487 M.d D8.1.9 R_PLCGL (Table D8-7): without FEAT_TTST the
	 * maximum permitted TnSZ is 39 for every granule and stage. FEAT_TTST
	 * is not supported. DDI0487 M.d G5.5.6: VMSAv8-32 has the same 25 bit
	 * minimum.
	 */
	if (vasz_lg2 < 25)
		return -EINVAL;

	/*
	 * DDI0487 M.d D8.2.2 R_HRSBS, R_JKZFY: Always use the S2
	 * concatenated tables feature to fold a top level of up to 16
	 * entries into up to 16 concatenated tables at the next lookup
	 * level. Notice that there are a number of cases in the spec that
	 * require concatenated tables (eg R_DXBSH), since this always uses
	 * them it is OK. See commit 4dcac8407fe1
	 * ("iommu/io-pgtable-arm: Fix stage-2 concatenation with 16K")
	 *
	 * DDI0487 M.d D8.1.10 R_SRKBC: For the 4KB granule, an initial
	 * lookup level of 3 is only supported if FEAT_TTST is implemented
	 * and the PE is executing in AArch64 state. See Table D8-9 and
	 * D8.2.8.2 R_TJMNP (Table D8-24). So a 4KB ARM level 2 top is never
	 * folded, the 25 bit minimum above means 4KB always has an ARM
	 * level 2.
	 */
	if (!pt_feature(&armv8pt->common, PT_FEAT_DYNAMIC_TOP) &&
	    pt_feature(&armv8pt->common, PT_FEAT_ARMV8_S2) && levels > 1) {
		unsigned int topsz_lg2 =
			vasz_lg2 - (tgsz_lg2 + (tgsz_lg2 - ilog2(sizeof(u64))) *
						       (levels - 1));
		if (topsz_lg2 <= ilog2(16) &&
		    !(tgsz_lg2 == SZLG2_4K && levels == ARML2 + 1))
			levels--;
	}

Jason
