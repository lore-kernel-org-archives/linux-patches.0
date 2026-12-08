Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796751484;
	b=D0wExn2H71744UEPU8KOzKJJZVBDn4RvGpqcaAgiSOhHLiKU1WZnbPSXh4o+gFg3dLLf
	 EZWWlHI7gXBqNZgGzGc3PDA2Cv7AwPmYZenkGD+JU4wuxxLu/rKm/ROqoZo4UtQb8Z6R6
	 1oYaDKTpjtqK34XItQG14W2dN735shvq2vyWmD5oGsF2mJF54M/7WzFB+eq9TuxUpuJx1
	 BTiDlnuoSqbECXaJTICSbH4q+ZLic0Uvf0/A6tL8ZB/amr3bsHNyyrsNPEp9a3A6RhUlN
	 Nt0QBt7m2Pm9wYBtUHppKdDg3ryXe0vxKQWuJdF8apaci/o/EGscgJgkW0uOp+NyZ0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751484;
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
	bh=7RodN+NH66FrB19VWt1XXYBrd+U2f/l7vVRpwfapPms=;
	b=hkYzW2u+gEZvNVLUR+qucenWMUk/6ymXhK7sCJ41f378tvNDbQ4boz1a/0PX8sKghssk
	 TkHw2lxqRDjbalotrA7zCAhISLfoE47XrbqlPMqJ6WZo4Z6LaZD7aoKRmyZyduAXp39IT
	 Ufyw09FGovzPwtVbWeqtXlPisGrNVuVcLXIo28m4+U4QeKxCJ3SO08phq7DEPmE8YdRdZ
	 OUIRDhX1VbGRTkMotE1GJ58ztvSi+2gbit9x99b+ncixz+Mxv910YtbbWKiCmO0NO08ww
	 dwtuNM9lUu9PmCV1ZLSyzjcUmC4Mg8vG7AhCbh/NHtd7dyRn4Vlk06cYBUXnKlzmQlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UfB23nYc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.32
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012032.outbound.protection.outlook.com [40.93.195.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C87A5606A338;
	Tue,  8 Dec 2026 17:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C87A5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UfB23nYc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AbhA5DIP7tvKykX9WO6oIrnDCIfitnP/LFfStpg2hHWHWG+GjpEHhY9Xazn1LEFBzLZzmFLAsXcEmIunImheaZmC5FA7o8N2AbYluRjPGT/bxV7sGZzl4UF66FsHPdmMWh7ujxZTekhePEdnOJyC1wZap5iVg3BWb/t2XLwO3Jr+06q0EN3aj0eAxW8IZh1QRE58aj33/4eG1KEuiFzipC7PIPgfOQH1b16Hpti4dNid3JcNlYsspaJYYCuFX6My+binXLS8CvxDg5/svUrmMp9MD33A0eEpTDoexgwPakxyZ8sr4mcEBuuY16nnp6t+Uqsn3kNJONeBAy5YEhK4Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7RodN+NH66FrB19VWt1XXYBrd+U2f/l7vVRpwfapPms=;
 b=iW5cjfIPn2lU6bH/KkpLKtPFgFxs35/U+bpOruHdPo5VupNHUTGVNTuBRGmzX9zw90hYwrKACGjR8IWdP56Ps4M3YvfQOEo6joeAwo+UBFtmhLeMBCqwwWcj4J/Yy1XE3pbLyfyXpI7flkBZRCrTlosHwPxAYwh8eTT/uOtYEF2lSELryRiCfaHvTIuph/ku/44gVGRVuifbBjMuCCSWr64FhWo6sMEnFeOLnC8C0nDp1O1hmTcNxbsQatoN7GqKgsGf4obznt9dM/fvMHdWBnwF114qy+zWoZf2PAX1Rh7vH8eoQUSbgGFhAYhip2nE1Nb9R5vsz8kuLjcbDb2+xw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7RodN+NH66FrB19VWt1XXYBrd+U2f/l7vVRpwfapPms=;
 b=UfB23nYc5NORMkvNoU/QEpF8tXkx11HMNf0SmzBPxZ2ACIbzNR4SaiKTIruGnuQD5c0DogjM4/HCvWjOc3V+IuLdCsKmXWD/ejsIGcA+cG5yzRyrUt2z5HUNoOs1C2+8BK/Y+2ox0RrhodGk4YSVEllp31f+/yp3LJ7eXHSb0k7+Cv7Lwb9LNHyt/XprjKOj0/pQS/TRtv3yigkAqxqUAqFjNyptJDoGBm3EgcmvRs4dWxEa85YqZYeQf00y1t+5nezPl18O/6uKEHVM+5aUErQAbRuZ1IXoddliaVW4ajRRFGE/sGNjVAvvUR2oNEdKAV0s4Sua1VlkQ25HHFcx1g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by MW4PR12MB6777.namprd12.prod.outlook.com
 (2603:10b6:303:1e9::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:37:51 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:37:51 +0000
Date: Tue, 8 Dec 2026 13:37:50 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Tom Lendacky <thomas.lendacky@amd.com>
Cc: Borislav Petkov <bp@alien8.de>, Michael Roth <michael.roth@amd.com>,
	Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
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
	Jiri Pirko <jiri@resnulli.us>, patches@lists.linux.dev,
	Yeoreum Yun <yeoreum.yun@arm.com>
Subject: Re: [PATCH tsm 4/4] attestation: Move AMD SEV Guest tsm_report driver
Message-ID: <20261208173750.GE139675@nvidia.com>
References: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <20261201030553.GIaw45kbbzhKzVJ1gr@fat_crate.local>
 <20261201130704.GE114472@nvidia.com>
 <20261208155029.GA945960@nvidia.com>
 <007400f5-e6fe-4bee-9b12-269d63eb2e13@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <007400f5-e6fe-4bee-9b12-269d63eb2e13@amd.com>
X-ClientProxiedBy: YT4PR01CA0426.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10b::10) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|MW4PR12MB6777:EE_
X-MS-Office365-Filtering-Correlation-Id: ed25ea8c-3d4a-469c-a105-08df5551fbe0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|4143699003|11063799006|261009223027099003|3023799007|18002099003|22082099003|261022075727099003|10067099003|261028144727099003|56012099006|261021135927099003|261026140227099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	AzIppdUCLLmUoBZyeIJxPsOg+HuLGPU8nTSmoIwkdq1ccgaKJoVxRI8YCb73IMN9VTJIkjuEBPxKaKI0AScF3eRqWvG2CoD2/LfvR6CH+q3Z0ExbBjqGptELYa3f6atTlhbVn65Md9lJ5bwmKNYSBH5f2aztbFzRI+fVArn4tx5R/mPei4ZLdSWtog/E2bzoKWOfPEdFLgFw6SDoANqSloCj0A/Xf64uABC1mfpno02lRS3qLDJ1hWP1/GmZf2aPKHbwooI6jJIhZ8UjBO3AWzmnVJYGAmLH3PzibkvGsYQPzWHraB9EK5odiTuUz2DZ2bix7lkfy8JIahqtrZUgv/pLuIFqa3gkWbikWxfhHelV83X9/oCM9G4AQlWY/VPm6BbBwybzviW3ZgVhqAT/+Hi1nwywcHw99lo4z8WO2/syZHCnDuCclaCTyYoMfpk9Etp0CsAxGUxrZZtnk3aq9/P8DBN19hl0vffgpK9p0bCXmVanop2SS+Si0aDu7/kOektnsO+goZJSWyn6/8Xr85IQFT3q0/IzAj2JjP0NGGzv/LoO2Llzgt1n6H8ACDbhTD9qtQSoTY47FeT7sdsNkD3mfQyHVGZlVqtsRNGGARA499BMWrI8vK0WEz46E9VAsF2eTflbnHz8scDw6sTip9ynTP7btZSJFvodUKVwwTk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261022075727099003)(10067099003)(261028144727099003)(56012099006)(261021135927099003)(261026140227099003)(261026121527099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?q8JEyJu+MWcwK4or8QTWf4ZZWhopXc8AeV0Q/RriodtyqjI6XbMSx1uMWeyK?=
 =?us-ascii?Q?6OMIv7FTe+yHUO7bLAG/4ZU54xSFJMdTKVePsQA+RaDq7rFQg/DfK/8uCQiN?=
 =?us-ascii?Q?knGo7hpzcS6SMtbT0CVqo6THIq3zGVN90omKnUWvjUCnsxxh7jqRNitLindN?=
 =?us-ascii?Q?HD1gKP4pbjts3UyzDnkclV3XgmO1CvsfAmSLNp85SKONsMvbpzF8inrxEM9c?=
 =?us-ascii?Q?wkqie5uUjbaqHj/SgZNdQk7WspruZWVLbepP4uodD2+QyVhIlpRdBi5FNgvg?=
 =?us-ascii?Q?QPMboISvKv3puU3QzdeDAo3BSc0QRypUCzlFD9P9U+VyA1vN9N6xs7lDz/b6?=
 =?us-ascii?Q?Wi0t6c2VRTQAcYz8DqkoLMyfbTduAAE8oKGQqNXsj1YVKc7kGN6mitGpUZCa?=
 =?us-ascii?Q?Q0UAwygWewBssaskpZ1WUhQIhaqUZ8nTgK+VKvRnmLR8L4xeVHFW+FJwIbKf?=
 =?us-ascii?Q?KwtNQNwvx021thkJObQigScXsNXRIRwTCfRq1AeM8R7uEoG4ckdRfqiahqIU?=
 =?us-ascii?Q?eI3NdLWf0t64yElva5pZ6Q1hr8m0T7EXbILHO1XPatuxucRjiqzhrEZj2E9/?=
 =?us-ascii?Q?BnetlajKvqmcFGnZuUj+CXl1R0BTqlgkCSps5sx06mKabQiZiXcVT6XhSRuP?=
 =?us-ascii?Q?BjQW7xs9vM7B5MOq9/eTDnk1kW0J9PLVEw4Hgd5qifbDwil1OKmnOQe0+hVu?=
 =?us-ascii?Q?JEkZLnUQNvnSTfUU0KzDvfzEyBKCe1/FV5Sb9hbI8/n+Op/sDx1MbKKpnPDw?=
 =?us-ascii?Q?TJ9dhUhSTrNHSEVtU08/nUIT4iJ2W1fI2QRlHfqajyVLJ5gUWxOgRki2AqZt?=
 =?us-ascii?Q?asWShuOoaG5ajMAJ0aH7pNhzvp78b01tVG8JN8S2dVKnh3DVDfOGt12kHi0K?=
 =?us-ascii?Q?VjWzB6fpgDjMLliKN4r9U3n2eZkhy8umFw/wtV89D5GyTLxqIxB+9YVCkYoR?=
 =?us-ascii?Q?RrQasxBwGD5wV0j2W//qHfK7mvgqmtu7uwEqK/BxFYGfARYWH/Bpkpdu9U2t?=
 =?us-ascii?Q?j8NuCY0zDzF7gnjJLiSSwTd5YdTfsb9bzzuqSzn6nl4CJYXuQ7/J8OPEx0FK?=
 =?us-ascii?Q?bD9bkkkLETsL9KGYwR7vIL1pQzD88deHyYBzlZwt9hi3QwLy0H0NhSsePHel?=
 =?us-ascii?Q?btMfUpQgVhLZDGqutDzIyVWqV/bGLwNhCsetybzKIFg8RZh6o7Yt8pjbFnfp?=
 =?us-ascii?Q?orynhn7vH+T00f01QIVWNMkDtIeaIkq9PTWZjr9nmlGTaR/0k6JRIZshQrQV?=
 =?us-ascii?Q?csaGwmbCHJnhXJBb43t5oiTZWAmq6xWImmJZtX9l3tIAA9m6i8jhyS+dE65B?=
 =?us-ascii?Q?9tnwkdokTByIM0TdMPLqB7cM0kgeTbtK6i8Q29UnGo9TuM7RGEVD1RcOvPoL?=
 =?us-ascii?Q?TH3QoAcG3DcLL5FtET7VFRLNFnkN95WgPKtvncocggXMB6T5KaQFd3ey4U5T?=
 =?us-ascii?Q?pO9elgRIiKf4tNqlxApBDdljC9LiwpTbr7s03KB8bOUkMZe9a2dZtzeqTqxG?=
 =?us-ascii?Q?l3qMRzn2sxn9MlBSmVFepdJWxk72yLcV7A3B9eeoTEJ4ribMdErCIQVZIxaC?=
 =?us-ascii?Q?k/TFWfHI6ZgUynP2EkpGXkBDD3hwLa+P2nLH1TT4ruXa39yhLFuAiGqQwhmB?=
 =?us-ascii?Q?5Zrm1/mKjuoVZNVBv8H4tfDN4bijdzVpXNG844ioSBXnea5NJhTn6cFrnY3H?=
 =?us-ascii?Q?8ykfp+WWZexV/06iTG78uDaDHN+ZO626MDp3c/EzsmWN174R?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed25ea8c-3d4a-469c-a105-08df5551fbe0
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:37:51.7317
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xuATv1y4B9gQVMxRP5owq7rUAeW3SPuzjVE97Zmbx5o0WpH5seP+GX7bxxjgU63J
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6777

On Tue, Dec 08, 2026 at 11:33:16AM -0600, Tom Lendacky wrote:
> On 12/8/26 09:50, Jason Gunthorpe wrote:
> > On Tue, Dec 01, 2026 at 09:07:04AM -0400, Jason Gunthorpe wrote:
> >> On Mon, Nov 30, 2026 at 07:05:53PM -0800, Borislav Petkov wrote:
> >>> On Mon, Nov 30, 2026 at 08:52:24PM -0400, Jason Gunthorpe wrote:
> >>>> sev-guest.c is the driver for the Root of Trust inside the PSP accessed
> >>>> by confidential VMs.
> >>>
> >>> "The driver provides userspace interface to communicate with the PSP to
> >>> request the attestation report and more."
> >>>
> >>> So "and more" is no more?
> >>
> >> What do you mean? The weird misc device is still there, but other than
> >> the symmetric key derivation it is already all absorbed into
> >> tsm_report and should be obsoleted.
> >>
> >> Is there some other "and more" I missed?
> > 
> > Are we good on this now, I'd like to pick up this series.
> 
> Sashiko has some good points [1]
> 
> The Kconfig option name changes from CONFIG_SEV_GUEST to
> CONFIG_ATTESTATION_AMD_SEV_GUEST (which is a pain for distros) as well as
> the default for that option.

kconfigs are not ABI we can change them. Distros will follow along.
 
> And the module name changes from sev-guest to attestation_amd_sev_guest.

module names get to be ABI if someone cares.

AMD should have never created modules parameters for something dynamic
like this for exactly this reason, BTW.

Do you care? It is easy to preserve the name.

Jason
