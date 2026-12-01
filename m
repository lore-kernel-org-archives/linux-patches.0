Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796086352;
	b=zYthWxKokueh974PNSmAOtSCnXaiSjKAG8yUlpAqQ8ZXhbS1pca+K6Imp5dXlTNmc8Ne
	 FF+EFR3y3rc/wFciWvnolRx75ojCr1z65EtLgmt1y/cX5XvlP8zgZjCteOJjcWaX3eZ14
	 MHsTrdxTh1BKHkITW/4WEKQQCIUncPpcAK8SZUB25ChnwE+R/ZuxvvtuR9Ozke4+aJQ6g
	 BApPv69OE09SHsVIX/gCjGbLrliavVKAZWjlIX05nArGVkQZ6mCe1i+b4KbWN6yJRsn49
	 0nUiGxHeVChNicVb5mIZUG84iwie7wfaoC9TCNrtzeaXUalMb4wXFIXfTTBEMnWZSFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086352;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=xfuFBibYTZQoz8ZWtTFi+9YJaoyXh4OE02TLATT/p0A=;
	b=JFA5Pe3fRMx0DvieOP9py5k1NZP91dhVKOK1aXVXVMc4NX+cso8GtnruW5lncjG4IczG
	 YgdK4789qCc7loeVL/PW55qCjpSXE5F5eHYuSiC3x6IMua+sjMKh4D7MXO5uaiA8MZ1U6
	 g+KIuVcWzeGoGBuhXHVsruGDHSTLjoFZz19Y+TquOqHK26nqk3TqMHVROPpSRmQsO8qMh
	 G6DqowbJ4eW+vzdW4RopHB6n1FZhk4UclK4zQgIUY5ICvEcbHbxaAt7Ji3NZ7S9WBdw9W
	 Wl04IbyuQS7SkXAONMXDWHZ2S9JjhirUi7Kwk4iUlismGhyHEc6LKLWHMKRslhEangg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HuhDnlxX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.27
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010027.outbound.protection.outlook.com [52.101.85.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74599606A32E;
	Tue,  1 Dec 2026 00:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74599606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HuhDnlxX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FXfApdlBEtxs5fnmnwIVIXPZjE5qOwUzNZPrwnGK0JvL2oZ33OrUQKelb4RHuJesyLxXkv94iLbKbAtCVIvdC0d1kfvz09ptfPr5rLl/ZUUC3huGuhEItBtCFyn7PZPBjmWEGN5Pg/0UdMoxWE1YBxzjzw9x7eBoqC9pkIAhsCK2wToKwCOstskwYwRxvdjk6NatoDhyNRAvUJcVlNfBCmz8+9vP3eWdgBvIyOz6l9/R0vfMz6fCeD7wtGEK1BmBd1Yz23lw3OpnXffvLh6jA+rXDyehhOZr3W3fGvvo7ROfYCAerFCVBIgGmz+OPGOIdtTYPlj/KaWx7xm145aeDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xfuFBibYTZQoz8ZWtTFi+9YJaoyXh4OE02TLATT/p0A=;
 b=rNs8dW5lkZ5bIhrlg/6OX8WgENHUfIhO+jLR0dPDHVcxdnXmIDKJA5twIj999YfqGDaJvJq6s534mSb8NB5JCtP1FLkrYGl4+eEsxbWFIgAkFEUpTMdJc/8zReFdiVRPbaz5vDyws6F0JOLiNTNNuQ2XV/+3uZkmTF9vem9+rIFBsbeEw2llDUHUlNNBq5InH26v+KawNH8mEmdHE5KXQsYCee9MOOBYdo+7LH0YowFsrzj8G8/TTaily7PPwFnOM6UyTSueR1AHCnzpWB1Vp42tLd9p4kImJo6G0bxZbj+4XtD1RshS9ZNkyPWZyomzIhgpPhtAWIkGAfU3mOohIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xfuFBibYTZQoz8ZWtTFi+9YJaoyXh4OE02TLATT/p0A=;
 b=HuhDnlxXNyUBVjWqx4UYJzRQTOCeDEEZFJ+PAWPo+gLdlQmkOlfmcc6/dj0Dzci2YVGLNP/VV9LuW09yuAwQUNO5XF63wq0ycNakRVi3ERVPsSiAT60gFcC9ckKcZu5TNPX2yn0c1t9v31E7zN5jyn06zrIuRsl56uOUHGOmbqsewKSWWz/QChPpeCNkkn3wEMWrcM7brNBAODn52uhAPZ4dveYIpnQqc84Lebkbxie1qeJRV0S8z8bBq20nLYLOU5sYzvGq98iV50Ku4HG9R59s7xAz6OmhBnppxtX+oJUsYxNFR7ZCcWj7W3ew3RpEmuGKANeeEovTFdpm5QkxPg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by IA0PR12MB8648.namprd12.prod.outlook.com
 (2603:10b6:208:486::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 00:52:26 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 00:52:25 +0000
From: Jason Gunthorpe <jgg@nvidia.com>
To: Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	kvm@vger.kernel.org,
	linux-coco@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Lukas Wunner <lukas@wunner.de>,
	Ingo Molnar <mingo@redhat.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>,
	x86@kernel.org
Cc: Jiri Pirko <jiri@resnulli.us>,
	patches@lists.linux.dev,
	Yeoreum Yun <yeoreum.yun@arm.com>
Subject: [PATCH tsm 2/4] attestation: Move the ARM Realm Token tsm_report driver
Date: Mon, 30 Nov 2026 20:52:22 -0400
Message-ID: <2-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
In-Reply-To: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: YT3PR01CA0141.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:83::34) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|IA0PR12MB8648:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ef5289a-2a3c-46f5-5269-08df4f455dee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|11063799006|6133799003|261009223027099003|22082099003|18002099003|921020|10067099003|56012099006|261028144727099003|261102123227099003|261026130827099003|261022113327099003|261022105027099003|261026140227099003|261022115727099003|261022075727099003|261026121527099003|261021135927099003|261021130227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	avn5N15CfuC3RXFkwY8L3QfrFbIovP+funWMBU4xQKCRemDfzxTVPpO6t2Owpfp7tWJ5j7zp5X8VY+CSS0G+y+UmCGDm68tE0d9OBWZWaqliajg7fgHgEAaCIul76dk3xxRsOJTWNMTbho79zzssg0akSSfxRdxXhRWKt0Hw3rU27HyqjPbpjpMHSB06ftz8EINzdlmtYwnmxxwFl1+jlIDSqGXwEWbYtGtkarEfpawzPGlCkgEmi2bUEx7FQTpgCEflO0sEVQSYlusUd4gmgIQbDV04AHQ2vfgHjzbdPuRisg7PYxrecF/HniSDwfSNgFP2qxHt9H2cBNfdeRELwXS3sT6rl8OOEmfTA4uGMNGvin5zlVFy57ZqSi1nRwDDtBmGXGkxjqSXY0BvUTawQx0aAd0MtUebNptRXc5jl5EXw88z+J+VQLJvTyeh+e+Qn+OL2Rql1J26r8+zi7fXo9j9Dw6ISqmB505yVHAZnsfkiz+k8xINPzxm/wr7xDsgBCkQgdUvpML9XoBX4sS0PZ3lCQhxY6zLoTtKfuHlMy6tg6axWpf6NVoROoKf1FzA8DwieJzpHSGO0fkdetPG8/H1x9Cz1fivbBRNnK2s6ydqTB8B5qB7Ue3SiixAtQJNJ8siLAo7N6yI2gNgNho4ptbMxbOg+9aodYk5nohItJeM2s360cJrPtm1PDQrrRN3KG/8w4MRzCcFXG53NiOg7A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026130827099003)(261022113327099003)(261022105027099003)(261026140227099003)(261022115727099003)(261022075727099003)(261026121527099003)(261021135927099003)(261021130227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?38izGJEwmuQEJYcr5eSBncRBlLEcRVb0rulS0pzvFGwz6kBVC8DFrWXvDrSt?=
 =?us-ascii?Q?KRRiXCa3nSJrcmGRnhyY5+or9QsPM5miTiaU6S+w7NvzMp1CyYytIHHhF5yk?=
 =?us-ascii?Q?a/e6P9J12UMABBsUR1U6tsEsjyQkbsHCB0YGJV44K0MDEGgb6VJnRYcelJW7?=
 =?us-ascii?Q?S8Is4qyi7LA5Yu7C4EzDeDSk2j8kiNRqxZUHSOmcMsPprkDafqo41H9XPNL9?=
 =?us-ascii?Q?vZ/VJr+Kw/5iuatRrfsu+NChAeMUo808E+gJ+SgiUV8e8bG1oVulCHMc7Hz9?=
 =?us-ascii?Q?JsRSBGS9PK/WNphXZ2ORoDwdQk7lnB4hsoexjAgHpPnptNWA3aZIC9PIFwrf?=
 =?us-ascii?Q?UhqHK4tL84h007+32/XPM3oaryy16hchEHEtqDfmL3N7QlqPMlwv+4yRe67A?=
 =?us-ascii?Q?IJJ3otUX3ivCxgj+d4SXM5ysYAYBum+8gDVV7sfesChbaNXq+P5CtfuEmD/M?=
 =?us-ascii?Q?xEBaV45L9cGNyjI0nj0GH8Gi7jfNUMMbvj0mxxd4tvQcSJuS8VJFcuT2YVUP?=
 =?us-ascii?Q?Nb8KA5G0bKmTyILlgX4/a0ocCsWcjq7xjHsnZ8mEi6IUjMc4HFqwQM9EC5lH?=
 =?us-ascii?Q?CHgm8S9TgIpJuB/DLVq15UeqDcreR2cc/FfIrc9Y5s3n2sfJBfNphiZyBxG4?=
 =?us-ascii?Q?JR2RtgVlEBrsXZDHenz6uZAqULvRchOl2GcLofI+RWkX5XQ/I2JnbpRLtsWn?=
 =?us-ascii?Q?wbipzGhPUgF4/XkM1h8ZmVIFG0Dh+nQHfgTqbbtp3H0pkgZJF/tBqhyWWgdM?=
 =?us-ascii?Q?PArAToXiadUP1Jx32du9Oqgqh4tzzgD3JFtg6AyhqSD5KMn4cFkKh9EoohYY?=
 =?us-ascii?Q?KQVVPG4LjEcsj84/ur577MNDEjywp1lvi+jod/zpVo1Rau7DnV0o4rZ1oidj?=
 =?us-ascii?Q?pVIQJDbxqwuit3EtI3NJOn6AnTK/LXGNerNiyZtesQ/iTcCWCbi1hTTA/i/N?=
 =?us-ascii?Q?3XGqdwSzqTwTlkf9muGPz0GlnAopZvoyeuzSlJKM0z9zBext1gZWacq6rnKa?=
 =?us-ascii?Q?qoXmYhgYYfiVBfIeAmEoY1ODOFEOK6daNundg8HMQy5Y6sowzfWuttC7qUhS?=
 =?us-ascii?Q?VHHI7/rrOoNWBZ9uw/hi8P7tGLCQ2fuJs0G1e0ZgNZd8TaH35BMdGr+HToWn?=
 =?us-ascii?Q?45zgbh/uiN9OaQAOLGAMX2mAqNd8R005uPzL1qnuUO5NIS0y1aWt1hXpMjQA?=
 =?us-ascii?Q?Bvo8wDyrPiGi+rpv3yTEuPREX+fMfr1lWzt74m8M1d/34jB96TCqN3bxDbTm?=
 =?us-ascii?Q?XU7noEpzJUXDQt4PwlaM5ZNCCxOp5VR38CU7Vc/vOkMPkciA5dvoiqLZKOnE?=
 =?us-ascii?Q?vrJSOhYGRC5AE8XCKykbMD+AjgnYiqGg8v9pjutOSPUxv2IZFNn+vGefY0ho?=
 =?us-ascii?Q?iHLFJzOQf03NCL5DV9m4vF/XfWUCOeFNmhBOzxLMbG0y7XIoJQsCJ/S+OoY0?=
 =?us-ascii?Q?2N67KpNYC26QfnpT5HcZIoMO9X5h76txOe3zbcjnCPrRC6dhlKrvyfsZFlcv?=
 =?us-ascii?Q?C51A717iqN8ZtWbazWDUt5Ad5qPd3w/XRgyAOaTZfb52GIj9I1RfV81gEOMQ?=
 =?us-ascii?Q?dbd+Ke2tkiHRnf0YOXimvV3bjn/UkNM1sIc+6O2FlTcQslyi0A2Nj4s/g+gd?=
 =?us-ascii?Q?csTosp5wKrNQkQWsTvm6TspfDADkuPKPWvlBis0GRz7X5QZhZ3SK9WBj+rGm?=
 =?us-ascii?Q?d1xMxlgObAesdPzgO105aaznb8CtStIcQM/Xq3f+rUyEXBxkn8wE5rHH6jN3?=
 =?us-ascii?Q?OHEJRl2y4Q=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ef5289a-2a3c-46f5-5269-08df4f455dee
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 00:52:25.8160
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d6KHyoMPwqdjYjyMMVWXXKddqqMuqAwMeX6t/vVit+1LItFa4OTcd/0X/p2ZPZea
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8648

drivers/virt/coco/arm-cca-guest/main.c is a bit broadly named, but it is
the driver for the Root of Trust inside the RMM, which the guest accesses
only through RSI calls.

This is commonly called the "Realm Token". It also has 4 measurement
registers, but there is no driver for them in Linux yet.

Move it into drivers/attestation/arm/cca-guest.c.

The simple rename takes the arm_smccc_driver for SMC_RSI_ABI_VERSION along
with it. This isn't going to work long term, but Yeoreum has some good
ideas on how to split multi-function SMCCC interfaces into
subsystem-specific drivers that will solve this.

Cc: Yeoreum Yun <yeoreum.yun@arm.com>
Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>
---
 MAINTAINERS                                          |  1 -
 drivers/attestation/Kconfig                          |  4 ++++
 drivers/attestation/Makefile                         |  2 ++
 drivers/attestation/arm/Kconfig                      | 12 ++++++++++++
 drivers/attestation/arm/Makefile                     |  4 ++++
 .../main.c => attestation/arm/cca-guest.c}           |  2 +-
 drivers/virt/coco/Kconfig                            |  2 --
 drivers/virt/coco/Makefile                           |  1 -
 drivers/virt/coco/arm-cca-guest/Kconfig              | 11 -----------
 drivers/virt/coco/arm-cca-guest/Makefile             |  4 ----
 10 files changed, 23 insertions(+), 20 deletions(-)
 create mode 100644 drivers/attestation/arm/Kconfig
 create mode 100644 drivers/attestation/arm/Makefile
 rename drivers/{virt/coco/arm-cca-guest/main.c => attestation/arm/cca-guest.c} (99%)
 delete mode 100644 drivers/virt/coco/arm-cca-guest/Kconfig
 delete mode 100644 drivers/virt/coco/arm-cca-guest/Makefile

diff --git a/MAINTAINERS b/MAINTAINERS
index 841e21afde3d82..e1bffcecea65cd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4041,7 +4041,6 @@ F:	Documentation/ABI/testing/sysfs-firmware-cca
 F:	Documentation/arch/arm64/
 F:	arch/arm64/
 F:	drivers/firmware/arm_rmm/
-F:	drivers/virt/coco/arm-cca-guest/
 F:	drivers/virt/coco/pkvm-guest/
 F:	include/linux/arm-rmi-cmds.h
 F:	include/linux/arm-rsi-cmds.h
diff --git a/drivers/attestation/Kconfig b/drivers/attestation/Kconfig
index 86672fa9477b20..c71b6e1e5a501e 100644
--- a/drivers/attestation/Kconfig
+++ b/drivers/attestation/Kconfig
@@ -15,3 +15,7 @@ menuconfig ATTESTATION
 	  uAPIs to get the information out to userspace.
 
 	  If you are unsure, say N.
+
+if ATTESTATION
+source "drivers/attestation/arm/Kconfig"
+endif # ATTESTATION
diff --git a/drivers/attestation/Makefile b/drivers/attestation/Makefile
index 3f89f690089e8e..c48d12d31c6579 100644
--- a/drivers/attestation/Makefile
+++ b/drivers/attestation/Makefile
@@ -3,3 +3,5 @@ attestation-y := \
 	tsm-mr.o \
 	tsm-report.o
 obj-$(CONFIG_ATTESTATION) += attestation.o
+
+obj-$(CONFIG_ATTESTATION_ARM_CCA_GUEST) += arm/
diff --git a/drivers/attestation/arm/Kconfig b/drivers/attestation/arm/Kconfig
new file mode 100644
index 00000000000000..8c54374930b751
--- /dev/null
+++ b/drivers/attestation/arm/Kconfig
@@ -0,0 +1,12 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config ATTESTATION_ARM_CCA_GUEST
+	tristate "Arm CCA Realm Token Attestation Driver"
+	depends on ARM_RMM_RSI
+	depends on HAVE_ARM_SMCCC_DISCOVERY
+	help
+	  Driver for the Realm Token provided by the Root of Trust inside
+	  the Realm Management Monitor (RMM) through an RSI.
+
+	  Reports are available in user-created directories under
+	  /sys/kernel/config/tsm/report/ with provider "arm_cca_guest".
+	  This driver does not expose TSM measurement registers.
diff --git a/drivers/attestation/arm/Makefile b/drivers/attestation/arm/Makefile
new file mode 100644
index 00000000000000..cf39145ac103f1
--- /dev/null
+++ b/drivers/attestation/arm/Makefile
@@ -0,0 +1,4 @@
+# SPDX-License-Identifier: GPL-2.0-only
+attestation_arm_cca_guest-y := cca-guest.o
+
+obj-$(CONFIG_ATTESTATION_ARM_CCA_GUEST) += attestation_arm_cca_guest.o
diff --git a/drivers/virt/coco/arm-cca-guest/main.c b/drivers/attestation/arm/cca-guest.c
similarity index 99%
rename from drivers/virt/coco/arm-cca-guest/main.c
rename to drivers/attestation/arm/cca-guest.c
index f97f593da6e3d3..dfebaf36d05cea 100644
--- a/drivers/virt/coco/arm-cca-guest/main.c
+++ b/drivers/attestation/arm/cca-guest.c
@@ -158,7 +158,7 @@ static int arm_cca_report_new(struct tsm_report *report, void *data)
 }
 
 static const struct tsm_report_ops arm_cca_tsm_report_ops = {
-	.name = KBUILD_MODNAME,
+	.name = "arm_cca_guest",
 	.report_new = arm_cca_report_new,
 };
 
diff --git a/drivers/virt/coco/Kconfig b/drivers/virt/coco/Kconfig
index b8960a9e27df61..cc5fa179f2e850 100644
--- a/drivers/virt/coco/Kconfig
+++ b/drivers/virt/coco/Kconfig
@@ -11,8 +11,6 @@ source "drivers/virt/coco/pkvm-guest/Kconfig"
 source "drivers/virt/coco/sev-guest/Kconfig"
 
 source "drivers/virt/coco/tdx-guest/Kconfig"
-
-source "drivers/virt/coco/arm-cca-guest/Kconfig"
 endif
 
 source "drivers/virt/coco/tdx-host/Kconfig"
diff --git a/drivers/virt/coco/Makefile b/drivers/virt/coco/Makefile
index 0dcad65fdc376e..acda2e49d5e173 100644
--- a/drivers/virt/coco/Makefile
+++ b/drivers/virt/coco/Makefile
@@ -7,5 +7,4 @@ obj-$(CONFIG_ARM_PKVM_GUEST)	+= pkvm-guest/
 obj-$(CONFIG_SEV_GUEST)		+= sev-guest/
 obj-$(CONFIG_INTEL_TDX_GUEST)	+= tdx-guest/
 obj-$(CONFIG_INTEL_TDX_HOST)	+= tdx-host/
-obj-$(CONFIG_ARM_CCA_GUEST)	+= arm-cca-guest/
 obj-$(CONFIG_TSM) 		+= tsm-core.o
diff --git a/drivers/virt/coco/arm-cca-guest/Kconfig b/drivers/virt/coco/arm-cca-guest/Kconfig
deleted file mode 100644
index cfd6e3d9730092..00000000000000
--- a/drivers/virt/coco/arm-cca-guest/Kconfig
+++ /dev/null
@@ -1,11 +0,0 @@
-config ARM_CCA_GUEST
-	tristate "Arm CCA Guest driver"
-	depends on ARM_RMM_RSI
-	depends on HAVE_ARM_SMCCC_DISCOVERY
-	depends on ATTESTATION
-	help
-	  The driver provides userspace interface to request and
-	  attestation report from the Realm Management Monitor(RMM).
-
-	  If you choose 'M' here, this module will be called
-	  arm-cca-guest.
diff --git a/drivers/virt/coco/arm-cca-guest/Makefile b/drivers/virt/coco/arm-cca-guest/Makefile
deleted file mode 100644
index 7564f4fcc4a41a..00000000000000
--- a/drivers/virt/coco/arm-cca-guest/Makefile
+++ /dev/null
@@ -1,4 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0-only
-obj-$(CONFIG_ARM_CCA_GUEST) += arm-cca-guest.o
-
-arm-cca-guest-y += main.o
-- 
2.43.0

