Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142651;
	b=qsAwJHCsYQ0AT/jGPk4uZ2I5npGtkz4aMFdpwhuudOmSN1qRbvA1/VpxZIB8yJiMvP9l
	 KM1PofuIFKufmcD3jDaE3KTvLEE7783GobuE4/3rCFbcQq1b9zICum0GPaEO/m29QSbvS
	 HlVcfTNRTi2udrK0TYyLnpORTwFPrltpgib0AYuUzwUMx1hhNPrq982JQy9ziffAI3vIo
	 LIwMungQ9VCgDTX0B5vdxRhg2I4w2Bx+dcbMudan5X+j3EeXcBtbx0V5G19wzofE9H6kv
	 I6/aXEP7JLhurcdbLTk2bGicK9qbHISQtUVEexpmT29ZCVf8GEw7XeaE39lft/cML/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142651;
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
	bh=FZBcVZ7fg/1GpWwjKg/vwbwEx/mtiTSzf9b0uBCI37k=;
	b=fNKPQEfVMIcsv7Kmw4Gmn3saicwuMvbGOLd84kbDfLIoP5/K55kX3w4GzvkTnmhkjPyU
	 0/gREbfgMog1Idtkvz4lnSHan1G1Hg2bzYW3mb4Za93WuE2rdz6eJrJaBSbUi3UlUxEBl
	 k3G/h8IAIRzaWuFsRgXGeWticAwstbFKP9jEtJLLdIjRakDXIWfR3eeHWcjsOPyxFNQRt
	 utxPB3wrHuLQ8/B/OwRswyQLAC0IYwxjcB76FuF/1lkWutJKPL0nlQlK3/pbrkvUg4RCR
	 NK0u9rEO5EgeN76P/OUP98Qq1QCQ0FZMxtqXbEEMYu3k1K5Rm224YckoOGnlB19lPag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DNsEKpXw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.40
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012040.outbound.protection.outlook.com [52.101.43.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0F6606A322;
	Tue,  1 Dec 2026 16:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C0F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DNsEKpXw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xYJo6hMb4znhH/zmiJ/k1jcslCm4WgwAtL++LMdXCd5liCU/n4nDIXSmeWr3UBJqmJuFFWlERSvK451vHpQnaDgnfzySG08b2BpPtGjB8oaCxFW0QanWdvzjYhyZL/KR+g6ouELkqY/NJJGtjm/l6q7tEB46mvrBD9FyaKpBqsjCYDyl6zHkRi1XSd3rL7a0Vz/3D4RyKv/KmtTveKgNSbg0V+kxlHIM0NJIk2wW6/584D4S6RTFf2szvT8sLchDYdbCqN/pztdi2fE8oZ9Hq2SLR+gwYAoZFVq7Vzb1IwVdvQ6T/O/w4P0/Z/+CB076OnmmR7RAb0LBFrhbvqiZVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FZBcVZ7fg/1GpWwjKg/vwbwEx/mtiTSzf9b0uBCI37k=;
 b=pdbHgYCjClwyZfmK6R8/z1btBBLEOAxxmdXBoJn+FGlI78Hdx83Bky0CyDmeIg2SYEA0WUfbjBTqSbQXoYKUamTBSU2WaybysLgDjB8AUr7sPNMIO9k2F9ArOiVdo3LuM9H9ig0pSa037QgG19FkOylFBFVt1agfBLbdUmn+sdWlH3MOtxgImHQg9rDhAtc2jP9Uv+CPQI1uWzhluWL6QZ8JWJlB5B0xd6DpGF5jwo4K6AQMGfzexlhh64ZU4hGo0UYETUIl/V6OfJaSGs4QAiMHeUDky0Tdurc5PhH7/gS/uY9RKbr2CRpq+Y1sNHKUu7OP17O9woy9OAOGvaC62w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FZBcVZ7fg/1GpWwjKg/vwbwEx/mtiTSzf9b0uBCI37k=;
 b=DNsEKpXwtfJ9XObN9H0/WORB1ii4OLUA9uYbGQGzZRmjEf0rJ2cZyLPBQLNYWewZpivu4s7vH0Zeh54i+Ew+aSQMNwOLMBuMBIav02xP/suQ6CQEC1/gp4OuszS6Q98U8jUHtNLQOSpn7d9LxSdCFPnj4AtFupHVExLBWjEI+TDlpuNQyFGjbaCFAcYLx9qQR2jLvLLcPQsaE7+lohoY1A6SWs+9HSXuUtx4UzayaAlEtJsrElMlO87/ZCUZ0vZJH47u4fIm5oqerndkzCDJCkjfzaixbmqS8dsLT+XO2iZt2ML9z0rXfD5Yl4l7nJBsaWIY7cZIq5V1vz3VxYTQ8g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS7PR12MB6239.namprd12.prod.outlook.com
 (2603:10b6:8:95::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:30:40 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 16:30:40 +0000
Date: Tue, 1 Dec 2026 12:30:39 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Dave Jiang <dave.jiang@intel.com>
Cc: Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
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
	Jiri Pirko <jiri@resnulli.us>, patches@lists.linux.dev,
	Yeoreum Yun <yeoreum.yun@arm.com>
Subject: Re: [PATCH tsm 3/4] attestation: Move Intel TDX Guest tsm_report and
 mr driver
Message-ID: <20261201163039.GG114472@nvidia.com>
References: <3-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <7187409e-becb-4a94-a669-29c39ecd7343@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7187409e-becb-4a94-a669-29c39ecd7343@intel.com>
X-ClientProxiedBy: YT4PR01CA0109.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d7::29) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS7PR12MB6239:EE_
X-MS-Office365-Filtering-Correlation-Id: a5ed8879-dfeb-4b75-0950-08df4fc87021
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|22082099003|18002099003|6133799003|261009223027099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|11063799006|5023799004|4143699003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	Y9aE58Vb3rOAhp8Tp5seKZc4Fj5+uqHx7pfzXRoIZR9SVvJSi0MKUQXitAhLzhzTpTrBSkcCiqWtQv5R17TmI8WG1auD7fL6qs9DMoMlpmvL7F9f7XZBoPPRI5BwFhzbpDySH9NJN54B/I3uHUdkDu78fmH0Pf5Cc6ko3LfpSGA4S9TBTZ4lSN0eVTY0mW+T46qY/KXmJ5hzZVRZaP1vpi0mwQj5DO8i7t6Lz3xunP+zM+KNrIg8sxQ5R7TouBLbOVBT5Pmt9iLAhaEkBC2IbLkFlTKZ1fGMj87C0X58YefJ0045r7fJ23pk4e7tOGbTLuA6KwrPIz+mx7icr5HTTImdUFNEiSW4izOd4Cln/2edrlEEqBUM83j5L3n5o3iUB+WNTZpP5/j6ItBCEXOx/ZbGYobt0IqpHkN2NtveETqIY6J6yaA4XePV+Xsw7XwsN+p7wzfQ6pCNWhtkMzKkg3zu8H4yiPqFZWMVTizELaURLBj6SCTItfFQqeuOwl5IUDY/wphLmx0l0ussG/Hemeoo4JDlmTvGUQR/7UzndlRNUj5QJpPHXm5pYQlXpafTOMHn3yoeRRpgc25AsDBvftyetfLy4T9/j9qdHjd8oiGD5KM6y5UuA++zPVvuukglfNWcmj7h2xRwm1sWaITUEpgATunQPSVi+0yYeHILYHA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(22082099003)(18002099003)(6133799003)(261009223027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(11063799006)(5023799004)(4143699003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hVkd3N8JaQIN+UmJVevNCTKYVFoiCOW0JwvXbizkuPhYblzKiSfuIO/u4q7W?=
 =?us-ascii?Q?GG4/eTPVNGpuEIONfFFoTfL92RdJA1Eg67t4/58xKi/q0SVT2R320rRREtlN?=
 =?us-ascii?Q?wG38afpGnOT3XnliqhRp0xLoS7/Xt+2LshdCRqWlzjtSfxZqVpz447LurtbA?=
 =?us-ascii?Q?4o6k6+PH5sYfu8+RZA0CrIb47eAs5shkGlz/4uwlFIRWQDq1QSEDdYPRMcsh?=
 =?us-ascii?Q?czX51KiUrRyiR2xw+Sbt7ZT9msh+QFRh+GwGqUZaDRPwdBJEQAedRpbnJh20?=
 =?us-ascii?Q?qyHYfPbh5ve3zHMUJWx5q5kKwLg3BNSfYo4+Fjtf93hCf2o3Hk69Kw7IXKlW?=
 =?us-ascii?Q?q1t+NBJa2zQVWPt4OAbLLW6nmapnyWkNgG5KRr8jdBKzZOJU4sxZ3PN0eza7?=
 =?us-ascii?Q?j4lUVCTP4RAuXQQazqvewgVVtgAUok/LcVaEuXuUTI2lq0k22iOZ2624Wo3I?=
 =?us-ascii?Q?mntDQGMJypSsfCAAAJOviIZeMhbB5R+9XHWp3Sfmoq0MkguuTQaBVZfJqbrR?=
 =?us-ascii?Q?7MZJ6QX6xf89zW5kxLVEdo6s1iK0NYFUzglO9APgnRCnY1cGTbi1UWWayUvX?=
 =?us-ascii?Q?y0Nb3Y9p8WUjg/nEuFAjkbqY4u8KrslmIOnJAKNMNGf+Xu0eHzVXbIkAC98V?=
 =?us-ascii?Q?DY9aUnM8avh9zFsgli+ygfBdOrT8YKBjmpRBzf7A/LzABb3jEmGLirOKr0Zo?=
 =?us-ascii?Q?OW+OQ4uRGgdZq3YfCBkTMJPzdcUtoLDXNeUzB0eZPC7xG+4F0J3JK2gFCqJi?=
 =?us-ascii?Q?/IJrpNBGpEo1fZhcKhk1cMNFtju9GvabgPdmg+LVxnphrLocvcBRU6girVyj?=
 =?us-ascii?Q?0vp2A9QAXroA+JIPyCOHNx17IOSVXeTJh7htRjYKwbRUWJgWIriQxZDRwmOg?=
 =?us-ascii?Q?TRQ7CZScbWuGw2yHwrsmpWw3U6T9qpp88VcecrEjgq6uaaZHzR5cgQii5Ktc?=
 =?us-ascii?Q?G4tini68XyLhxu/MjuLj+Os3uEDHYsU7huvHRaxLqgYfW8jpXO9giPP8+rea?=
 =?us-ascii?Q?qg3fMWLEynlmAHfmFk3Q/i/UtVxLsQZKmvCuFCSYBtxK7Gpiq44tskJvZ16p?=
 =?us-ascii?Q?XuFrZvGx1zK0r/WGn3lwQjtizCRe0uywg1er8lXwVi9qJ0q3vwuvTb5Vcm3o?=
 =?us-ascii?Q?Vg5sZ/0y0pJuBeXbIWK/InigkCvcqsTGXIF7bvNLYp/Yf9xPQs2LdDp57oat?=
 =?us-ascii?Q?AKgH5Ud3SR4DYNJ3oBm3MRgAf0Y+MOAPpLCtftbmROzazpSvKqNOt+7Pa/wY?=
 =?us-ascii?Q?whnZKYloN+lQYWIpmhgyw6Ks5JMYmxoy43OEmVMgtuslWnQSeiMleMu5u8TI?=
 =?us-ascii?Q?XurEjDMMOg0q8432UDvXquC7+M8tho5U6d/kmtO7SXCb7UtkBCdGCYxXcBcJ?=
 =?us-ascii?Q?StofGKbRJaSKzijkUhZ8IvMwdZ2H8IQlL8Il04U2wXQnXw9vsf9zFi3QIihg?=
 =?us-ascii?Q?MfpRODp/GQBSYNSVhNfswh0y7mXdlb5McBuJDx6r5f4Ulp1k1vlRvz//1lCw?=
 =?us-ascii?Q?mHtMmkjPIoVcnUqF0APb1X9ABtxtdVDdskhbSZqSAl/qc84kVyJNE++u88JZ?=
 =?us-ascii?Q?jATCenyhpwqaT95s85QEXIPzo5RJdCI6+rLOIkrbfE/90WvR+JOgNK977Rkj?=
 =?us-ascii?Q?c29kvzcMb/OW+SZnbTZ+6et7rGqvqdZCQqFPM0tLhn4WFXqBqPyQwORi6SsP?=
 =?us-ascii?Q?DO1sVEzDWYdsPhip9mp5WGmJfne91W0FbvCXwm1phS/TiASL?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5ed8879-dfeb-4b75-0950-08df4fc87021
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:30:40.4215
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eXWkWy/WfShew/AwOhcOVqGCoyQXztPdycNXz5bMp6bLMLwgTxNOIDoDf6IgqIHM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6239

On Tue, Dec 01, 2026 at 09:19:47AM -0700, Dave Jiang wrote:
> > +# SPDX-License-Identifier: GPL-2.0-only
> > +config ATTESTATION_INTEL_TDX_GUEST
> > +	tristate "Intel TDX Guest Attestation Driver"
> > +	depends on INTEL_TDX_GUEST
> > +	help
> > +	  Driver for the TDX guest signed quote from the Root of Trust inside
> > +	  the TDX module for confidential VMs. The quote includes 4 measurement
> > +	  registers.
> 
> Unlike the RMM and the PSP, the TDX module doesn't sign anything. It
> produces the TD report, and the TD Quoting Enclave (QE) on the host
> signs it into a quote, which the guest gets through the GetQuote
> hypercall. See the Attestation section of
> Documentation/arch/x86/tdx.rst.

Yeah, but from this perspective these complications are all invisible
and hidden in the driver. It doesn't matter that there is the
complicated dance, at the end of the day TDX module is fully in
control of the data that is signed by the platform. That is no
different from any other CC VM ROT.

> Also looking at tsm_mrs[], it looks to expose 8 measurement registers.

I was only thinking of the mutable ones as measurement registers, but
right, the non-mutable ones are there too. ARM also has non-mutable
ones.

> How about something like this?
> 
> 	  Driver for TDX guest attestation. The TDX module produces a TD
> 	  report, and the host's TD Quoting Enclave signs it into a quote
> 	  through the GetQuote hypercall. The report carries MRTD,
> 	  RTMR0-RTMR3, MRCONFIGID, MROWNER and MROWNERCONFIG.

Can we simplify the first part: "The TDX module produces evidence
signed by the platform" ?

To keep the language in line with the proposed uAPI?

Thanks,
Jason
