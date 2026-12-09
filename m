Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848152;
	b=KaktqxZf3x+KYEWKNt7sOBIVE0pVShewN8dKWFbD2sMgosbd7FBPwPFagO/auLuCmhgx
	 Gf3tEmHDB6eI+7zv/wst60uSlzeRpkOmgcHH1Bob0eN0DQUWP+KqKQUaBxzqa797zo3yw
	 xWwJu5Z+s2CkTm/VNQbi64aXQbgBV5x8f5KszjN92AM3CzebMC/cnzi7FBGA6yNI90RVX
	 drV4EhzPbsNhozGRM5qVR311qdxn6aQ3hwxpf06ndAOveOi0nvRTc93Fe26NaEy+rcHo1
	 Bhu6oBiGSgDXErktoB9UGQgqfQ7l3keYELAfI0LP9wbib8iqsNNJX+deLwOLcWsMjrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848152;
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
	bh=bvbOZkjKxxGeW/qnz3nO9Lvabl8PXBlPis9p5TtCQg8=;
	b=DA+EcjeFidJpQdGFz80Rb0kx3NZU/3kowu8HHh383vZCxXIPrk+eMhMnSWJcMppHaB62
	 Y+50JGuG2qvg0wPOs0mb/jkZ8s3atCVR77kXnWL9jnPHRLdReHG7kL6PsM+dMP+UoaIJO
	 aBSu3VPE1D3WcBTlaJSSAjLOAbp1wYZlGTDfFB5jJXJKP7eqiANbJIPeYQ7VjaUgpRDpc
	 n1YiRvEbCxSEtB39Hi4ZesFoR78ZI/HF+/HOG73qa9tvP6EOHwxHYMFdAOeYNYfvFM+Gl
	 83IZKNJwUu2tYJNnuR3ewC0efcS8iJ6ocwWhVaUv47hzmrLb2X0VFfwe+9TahsIro8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=o2jzvfgb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.8
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011008.outbound.protection.outlook.com [52.101.57.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3213A606A33C;
	Wed,  9 Dec 2026 20:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3213A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=o2jzvfgb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=icueSx2uWMM+IruTq2OtmSXEVP8EYLDriKDodh6Bs6+Y3OLnwV6CNBf6Day6pWU802bcCwtowhLsEi9J7Imuwxm2vxzOgzsH8DDh8a7mF+KZ3uiWdT04oMHtxg1ySbMEerqrZl4Tko1XfCnrE8Bm/mrEjh3Y9pMVjcNB4xsX5b5HAjiP1hijStkcgLXFLonxiFYmjWAlPrMjZ9rhEA0iQFwvC/ky+xRMBOTItNBPZh7QNPcpXC91RXgCyTnRFwoWEl7TfM4Hqggkah3V5dkW+VVr+iS9b5dL1KF5AM26OUrf35a38IXzTn7lXvyRm37f4UBDo5NBUKxL40r/EM7Yrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bvbOZkjKxxGeW/qnz3nO9Lvabl8PXBlPis9p5TtCQg8=;
 b=KGcyRLDof2E0cdJNzdr63UQQGrdX55GBjvAmqYcCSCzu1PlW8MlHHvJgxSb6tzF52APWHV68k0IZJcOHwhIq5wWTgdcsd09r2pWOFktPtYb3b+KHa1Za2rOL7gFw/jnmWEqF7cQkyOInmJ7Ih2dF32mL6EFLXoyEasU5Gg3lVO/saup04MXZwXs01kfQCVW02mXNtqfkglEVbK7EHcFJyj/V7wltWLhtiPmXkkZ6ybvTKSrBXFJgZNcIkUSoIAQDZBllZFojf5Rn5VaA0w+S7Qn7+odK6cvhkDVzsCgnrSwj2sd0jVTKwuqJjIwTtc0k/oOmdg90rvwFNASJJ0Vg6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bvbOZkjKxxGeW/qnz3nO9Lvabl8PXBlPis9p5TtCQg8=;
 b=o2jzvfgbweZsnlMbPKfpTFDKpAJ/xDrEGIWG2wAgq6CoJJsAgGprY9KeIJrEl2WC0gYKiMlsPwxpdm9Pd5B8iI9DtOUMDa6Gm9XbLCu55JGNofTqMcIWg5AcwLwHuVLflP9gwv28ompXDjxsJz+T/vHK5ze0LADRQclFyuFLOILalkFA3cJOygHJTTEx9qgSZDaWK2n+1cYWxZ1j6LQSPn3hUPPuivmoTEoBUHxI8VdvfAeY+cflOmlAHIzSh6FnEkV0A8kR+jSAToWCdfga9dPUjvcXdrjbPjokcDMlaMKVn1JjETAvtwIgIAfIXoJeIAy3qOQjTGt1/cwB+NEgvg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by LV1PR12MB999305.namprd12.prod.outlook.com
 (2603:10b6:408:3f8::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 20:29:05 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 20:29:05 +0000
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
Cc: Jiri Pirko <jiri@nvidia.com>,
	patches@lists.linux.dev,
	Yeoreum Yun <yeoreum.yun@arm.com>
Subject: [PATCH tsm v2 3/4] attestation: Move Intel TDX Guest tsm_report and mr driver
Date: Wed,  9 Dec 2026 16:29:02 -0400
Message-ID: <3-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
In-Reply-To: <0-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: YT2PR01CA0006.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:38::11) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|LV1PR12MB999305:EE_
X-MS-Office365-Filtering-Correlation-Id: bbf68a3a-0ca9-45cb-8710-08df56331136
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|11063799006|6133799003|18002099003|22082099003|921020|261022105027099003|10067099003|261022075727099003|56012099006|261022113327099003|261021135927099003|261026121527099003|261028144727099003|261021121427099003|261026140227099003|261102130727099003|261102123227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	nOeNE5v+Lq6FDc068itqEfLiG3bhYd097nSkCOwhustvbuxP0V3m8MZx/hT9/j7fSnxDGlTPqumBjdkGJkC9aqzG+I8zda+yg7oVatFFWqqSDzM1c8pOUhXPO4l9IygsMXMnXnZS+gBqUo5i5Z1LomFGFGTmEKFUe8+3zWmuZRj0+E3BKFoVZ9vxu589eZaGxgkMDk2z2akxIbvcVp49JICnZt1/5/AWLfxMzVvG68lKaRMIEuvqVkTrPMRM+Pctv2tod933z6NOI1uigYxeLhcWY+94dj8FNZuQpXGRp4Ub5HeCYQVKVKu5zKTq5ikpaAYnxqflIDVszfWKVxE8P8xN46IhXMIDGBYqrEcvKI5gpVdmH7v0jG78GwRG3OZWHgHK/BsHb1l9BX5ULw21bTCpNXQgKgUba7uZGrDGuZ507wnllQTFDoeybhvK9CMLnoQ07yrREsR8BklG25BSmXes8ZLm0CtM599p5CJ5r5NE12NNJ8I0ZG5JZBuoxDQqNScg49OO9aQOMeGsYMolNxBt/LSEVJUCQLEdCCEhQbas4OlVyi78SuyjcZ+Y79qXaCvHCVlwHDzxYq1CCJn8ToDS3z45TcQtCEleyjfLClOHVnDLfjyrI8vz2w+0bXZj0sxyQbyoAs3SBQSnHwhqT5mdjdk4olC9JwSJpFDXeUeB13xETFauPDV+qMMtChLV/RZdwmH+qBvq4g8sg2GPVg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(11063799006)(6133799003)(18002099003)(22082099003)(921020)(261022105027099003)(10067099003)(261022075727099003)(56012099006)(261022113327099003)(261021135927099003)(261026121527099003)(261028144727099003)(261021121427099003)(261026140227099003)(261102130727099003)(261102123227099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?GJ+T+lY+0NYDrIuzW1wNnh21T/Fs8wCbHDa1qnaNYOo/8b6iu21KKDZket8H?=
 =?us-ascii?Q?U/lHOjKZciTfiMdAb2nAtrQHz1xK029hVAEQbyGI6+46WlOGY8uT7iTSyEpe?=
 =?us-ascii?Q?yRpC9UsSXuiMDaSbWLAhLXU1Jjo3pkiXx+X0tBaPuQ/smR5ADW2CT002hqA9?=
 =?us-ascii?Q?8oLUdDI75Hu/wwfgXJDEllNHcnhDu5co2Hx2KDQtvm/YmkjNTy41BQHE5RB6?=
 =?us-ascii?Q?sDcoWLhf7MlGcK9awqw7cozq+ZtPIciZ8sOWesA/7IOLSlF5I3Z5iCWhtFV2?=
 =?us-ascii?Q?K6djRWAh4t1aquyTzGlverZMYyRqNZ7alpYmory0ZV1Dy9zzoar7qsXe6op/?=
 =?us-ascii?Q?ueZgcUaZXx7+fjVzMAWxkjOWiRK1Xj+JbloPJyTRgBw5gKEXoVJ+c3e8ACQo?=
 =?us-ascii?Q?u2LYWYvuJwju1flb+5ABq1SVbdKcDgR6WaJqmLzSHDJqptv9Tg6yByTYMpEJ?=
 =?us-ascii?Q?qPgHyTSoqkO8/IYzgA9rYwaabuVyYnI2fxUnsisEgR/HNFrh0JzXWz90A0dX?=
 =?us-ascii?Q?+pgksaMeu8khPx4MFzb7UeDTKN8XpIfLhQD8CIrNdSlAlydMBI2c5BTjjCMV?=
 =?us-ascii?Q?uoItft0StwDsCPBEv+kLv0TazPN74pJ/dplzj5dhtCCVawFFDa1nfTeoNYMT?=
 =?us-ascii?Q?fsIdsJecTDsFXeYHGOPPssN841515jp4126IRxlAG3fFRU/SD5CK1Qn78v0s?=
 =?us-ascii?Q?pAM0pl+Q2lnrBY1dcDNA2Jo2y18eIh6A4Z5DaoSHJmREbCbk4ZMeYdqCb3/b?=
 =?us-ascii?Q?q6JUO5nAI36uBWqOeVLmRqc0FIRRMPTJL6SiIWIaLzEeAsJWI+1aFOko580B?=
 =?us-ascii?Q?lvZGG6e01rLVINaEmHvC69RIpz8q/raXiuH3rMqYduuojifqRoeqIoVzdZrg?=
 =?us-ascii?Q?YttIEqqTmC0IMp517yS1s0BUQV0WN+TopKPB08g7RAR/524W+zC5gL+yq4zu?=
 =?us-ascii?Q?pVWnYXI8srnBUHqFge4StnK3IQhQ1kRuhrlXcfMVJc/xe4NnBMJuUXV0FGiO?=
 =?us-ascii?Q?p1DhNNj4ASRk4aaepWnfdnvWjxUzPCO+U9+GUZ1O2PGJrZ3b0x0ZqCmS9xsk?=
 =?us-ascii?Q?yr2hpt3v63YLAdgtyX9QyB+G/bfLMgheujk8Cxy8g5m8Q+/Anm4IkWWtSWZI?=
 =?us-ascii?Q?P5MisrQNlVXawhPdaZAT3JaA32qTPelISDEMM0CRaVSj6MtbcGlErjiS3C3b?=
 =?us-ascii?Q?BDL13oo7gWz7cnlulWujgIG09u02r54ggMn2QcyEKNQP5v3IMWPU4HWkA1vG?=
 =?us-ascii?Q?ylIXj/ikkfZPUfZDQ2NM92oWS8q9OPQpV+5yguDmjzZLtA4yQNaRgXih49tP?=
 =?us-ascii?Q?BnLUdDlyb15I76d0pStD7/ovnLq55kBDxFA819/bfJt9jAgRoAtFDk3xWPWb?=
 =?us-ascii?Q?xrqCLPLh1uJx00bJhQvVrrIy4bkgYRUTaN5sMg/g+UZBr3VmYtopdTxk0sCO?=
 =?us-ascii?Q?krF9eIxG4Wwaf25L28Fn41RnV/nczLHTDCJ/J0bSSsO/PeGdTIZuk/LuTCx6?=
 =?us-ascii?Q?7Yc3DyB/b1htFIc2U4TGZigLxecA6NP1hyj4Lg78Irne7R43hFFysNrz7jHw?=
 =?us-ascii?Q?CwCOc9h47R7QqhGm+onDhmEaF7wkU6MGJLxyoL13gv3wmD3RdRb+XfIGH1jk?=
 =?us-ascii?Q?Rj9dk0PDSZlHYrVwv9WQJrKQt7MeIJCuV7+v3hQ+frx30dDXhaQ+EZa/C1Rk?=
 =?us-ascii?Q?dA+EDUOiTLaNynM+BLyvRSZsY0baveCXEoiZYvWTjAb+BHTb?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bbf68a3a-0ca9-45cb-8710-08df56331136
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:29:04.3286
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: //nxeX+y1ILGJ4QBpPbnQU/x8wgEFCcNsGarbYFnFgKeBnT88MPrRF09S9jbjLw0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB999305

tdx-guest.c is the driver for the Root of Trust inside the TDX module
accessed by the guest.

The Intel TDX spec supports two token formats and 4 measurement registers.

Move it into drivers/attestation/intel/tdx-guest.c.

Module autoloading continues to be triggered by the x86_cpu_id match
mechanism.

Reviewed-by: Jiri Pirko <jiri@nvidia.com>
Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>
---
 arch/x86/coco/tdx/tdx.c                             |  8 ++++----
 drivers/attestation/Kconfig                         |  1 +
 drivers/attestation/Makefile                        |  1 +
 drivers/attestation/intel/Kconfig                   | 13 +++++++++++++
 drivers/attestation/intel/Makefile                  |  4 ++++
 .../tdx-guest => attestation/intel}/tdx-guest.c     |  4 ++--
 drivers/virt/coco/Kconfig                           |  2 --
 drivers/virt/coco/Makefile                          |  1 -
 drivers/virt/coco/tdx-guest/Kconfig                 | 11 -----------
 drivers/virt/coco/tdx-guest/Makefile                |  2 --
 tools/testing/selftests/tdx/config                  |  2 +-
 11 files changed, 26 insertions(+), 23 deletions(-)
 create mode 100644 drivers/attestation/intel/Kconfig
 create mode 100644 drivers/attestation/intel/Makefile
 rename drivers/{virt/coco/tdx-guest => attestation/intel}/tdx-guest.c (99%)
 delete mode 100644 drivers/virt/coco/tdx-guest/Kconfig
 delete mode 100644 drivers/virt/coco/tdx-guest/Makefile

diff --git a/arch/x86/coco/tdx/tdx.c b/arch/x86/coco/tdx/tdx.c
index 8bacbef62891fd..55124b201b3c1a 100644
--- a/arch/x86/coco/tdx/tdx.c
+++ b/arch/x86/coco/tdx/tdx.c
@@ -139,7 +139,7 @@ int tdx_mcall_get_report0(u8 *reportdata, u8 *tdreport)
 
 	return 0;
 }
-EXPORT_SYMBOL_FOR_MODULES(tdx_mcall_get_report0, "tdx-guest");
+EXPORT_SYMBOL_FOR_MODULES(tdx_mcall_get_report0, "attestation_intel_tdx_guest");
 
 /**
  * tdx_mcall_extend_rtmr() - Wrapper to extend RTMR registers using
@@ -175,7 +175,7 @@ int tdx_mcall_extend_rtmr(u8 index, u8 *data)
 
 	return 0;
 }
-EXPORT_SYMBOL_FOR_MODULES(tdx_mcall_extend_rtmr, "tdx-guest");
+EXPORT_SYMBOL_FOR_MODULES(tdx_mcall_extend_rtmr, "attestation_intel_tdx_guest");
 
 /**
  * tdx_hcall_get_quote() - Wrapper to request TD Quote using GetQuote
@@ -196,7 +196,7 @@ u64 tdx_hcall_get_quote(void *buf, size_t size)
 	/* Since buf is a shared memory, set the shared (decrypted) bits */
 	return _tdx_hypercall(TDVMCALL_GET_QUOTE, cc_mkdec(virt_to_phys(buf)), size, 0, 0);
 }
-EXPORT_SYMBOL_FOR_MODULES(tdx_hcall_get_quote, "tdx-guest");
+EXPORT_SYMBOL_FOR_MODULES(tdx_hcall_get_quote, "attestation_intel_tdx_guest");
 
 /*
  * Ask the TDX module what the largest Quote on the host platform might be.
@@ -213,7 +213,7 @@ int tdx_get_max_quote_size(u64 *max_quote_size)
 
 	return 0;
 }
-EXPORT_SYMBOL_FOR_MODULES(tdx_get_max_quote_size, "tdx-guest");
+EXPORT_SYMBOL_FOR_MODULES(tdx_get_max_quote_size, "attestation_intel_tdx_guest");
 
 /*
  * The kernel cannot handle #VEs when accessing normal kernel memory. Ensure
diff --git a/drivers/attestation/Kconfig b/drivers/attestation/Kconfig
index c71b6e1e5a501e..d632503a55f85a 100644
--- a/drivers/attestation/Kconfig
+++ b/drivers/attestation/Kconfig
@@ -18,4 +18,5 @@ menuconfig ATTESTATION
 
 if ATTESTATION
 source "drivers/attestation/arm/Kconfig"
+source "drivers/attestation/intel/Kconfig"
 endif # ATTESTATION
diff --git a/drivers/attestation/Makefile b/drivers/attestation/Makefile
index c48d12d31c6579..e12162cb55e30b 100644
--- a/drivers/attestation/Makefile
+++ b/drivers/attestation/Makefile
@@ -5,3 +5,4 @@ attestation-y := \
 obj-$(CONFIG_ATTESTATION) += attestation.o
 
 obj-$(CONFIG_ATTESTATION_ARM_CCA_GUEST) += arm/
+obj-$(CONFIG_ATTESTATION_INTEL_TDX_GUEST) += intel/
diff --git a/drivers/attestation/intel/Kconfig b/drivers/attestation/intel/Kconfig
new file mode 100644
index 00000000000000..3fd5bb1b5c96e3
--- /dev/null
+++ b/drivers/attestation/intel/Kconfig
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config ATTESTATION_INTEL_TDX_GUEST
+	tristate "Intel TDX Guest Attestation Driver"
+	depends on INTEL_TDX_GUEST
+	help
+	  Driver for the TDX guest signed evidence from the Root of Trust of the
+	  TDX platform for confidential VMs. The quote includes 4 extendable
+	  measurement registers.
+
+	  Reports are available in user-created directories under
+	  /sys/kernel/config/tsm/report/ with provider "tdx_guest".
+	  Measurement registers are exposed under
+	  /sys/devices/virtual/misc/tdx_guest/measurements/.
diff --git a/drivers/attestation/intel/Makefile b/drivers/attestation/intel/Makefile
new file mode 100644
index 00000000000000..43ba77b6bfa012
--- /dev/null
+++ b/drivers/attestation/intel/Makefile
@@ -0,0 +1,4 @@
+# SPDX-License-Identifier: GPL-2.0
+attestation_intel_tdx_guest-y := tdx-guest.o
+
+obj-$(CONFIG_ATTESTATION_INTEL_TDX_GUEST) += attestation_intel_tdx_guest.o
diff --git a/drivers/virt/coco/tdx-guest/tdx-guest.c b/drivers/attestation/intel/tdx-guest.c
similarity index 99%
rename from drivers/virt/coco/tdx-guest/tdx-guest.c
rename to drivers/attestation/intel/tdx-guest.c
index 11d741da3b35f5..1ccc81f507141e 100644
--- a/drivers/virt/coco/tdx-guest/tdx-guest.c
+++ b/drivers/attestation/intel/tdx-guest.c
@@ -403,7 +403,7 @@ static const struct attribute_group *tdx_attr_groups[] = {
 };
 
 static struct miscdevice tdx_misc_dev = {
-	.name = KBUILD_MODNAME,
+	.name = "tdx_guest",
 	.minor = MISC_DYNAMIC_MINOR,
 	.fops = &tdx_guest_fops,
 	.groups = tdx_attr_groups,
@@ -416,7 +416,7 @@ static const struct x86_cpu_id tdx_guest_ids[] = {
 MODULE_DEVICE_TABLE(x86cpu, tdx_guest_ids);
 
 static const struct tsm_report_ops tdx_tsm_ops = {
-	.name = KBUILD_MODNAME,
+	.name = "tdx_guest",
 	.report_new = tdx_report_new,
 	.report_attr_visible = tdx_report_attr_visible,
 	.report_bin_attr_visible = tdx_report_bin_attr_visible,
diff --git a/drivers/virt/coco/Kconfig b/drivers/virt/coco/Kconfig
index cc5fa179f2e850..5329f82c2b1e6d 100644
--- a/drivers/virt/coco/Kconfig
+++ b/drivers/virt/coco/Kconfig
@@ -9,8 +9,6 @@ source "drivers/virt/coco/efi_secret/Kconfig"
 source "drivers/virt/coco/pkvm-guest/Kconfig"
 
 source "drivers/virt/coco/sev-guest/Kconfig"
-
-source "drivers/virt/coco/tdx-guest/Kconfig"
 endif
 
 source "drivers/virt/coco/tdx-host/Kconfig"
diff --git a/drivers/virt/coco/Makefile b/drivers/virt/coco/Makefile
index acda2e49d5e173..ea4e27a5ce5040 100644
--- a/drivers/virt/coco/Makefile
+++ b/drivers/virt/coco/Makefile
@@ -5,6 +5,5 @@
 obj-$(CONFIG_EFI_SECRET)	+= efi_secret/
 obj-$(CONFIG_ARM_PKVM_GUEST)	+= pkvm-guest/
 obj-$(CONFIG_SEV_GUEST)		+= sev-guest/
-obj-$(CONFIG_INTEL_TDX_GUEST)	+= tdx-guest/
 obj-$(CONFIG_INTEL_TDX_HOST)	+= tdx-host/
 obj-$(CONFIG_TSM) 		+= tsm-core.o
diff --git a/drivers/virt/coco/tdx-guest/Kconfig b/drivers/virt/coco/tdx-guest/Kconfig
deleted file mode 100644
index bfb7e6787ffc88..00000000000000
--- a/drivers/virt/coco/tdx-guest/Kconfig
+++ /dev/null
@@ -1,11 +0,0 @@
-config TDX_GUEST_DRIVER
-	tristate "TDX Guest driver"
-	depends on INTEL_TDX_GUEST
-	depends on ATTESTATION
-	help
-	  The driver provides userspace interface to communicate with
-	  the TDX module to request the TDX guest details like attestation
-	  report.
-
-	  To compile this driver as module, choose M here. The module will
-	  be called tdx-guest.
diff --git a/drivers/virt/coco/tdx-guest/Makefile b/drivers/virt/coco/tdx-guest/Makefile
deleted file mode 100644
index 775cb463f9c876..00000000000000
--- a/drivers/virt/coco/tdx-guest/Makefile
+++ /dev/null
@@ -1,2 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0
-obj-$(CONFIG_TDX_GUEST_DRIVER) += tdx-guest.o
diff --git a/tools/testing/selftests/tdx/config b/tools/testing/selftests/tdx/config
index aa1edc829ab679..c5382d0cbcbad1 100644
--- a/tools/testing/selftests/tdx/config
+++ b/tools/testing/selftests/tdx/config
@@ -1 +1 @@
-CONFIG_TDX_GUEST_DRIVER=y
+CONFIG_ATTESTATION_INTEL_TDX_GUEST=y
-- 
2.43.0

