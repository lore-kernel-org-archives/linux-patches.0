Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796130433;
	b=FwN1UiO95cV92YXvx3Zvxo4jnJG3ubqEuroOKnc9C67mBz40cruUgD199Ll2gRBFhVNv
	 agq+a3CLjd19O568Zbb39du0FNRreSRHv+PazEYxa5I0R7BIZAE2qSVmpN9MzmQx45TAc
	 f36agTLegUmDLy/Q9k6CBrHbzOcU8OqBMlX4vYLqnDSU3uPpXjLa/UKFUVKxG5OjwgE2k
	 VrTzAx4fJXcphQrIu7yWr2EZl4zfQY/qu5mS4fbeTsl9oSt5KLapDqPK41mo5jkK194X5
	 N7OpG8yC0KGkPCQZNfYsl9/xzsMeU6ftAQ4EEz2T2tXs+mqUNlMx5k9Unaav2B+AiIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130433;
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
	bh=mHwJeYq3W2fHrZfNo81VZ80NHKB8t7AZR7d5Ls6nkAA=;
	b=179yBPGGTRdiG2eUOBFH4k43accGiBn72TmBi97pDDNeVhN4pIe3ebnqsuYMc50M6hzb
	 bJhTrIA7wEaKoWMlL+Lgz16ZWnHMHCBlUg4uOPVlXESbzT7ZAizlNaVcihRpEPOu0ENDR
	 Z2LiDtNYKR9gOalcBRfVPv6WJb3DVMEKKCd2KZ+zl/dlFKpKQk2t9ki7jWFXppkKdVhFi
	 eDxuzEjFe0L3pGeeYxfkV/KtxyWjzGEla3oREhjuRbfEcR7fLrSUBAwlzcOdQ//4FKR4K
	 A3VIK7I8Lr94hVZTpwf+HpVjr21LfhXxdUUwfEawrVVINrXLQEUjFImNfLowm4Ws6RQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sZFdCXKf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.17
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011017.outbound.protection.outlook.com [40.93.194.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A52606A329;
	Tue,  1 Dec 2026 13:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A52606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sZFdCXKf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T43LnkXCcbKwu8bSm3oIMn1xZLa2lZ3jfBSHTK5tB2n5psrDqc63z8DUZ/ZCYwlPST1FFIJI8SPXtKG+VcUEW1RK+wf2++b5gfTewXgiygg1Rs5TP3hwxuMRBJdDl+bh6jCEYxgXx6p07jZnb18a6EQAKBED4vq5FqvgGffg6eNnt09gn2hgv2ztbIerBrQgs7EaBqyspuWfFBKMsN6yftagHkxb4bkwme2VgEDr15ajjdJHKFN9uXUs2NmBJsZnyIyoFrx8kyUyfFqXzg6F1vEF559Dl5shbEt318xVbu7b08xEXaBtljb6ZcJr7yndBp78Z+BfCxGIWI46lZHygQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mHwJeYq3W2fHrZfNo81VZ80NHKB8t7AZR7d5Ls6nkAA=;
 b=shVsvw0BsFob6f0YaV5vglnMXSUnJMRszDslMN3qg9HUDjkGuJna2hdDMhrCDMYCknG/+CfbI4y9eqzWBkijQh0GMnvM3NDyTJUKI7Codko0ZkUBce3axx2skoW67RAg9gtOWtkPPiArhe6A2ty/DufaCdmXvB6bKjVIqARSfHlTca9nfBeYUJZydEc+Hoac0Uqy8hql058GYQK8v/rovwXJpc0f9nNZFQfAeE19djJkmh2yVcdEZ67MCp6ThTVNSUU1+FVM4SGMS0z+RVNnj/eqPTlQgI00dqCcQXhs/ifl6gehkHF0RK6rwo/q3rLv41IzWBv6k7zZX5okTl060A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mHwJeYq3W2fHrZfNo81VZ80NHKB8t7AZR7d5Ls6nkAA=;
 b=sZFdCXKfI5Aih8vx3XW0zsQJ3bkmFn0FZdKZz1df25hJSX4dCURBIER6MdYGqGB5DlH6bkGs5OtF0jyQzNJr/Q63DMIWEgyM0qspsh02NX/I/ZyAjTRwwGC+LF48OuFUEW+TS4wlf4BJ40kQu0mV9UkGwAQEY14tbYUpqw04Qy7u00iDQwGzEI/Esg2iLEcokHLI/n2yqYMdL2qRHRcONwyR2pDLsGj4VfjCr7EzTZcBIvpj8yONb3pelzC+7uktsmoMPlWIkjU9T6ptEX929MGhQ/c3mNspwsSETQfBwQH0SBmVz6QcUvF/v2jWsXNocZph7E3yqSN5+ECadu8UIA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS7PR12MB5792.namprd12.prod.outlook.com
 (2603:10b6:8:77::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 13:07:05 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 13:07:05 +0000
Date: Tue, 1 Dec 2026 09:07:04 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Borislav Petkov <bp@alien8.de>
Cc: Tom Lendacky <thomas.lendacky@amd.com>,
	Michael Roth <michael.roth@amd.com>,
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
Message-ID: <20261201130704.GE114472@nvidia.com>
References: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <20261201030553.GIaw45kbbzhKzVJ1gr@fat_crate.local>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201030553.GIaw45kbbzhKzVJ1gr@fat_crate.local>
X-ClientProxiedBy: YT4PR01CA0124.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d5::21) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS7PR12MB5792:EE_
X-MS-Office365-Filtering-Correlation-Id: 551edd16-bd6f-4173-8e1e-08df4fabff60
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|4143699003|22082099003|18002099003|10067099003|11063799006|56012099006|261021135927099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	d/rd93PPz9xdm0Yr6wrwUWuLfRwaRDL7gbvBfyMMWJLSxPzC+XqVG5/5fMOhrVCFO+uph0URGeFpKLfWGGJH1l7UMGzC3Hj85O3fC7KpeeQDE753o0gLRv4Hg+YvwV0Ra9w1dCbR6g3ZBftPiJNl8pEJifcWHua3pnVhDNzUy4g137wMN5HDgVxIO94ykkRxgfTWrHyf55p04nxv/GtyDlXcGHOziCY1kB/A/pz/jnvz45sQbIBfNR425mMl+imdGhQR6NT+kvjS44q0L/VcW4hR8U2SFvWk9u0w/3r9DNpfpu03Bh2ix6ulQfSMw/Y3OJ1tDi28Zut7OEdFJlxxRdifUIXt/BHzUjNDO2kR76qQ6fEQSRSaYNu5S3JT3LyJ+ifI7A7aRKQofEtvZeiI3H52vO9pDYP9HRnEXK6wwaCSz9nRwoRTvheqPOz126xz3rQG6hdmApFi/V3RTo6U+0IlKPLfwDCPuYpjRgq/j7iBJGUeprN8lr09Gd/nHpnYLwQC95qFEdBeSlvhG0NsKQYJxRpvyMYhg2qxMHcQlfduB6t2Deu0HL3J/kA8cYqiapfv4yHUk7oNXGRfluEbUr5B5WZTaZSKAtdUag3GifW+hm8we6oJZ5SPxkvNYP6d7M3umiIiAq/68IAxxwNThIaA8ppsgYGkLjIggTdhduA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(4143699003)(22082099003)(18002099003)(10067099003)(11063799006)(56012099006)(261021135927099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DzLVDbO5oqXjx+tG5Bvjg5Ue+AK+Rep85mdntduf/ytwQ98EP7UCnasdrQwF?=
 =?us-ascii?Q?k25qGJlyScP4DJUS8IQCWTfn7E2zal9YmqB6GTe6Xi3ac5atw3i740bB+tOJ?=
 =?us-ascii?Q?g2LxNkh5R7f6AzbT0ENoEXuHLKt1CSDSvYcQleIsgisI2foodLT+q4vgHQr3?=
 =?us-ascii?Q?mHd2T0EFFjyv36OeKqUYPs8c28+U1a9Yi0TKCGw5QMBB+x+bihW1qzywO98F?=
 =?us-ascii?Q?uRkgavPC86BhPgd01KeM4Yk16N6Hss+pjpNNizInCqOVGrWMcyyeXLH3JDPq?=
 =?us-ascii?Q?EM4/vXe+/mTc9fdfdGYeP2qjW2CF7alkXV9PctenLPWXajD3AW7o/qdpcmtk?=
 =?us-ascii?Q?lTR9NHsumqnYnl20pqRMjfNDz61Fmdqa453bFshV6jhPZIFs7DCLrUVlPAxd?=
 =?us-ascii?Q?UpQbD0GoPkDXwiEXtfoJfiJT0+1WlBGYnu59oM322iSwxhWLssLMGVR4DcLv?=
 =?us-ascii?Q?fv01iU6TbBJLYkG9yXvw1D5rtXcNUxV48FsyNWheP9O66/AKwDlvXQeiRXAu?=
 =?us-ascii?Q?nn48hxMX+bU98TdTPcnFsE2ojcONESstS/oyvNjPHYKbYkox7fhj4GqLpzDO?=
 =?us-ascii?Q?ySpr3F1GGI7xVlpR/FMNr7aEQ699ESbTEYgWSkuERq6rxU0FrzFM6YflPaHU?=
 =?us-ascii?Q?cElTopbhh6eQS1og4fmEB4c5JYbcu/sDMamO8zwf4g+tcXOX6o5nSWv3qhAR?=
 =?us-ascii?Q?6OXlP6GYaaw9GHk+Xq0BNuLxES2/KLwFbXs0n5mHWI6KaUQhwDTulVpidPwE?=
 =?us-ascii?Q?9CFZgg0Ohe4owRqeQZvZnR9MQHNgFGLO43q42zT3yp57ftc8rwbdwvoXO6Am?=
 =?us-ascii?Q?pI6bygAmwM0mzuV3i9Qm1kzOoRp1u28vVWOIyngDLpHvcVGl2/TEyVrXDEqR?=
 =?us-ascii?Q?2ywVEfpvehQwRqRD3sYQZxcHzOk/JKQ9JKYYS1qpi7cChW6gGWoh8OqKzSDE?=
 =?us-ascii?Q?1sMjwNg5mPS1/KIFczl7G0nPSEz38mjj7zKFgvlWNtSx9gHTrhOARjPg/vsi?=
 =?us-ascii?Q?wM0usTUHobBfyRIiIddTgu7bqxcKx5qM9dq5OzIu9O0SkAnFFB810+yCyO4G?=
 =?us-ascii?Q?GWxMZyVeW8zvQeKNcrDKb0CuQxihGo/pbb2Wf/M8C+vZGin3eu/AOszixwD8?=
 =?us-ascii?Q?Q/jQdLK/AzC7DQ/ThBu2IhlVHVRs+LMb7XDfE962rFNOtxc8FxF6zkpOdDDy?=
 =?us-ascii?Q?UM/us0+bY1tIy4fF0z5MZoQYtVpRRH3IvWr3c4MH0rIoT5BjRtz7i7/rY9Zd?=
 =?us-ascii?Q?+UYNJcQJTIKEQOMUFba0i2iErNwVtP7Gpiam6o1tKluXcKOuceYeEm+KfE+F?=
 =?us-ascii?Q?daVjigwjj0/Q9RPnRuHdKHscaFznyHFVL3oLz7lGutrJ3kNpsHswvsmRoUfG?=
 =?us-ascii?Q?4KTZNmJhzGwuTBQ6uSywoh9Aizd/H8JYF7DgAxdG35bhZUcBVmU37tB1h6be?=
 =?us-ascii?Q?z1/yHvE2liOPd/HmBBIJ4jMgBsmgxp72Z7UaSmqPqP8taXoIuDUekk/GpH+v?=
 =?us-ascii?Q?BlXlkCY/Om+b1MPqyda/mfE2p/77PZsKnCOGXS4lU30Y71KeJRfO+0PhnxcH?=
 =?us-ascii?Q?IhyQjz7ZP+IGP9ZCc5aLYl7sOHmaSxcug0m3ZCXY97G6h7UzAKIgaVtanUMm?=
 =?us-ascii?Q?dK/aCIMbiVzkm59J3hypxNCbGrRfL/cwaC1hPG6kRsfST76zcKLmrnXg/RxP?=
 =?us-ascii?Q?v722G5lWTrGre8ybMBEUTaIuBIwCRQTidsZt84ayKs9V8tXN?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 551edd16-bd6f-4173-8e1e-08df4fabff60
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:07:05.3353
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yfpf0XuPFTMknD2x8v6Ry3D1eC+8NJzsShXC8aB/JUWwhUhc7q6xU/UvZ0xa+Gg+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5792

On Mon, Nov 30, 2026 at 07:05:53PM -0800, Borislav Petkov wrote:
> On Mon, Nov 30, 2026 at 08:52:24PM -0400, Jason Gunthorpe wrote:
> > sev-guest.c is the driver for the Root of Trust inside the PSP accessed
> > by confidential VMs.
> 
> "The driver provides userspace interface to communicate with the PSP to
> request the attestation report and more."
> 
> So "and more" is no more?

What do you mean? The weird misc device is still there, but other than
the symmetric key derivation it is already all absorbed into
tsm_report and should be obsoleted.

Is there some other "and more" I missed?

Jason
