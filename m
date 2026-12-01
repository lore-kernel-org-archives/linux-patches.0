Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145068;
	b=HKlUq/hhp89r/DUSGmEWKIkybe5XubX3Vm7YSNMNwLam/TTIBIQ1VxLVGsr6psNTJ75p
	 JLSdOfYlUCYxhkqKkiGCbuKQSwLLaY3phMp1ykolptOIitUaaSHwHLeJskF62VVg6dmx0
	 QGaVJwZlZ1JBzKrD8MWyGnzlqZbekRrlyWiFiOdWSTYM6D2p6pS6i+Qshn3p+piSep1HU
	 YIgyFEsibmkiboOKH2yum8NcXxYeKsLnxgSaGfSyBNQFYWHmFmND2DnKOr9Gud0N3aLXC
	 tQJpxvCobl5QSb94tYYG+TU0rUR/KO1S1m2HKw8cVZjo33POBfgl0ZH2N52Le5BBtVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145068;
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
	bh=dQXbuC6uboGZTNJldJVVcXLVUH1wo8MKi9wezdnz530=;
	b=1hs1UDFSqYg/5sA7X2hcOpyOWVwJDvgEd8E3/uaPLI6fqzjSxxoLTa5NVsiOeydpruOk
	 zgIP81uknKdCFje0zvVvsYgxAtOu/Zj92AGjKTtqoMMTq8EN9nUP8ye9xLNaIZ0H+6eGV
	 kzvVHuFh/I3QOtKPb8/uN+OukFWmZ6LjnXy6j+JgYqQlGGDGr1aKNp/+nQQdoiSjWGpMY
	 PRNhLZZIwdtaByRF+ln0tX840jBZaq2IdTYrDWJJZUFVsHZvb1nFfje2SzSN478YJdQwG
	 62phWZ3FJGXYeSVDHqqvVFEgWSnw9CqZIOk2L36vfwcNz5rwd/BJkU9aNXqQqHfl6EA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=j1mgYhzQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.68
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013068.outbound.protection.outlook.com [40.107.201.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 627E2606A333;
	Tue,  1 Dec 2026 17:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 627E2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=j1mgYhzQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l7gO2/4n3bA5SzkBKHhRHnjOQdeZTRZZuXFwyh0IGlQjPcU00W8dnRNukyhuCjbHqhfNCxlnsMWF+rPb7JYV82cV71U2YsSYLLTczC8Y9G0wrU/e6wVvbf4YwmhyI0SHmgdc1fBUnkx/dQeE/1pFX0WOhbYkmwvIjw5mfqpR5IufbIGhxODxORl9Mi6xlW4WmzyHbbzjaStbVB7VgLZnh3APjdgSQtCpyxtZpqWu0xPj8jmoEOHbYGkrh7C/U7vq5uIjvw2qyCCvpKJSAoey7NL7X6TXoQFC02xQm9DWHfM4m7rUhFepPOHiK65XLeUvYX083D9ktu371lj1qMpAmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dQXbuC6uboGZTNJldJVVcXLVUH1wo8MKi9wezdnz530=;
 b=VYh8EQkwO5Pk4rpm0eZa6L5iPIYovG1cFgvgAtF0n5SaQmxwTzw7ML6M7fEbRjYZ97j4Eo8EulFCUBtQ2gsIYu0DBLNg8qKFveSJ7jRI0dvEEcef3TD6lPHnuSW/xpUIbFSCwisHyJjpYGRXKXOCI7ZVgCnPRyXK1980WcILwcFbyD7fQSHtynLKI+44AIas4X4PEQrhXADGahHndB9Q1wSlDMBfwlrjSHKgwUVsZttuNhUUD6olLr2yRCBSx9cRjszSKLZ/4aj4637bDNkkqMGiA8zKqcq0o6v+woB/L2Uvku0yu5iC+efg+HXuQyIPjad19Pg7ioEESyuM6mU3MA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dQXbuC6uboGZTNJldJVVcXLVUH1wo8MKi9wezdnz530=;
 b=j1mgYhzQw0gpTO3z6A/X4VTT3nDnXJOKMeSnZvO7vL+USHmMGdNyMcMjIW9rxcqmp06Hfa3f0ayAlCPRAynEqpKn/LKxsdJkb1IKCHiJ5C3vaSZD6MqHMWQr2gKrTwldY8+HZC4gpbWO+xO5PrhthHthEByuE0XjC05EZBqr0oUwfc7spNl3T5ALGLd0y6DqbLzs6Yx67sD61JvXqocwPA+1aO49i0ysCoRHs+CUdgQ7usQ5h8Rkcavonxcf8Z0H4llt0DwJMdnnsZY7K9Lle8/+v8BzvKRGTcwj8rxNwDu4LonBo+AWoTNfHWRfgFRH+gT1Tb+Cfy4aTsUf4yvXEw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by MW5PR12MB5623.namprd12.prod.outlook.com
 (2603:10b6:303:199::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:11:03 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:11:03 +0000
Date: Tue, 1 Dec 2026 13:11:02 -0400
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
Message-ID: <20261201171102.GH114472@nvidia.com>
References: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <20261201030553.GIaw45kbbzhKzVJ1gr@fat_crate.local>
 <20261201130704.GE114472@nvidia.com>
 <b319c17c-e439-4eb5-a3ba-caef5f7b5c04@amd.com>
 <20261201162018.GF114472@nvidia.com>
 <cf199d40-69c8-4c73-9e6b-26c507b8fe9d@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cf199d40-69c8-4c73-9e6b-26c507b8fe9d@amd.com>
X-ClientProxiedBy: YT3PR01CA0129.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:83::17) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|MW5PR12MB5623:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f3b6434-0065-41b0-c2bd-08df4fce149e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|10067099003|56012099006|5023799004|261022115727099003|261022105027099003|261021135927099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|11063799006|261009223027099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	+KukN1v70GmPXinYyG86rISVyb/y/0yKhZNUMO2nTfw7dBrOhcgZ8/nd55k7RS8SSBiDoTEYCmiXjhOZyH5mDPdTUo4stntt9IidYiyXW0/4mWEvqAAGgj0iChRkrB3CuVRgYeds4r1Coe/1kMn35XEs2MM4SbyO8RqFO/w6IB5bLB0lVcqAIjwx16asNizF5M68gF1V71+HonDgTfnXlJZb7x06GDixgasLV+daGdHQP9Dd5GWoP4k7hTIYiYvXWg56JuNmKd0UkvlYTMl/fb648aqVipIkk+NZbWqXF4xg9aLumYfQIKEIvoOuf8mNd5otCIDZtSg/y+YUQf7ofGj5x98s4aVdRVdDFeLa2ncm8NOuD7Smawb2UoCSR3UWLmiARzA6ae0fhL4JRwdW4fcrMC2G6RyVLrwmGhCR9yzGhyI3ZcpN2PJgxvA8zaTnj9t2HyBAGqDgp6era1/6ga7EEMogTwq0OAc3yZY8YYO0Fx87ZkqjHrJnho0P/Xx/UbMcEBXm+7P1ynskYcuuSnjQlDBizRD9KjwjYLj1HFdDnaRvzM8r7Up9ylCF/0mGZWPWBg7iXzTwUAKwUs1YnSr9qMg3UuIZUkmSNBdEZRFB222JyRC1052EWFh8bfmDWBIYNrz8/IGsFypcC5a273oi7bHgpGSC6dW2WCO5Eq0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(5023799004)(261022115727099003)(261022105027099003)(261021135927099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(11063799006)(261009223027099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?o6vYCvX0qnPLRfHpFyB6QPxf5Q31Mav8+BWhCbQbLaRI6oTlt9MuAn4PifaF?=
 =?us-ascii?Q?kCMPI1qpL4NZgj/8ZGdSl4RqM4DCKhRUXdGm3x5X3uEmhYRr0YTG+X8smgjn?=
 =?us-ascii?Q?DuNd6yIx8Zk0f10aRE6gThtbGR5cBBwMsn4Lsd10rxeoZksS+rwiJW5ORyhi?=
 =?us-ascii?Q?XmrCLtfzyC6njfJtWBNLW+y9Y7Vl7O7ZSDOmiiVZK8bk94Ns54gphv6UV9Wc?=
 =?us-ascii?Q?nn262XoQqHj/rw5h+xYUfPrenhH1DyvtV6UgYAJrvt6K+LUbMH1pImwudweH?=
 =?us-ascii?Q?qrkqDY/dddAqw8z0K8GXeFLdAgs1umRY70tYqysUHq8ZITNvFHHkzUFg+S+v?=
 =?us-ascii?Q?nCbc2taCOv5we6ufPQ9/9ZDYTw6OB4f0A6yMXKI1/Nzn//BcQ2/6b7OgCExt?=
 =?us-ascii?Q?FZXJOVGx0GoV5Yq8WYozehKjcvu4ErJzSlmymHHgjOMBqyEMq0w5XgntjYcX?=
 =?us-ascii?Q?5BGfE8r5jkWOUX95EeuNQx0nPJpUA14UW8ffPtk9xJHIebjjn8MCw21coWXH?=
 =?us-ascii?Q?iBtRXIRuueOkNE89ujBqAIwnt0yo+UD+DXdNrMcBg4d4GTlWFvcazbN9j5aq?=
 =?us-ascii?Q?ZAaoKMY5sACcowU311gp3uH3aRqm+TcmrqeMMyUOgA9bR1ue77OKUe59be1z?=
 =?us-ascii?Q?XJKLtV7fZTOfsFXZi2LJW5Udx8Yr5Zaqt565sULtwJAIOZw0W6FdzAaVSGeT?=
 =?us-ascii?Q?pyvM9/OnBnVguaoBwjFeztyXe6aPEok1YJZIH28GglOYIFCRGmEp5F8oYnN7?=
 =?us-ascii?Q?YcWFmf6B8lOnX4e5HChl5bp8UwvvuA/ucKCQmi099rPDA0mBF10B4P/pOFtl?=
 =?us-ascii?Q?ZCOWtKqj4IHmCZRkr2KRpgfuoARJfze14uzIBlKbGTT0J2SDiTg/RvTG47PV?=
 =?us-ascii?Q?M0d05UPPgheUhEpkhHaUPwAF0RNk/Fj8x0SSRcM9nWx6HyPXgDom5hPUtMKf?=
 =?us-ascii?Q?ZVo4cJHfm6Hcd3Xq3j0eJFP9kqDUYNye7th5TA1wHjEFUGa/w6odJoCxgfRu?=
 =?us-ascii?Q?NCuWeAaK6BnahdjuSz3yZVF4ZWK+uQq2dLgQ4kKrBp+a2FtfdCA5dl7cfK73?=
 =?us-ascii?Q?CgocGmfrBt5HmPOFwE6GJ4XfGKshUwwSyEmNJeX6IBG5kr2xG3lQIDqyUPCX?=
 =?us-ascii?Q?OkG14XzErygHktfZt+JNvLSkd/LOpT/X9Oek2+wdTW9ZuCs45tR3SE9nG/jJ?=
 =?us-ascii?Q?+ptH9M6x5WI3tuuU7VD9mMMhpy0naBheRKuRs6Obcef6t6HlD6J/nOirgFPN?=
 =?us-ascii?Q?ODAOvlgX0zKWI9V8Mif9L0/8Xomdba1Fa2VxdpHMObYL9pHHGm8uUo+qeus/?=
 =?us-ascii?Q?nqRnE2ew93sW8r6JtqtuQh/5JfvK/yv4oTkG0kZAqGUnmvzDW4qeNPiZ2G8s?=
 =?us-ascii?Q?t3KmRjcRT3ggsyNyV2YbXMzYYkLTt74TDfHxOoQPRjYpSsB7mt2+niCKUtKl?=
 =?us-ascii?Q?UfTJWfiTDdDJ9SShWhmKEIE+Awhu8gQK8OqEtDJklswOvXGAG5p4A0WgRjnJ?=
 =?us-ascii?Q?qIgIc6J3zo0DyYJPF5H4ye/IKHNE0MWfhWBCLuXtXqBD7RD6ThjFrDDqeilW?=
 =?us-ascii?Q?FVDudVzt4MnnarvrJNzoA8RUBiT4gVtkmH3bkjtfA7FA9iijs89X70EurjiW?=
 =?us-ascii?Q?2ASqT/IV9654z2O7V9EvP97i9RqM8dnIyx1VAwtltBssRLiUCAjqJmbWFp+T?=
 =?us-ascii?Q?1unGJH5bfNEuxORGcQGLfuUGL6SxE3fW8FyrlC6W6tuk2wepmxuwxWFqOx6F?=
 =?us-ascii?Q?Bh70suRqpA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f3b6434-0065-41b0-c2bd-08df4fce149e
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:11:03.8871
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4AkeCphHHkTUysFFQbbq+a9qSAr0NN5EehscCPoaZY/Um1ICQJzSeIVGc6I7krJk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR12MB5623

On Tue, Dec 01, 2026 at 10:38:03AM -0600, Tom Lendacky wrote:
> On 12/1/26 10:20, Jason Gunthorpe wrote:
> > On Tue, Dec 01, 2026 at 09:46:18AM -0600, Tom Lendacky wrote:
> >> On 12/1/26 07:07, Jason Gunthorpe wrote:
> >>> On Mon, Nov 30, 2026 at 07:05:53PM -0800, Borislav Petkov wrote:
> >>>> On Mon, Nov 30, 2026 at 08:52:24PM -0400, Jason Gunthorpe wrote:
> >>>>> sev-guest.c is the driver for the Root of Trust inside the PSP accessed
> >>>>> by confidential VMs.
> >>>>
> >>>> "The driver provides userspace interface to communicate with the PSP to
> >>>> request the attestation report and more."
> >>>>
> >>>> So "and more" is no more?
> >>>
> >>> What do you mean? The weird misc device is still there, but other than
> >>> the symmetric key derivation it is already all absorbed into
> >>> tsm_report and should be obsoleted.
> >>>
> >>> Is there some other "and more" I missed?
> >>
> >> I'm about to submit a patch series to support the new SNP_GET_TPM_INFO
> >> guest request, which would be obtained via the SEV guest driver. So, yes,
> >> there is more.
> > 
> > From the docs this looks like perfectly fine attestation evidence. It
> > is a blob signed by the ROT after all.
> > 
> > Returning it to userspace should definately flow through attestation
> > subsystem (even tsm_report can do it, I think?) not AMD private
> > ioctls.. It is exactly why we are investing so much to build a common
> > cross-vendor framework that works for everything.
> 
> So something like /sys/kernel/config/tsm/report/tpmblob? Both outblob and
> tpmblob take a nonce, so would we want to use the same inblob or a
> different file?

I would imagine you use one of the mechanisms to change the outblob?
It is a signed report so it should go that way as a single request
with dedicated inblob sequence to specify the nonce.

eg you could give it a GUID and run it through the GUID mechanism.

With the new uAPI it will be cleaner..

> Or would it be better to be a separate configfs directory, e.g.
> /sys/kernel/config/tsm/tpm-report, with inblob and outblob for consistency?
> 
> Does TDX or CCA having anything similar for a pTPM binding?

I have not seen anyone do pROT binding into VMs yet. I'm aware of
conversations but nothing concrete. Usually people are interested in a
quote from the pROT, not just a binding. Is that where you are going
too?

What is the use case to share the pTPM's EK to the guest without any
further interaction to the pTPM?

If you imagine further pTPM interaction then maybe this should be its
own guest attestation driver to represent the pTPM.

Jason
