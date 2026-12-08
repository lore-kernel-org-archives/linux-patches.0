Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796772192;
	b=Ct+nuQBLrXYGVzQ01dcogqZY5zr8KsIhkUgmo/euIsKAnbg8CpK7I6XLkaM+dUPksHOr
	 O69E1L7n2fz7OzYaUT8S28Xw134cT0tz4HfzgLOXi1nB05bx2RSrC7eY+2reWfNHqPiM+
	 25xwOehPhDvJfsh1X+D+nfpXiMImxe67JUSFedyboTSQ689hAtTwXwIwwUr/3nvte8y0M
	 voePI5sQldLpkxsp2CpGGxlLjotylhIBeLpVQGrETCtNFu0YdUpQs7n4TvtFSF+RhfOGf
	 MU+vq+TTUBHeIJhbJVkWnkE4gKGZsjA9ria7RXcbcdrIAd4zpqH2p/PeiUHaPRv6JeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772192;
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
	bh=y+SvKRK8sQWKFgYFrshg2h8RG2yuDRyCXHwEIwu9V/o=;
	b=cDghx5C8jDRiSHLZZ4anMm5Ldp7VyVr5URfPKHaO3FdkhuO74h1y9KHDFEkGgOJu0ZcH
	 fKNKkEGvrs+dvfJXQNXtK+dkrCE3tIrc8GxEFYSbp9ytBR4I1tGPNsPPR12JO8YIzIQTF
	 chlD30tvFD6lrRyNSObXlTrh/b6Wb0Vjk2PYfOFtiKbaw/Q5gV7q3Zh3qjJxk8SnxQ8BS
	 LfenwuGxFqeAfqZKgbz2cfM+rk4/qVx5t0sBGQrvWJPcSUUoKzJwYsKd3p8vDVbfJ87iR
	 ACvR3xSv5baLPJkEjDVaGEfdVeLXozEyVbFLiZOWuAWbuB3HeoakslaLOj0+y1oC40A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JkF3Hl45;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.0
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010000.outbound.protection.outlook.com [52.101.46.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995B2606A32D;
	Tue,  8 Dec 2026 23:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 995B2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JkF3Hl45
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KAv0W7fAbOI1Qexgw4Gr6NJLsWOjCVSlvXOZrkjosekvdgxpBA2HiutuvTEo9ibYSgM5Nw8zg8zZPp3jkaXrvjxArCRVsQQxBV9UAun0h5rNX4bc7z715dw8i9EfMoFxys6uWO7uHOmv91Kv4ecRHaFUkB2FUhVAUtBtyJI4Ce3bm14RR18ZqiuWMQm1bXBUM7AuRUBtGO78WvEfDDiqKEmAB7l6ZRifAFzdz9IG+lRrYHcmU5f547747t9bX1lNeDH6Au11SPhCzyLN6up+9kLm/CJlTZw00crS5tj9bNH8Ap0XErDE66sjXxsPvY0nO3drR5YgHYX/qFJeN6H+Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y+SvKRK8sQWKFgYFrshg2h8RG2yuDRyCXHwEIwu9V/o=;
 b=ZOkzMPvNbCaVgwgI8SijeGhSulO5EK1CC4kp2VQFSHTwQjqOuqxpY5hIupKeNX/YMwtwEQkaOhhjwL0148wLuZ/GJlfa4Ds5ofduY4oSR99vvj3bDLnzzjBSmTdG8mQgjAMSIsDHLzYC2drOibL6+aYdLVfkIMi6LLLm1fpmxtG2UEHp7D4k+rSnuyI9yvqrIEwMlyHF5y8Eb4Mxzolv+eHnfk9h960NJ+Qi4jYHP4xo8H7A0MM+kLky4W/xknxve7vRg1bOzpBUOSBRByFbqPX7T0WSYKtM2EcJU4c8rjKHtX5ANpU8lWFp6LTRoO8CAxPF2lwrU/diMnKmBMIs6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y+SvKRK8sQWKFgYFrshg2h8RG2yuDRyCXHwEIwu9V/o=;
 b=JkF3Hl45k1LxLG7VTCne9FQlG6yGbbxU0MXm9EItEfaE8NA4e50hKfNHgutzkqYl+MuOQgO8qOMPzHYtCasgbEEdZn+VPpW/RBiJgaVdgKszVi4xBmE+M54VOGXYpH5/ked8BxtAU1tX80TYXjsJ5jaOgNZ+yEq9yxYjKjHhbYzGeWKorPWa5aei2+AJjXdeFqSZOoD8V+dOg9eAZluZN9YHag1/pAU4sWvAa+7LaC/8I0yUo8H4OJ5dRKRnFOo1P7NSZSEtbYoRHYXmFaRHTAUlR6VlhfSC3aUbL9V+RqgBghIgjHRTrH9Uu+MtJ8Lm5W5931ZsnV3zGZfKKdKMIw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by SA1PR12MB8600.namprd12.prod.outlook.com
 (2603:10b6:806:257::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 23:23:07 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 23:23:07 +0000
Date: Tue, 8 Dec 2026 19:23:06 -0400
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
Message-ID: <20261208232306.GH139675@nvidia.com>
References: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <20261201030553.GIaw45kbbzhKzVJ1gr@fat_crate.local>
 <20261201130704.GE114472@nvidia.com>
 <20261208155029.GA945960@nvidia.com>
 <007400f5-e6fe-4bee-9b12-269d63eb2e13@amd.com>
 <20261208173750.GE139675@nvidia.com>
 <9102896A-A288-484A-9246-9762526C01AD@alien8.de>
 <20261208184414.GF139675@nvidia.com>
 <5d595820-7d78-4dec-92b0-d48bdec875c0@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5d595820-7d78-4dec-92b0-d48bdec875c0@amd.com>
X-ClientProxiedBy: YT2PR01CA0002.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:38::7) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|SA1PR12MB8600:EE_
X-MS-Office365-Filtering-Correlation-Id: 48e0b06e-3b96-4d19-8f88-08df55823767
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261022075727099003|261028144727099003|261026121527099003|261022105027099003|261021135927099003|261026140227099003|261021121427099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	MJaE9omEWaU8NVq4PHXZnQcHWs0Su1y8R3r2/oly2kl9pmsaUKkkMfF/4b0X5lExZtNuuvpGU91wBjqvGFZ/R/xTlVyEfxODjwBWHT9K0lgLek3Z1u75KGsdXLMepVk29RFOe02ALr7pXfWHGY0Nm3pgU3JeST0Eh9eCm4GyrycSZFV4/u1os3y5iyZtdeAOgbN78BxpgaCj+IkdqiJcxsddEPcZFlEEtgdwSEMfW6xRdqe7j3BOw8L5Kuc3+3J1ObaxfiM/KV7NFxyxaWHC+dlKHv1Ar8z9niXsmlzQ9fyZvxqQK/or0OOMM8OoLywCgaVEXns+SggsTvGZCILp03IEh0+FN/W60ZTq51K5KF7dQj5Ob4ntN4C6vqnRYZDWm+cet+RM9IFgDXU8ccNqtoJAFXr+X728mFIHZ9P/3/oR6uN+4iVZvz0xK2JpON3nrAusztcRD8OhSUADgaB2cOPdS0q1R9mdlGBqxKevcZOYfHLi2FgVCPh2KbQJHqo7j89lrexYgxLTCClQToCMPzZo7C2Ke+9gog7mVsvwoD7sRLMLk7evZA9OdxbDXqq46qitfHwSV8t7qwMbeQqYx3484l4RNYcbe2pP+t61pjcZTAsm4e+6JZC3xiYx2yF4jggeAykyvxess6uDwq9BI4JlIblm85v2zQlbyY35GXI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021135927099003)(261026140227099003)(261021121427099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jEBKp3CI1RM3CDigO/eLZ1oqshJJVFJ8khzd7W92cNu6nNC8is8AirUNH4oU?=
 =?us-ascii?Q?L2L6BPBTZRf40YxLi9RZbxws1gE9f5n6dWJvk6jCQ99JecVgm52MJE2gm+To?=
 =?us-ascii?Q?kk3T+K9OCoABvI/o8kUfimDWGhNiWhQXRq2JsuUe1ybvfXLGXunFv7yCPMqA?=
 =?us-ascii?Q?jEkhGadU2PUFqhMW8VNnKFRWdUI4uBxu9LRddTA9DJ0wjuBy3tqBViX5Zzjq?=
 =?us-ascii?Q?N77iGbhvUuLPYUWvG6yC/+hmdjs+sxGerm0j6Za+uPwZc+PU+Bt0bRofmnC+?=
 =?us-ascii?Q?4HJIZ2+1KKvAiZhlNp8CLr2TQ92GuTyU8vDnsqc6vWx2CE+Ettmnqv4LWwNL?=
 =?us-ascii?Q?VL+vXJGIeU1+oo+G+hlZpqpOXvsofKc5bs7CM59D8LP3pqgBHhY7cAY8lPqC?=
 =?us-ascii?Q?i3GSgdcKwRAMS21dJbVQfrNHARm1vjQOFjFAW1O4MDK3iUXy1p8CiCDuPFI1?=
 =?us-ascii?Q?MqwYjwl/c+/jVuM1Hkwec4PMuPGy+sgltxxo7zsS2OPywPfCB8T3j5LnpqlU?=
 =?us-ascii?Q?FDCLwVsXFvLgDGxPqCsz8Mns93kpNJopN+BYUSPJICX93HHTjkctxRaM9yWL?=
 =?us-ascii?Q?Cqb+foOLIv1ndQoWRvv0Y4EphQDfyZBxen4yGLyM6g4TVtNouhf+aDlqGMUA?=
 =?us-ascii?Q?V3kx0WKfdRLZyZ/0Cl+GFK9zXMvskBd50veFwefBLOSPPXiG/ApiMYzLrIdk?=
 =?us-ascii?Q?zHFmpxnRs01gjDokJBQtYc68IBmD9Z4+ouO33JMlr3XWAvYUzOAS0vEgNa1q?=
 =?us-ascii?Q?aY1jp+uLESbzmTRg3LSaXkKQiEAo592+aPrLQ1OStcgpddaqE7GddKtKHdKV?=
 =?us-ascii?Q?dncVeIo71MjUxDCWsqDzYZ/fzjRpJL5ly6EB9VkRAf/4EFO8ML7ETriK5BOj?=
 =?us-ascii?Q?nzLfsvfo6pIiFo464XmJNELYYHH3B1wwZmO4B5zwzpSlRutEI3isdIHS5WOR?=
 =?us-ascii?Q?l6T41cgMdRvM1A7acqF6MpFfL0y9M9zdesZOEFzCpQmAB3q8Rhm8dhx+qDJJ?=
 =?us-ascii?Q?X0P1jsOrlBbZmXg8Ky/Y9Vo3o5pGnFaTw7fcHIGjj6dXZln/fip0alx3a5cY?=
 =?us-ascii?Q?UUBUqEtfU0h+zAsVBhs8PL1/wEvMsaNEu1UmTYPzpSw9cqWxbB5h5n1BVkkR?=
 =?us-ascii?Q?332aarVlzuwCxdgvmQrWRgOeXQzzsPI+1QXpM/9kOvRGwdbtITO+eUu5szSj?=
 =?us-ascii?Q?ijXimsw7GYCv00cDy0PHsApA+n4LL0j8g1IM9KPm//cETUSqavQCrf7t7OeG?=
 =?us-ascii?Q?rR+iDFxtWCA1lU94FDZKEMXGc+tIOP625UjpOBvM4ku/YwWBZZYEiJxUmSRJ?=
 =?us-ascii?Q?jbsy7D6dyMF4wE6tKPuJcnhupOnh1AxrK0Z8+pqomJF3riSJkJSgJVxM+1cg?=
 =?us-ascii?Q?x0WuIE9f2691Jx7ps0aqdGHClJS6jS180Q6nFDpUl12SW/XIHDlZBGmBe1Ij?=
 =?us-ascii?Q?PRJk19gdUMVyBEp2v/iAuY+3z8uBwk74H9X7zNjHMx3CzZU/RIw3pfjQn9fm?=
 =?us-ascii?Q?AolX1gci0srIV5T+jmJ/3BFUz7kvoPbgTMSEEA29KiN0gOCWBkzMxR5MoOip?=
 =?us-ascii?Q?qJqzv/oEYCmc9jmlt6cT58+JDYNIGxyqiLoQR6DwvghyW9IGslBAuebR2HPs?=
 =?us-ascii?Q?TXU1Nf45Sh7N7SuowaonbHu77mhFGOZ/YZjZWoDRSHs5vEWdtr/9X8VX6D10?=
 =?us-ascii?Q?toUZv24yzlNGMJs7EB3wuTunSU0ZnkcZ20P6UyeHWpOcm/KL?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48e0b06e-3b96-4d19-8f88-08df55823767
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 23:23:07.4550
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9RZxgmRL8TmfybfDRBOabPQTCdKR0YvMNofGwthqONWvdQFoA34DNsSKjfzSeH23
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8600

On Tue, Dec 08, 2026 at 03:29:26PM -0600, Tom Lendacky wrote:
> On 12/8/26 12:44, Jason Gunthorpe wrote:
> > On Tue, Dec 08, 2026 at 05:56:51PM +0000, Borislav Petkov wrote:
> > 
> >>> AMD should have never created modules parameters for something dynamic
> >>> like this for exactly this reason, BTW.
> >>
> >> No, AMD should've used its crystal ball to figure out that Jason
> >> will want to move that driver at some point and then code for the
> >> future.
> > 
> > AMD shouldn't have done this:
> > 
> >  +Communication between an SEV guest and the SEV firmware in the AMD Secure
> >  +Processor (ASP, aka PSP) is protected by a VM Platform Communication Key
> >  +(VMPCK). By default, the sev-guest driver uses the VMPCK associated with the
> >  +VM Privilege Level (VMPL) at which the guest is running. Should this key be
> >  +wiped by the sev-guest driver (see the driver for reasons why a VMPCK can be
> >  +wiped), a different key can be used by reloading the sev-guest driver and
> >                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> >  +specifying the desired key using the vmpck_id module parameter.
> > 
> > It is obviously insane to make a uAPI that says 'if the kernel had an
> > error reload the module and increment this secret module parameter by
> > one, but you only get to do it a few times!'
> > 
> > This is so completely unusable, I have a strong feeling this is just a
> > debugging aide and we shouldn't be pretending it is stable uAPI.
> 
> It is not a debugging aid, it is protection against the hypervisor. If the
> hypervisor, for whatever reason, returns an error back to the guest
> instead of invoking the SEV firmware, then the message sequence number is
> never updated.
> 
> The message sequence number is used for the IV, and to prevent IV reuse
> with the AES-GCM algorithm, the VMPCK (corresponding to vmpck_id) must be
> wiped so it is not reused with an old IV.

That's fine, and I saw all of that. It doesn't justify the module
parameter.

It is clear this communication channel has a big hypervisor controlled
Denial Of Service in it, but that's OK. DOS is not something our CC
threat models expect to prevent. There are DOSs like this all over the
place!

All the guest needs to do is detect and exclude a malicious hypervisor
then fail shut.

In various other cases like this we have been wondering if we should
have a WARN_ON like construct CC_INTEGRITY_FAIL or something for
detections like this. Something that can optionally panic the kernel
to prevent escalating attacks when we detect an outside party
attempting to interfere in things.

It is this I am asking about:

> The module parameter allows for use of a different key.
>
> The discussion at the time deemed the module parameter as better than the
> driver just automatically moving to the next key and possibly exhausting
> the keys before the user knew what was happening. The other choice was to
> automatically detect an available key and just use it, but that was
> dropped IIRC. An SNP user familiar with guest requests and attestation
> reports will be knowledgeable about VMPCKs.

You have the correct choice already, detect the faulty/hostile
hypervisor and stop the guest to protect it. That is 100% the only
correct thing to do.

The guest never needs to try to recover from attacks on it. Arguably
recovery is going to only open security weakness. It needs to log and
escalate these events because they may indicate an actual security
breach and need investigation.

So, did anyone build this recovery? Is there some script in userspace
out in the wild reloading modules and changing parameters?

If your only use model is an actual human notices the dmesg and
manually reloads the module from an interactive shell - that's not a
production facility, thats a debugging aide.

So.. Look, I will change the module name back for now, but I urge you
to delete this module parameter, and then we can align the module name
later.

Jason
