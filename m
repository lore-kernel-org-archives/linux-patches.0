Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797447243;
	b=KmzEtuwucL9xdXjtPv5cUN9uJhvECrKiw+GrlUvWX84RXXua8HFl/mSdrTgrWjtM3yl7
	 l+yooyouZF6GLiT2s++zETw3GZrS/bgCQRk59YahXsK9s/+NmxE7Hv7T0Aow1vT72Nu07
	 +UGggaK4X8e5uf/hrMEy81b9mV8aBjUl8qNxVwIwPqpq861EkYrHQRDgppMcssh8eGuwG
	 HBOilH1MQqm1iUkTtrjD7g/NTYbOoHludqpQL8D9qsSBfyRdTnmEOhPCXN6ITIM92MhGg
	 DT+uvbsvK+4NaZJqLeiW/0d1cn/bSP1q2yft8shTDkdoNn1HYPIorjQ5aetPHHSNuLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447243;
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
	bh=t6o8Hxjj6rb8LovHER/TQYlmHC9ttG9SDKRCDi4tybo=;
	b=lSFyGs0eBgsUmDXJWD85qBc09z/hOpDEiFQUVXsMk4ek9HrUGeOo28ZOAjh05HEh9Opy
	 NOq+JBtv6j0sorLl6E/kc0g4M0QJAZC7I+xFz7ouHSyLhAUBVPEEsEVbLSWf6YLUN18FN
	 bPp7ZzK23WdZqqO8Zc8lzDIijtEFI2hd/3HuTGOwaGHgLGFazBAVJD1FKJ/oDVCK5CSWU
	 ndQMW85RS4M5feY2zQN9lVvlr1+/pe7uTHJePpdVb9sf8h3hZZ68vK2xbFf6eCZqP9zYF
	 1YxZxKN+9dbH76+NF3u134yxPxUkf5xa95a4JsfwGLmOMgZHvV+KYvsog68nYaVKAFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BHs+Ksm5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.21
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011021.outbound.protection.outlook.com [52.101.57.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45222606A320;
	Wed, 16 Dec 2026 18:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45222606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BHs+Ksm5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t81zAwU8aDjJwY+yQv0Y3SGJMklTbIq/tnQh5WLF0GdMOT2l05iytiWy0+dFnCJS3R9+7l2PzPPWmPTFi1Z5Qro234ARtBZx3greLw+/2liv3SXFL31Lj0RILXhgAX3w3EVlGs6VWbREfYmU1Dzv9ItCBaFR2IZgMa8JOE8p2/9D8tWw6VrLqvTtu9utvr0FhcoEYPruO3laRcZxM6UrnzxnL1POz9TG9fKUm6Nj6XC70ADjyk/Ewzx+TKmcPDtuE4d5JFdzSoEGP/4ed6RcWmxSwKoArVJjJKpGKDKWM/hVkyqUXCY8OfICgS4HaugyUU5SzK1p6TeXts7cyZKxlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t6o8Hxjj6rb8LovHER/TQYlmHC9ttG9SDKRCDi4tybo=;
 b=aCh1a2sc8UGumJw2UUOaUuA+jFp+7q+oOO27OJoGq8/xaeCjQVm+cvv9CK6VoFrdsKHklw0D2vatME8bNkbb+Nw+Sao5GrtUg+ngev5x6M9gyxrzxrs0Xvov/MGuC5a0CwmIemak0rzk96OsirmX6Pi/Mhg4z5XcwOqcLnv4Elw96W8/uQFH+D/WiuznFfsoTbQ7VBajLZHsDYuBkHqHY9LU+DqEscDA7hvxsi/VFouBzizOsnNmfrrRBGc2Wo3VEfmIn1BCTWQGrJb3f2U/nqxgAiGA1IOsdO1Wzy74Hy95x00UslmpexUqff6Bseg4E9zfOFpNomf7eHw8TVNSYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t6o8Hxjj6rb8LovHER/TQYlmHC9ttG9SDKRCDi4tybo=;
 b=BHs+Ksm5mdw2zU+ldK5mCL2JQac4ng76DnwTyJlj5dyYmJoJrfQk9wED/1d2QYlM/XGKCSmoZ4Aa0rHpqb/ydj4tamB6bb4fuY92beNv/cKLgAzijKSjpXXLBAge5mUwd6NxTlFMFOIGpfqIyXJKeIn6GBgcIdF5cxwzGPmQvIJnH/i21DiOexDA5+xlarU3fY8ESrTKjl8Y+UHekWllMa4Vb/mkpu7qDOww3SU5DR1m+zqEgCzXyU8EsLTmhqJyll7+80gdyvEbxZVC8vniYwF2MpCb/YdIeRocDq9JpdDKNx5kVXNhyc2CVNXXz+z4AJoZXAicl5VkYtmPhF2KyQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by BL3PR12MB6475.namprd12.prod.outlook.com
 (2603:10b6:208:3bb::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 18:53:47 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 18:53:47 +0000
Date: Wed, 16 Dec 2026 14:53:45 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Borislav Petkov <bp@alien8.de>, Jonathan Corbet <corbet@lwn.net>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Kiryl Shutsemau <kas@kernel.org>,
	kvm@vger.kernel.org, linux-coco@lists.linux.dev,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	Lukas Wunner <lukas@wunner.de>, Ingo Molnar <mingo@redhat.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
	Jiri Pirko <jiri@nvidia.com>, patches@lists.linux.dev,
	Yeoreum Yun <yeoreum.yun@arm.com>
Subject: Re: [PATCH tsm v2 4/4] attestation: Move AMD SEV Guest tsm_report
 driver
Message-ID: <20261216185345.GA4979@nvidia.com>
References: <4-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
 <ccee4c03-1a07-49bd-934f-fe75bf35b9cb@amd.com>
 <20261211153655.GA3036521@nvidia.com>
 <434a5d94-6c7f-47ff-84eb-4452e2281965@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <434a5d94-6c7f-47ff-84eb-4452e2281965@amd.com>
X-ClientProxiedBy: PH7P221CA0042.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:33c::10) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|BL3PR12MB6475:EE_
X-MS-Office365-Filtering-Correlation-Id: af756cee-de89-4b29-1eb8-08df5ba5ea43
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|22082099003|18002099003|10067099003|261022075727099003|261026121527099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	UGTza7HtbLdGpyrzj+Z70Yj+rS45ncB2+gP0BVAdQ6MameosT1SPPt9+ZTCY3ZlV63d//8vlCBWVvCOhL+7sXJvXmNu2FzjVRbEIyoFLThhknmnyv2pN8RuU2Ipv33Ocov8QSaoxdHU+4bNye1fOj0xFG2rHvVancrmwWZ2PmmAlBKXIzP9UXsNp2kZZe2iaQZDz66U6kOwxQdJlkLJ3LUsSSzV30GC+x1MQhazdSb+b63jyH9FVdGCQ1uz4RUf7nfs08Ec8Dd9pMw4DLG0KKZvk6Lt28cSbvy1ofFkAcHfEe9iyp8izfWUJ4vFylhJ5IZW5ucYfbLYn5mmyfjIAZiJBtJZk6cL91Cx19JFMVvqShDWXzC/BUYmjsX1GoDgkD1qyisT0WD65NsYi0z+GLGw/HsWJZ8KPt5nJ13JFSDJmLZaXrMlujXvh2wt3LJAhH/+6EduMdywkOW9lyoN0X21rCSNn9ZZQ8kDYTD4N22gq8Kk1D7Gs6tSwYPfXZeA9uiTDk9hWPfMYaEE6k9SBqf5hsXm2eeYR9eKPGwN2GGgHg8nFxqP5tMBfrcYOdkau6ZIpjHE9V586LbP6gOm0YiEZPlRDgm64KAlWjXCQT1HPs0YU3gF8W3Nz+tKXjODsZFiVn7p+q1AHrqOXSGuHYeUrG6JwDLT9vv1Qj9dXkow=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(22082099003)(18002099003)(10067099003)(261022075727099003)(261026121527099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?07ZbPVYJnK4j1dzp/sYucQpUQzddQlmt+I2Z92+dluQBg3PGAkArjQJejcUN?=
 =?us-ascii?Q?PO/DT8YBJg6VmPoRwmB2lOke/ZxFZ4q/qcOUQtU2hwyYDQvqG4Up7w5ezThw?=
 =?us-ascii?Q?j4uuE/o/PnqCmhAacEhTq09HwR2T4BVdbujvXT+kvLK4W25EaErT0ATiGRcZ?=
 =?us-ascii?Q?H18TVxsCKYNc3Fc0Z0yg4LYw1N5aMKPFg6XZ8z7dg72nBuytfA45PozG3Ncp?=
 =?us-ascii?Q?vXEj7xePh+0A+WyqHfQmnN4hEG2WJTTQnNTm/xnpifSdiqKTOzVIR9peWXxU?=
 =?us-ascii?Q?zxOjl+ne8jTvtwxHrEc50gCVCKNPgP7Bv9xWPOFTF3yME0mqQp9u60VuFC68?=
 =?us-ascii?Q?a7fPIbTSpzUjUqVE+jJbvMPYpV54yDLhlpw+rEJGqVtQ8NNbpvoSuTvdgWez?=
 =?us-ascii?Q?uyxSF0/qT5E2RcSOqvKJh2S9hvcRBo7qWJCDUij4LQmHReOyK3tnY+yh6UW9?=
 =?us-ascii?Q?5woc5XL7/rx0wKgdHGC+PyX2patUiMw0jQ7STfYLPbKFYaoD2952WEzJqQv7?=
 =?us-ascii?Q?MiCGbX6eTnkLfpyswNCBg/X45o/KQhkekpe/1ftpP8fVaYlwe0YicwS4AEr/?=
 =?us-ascii?Q?17DC6M/mo/teNRjhIPcL13pYy5nYvGNwdwiPDQmn8+Fx9+mE+jJBELRsc7HY?=
 =?us-ascii?Q?M8xtRMAEwq6yjuR5BHPTjxBLYJglvB+PsQeigt/TPeRFG2exm3otRZhW7us+?=
 =?us-ascii?Q?zF93hpQpQ+EHYU64PZNJop/VHdcTSaAqkkSAmShNiAvJ99R70z78pjFOXI2I?=
 =?us-ascii?Q?jMxL7OIpOKNu2f/Zrgqr64g2p+dNB5y+2NI6VnjH19rAaPEEwEZR5Q+xpRMM?=
 =?us-ascii?Q?otZRHloLnbg/NUm3Xy2LExw86gGSMM6oSf/CfobTK/XkG9+puOnJICgGyqBV?=
 =?us-ascii?Q?frMtd52aojKWT9YwDb5wtKoxnf4qGqtp+2VU7E97dnjwlhzKTssMMVnsYejG?=
 =?us-ascii?Q?UUGzDSsqYdQPegzXePlbrHHevF3Bh7DEJhBztHAQ2t80Z8jfJV/c2eUp5aFK?=
 =?us-ascii?Q?s2H2yVzmygJmvPNFh8sl6mRBM6YTpl7H4+TpdWFwzT6kix6bM03banm1W8cp?=
 =?us-ascii?Q?vllpXYgcAlohXVKkONo/ykGoG2WpQlGbnN4u68j8XrnrjV6trlMKZVoLLx6O?=
 =?us-ascii?Q?zUVjlK7AsxmzC5NHfWY43hbjoJpXCWpDokiCgvCXItTYMEKyb89h1sdomOn7?=
 =?us-ascii?Q?f/lMUs7SUiTbTchuNI70gZ0M6hf5QI6Hh+NwRUQ9FVAT3A4ix9Ghu8TlpAiN?=
 =?us-ascii?Q?TKHviO15EJAnCxKZVwAIKG1G939CMd9J6kW3nUfvPQc4oPMVemnp4Qt73ezd?=
 =?us-ascii?Q?mChLmJOx6rx7bkCS+aHn5Le/l1NvnKAosPJqbA8HH+Awpmb+1pPlyGZyRlaK?=
 =?us-ascii?Q?lv78UDc+q+Zt4K8G70owhq3u/H+Nx17GoiGiUbJX3fpx1Xh19W0IRsLMKwbI?=
 =?us-ascii?Q?LIbE9e9YyN9DDlloyh6H1U7so3FaoODccj87t5O3S560GrHYvoZZz8nq3zMn?=
 =?us-ascii?Q?7UCNwgkcS15ivim9kHwwM1kBGzMkKawHEMoajE6EfaJeznzTsqQdZxVr4C/R?=
 =?us-ascii?Q?kxMYbkQ2aQa+JbmOR4az8nm2g2Gw0JGBOOMZN9KLrpUki4oBhEQ/XCd8tsQe?=
 =?us-ascii?Q?aN77+0zdY5mLnsOqENFSygJ1XTgx8HSgTAJ7oeTJixLjRWr30gHt6pBWMf87?=
 =?us-ascii?Q?J7fq2IerQwsicugY7Tk+OcghpkyMShfW8lST7VRdWhZEcPSL0KkHq3KYhLEL?=
 =?us-ascii?Q?cvGpmx/VSA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af756cee-de89-4b29-1eb8-08df5ba5ea43
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:53:46.9964
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ar+GW+D11vOOo4oNbHih7f21iGDoYkioEX2ZewnuYvYIvGMV5D2CkAaE1HO0j21B
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6475

On Mon, Dec 14, 2026 at 08:00:37PM +1100, Alexey Kardashevskiy wrote:
> > > There are also going to be TSM drivers for host and guest which I keep for now in host/guest folders in my working tree:
> > 
> > > ./amd/Makefile
> > > ./amd/Kconfig
> > > ./amd/sev-guest.c
> > > ./amd/guest
> > > ./amd/guest/Makefile
> > > ./amd/guest/tio.c
> > > ./amd/guest/Kconfig
> > 
> > I would just call this amd/sev-guest-tio.c, or guest-spdm is probably
> > more consistent with other arches?
> 
> Alright.
> 
> > > ./amd/host/Makefile
> > > ./amd/host/sev-dev-tio.c
> 
> This is a bunch of helpers which the TSM drivers calls to talk to
> the PSP. The TSM driver kept changing over last years but this
> helper file has not changed much, I'd like to keep it a separate
> file (I guess I can still have a module from two .c in the same
> folder? if not, I unwillingly merge them).

Intel seems to be putting this in arch/ someplace. I think Aneesh was
going to put it in a module beside the TSM driver. Arguably you should
have a directory just for interfacing with the psp, but I suspect for
now we can put this in the tsm directory, I assume like ARM there is
going to be overlap between the attestation and viommu tasks?

> > So this could just be amd/sev-host-spdm.c?
> 
> What would this one do? I am not very clear on the proposed separation, this one will do attestation_spdm_ops? Now it is the same file as pci_tsm_ops.

Yes, it should be split, the attestation driver is for spdm.

tsm is to handle connect and the viommu.

> > It is not so many files so I didn't think we needed more dirs?
> 
> Looks like it, yes. Thanks,

Okay I picked up this series then

Thanks,
Jason
