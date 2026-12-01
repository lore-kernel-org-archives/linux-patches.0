Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153606;
	b=AEZIgrXnOrs64Mim8+sfNbsMaXYyohzVJiFklRwEoiHERYLh12OHcYDm7DELhuQzeF7d
	 HMNoXISZoqUN9JRPt/3DNjeB/Y7zF2/N376w4CEqBNZYsCEXUA05Gm1chGNKGl5eJ382o
	 Xw+miILPxtY4MA+YsF8NBlVyopU63zLMarg3BpW+AhWGTKisJfy/zckD8UIDGoeyALN5w
	 AFswXl2kDP2r9YTsH84sGZ4odRFiiaLCrqph9AuK45YokjCjabn8WnPgkFtrtxPdxdlJU
	 KHZBEV8KVwh/t06SSjoJngQ0gOn3EpQeA1VTJ4eW7+N8qcI6lQz2KSYzvWBKmQFNmqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153606;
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
	bh=IbvYl9JUdPVytk6Gjw8J1KyqBPbX4J0eM4Wn/E3FAxU=;
	b=Jcd5fciC7TVnGS0pXTxKXxXcxtr7SXmv4GsR6c4+oQQkuVsbWQDVQkgtB6ag+d8IioNl
	 Oy0Yf/a9weWDofT79a8lvZuhHVuvMUWRaQOvH+ytkAUK1qFU/FCTTfItfABPnaAny2jGc
	 hgLvoDXW2t8U94UCUlfV4NQXIuibhxUdwn5LaqlCVd8XQxyamzmhqJ/XHkDprp9UB6lID
	 cszNbyhvYVtP/ne2beWU5jLCoLDedW3DupeXf1Ah9Xcl6TCouwB7e5/UjoRzTDYrZWDNf
	 fzYpJOUP5ugURFyAnD2oJs0hI4Zn4Qqzj8zebxqsdQ9Vx2tZao5hlMu2+XNT+UsTupg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=myNLZklE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.27
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010027.outbound.protection.outlook.com [40.93.198.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426C6606A335;
	Tue,  1 Dec 2026 19:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 426C6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=myNLZklE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aIimzsBAA9zU+OhLhQqceCfXORfrAgv+UN3le5MzCQuC49YeCbwTScmoLwN3Xr6Hk3HcxQPQNnZJ6aA/Wu17NJHjq/rohaI47kzhXi4ctZtyi/kdlAVwkLenuFgi81KtEFh/Nb9QA1qFYSRQP9ZB+wXAh/4nECpioZnqXdN/957JRYnnHGldGCLWDc49Kfk95C1QhPnBIN5OYbPddQEqHR0tzkROlXvzKSaPQxRHqGut5QSxWkuK68TXWDdf2JWFG9O3mAmgfz48sVzW70zFBbDOTTL4AusOuvFOLp7iRBAnK3Py3BQEGlMaC+MF+aRtaIYLqcwg2v+BqwUu56mwbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IbvYl9JUdPVytk6Gjw8J1KyqBPbX4J0eM4Wn/E3FAxU=;
 b=fNqBOYfUjzN+RcHpkNpYvRyx66Trk3WLurmEMIKqjgqfTcEEQ9HE6ZYk2y/SFVjI9Ka5SgDacE1q6neByKdHbwckV+z9lfkXtXzi4Am2opJF6poRjA6iWoQzu6I6AfTlUp2JRYaIwRy4sZR5za3aL4j2/l2aZKSL3mtcnGYQWWufsgGti34Koqoy4TAnE1jqfqTbC0sQ/Yrrnc+UKVUqbWtpVoR4UtUIoAhS78iJvhSgfzTeaXt85kZlB3AhWRS3553s4mEaxbc5UlvHBo1HdWxRPGtK3bm1EVFOKU3LYnvN5l3mgd8RpqoH1xom9jGs3tJh3RDk2XWqW3aQHLDJ6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IbvYl9JUdPVytk6Gjw8J1KyqBPbX4J0eM4Wn/E3FAxU=;
 b=myNLZklECUDLjV07tZzQ+7i4R6u6KkAAtT9rdrzz/s2vCgVBmD6TkjB6iJmp2QPRZrORVrGL+rR/J5Br4xurRFqdTHvzbtasKdZ69OCFK83xTBBG2Pl21SWp8tYpjRJBgLDBDSIIb/Glk9QNgdLQy0Q+Bi2njelsffjACUsB5iqlRcGZ82RtQAtdfnE0dmRTCHdX9rAb0MI8gKegHcH5pc1NezeQm3dJAFzlHCO1uuurebCQ0da6R3MptCoty73M0Hk9XzdPRQ1G1terspaKw+fnXOdlP4wrVyhiZ5sA5DyzLfv5ZOoQp6dL7pqoTo8NZBvpGFC71CFHCGxkv8BjyQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by IA0PR12MB8253.namprd12.prod.outlook.com
 (2603:10b6:208:402::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 19:33:05 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 19:33:05 +0000
Date: Tue, 1 Dec 2026 15:33:04 -0400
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
Message-ID: <20261201193304.GK114472@nvidia.com>
References: <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <20261201030553.GIaw45kbbzhKzVJ1gr@fat_crate.local>
 <20261201130704.GE114472@nvidia.com>
 <b319c17c-e439-4eb5-a3ba-caef5f7b5c04@amd.com>
 <20261201162018.GF114472@nvidia.com>
 <cf199d40-69c8-4c73-9e6b-26c507b8fe9d@amd.com>
 <20261201171102.GH114472@nvidia.com>
 <0a43b342-fd9f-4f04-8fd7-45e52a4e681d@amd.com>
 <20261201175305.GI114472@nvidia.com>
 <76b18f8b-2f72-486c-b770-0e7d206ca031@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <76b18f8b-2f72-486c-b770-0e7d206ca031@amd.com>
X-ClientProxiedBy: YT4PR01CA0141.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d5::12) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|IA0PR12MB8253:EE_
X-MS-Office365-Filtering-Correlation-Id: 33cf5115-a45b-4834-44d4-08df4fe1ebf7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|366016|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022115727099003|261022105027099003|261021121427099003|4143699003|11063799006|56012099006|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	HG/RLL+2kdmTWYAbBoxTlgWze5KtM/CkvLuONxZeV8/E9EOU8pRKp7KGgnBMIoUo/W61Gnr3NMre/R3RMs0hr8SVfu6NyF3Qb9aOgm94v/n+h4eXM0KSpWiObxjfPzjeEExXWeC1xEBxaXnG77EfOR03dyqh7Jh11WsfP3ERWl0H3nbuhEt0hUfkN3R4NxsrEJs/yHOQm5djLixZgwlRC5+Kvpnv/r/oZCrVNxj2Xt6wC7zZbye/3biQ3cOPOXJXbf2nbgk9TJw6lY7jf5K9AmGyowfZIzOJjkVf29LK1JtFfCnvWA1KG3h6cWHx0T93Hw8A9++0yEEnFJlv6PWnbPzrAUrUAr++h4BsAvjz8pXOebIkaLSwmYIAD5A8Bnp2pe2n9QkJNzA0N0n/z+oOJG/gTzw2i4S/US0IVt7Uva8FGcLeWWRb/Lsdkuc777ZlxUrQ0eDV0axH4qCISGMr794XpVVbD5zc3A34V8sQnqgs3uWcua3Ih6y8GdU8vLYxAMooFVdPuH59b9c5Kur/8FvtpHhyT4+kEzEWopZV1867eNiwA2wT8WUiaKcIouXDv2ijfLUXjQi6saSwVy/K+uJdG6RMw9+9zWLQdrAk788aSALAGTnGFIZBI2rD3ReFxc9+Qge829pd9otc4/nkCNGtGhG5BbNN2jSVzWHBWF0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022115727099003)(261022105027099003)(261021121427099003)(4143699003)(11063799006)(56012099006)(10067099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0GQpqdTuaKYDjHweIJrUVGiRyDrbxQcOYM55GeqgjdtS/aQFW6R/MB4mLroa?=
 =?us-ascii?Q?q7l1+Akp0FdjfBLBkJafu1Q4v3l//iDuPP6Du79hozbMhCxpbioHqJ6VbwBy?=
 =?us-ascii?Q?h/la5BvFeDR4SHwDiDkj4ll6+VZIgJEWn8uGfIedDzkBWJkFtiE9lqwtzyuU?=
 =?us-ascii?Q?5+C0CBAR1dLbRa4zJK1TPM6EkCq7UfGlt6AbBHmM51kjugq7823aIVJAQ7yb?=
 =?us-ascii?Q?oqyr7kIyL+xlk7MOGT+4iXiE1jlDYASSJfJ84FQRXz5tTKo37Y0kMeI65yps?=
 =?us-ascii?Q?wbwvrkL3Ki4eh7DdL7ls8Kt1w9axeVXo0aaDtjYxTMW0O6RGLNNqD/dJWwyt?=
 =?us-ascii?Q?8vcNlHOm2s44NOjQVsI8Gqv8sN+gKO0C94Ern6Lep/4WW4HNHyVBlZ2Zoxvm?=
 =?us-ascii?Q?dlMMmd/HFT6gAQ0wiSj5krOGQVACIwX8SJLBqkXOjjzbEisglEooVqb4relL?=
 =?us-ascii?Q?XJu84l3LJeoiuyGYs7c36Fv2Hf8tEHC1AFHOYmxPkq0uJIHscPm+6xD2bpb/?=
 =?us-ascii?Q?1DXGLugAM8JZfynJQ0joH/qKgW2hAnOIhMbcCUaT5OcvD+XQWsgcrdvpwHvX?=
 =?us-ascii?Q?z/ZgiTN20bYIF7FzpoOzRo4ePgBx2HYrqwdziLptDPRtYzzXKtXZzBUKAa9I?=
 =?us-ascii?Q?f+Tnk4SpNc4PdISRptGr7KufceQObAId7gxD132mBX4lo5UY++hVpSp4wp7s?=
 =?us-ascii?Q?32lmyPtXb4WWAwA5lhVF0nmP8s8qLqIPlIOtrkA7oRaR6r29TSCBuUkhYnaR?=
 =?us-ascii?Q?6vw1KljV9Ks5Cgcsd+YAFpA7Yuhs6Iwscp/DylaDLTuW5OmxzmDPcKjc95KA?=
 =?us-ascii?Q?VmJRnCDDA0Q52z7y9obG/RPkg18sa2nGHccm3YxopzcDPdFJoiBxHEdz4V7G?=
 =?us-ascii?Q?mHG9GPKhmy/QzGD+Czf0eXhRnUIPhcEJtaedlyq+86goXwq0Y6JUGO9f5CIS?=
 =?us-ascii?Q?7turGQTv2XMLMGBXMFaHTElZBE3PTUngu4EFOYN/9GZQN8NnnbqoUDXyIHvq?=
 =?us-ascii?Q?RU/tMFoCwmq3cxSRjcdpR6jfpwxrFHJ2a0qi0MkZ8xcm1irCH2sAip46DlCe?=
 =?us-ascii?Q?g/2twRzExi/5yi3mVOHkuBj5WVLr3rUH5cdG88lmEl/WkzuqCjAfcN2ZJZlE?=
 =?us-ascii?Q?6/w6W7X1848gev3SHhzmQSHtgZ8re1O3N5MpQYske8mYNXKYJz2KxYFvf1EX?=
 =?us-ascii?Q?P33YptKd1615/i/qUUuLKNGIIeKsb8OrxEWROgd320JbIpoPZ9Fndu+S6gcK?=
 =?us-ascii?Q?f9iq7UpIaY4RXAOlQsondiFX/caoJNtvnb6qRzP1bw0SJgyMOq2ONU6Fu43k?=
 =?us-ascii?Q?O7ejcUdtvMpRn2U7E0LM3kP+pG6fVFiyrQsbX9pGYxLMFixzQokFdWEiPJuI?=
 =?us-ascii?Q?D0if+eLX9KnqjFB3uXbdOxjeutDUH8zd9ZkBxy82gVhLjY15+Vj+b7eYKkrv?=
 =?us-ascii?Q?l8Z1hFg7vy+CbhCAnUaZSXG2uEoGzyN6HDMK0hIPWgLjmUfZJixqolSXnCP8?=
 =?us-ascii?Q?yUhBPhDOkDzbqzRE5UCgxHQbRFZX70JyomUiH3g6EMSykbfjrEZanLLAT7v6?=
 =?us-ascii?Q?ZE/FmUb79adBwWPshSdtepX+qOQb2a3O5RPQyXE0YC8LL5kE7kUoYEc3CNrA?=
 =?us-ascii?Q?eCuLnyeqmue7F8+qij/u+EgFBHA8a0mAHrjOpBRX5dK0JDQWT2vAmEv87isX?=
 =?us-ascii?Q?uOQHUqCYi/GnF/abv//t0knlhqpW6zbuGiBMAOym3BXhrHxU?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 33cf5115-a45b-4834-44d4-08df4fe1ebf7
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:33:05.5962
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HflHY/MsG1p7oZIrkCD4H3iURKLjHXsiAbUVzmegwxoMsom9vPfDulUbj/74ZpDH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8253

On Tue, Dec 01, 2026 at 12:57:38PM -0600, Tom Lendacky wrote:
> > I think it should be
> > 
> >  sev-guest attestation driver (this patch)
> >    1: evidence-get(amd-certificates)
> >    2: evidence-get(amd-guest-report)
> >    6: evidence-get(amd-tpm-info)
> > 
> >  amd-guest-ptpm attestation driver:
> >    3: evidence-get(tpm ek)
> >    4: evidence-get(tpm ak)
> >    5: evidence-get(tpm signed quote)
> 
> 3-5 could come from the host/hypervisor, it isn't required to come from
> the guest since this is a pTPM relationship and not vTPM. This could use
> existing host methods (which could include PCR logs as you referenced below).

It really depends on the workflow you are trying to build.

If the VM has no visibility to the pTPM information then the verifier
has to do something to ensure it has an appropriate fresh collection
for the hypervisor, it can't just come inband from the VM's collector.

IMHO that would be really hard to use, and has some security wrinkles
since it is hard to establish lifecycle binding of the pTPM quote to
the actual running VM if the VM itself isn't fetching the quote.

I always imagined the VM would obtain the pTPM's quote as part of its
single evidence collection and the verifier could check it in a single
pass instead of trying to correlate two collection operations.

> > This latter one should mirror how the eventual TPM/attestation adaptor
> > will look.
> 
> Has there been any discussion about how this TPM/attestation adapter will
> look? What is done today for 3-5?

No, just ideas that it would need to come into existance. It is all
standards based and well known so I think we can have confidence in
the few items you'd need

Jason
