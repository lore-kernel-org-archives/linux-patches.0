Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.53.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796142030;
	b=G3H/xmtifwDPgFZUyzNQf6I78YI4Lvxp2AGGBjhrc7AISXrzqngdDZiumtGQa9NJEBnO
	 p7Gp9pD10XwMO6feIbdrK0mcBylzXylKA7ZIGqaKRClFBvydCtK0d53YnexEf7GF+rTEd
	 TLcP84ffYPW+H/70rqjNfAYDwukK0NMHUxkSs0wMJlO8NbYvcN4FO0cEWGopIGyUlTqgH
	 GjFbQpBNa2VaQj2m+0Uz3pTAbi1F5s2HZ9FJJxlc65bz2kyaz9uPrB6gVgx9Kn60yOPsR
	 jfk7lmf0Njzu3C6sDHzdBvIOy9t4IYpiTxwjVBgZpctGjL8Gl9nOIMmlTNpNOYREYEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142030;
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
	bh=UdXEe0soIitRy5ldu5OkUr43aGiuYmoI6kAKToCwHf8=;
	b=1QrcA4g2MDAePmJ1aORBPcTDqrIRnbMowLVom5DLCs11Z00mUZf7Pb9Qy+eZP3qZAVCu
	 F044iRFP1Ku1IoRkVYLL0tZ1puBn1GQzPDEtk3Z9xvGGtPJsaqV3cTfy7NkqK8Ih/at/j
	 f/cVojoBTHXQmCgZDEaRtkWIc5AwiztxRzFOmiNGexWfgG5Iy16g/Z1txHHRhQelhUvsp
	 QLZrK1CZHDczwiRUSuY2GFHkM8zZgzoQPhNmJOqZ6+SPfwJguM68Wuv+uYZB808SUfjQi
	 qekQGvc0uvIqclu6E3zgF7dRZTFttwNyHHyBE7d3jR066X7YrsUjoisXR6e3WNIMfyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qVyAYwZG;
	arc=fail smtp.remote-ip=52.101.53.60
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012060.outbound.protection.outlook.com [52.101.53.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9788F606A69F;
	Tue,  1 Dec 2026 16:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9788F606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qVyAYwZG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DR0IAAAuarW0urr/4FYMLC3Hbgg8M1ArnZxlAYl1SK3I47p0GQSWepcZJu44lz39nXinSFyiXJeIlKyp+BVEHn93EfMOhoJ1BXHMmqhgA2LRTitif0/SiVJDsbVnPCN6AB3BJAPTOX1SeYptdyx3R5whGMq+E96y6H81wpDjS8XHQlMU6/8tRIJney3Z9AEyfXb50yimF836I9Mh9rac/X7KJ5BcbmKftn7wG0vcd8+V6IuKEpiSdKuLEA9eYzOcIxypE2XPEv6zHNCwiyoitBvSx7Te0EoxqJNy3ZbTdJpjmLUg8bxOjpNToYMPGcSOwtXNDZcYvp0YbpyMycdiOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UdXEe0soIitRy5ldu5OkUr43aGiuYmoI6kAKToCwHf8=;
 b=cuqj7q1W3yqRIs/4oYylK9P7rintlIvgT40LXcZ9zIYLY7M20FWokRiZeaThvVkwQZOYKzY9RWN4o02vRsvwtuy5Ih2AmOm9rYQL7JOJJezu/Ilcw8a/ISqUQ/weVALdLbbqGWohwwSczM15W8djtu6/H385fJk8/q4yhnUF0HVzMV5WwcBg8PQybVbbd6EZ04ogTvUGwORt8hYRADWGUVHM8pj0XweQLV46M5cnL1nDV8T7io+Etb7PUoFZw/uwfDqFi4XK+DNyHBlk1FG2chNPev5EwZm5TxQhHHg32CkA5VWjsx+YiBQErm8t5cPKAhjIqAE5L1ye9o0mwbjcJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UdXEe0soIitRy5ldu5OkUr43aGiuYmoI6kAKToCwHf8=;
 b=qVyAYwZGIjwB8w8IIECFp22wNgWp5jHafRDgk5noheKyTN5UVV1tpBUZL7XK4t9vUL5oHlDxAwCXCzI3Kwd3X8bsymoNlHuvlC57fa4B92o6DmZq6bcrFLBV4fL6JfnR7WH5KmNyeAaEQEz/v0gmk/9NFsHRmI4fQs5LlKVpZ+Mb+p9zY/iO3OqfCiFq5X0AGsEiQ52tc11NE6Jx9cTwdg7hhyVECfToNqpCKf0VBhcTZQmt9U/X20j2YcEPKIWKTSKge5KfwM5zPl0pfMF8eRNot41Z3LcHst4EB3YJYD5T/4K+Ntdr2/dGf5VgFlDvMsseaqul6k9QtqjnXuJvHg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by IA1PR12MB6138.namprd12.prod.outlook.com
 (2603:10b6:208:3ea::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:20:19 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 16:20:19 +0000
Date: Tue, 1 Dec 2026 12:20:18 -0400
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
Message-ID: <20261201162018.GF114472@nvidia.com>
References: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <20261201030553.GIaw45kbbzhKzVJ1gr@fat_crate.local>
 <20261201130704.GE114472@nvidia.com>
 <b319c17c-e439-4eb5-a3ba-caef5f7b5c04@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b319c17c-e439-4eb5-a3ba-caef5f7b5c04@amd.com>
X-ClientProxiedBy: YT4P288CA0020.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d4::19) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|IA1PR12MB6138:EE_
X-MS-Office365-Filtering-Correlation-Id: 52250e4d-7912-4497-0379-08df4fc6fdae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261021135927099003|261021130227099003|261021123027099003|261021121427099003|261026140227099003|261026130827099003|261022113327099003|261022105027099003|261022075727099003|261022115727099003|5023799004|11063799006|4143699003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	LuH4GxYXS8PvjY1sgp6b3Nu50O3k7PflC+CuOXwBTNwP8LVRrfIi/v/zCYNpiZ4w7opDjLVA2NBhFvpNF1CdW+6djU190FdUGLxNUW/x4F2vXSHXpvhMM0viVmSAMe7y8xZ48RHJ+QvwHtwqFaashXz5x5i6TsrBUX/aG2gJ1+AXafBuL27Gx3J+GM4ZgLbO8nbOeJmtTEqui5gita4AXtDKkvL1VhtlHS6tDzPg8y3Ly14yaCIrh8gNiTjEJBTUhMgnvv27AoT40s4qtUXhrx4ch0gvUjldMdys48f14sFc5RZSsQzhIClyvUTn9V4er1HPLjT6J2YyWQjC7rM7TRDKkB5F9UgIj8tUbn6TNklZUB/ErK/USNYVNttc7p4GkKkbRaL+QacoamyPN3XK3ZRHFYe1fMmIH4HVoo1L8ekWTg2eJsGwYXjHOmqUuedIeeme0ros8juqNvevVCNOG4tRA6h2AF4kU7a7J/QbbxgDWnqg7waqllGILPAxQFHDOFOxW+H2jaJN6MFMLDyrgfyj0nt2SMkDtLbbAdJTKtiRWajHoc2nirFcQGhfwJO2OeNp9JwVnZT+139yJK57jr6iiRoo/fEahV9i8Im+MN0s8sUL7+ygbYP+4SM7FK/CwBPiLl15FPse6g6HODmd1GL9S4SwjmL3rTRBmgUHR3U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261021135927099003)(261021130227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026130827099003)(261022113327099003)(261022105027099003)(261022075727099003)(261022115727099003)(5023799004)(11063799006)(4143699003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QltcnPBSS0mEKuWxJV+0faaPkHR6HhxxT6CiIzt/ITIRW3+DL3mthA/X7OkB?=
 =?us-ascii?Q?uMiBjgR/WxM0S/VLj45esOqs/p+uO0dkZ2CI5tW9/eDLL7yaLLzINLP0uFzs?=
 =?us-ascii?Q?HygN27PlZ7VIxwX4RVf2oa7kFhsPGG46GqAFiWmrmvmIszPc7qw59FsDKY5+?=
 =?us-ascii?Q?Qv7iZFBxGWWJPCBlMkpxGNGHB3MQyXYkll6RoKHhMlnu3Q98c2Wx5V8gELAq?=
 =?us-ascii?Q?VN/gUrzCqcQtiaQ2wHxJ3ifTYlxRlF/82eS7/os0AyLtW3DPVzGKuQXxLW3z?=
 =?us-ascii?Q?wZj6+NpkaUqqruuIAvV4gUzWT+gWxBPQPU1c0I4Yp9Lr1txEk97XhPtZOh6V?=
 =?us-ascii?Q?P15JsZMi+whMFBXs9NuQ1WtpSMtMrX02XJWCVqnuuu9eZafET8J3KdeXN8/b?=
 =?us-ascii?Q?scTswhQ9b7t7oArNeKvVTvYhWTeJDrH97/BGIV+bsgb+FAZLaBoDAx3Kq7K2?=
 =?us-ascii?Q?U0YUVm4AO8wj33C+LtvcaPSqXF/xPI//AMEM56ExoExUnzUP9Nbu6g3LsgfI?=
 =?us-ascii?Q?RpcnD1SB2wIsYJatGes6w5w2CHLO8FPu0EKDH8eAvlB1FDWizWjz7KsBZIeh?=
 =?us-ascii?Q?bXh9S4DPtepBVsfyG/UHvkxgDloblACvT0DzOOm+8LtfJBesgJ1vIpUD5VA/?=
 =?us-ascii?Q?a3YjtvyamoyfxCsQk7RUzsYQtF2IWr1olD0E3S/h1t5WLi3se5Y0L6nHOEKe?=
 =?us-ascii?Q?7M0XQx8fOvdVrRoK/Y4Km8s9KqMrZ7a/Gs1RoK3Ovm+f/8U+R//IgjHR6+8S?=
 =?us-ascii?Q?qrgnle4lecl+86JtYfEp0iPw3l7HWjk3Fg0Mf/r4KZvDi9g2KnUe5hwdaqIu?=
 =?us-ascii?Q?m06ZOLu1yECZF62lcuIR58mavmXt35e03iKeIFGI9VTpefAqX4UUhCjgXqct?=
 =?us-ascii?Q?6HvA6Pc+g90Wm1kd6l2sWxrMfpnqACePRM+wq2GdBoojVIG84HVTPxsWQUcA?=
 =?us-ascii?Q?ZAomAZSHYB9Ujm5DU9alnsJzfvrvR3TKunPTzwfAQrvQRSHqPtqZ1Gv61uuz?=
 =?us-ascii?Q?m56U88WYaFqGlJ91R12v+rAcGq2j2PPBFa6uXT3Zn2XHjOAMMo+cuuoyMKaI?=
 =?us-ascii?Q?KbXghMJn6hzG7rnOmQNxpPGl5qnbaFssY1gyclNJwyFlQxhQbqviXgl/lsbL?=
 =?us-ascii?Q?8IkcIQ51ON4rzFJLslqmi2PWNECQZTVcfQJ7z8TGAe9efRrIfHyEOsAUclxJ?=
 =?us-ascii?Q?MtbbSnT1xRlh2y/u8WWath4gdaQ4Lca9eh/+GMc00Hw6pGA2XEU+8Kknd7i5?=
 =?us-ascii?Q?ifi9Y2OsB9eE3ucrHCyXdaKIZOgTsmTw3vEqz1hGZKro7LAMR7z2upFFKQvO?=
 =?us-ascii?Q?Suei+8N2wTcceWzeZ/gWKH1xBDtCIPA+pyFdy1BLP5azPxEhF8PbDkpLbm4C?=
 =?us-ascii?Q?EDP1FJaaText8VSdBK2Y4QASw0MBPVUHsO8NULKszUR3YWARMEELtUV/sMQ9?=
 =?us-ascii?Q?bZbMDmpdL2sv0hVYWY0GZh2IssXPV8F9dwNnjiiNWULmKfuegJg+gjI1fBOG?=
 =?us-ascii?Q?jQz7UoS6mGD8RoKkqxmS+DyAe8JgDV9Ii7Ma6H75GAT5eyGrQjEydlAL87Jw?=
 =?us-ascii?Q?TnS5n88nTMfRAbp3SV/DdKpe4SO0AJzL2obdXytoA+qCZuyl5Il431vR5Yc1?=
 =?us-ascii?Q?tUAh+XgCbPzh6jp2YLBiLVzRz2L6siYxN63IGg/DPZNQ6dHjz/Xo1ijhZqJY?=
 =?us-ascii?Q?3qnlknApCKPsdxZPLBftIL27+tqi+2k1TmX0MLnq9crl4TQqg2a9MC2A9tjx?=
 =?us-ascii?Q?wdX+tToXrQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 52250e4d-7912-4497-0379-08df4fc6fdae
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:20:18.9583
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 65OYQHapNv5FQQjwjC2oiOeL0+LYTIFLdN21oSNHXYXIaGM/dwBVxaHZE71GOUaE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6138

On Tue, Dec 01, 2026 at 09:46:18AM -0600, Tom Lendacky wrote:
> On 12/1/26 07:07, Jason Gunthorpe wrote:
> > On Mon, Nov 30, 2026 at 07:05:53PM -0800, Borislav Petkov wrote:
> >> On Mon, Nov 30, 2026 at 08:52:24PM -0400, Jason Gunthorpe wrote:
> >>> sev-guest.c is the driver for the Root of Trust inside the PSP accessed
> >>> by confidential VMs.
> >>
> >> "The driver provides userspace interface to communicate with the PSP to
> >> request the attestation report and more."
> >>
> >> So "and more" is no more?
> > 
> > What do you mean? The weird misc device is still there, but other than
> > the symmetric key derivation it is already all absorbed into
> > tsm_report and should be obsoleted.
> > 
> > Is there some other "and more" I missed?
> 
> I'm about to submit a patch series to support the new SNP_GET_TPM_INFO
> guest request, which would be obtained via the SEV guest driver. So, yes,
> there is more.

From the docs this looks like perfectly fine attestation evidence. It
is a blob signed by the ROT after all.

Returning it to userspace should definately flow through attestation
subsystem (even tsm_report can do it, I think?) not AMD private
ioctls.. It is exactly why we are investing so much to build a common
cross-vendor framework that works for everything.

It will eventually work better because your pTPM binding information
can just be transparently discovered, picked up by systemd-report and
delivered to the verifier, without any userspace hassles.

> Maybe just move the attestation support from the SEV guest driver into the
> new file and make the SEV guest driver dependent on that code.

There are probably module ordering issues with that kind of split :(

My expecation was the misc device is only used for attestation and ROT
related topics. That is what the current state is, is that wrong?

More broadly AMD should not be having its own private misc device with
no common APIs with anyone. Dan and Greg both told everyone that same
message a long time ago, go build more common APIs.

My expectation, based on what is in there now, that the misc device
will eventually be kconfig'd away as a legacy interface since the new
interfaces will fully encompass it. The existing AMD implementation of
tsm_report is already very close to obsoleting it.

Do you see it differently?

Jason
