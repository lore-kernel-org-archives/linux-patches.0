Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796147595;
	b=0f06uJZVE+BWXYU67KaZ/afg9kxPJcn//4bZlnAXDKtRXUEGYjQll8Xk3XA8roOYyyP7
	 jgHXgirsF3chtcNNmXYEFUQ3SNBHU8Yaqk5t19AxcBdeMQYlRPMMEqjjHgSRKzVdND7hc
	 AX/00Ojv2joE498G23Fb+P6Y8ynYLn+zDm3HGKomEtHSRXX7HN5fJzn3214jE10zbTJlL
	 ZfbVh4r4ANq/bopSQvWiAEBxJpKwTLJGqwlp9uqzaKjLKv71ZJUEnV3p7dRbDh9a6Difj
	 anNfSLwPK4zF3yXibg97UJXdCYJIH0B5oJLEHtydZyDn0Nq5JajR1oTxZ7w0Y+SFp7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147595;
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
	bh=yynYxOV8geog3GAZ//vbekps63PIkt5OedE8xhamruQ=;
	b=v6uvzacx6f31xXT/9lBOKmnSJNlc+HWay6USQ6R5iNfjlsYHiWoizDATFenqtOnx+cLh
	 MnRgoIEuDisbvdW/LzECTlQNWwCYB844I3hgXKrBteWOxe8zhyUEAKRBTVuYjgZ75YHll
	 RVKrAZ0M8bfsd6eL6bP/2q+Z3af5aNwtWKVONZeZRtZpblLnExdIRPnUkVlsr+Y5LK6t+
	 Z0JdwqDU3Ef4BIHr6ISTzn7F0UMidpAPYwflZshTMzqKKYbLCrZs3e2R/EVOGIsAVmE8L
	 jY+x4B0P+XDsLsmnCe90xbU65wcTZ/ZPreOaSh3VPANyWhGavkJKhhBFfw1WqUTIWrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AeIKRaLd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.41
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011041.outbound.protection.outlook.com [40.93.194.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94D6606A31A;
	Tue,  1 Dec 2026 17:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A94D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AeIKRaLd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zKqLVHDsxZUMyFF6KiFpQiFn4y/N0d5r2EqSB7+nTijyeSFZFWJmEUIn4TyHql/I9QD6mG5XKW4J7qOq6ed8ETDyQfaJs4cL6Fx1TKWwzMf0IP1o/aqjYPZbZuRUb+DT6TtUBFmo5gVEgGwGAVNqGgtezopm03o1zr9m4u+CDv37kPpB++EyVhvxVHdAvBkWqqnNIenZCH0P2LdWRaDo0Kpg9nqPV3jXdUeM9k7mdngzK0pUEu0t0B9v7OT69PtRF2FrnjmFfupHeOqToqkJZVeR2Wl6924HWaPNaZhwKyl8raH7c4iy5/QcL1DR0BNP1ZIAxPCxVI69d4Pn7/4GvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yynYxOV8geog3GAZ//vbekps63PIkt5OedE8xhamruQ=;
 b=esFiKuRmaxo3vF3fAQ1i9iVw+4uZK/7IRUavsp3arBdQE+CyB94AgMDjAsBbziiSUGD6GGShfGu/7+1RQINCRTlNE4lCFlwDEKlAlWzvIpXF9mMPunOpRIjkALxtzQvec+CmznHuAmEqZ0kNrTIxg1axnX8v279JYMAJ4fS9SVYUDaAvRj1Lx8ABBea0DOkmabHinzlngD4IwxikvW+T7vk+W0IlGpOd2qFv9XPc1U0L1V5P3TGYYFRG+5zZtVDAj6MGEFXPFNtTweBauBzZn09FSqO5+Qu4t41QikKJyAE/1RDZIlih5+uxY+j4vsGI6R0o5PCC1agW+qFYpBPtEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yynYxOV8geog3GAZ//vbekps63PIkt5OedE8xhamruQ=;
 b=AeIKRaLds6ce3Z2CgaWSwHn9rso+DKL1+XIBIDRcBptyVdmL+SzvD6KcbraCjzlH1s5ef9DzMRqRo3iOUIxmplD9JVyXE0Bu+1q7LvtjVfBveKk8CeHyHOnf3RU3163lQGopJ8/1gclXol7nemOPET8H8hVMcIGJ5Jcy/DKUJTUbYSBD/jCIWX4QNnEOpaSXt7R42gG7G9unNbPGJWDm6L1tGnMd7ABseyt/x0/U+xGhZIDLoIvhj1O83aerwOmJaGFPPmUChmBQXXQtIfnGHjsfkyEDbGFQUViigw6A/BVmyicH/0xV53CWsod+JP6BGdplyUT0pIIsbA9+qOxKhg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by MW4PR12MB6753.namprd12.prod.outlook.com
 (2603:10b6:303:1ec::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 17:53:06 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:53:06 +0000
Date: Tue, 1 Dec 2026 13:53:05 -0400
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
Message-ID: <20261201175305.GI114472@nvidia.com>
References: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <20261201030553.GIaw45kbbzhKzVJ1gr@fat_crate.local>
 <20261201130704.GE114472@nvidia.com>
 <b319c17c-e439-4eb5-a3ba-caef5f7b5c04@amd.com>
 <20261201162018.GF114472@nvidia.com>
 <cf199d40-69c8-4c73-9e6b-26c507b8fe9d@amd.com>
 <20261201171102.GH114472@nvidia.com>
 <0a43b342-fd9f-4f04-8fd7-45e52a4e681d@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0a43b342-fd9f-4f04-8fd7-45e52a4e681d@amd.com>
X-ClientProxiedBy: YT4PR01CA0026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:fe::11) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|MW4PR12MB6753:EE_
X-MS-Office365-Filtering-Correlation-Id: 135724e7-ce4f-4dd7-a5d5-08df4fd3f3f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022115727099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|22082099003|18002099003|4143699003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	MacXJriZ4DW2lcJVWIQiJkjDQeHAwnaRNCbLGrbfYoZio1a/8CD2Ct0h9p4d9Dx9bn+r91VICkOPVa5Wt6sHCWT1608vYUTP4snkOu8sdllUGToTiP4Ul6dy431GObE/8bDbKXA1LEiYTdMsVliJcdSzL2TtTqeLMCOzPhkAgyDLJy2ZIgMI16m6CjQOnr2QefK8yR6SoTMptGDAnbK+cYr4lTyH3c/Kj4gsqKRgpqyX5T2IQ98LsWrwexefw/Bctchr/maM11mKN81621iDa6Jf0D1Z47QW2pfBXRk2+jD7EelF31cViSV9zjf+QenxLWY+R4GHj9qLPz8NOgVSnhTNGAUGh9VmRz0fhRzPcPDm6MSUBfNFRZMoZf19L178H4AgRnA/entDP5xi6krxE0DLWvl4R1ILpVqwGNAgPC1oVTIAbJjr0r2ZwBTl2eWDM12xvOkqcYBiyvUbH5UZcN0ipds1t4KHMCNPbfewkHJfqCc+x6VMZT0VTR2X1WvigrnMkh49Fc6bcjXdumbh4/dF1+fD9fuKROa+7eyKCXZQWBLmaNcNHseTl8jn2wsSndd2qaQER4NbclmBi2xf5waAY3BOXCzPTGpo34ecoe1SVy6wO1CRhL+hSoGolUBIs9FaSPj1myALw7NZtQpKLHhrWrjdfcSqeMA8fmX1Ppo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022115727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?c719cQspi9s0efR0/qWwHQ1r3rpMkWy7AdbGaWgHyvhQiMtM4LfnG1IsJqq+?=
 =?us-ascii?Q?vdp9A7BRyYOhMXBBG/SJSM6yDMaXLIWHkFicZrc/MV5OUEuHuJtQPh610qyj?=
 =?us-ascii?Q?JbBHLUfHR5do4Cu7z49O1Vd8KqwoLMl15uJ5JFf+QHWxj9v+a3ysuMpo6A7U?=
 =?us-ascii?Q?s8GHB7dbPiLh5F1PLuRUpZljjzVSQ9VJiRASh0UVvOOiPDsdfDhUprCJXLKI?=
 =?us-ascii?Q?dSOQF0s7SY/9usbxwTdy3ot9EHtgJJNhlrxDwTWyvfpXt2L4QIdDyX4Z2By+?=
 =?us-ascii?Q?Vnlqm1ioF1s4IGMe/UI+NJulJp8UrrMmZHJStoTVqmUruV8MTL89SSTgjax0?=
 =?us-ascii?Q?GWEc5PghldETK2R6rCVj0511CQrkfyZFjQdFrufkJJUrd559dtyR6lvS2yUM?=
 =?us-ascii?Q?7GvuCs6BOH9C8/ucn7gvbfdYL9wLYba63/l5dSC5KtvPaH0HLG1FfUw4QvK4?=
 =?us-ascii?Q?Googi8HkR3ixX5Rtx2aTPWO3yKCgPA1Q3FFhgX4OMkm/ROXMhANrvFeQPd8o?=
 =?us-ascii?Q?+3uLN10IQ2/uTCCrN6/2AxTHXVIi3XcB2IPD17UvK+yjgXoV29AiKV5hdBRw?=
 =?us-ascii?Q?lDwGam0ImYPAlXM0DRUeU41FFpjaU3HGd7CjdoktxYYtnYKH4v76KuY2dkzU?=
 =?us-ascii?Q?umHPKsdARVmlROtdiNYU+zsIxwOZbJPHTgZau9ym0gdxMAPIU/SiUNOf4VaM?=
 =?us-ascii?Q?GpVStwLECbHO7Pa8nPtpKk5EL+q8DgR9VTfYOA9gZjR1l7e+EUqXCu69KhTZ?=
 =?us-ascii?Q?IyjPbVOOye+EeKzDzUqxYH+Q/1hK+x7mW4+Db80DeSSR/T6Cn8RHdd+jVk+7?=
 =?us-ascii?Q?/LYZXfhy4Lqp6H+WmyQ9ldTyaje+8yfS8Lm7YmwfbNPK3Ea5QWP2CkyglAD4?=
 =?us-ascii?Q?PVvCInp+FP+/C/EWgbSCNjv8ftbcPGDP/Pxv7BAiEiHCSqJAj86ua7lt7O89?=
 =?us-ascii?Q?lbqirUFWnx1mubbUuYvAWl852j6Mnt7F059QfPIiqu4x5oZMccUfbJ0Fwo0J?=
 =?us-ascii?Q?nUl6mKW+ZJ9kzYdNDVZAkSB1KMYWRdGNMVier+/C66v+PFB+Fv6was/XdbXm?=
 =?us-ascii?Q?FcP7tRpnJb6JdJHnv0vijSPXmeC87wxsKVnwuvAImlvemRaNaC2VCeGra+Mt?=
 =?us-ascii?Q?rFf2n9LjyRUsgIFJ4ew9tvzboR/RcOpeRLmWduh2HnUjfh4Vg8YXZ0kK20WS?=
 =?us-ascii?Q?ruBBF924KORqxJ6rTw69TQPacc3FeC9g6B7BR4WfH0o/tomSyU5eQBmIv9Fz?=
 =?us-ascii?Q?otpgNTo2hPiZLBvxpQq9Wl8a40sasa3NJdMI9uzY6yMFoKUp+gxdV/k+AXNE?=
 =?us-ascii?Q?fgYO80MQMU9W25jqXixhw/bZ7YOH8ThVeDMOHyjpwDkRmKUZJw13PMvGnkwP?=
 =?us-ascii?Q?ZREGoWI9WwZuqAbVAsqG7iWXrLuUCLFXRZQn/cTviSy4t+P3NsGd+7yAQaBN?=
 =?us-ascii?Q?IUe0EsDsEL2l6gk5WxwZuXGGQjEVdbAZHiq2j1ZvnSGDVImv0ToIzu0C81Sa?=
 =?us-ascii?Q?C9+JrDtB3k+qOj2KKBWPmNR/qq+1qMXrolvC90sLX7tbWMGGBf6JDBTplkFg?=
 =?us-ascii?Q?HwlTjq1YqpuK1v4Cm2smJ0OFL9AQmdXZSc+5BiuSiftefW5RqYVqPeQqcj5/?=
 =?us-ascii?Q?uf5yzRUimhp5+QojclRoApLPLQW2DErfgbN3Al8Kac++cL7BmqUsFMvI7rLP?=
 =?us-ascii?Q?3Z33ka2mkClafzR8ogxVEN124fZtHEwJhHUVe6G0nN6jKS5Q?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 135724e7-ce4f-4dd7-a5d5-08df4fd3f3f3
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:53:06.0605
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Hnhtx+YMeolx9jif+PlPNqluF3j+osw0ws3VX4Vir2KgNc1JGcmcc8csSc5p/Grs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6753

On Tue, Dec 01, 2026 at 11:33:10AM -0600, Tom Lendacky wrote:
> > eg you could give it a GUID and run it through the GUID mechanism.
> 
> Currently the service_provider is used to route between a direct guest
> request and an SVSM-based guest request, so the same mechanism could be
> used to add a route for the TPM request.

Yeah that seems like a good thing to try to me.

> > What is the use case to share the pTPM's EK to the guest without any
> > further interaction to the pTPM?
> 
> My understanding of it is based on section 3.8 of the SNP 1.59 ABI. Given
> that, having it be part of the current /sys/kernel/config/tsm/report/
> seems to make sense.

That section is pretty clear and is more like what I imagined:

    The relying party receives the following objects:
    * SEV attestation key certificate chain
    * Guest attestation report
    * TPM EK certificate chain
    * TPM attestation key (AK) blob
    * TPM quote
    * TPM binding object (TPM_INFO structure. See Table

So tell me where they all come out of the uapi on the guest?

I think it should be

 sev-guest attestation driver (this patch)
   1: evidence-get(amd-certificates)
   2: evidence-get(amd-guest-report)
   6: evidence-get(amd-tpm-info)

 amd-guest-ptpm attestation driver:
   3: evidence-get(tpm ek)
   4: evidence-get(tpm ak)
   5: evidence-get(tpm signed quote)

This latter one should mirror how the eventual TPM/attestation adaptor
will look.

Alternatively you skip #6 as part of the uAPI and instead kernel
ensures #3 is authentic internally then userspace trusts it. Most of
our guest/host tamper preventions are kept invisible to userspace.

I also think this is perhaps incomplete as a TPM quote without any of
the PCR logs is of highly questionable utility.

In any case don't half implement a feature, you need to show how all
of this works together, including the host to guest API for items 3-5.

I think you will have a much easier time to build it on top of Jiri's
new uapi than trying to squeeze all of this into tsm_report. I'm not
that excited about new creative tsm_report users at this point...

And all of section 3.8 is unambiguously attestation related..

Jason
