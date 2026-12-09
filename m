Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848156;
	b=fg13oR8enBYw6k55ChRqTaYDLB5oPRcEp/5zbNVfaPK5OEQdOprh5aHHazJazrek4B+m
	 /Uy4NFIeDD5KvEHVYEVUoWTmW6hQQYJQHeJfkp+YUn6Qm5J/0PAjbCS3lTsTWELKlSmUJ
	 ChQG9vW1gN+Kil6EGdNvz+rf7HEQZCjxZcBcYBEY3wEdEUu0k48dPS2Bh+jEt10GLaQKK
	 dnUnvcp/ZrrTflMMLN6R6oax/Q/BLvHM1606zDgAi8AuzcE5cuFuNxItKqhcnsoIwIf0H
	 o9Mf+76PcPTIhMX+uikVCcM6MFrz3XQT1TLnUy6WtlD5B7q+jE2uDf8v0rfgPKL9Gdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848156;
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
	bh=qRjCLaPAElrCI2m+LSRnLcp+iGF7C+S3ZhzzizYY9w4=;
	b=DtbWGMtE+OohFpC4L5jJ833Lv7AAN8+HmdNKlWzDI9aRo1exQs2ZX0KJCuAllVHFeRIF
	 mpU1sIfqIE+Z7bOcHfKAvYXG3fMkVUE6ezVBhWOhm1fFVBnq7UEhRxBaJ1AjZHXlN4yks
	 TnDv09Jvrp5YkcItfgNbUWe/BoCbZGaxRteE/QUwdZDEa1ii7Keaw8wWAlCKUNHkIVt78
	 c3Ydoywcjj9HwSzEKOA5wyq7HgjoCDhs4/KP1liuDt3+KmH+LaHdPNERtsmkcZ3QUSQmY
	 PwmCphUN0iACRDfniCSUjBSy63lRWV156twiUclNmvwqKWY3I8zdJr0dsCJTR1cLetg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="l/ZLgQ3S";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.8
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011008.outbound.protection.outlook.com [52.101.57.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359C7606A6A0;
	Wed,  9 Dec 2026 20:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 359C7606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=l/ZLgQ3S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jh7J3kWcrHtGMGXsj3j4B6PQEawYOSMdwoFH+7XMBOndjNWmzA7+3ONZfg4pGNhtQMLKykxTV/fZsIEzOwJj97Of+MvdEbDRwOgKxQZNVZtwXzKv6ZjLF2mivBKNVnmQeXeHk6Fw1pyUYGHa/zADY37LwLvLmU00owcHxYYqJmsP3H7j5uc90g3idzLuc4drwwv3Ecztk2yKvgUsEbkTv9q8BOUkCkahuor0tIYeEWsKexpl2lGefZ5/h/NAaByh3dsmaYRlJiHsRbOn5HbarIpRYTWJDoP7tjWAkI6mJa7CMMtgAyNOD6Mmk7t2jMDLQXIIjloDw47d3+aTCACMaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qRjCLaPAElrCI2m+LSRnLcp+iGF7C+S3ZhzzizYY9w4=;
 b=BWH+JPH86O4Fvohq9QAGUiK502FRwc0VXdCkwdNmF4CFZbPhOiPUVgl9NQ2DFn0wpDiSUaoPmjbxrHIdW1SH38kb+czPaUJbuOKP7sKFE6/ef1D/HI4UJxcZa2acaQdzZGDSCpwkOpPt+Tknyh9fVQqXzZvA2TidLQ9PFLb1a2uij/yMNN6KC/0wH7nQZX58rCg5JS2W/m2Vf0Fjhn/ZarWMkfsc3AnxhG5TJ1HGy/xemSwkahq3brC6zx34hxyS2y2XLvo0YxbDRZO1P0JvaqyD/ooG/Ti69YF0lEkjSjFqNLf/zKUTZAw49chAdkawek2qdAvfP5ZGj4lcvR1Euw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qRjCLaPAElrCI2m+LSRnLcp+iGF7C+S3ZhzzizYY9w4=;
 b=l/ZLgQ3SkLPprOk4HktSbubvzM3aLoW0gtzIR+cax7w521+Gak3kZmzg2lZ1iX5VqK+mhd/6I0Ytwo/MbkgUyZamucY4/7g2pJgQuTm2Dxa9ATbCrfTAyF13nELI+tl3ZQWhxegWG8+cJtqkBeIOGycTsLpP/1kwkFgQSucB06dOrFIk4OEEFQXMDBpLnT0eSOrXrZBEU90/Jmcq00iZlJOyleQxYCvguBIpfLFesOlurzoPt3FrjbPat3l9srsL9UBsc1cPC4N03G6weWcyhq96c1ZpoYAUOm4uQPXT+UmsV+oYzkoUoArgLIRMzGtGKh8uCE+VLyc4DV++TBTYWQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by LV1PR12MB999305.namprd12.prod.outlook.com
 (2603:10b6:408:3f8::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 20:29:07 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 20:29:07 +0000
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
Subject: [PATCH tsm v2 4/4] attestation: Move AMD SEV Guest tsm_report driver
Date: Wed,  9 Dec 2026 16:29:03 -0400
Message-ID: <4-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
In-Reply-To: <0-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: YT4PR01CA0114.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d7::19) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b9b06e4b-c766-44e7-da17-08df56331163
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|11063799006|18002099003|22082099003|921020|261022105027099003|10067099003|261022075727099003|56012099006|261021135927099003|261028144727099003|261021121427099003|261026140227099003|261102123227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	FnR3OT3HNHV6/MCkOJ9ocPz0cbW22qywcTJsKkUftyQJ9AcjxBc+vMQL3Jc2fPWMCm4ysP6P0gRZhd19s6m5pC6vjoqiyZsfFnZa98HjUT2ty2u74sU3qWvs1Cb1vvPWfkrtzSBv+ORT4raQJMHwofOOltCfqFnQ8TD2/fyTpxsQvWUMk0tWAq0SJd5T2SzXeBaaUYQ5qUBLqJTgJTEHd9UxJHJcnn2gsdK8zPHJ9IpIacGAfkNxhI0AVfXyke2CnH6c2SXjPI+4GqWX9qXXoyRIwQCBKUpazrvjmXDKJSPU19aCFFk67gc5qfdWDxhiRyYd5sYvuZwnfTIA7F2E3tmfuqvLpj3LyZ69tj+XA99vi/Y7+ac4O0/LhQC0whIAlRtP1CIxFc32yZ0KoN8V4CVVCK3JXTYidBSNP7mIjde1XXrjX/76M1Wgi3zgNBhuvVOBdzoeKvbhFWQ9c9FZRfMqKzw4vroBs9/d9eFYACisrojlRx4mafdKVftF88ThEXUCrNBgvHc5meTmIm6zkvhGLjhuWtctXZRSFqMllF7y/SXckOZxphX09Q67cJj2nO7P/BRMUuhVgwEHrl31+9CfnL3XohTiAlCqA6OiUxVDH1ynb7WHFYQm6gZMS3u8634yOQmMLBPwkQl9Hl8xs+i0GH5ntAaBvxgi4g9tWMyYwPwIGh6ScU6ai0Kzr4D56bSmOqwJaqGB+tnDeZCCIA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(11063799006)(18002099003)(22082099003)(921020)(261022105027099003)(10067099003)(261022075727099003)(56012099006)(261021135927099003)(261028144727099003)(261021121427099003)(261026140227099003)(261102123227099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wPgI8q0OihwCU8wDYBEsPq7B0ech7mbusFLlqme+H86w/+/+m5uCL6ZT5hHg?=
 =?us-ascii?Q?u8/BB127qw7W5Tackp/6iOx7J4c6eWp62kC/g2umIxWAX6qVOxFYuCYuevqu?=
 =?us-ascii?Q?eVynAYP/5xElZceD0nHGg6dA6w0I2xzRbja2/MvOAW3vCvUZewxntTXD7gWM?=
 =?us-ascii?Q?/osLJcGmdlWPJ8thTs7D60QXsIK1i0DJLUsrDUBrK+kQ7XeufsbjjhOsmYfd?=
 =?us-ascii?Q?/f0var8I9auo6+HNE8HfiJ1ogMMmoCpB1kcraUNzaRiSgDi/l+SW6r2V4AzT?=
 =?us-ascii?Q?zsc9MT0vte4Ci+I4Stc1FyWdOcnjpn3Qbv3G4hUY7WlCG3F6JA/15ciMq1PI?=
 =?us-ascii?Q?Z9HPbbgUC8qmKKZtpxcL1NLX0pQchNQGOkhfn+jsCf7jMYuZn3mQ9+wuWloD?=
 =?us-ascii?Q?YLcxt/TVN6JVVV0wIJOfEqns5TGRTk1DiCSwwoawY1Gqo1BA4P81HKzHIdvA?=
 =?us-ascii?Q?wUZ8BOrr7OTYHjE20kTWu+EqUFsxjSXTag+GwgpYuOKAQIqHYXAuYKz4Rnut?=
 =?us-ascii?Q?ncyAzusMEKX36gGKIErLy2IHBrLPkLKUaWkAoNfwU4bpIYkAbpkNKiEz+hYj?=
 =?us-ascii?Q?GBeDM8mQcb/cqNsJKCPasAj0lCuejV91Ly84RKRWIrAWA+aXh/5mNe0wDBiP?=
 =?us-ascii?Q?czlfOobSFMrL43wWrz6mNBK6DBlOVZ+5g2f2w3cK+6hQHouGGgEsNyGPrq/X?=
 =?us-ascii?Q?vTr1q/I6WbTY76Zgt9zGv0jbRS2sBczFb182sxErBw/Alr+hI5UCGnTtvaa1?=
 =?us-ascii?Q?cHWpBpBdoPrU8Z4QcNOTp+uVeiWx8yt2UEIMCYNmhlxCV9OH/lYj43xQiie8?=
 =?us-ascii?Q?KI2RgbLGPmD8y2dyel0fQRukECTIYBnFZbiMCcyy6r1wOlVJMIfgfHhsOCwm?=
 =?us-ascii?Q?5FeoG3M+sukvxWJIUUkgMbOb/BChMlcQ3ks1+V5YwzV1O/Ssrue8lRldVwZJ?=
 =?us-ascii?Q?g7kNY+7McIeK6q3vGSkLhSrgvrcr/NncUIqiGJmBYdNAoUDWsTJCSuWxIZv3?=
 =?us-ascii?Q?R5iGsxxGEcv/rJ7/0u1ogIY4dc3WmphWZSSHPHmRSh2L2FgoVHmSFzm/L1He?=
 =?us-ascii?Q?06d4uDJrtMKaC3a5XnI/p67MqBxVE1iotrMcqy2PckLBlPv+gtVowcownw5A?=
 =?us-ascii?Q?GtWeb5d6KDUZJ9NAQnBQdcx6K8N7NTPDLTiESn+6QYS6j57H9AU7OB4eSPMO?=
 =?us-ascii?Q?r/nQF/+POcrgEHJpztfbIvMii+mjPR1Z3FigLRC3BuyPcoAU59G4/JA1vtUJ?=
 =?us-ascii?Q?XqTk84fHUgbnMmwIpWd8fblEQs+kfoEJ/oRJEVCKjsBn7ks2Yw0mhN+DP3UK?=
 =?us-ascii?Q?dXQSeP5+csRYLalrCLXWjGxtZ23yHlOznhhNHZ08Q3Aj6z9e4RsmMMNwC/Rf?=
 =?us-ascii?Q?seyhl/zK2djgkVLnWEK/iT328sv+SuV8LY1WFLDMqjCgwbsnc0fG+aurV3tW?=
 =?us-ascii?Q?1IdOejOFdsWR6TI23uxUaOT+c56vGK9Wc4ZgWgl4yjSdBEe8KfHgklKuB+eI?=
 =?us-ascii?Q?0w7C7RO1iOExhNZxTLJf2xkSSiSoEutUrJrvIA8pixixLtKMK7TJKeteYM1T?=
 =?us-ascii?Q?oqNKr7K3CTftnOJaCwS2NM81dAWGmBlG4e2xLWtGl0LH0wUh8Ecieu70m1Pg?=
 =?us-ascii?Q?TEgghKzpIjjOuWcGTpX4Zo+9FOIsMN5HCd2+BIQZjYdOrOEB86wE7mu/LJi6?=
 =?us-ascii?Q?XDXp5c3NtTqsBz9RxJzU0O6rlw4n93zFBgb8ogRHq1x3DWFc?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b9b06e4b-c766-44e7-da17-08df56331163
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:29:04.6150
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oFlvlJCEdrKPpRG7vRy5V6sM99DFxOQFjGUpEeVWT2jLIeCrFHHZLMFykVA4WVD5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB999305

sev-guest.c is the driver for the Root of Trust inside the PSP accessed
by confidential VMs.

It supports a direct access path and one that first goes through the
Secure VM Service Module (SVSM) running at VM Privilege Level 0 (VMPL0).
This allows the SVSM to mix its own data into the challenge, for instance
to bind the vTPM's EK. It also supports both a new and an old report
format.

Move it into drivers/attestation/amd/sev-guest.c.

Module autoloading still uses the platform_driver created by the arch
code.

The module name is left unchanged because of the MODULE_PARAM
vmpck_id. Hopefully this can be removed later so the module name can be
consistent. See:
 https://lore.kernel.org/r/bedfbb77-f133-4321-b697-b18ea0286fea@amd.com

Cc: Tom Lendacky <thomas.lendacky@amd.com>~
Reviewed-by: Jiri Pirko <jiri@nvidia.com>
Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>
---
 drivers/attestation/Kconfig                       |  1 +
 drivers/attestation/Makefile                      |  1 +
 drivers/attestation/amd/Kconfig                   | 15 +++++++++++++++
 drivers/attestation/amd/Makefile                  |  2 ++
 .../sev-guest => attestation/amd}/sev-guest.c     |  2 +-
 drivers/virt/coco/Kconfig                         |  2 --
 drivers/virt/coco/Makefile                        |  1 -
 drivers/virt/coco/sev-guest/Kconfig               | 13 -------------
 drivers/virt/coco/sev-guest/Makefile              |  2 --
 9 files changed, 20 insertions(+), 19 deletions(-)
 create mode 100644 drivers/attestation/amd/Kconfig
 create mode 100644 drivers/attestation/amd/Makefile
 rename drivers/{virt/coco/sev-guest => attestation/amd}/sev-guest.c (99%)
 delete mode 100644 drivers/virt/coco/sev-guest/Kconfig
 delete mode 100644 drivers/virt/coco/sev-guest/Makefile

diff --git a/drivers/attestation/Kconfig b/drivers/attestation/Kconfig
index d632503a55f85a..4312acc27fc47d 100644
--- a/drivers/attestation/Kconfig
+++ b/drivers/attestation/Kconfig
@@ -17,6 +17,7 @@ menuconfig ATTESTATION
 	  If you are unsure, say N.
 
 if ATTESTATION
+source "drivers/attestation/amd/Kconfig"
 source "drivers/attestation/arm/Kconfig"
 source "drivers/attestation/intel/Kconfig"
 endif # ATTESTATION
diff --git a/drivers/attestation/Makefile b/drivers/attestation/Makefile
index e12162cb55e30b..2c98a03013f983 100644
--- a/drivers/attestation/Makefile
+++ b/drivers/attestation/Makefile
@@ -4,5 +4,6 @@ attestation-y := \
 	tsm-report.o
 obj-$(CONFIG_ATTESTATION) += attestation.o
 
+obj-$(CONFIG_ATTESTATION_AMD_SEV_GUEST) += amd/
 obj-$(CONFIG_ATTESTATION_ARM_CCA_GUEST) += arm/
 obj-$(CONFIG_ATTESTATION_INTEL_TDX_GUEST) += intel/
diff --git a/drivers/attestation/amd/Kconfig b/drivers/attestation/amd/Kconfig
new file mode 100644
index 00000000000000..5380c47fc5b208
--- /dev/null
+++ b/drivers/attestation/amd/Kconfig
@@ -0,0 +1,15 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config ATTESTATION_AMD_SEV_GUEST
+	tristate "AMD SEV Guest Attestation Driver"
+	depends on AMD_MEM_ENCRYPT
+	help
+	  Driver for the SEV-SNP firmware to access the root of trust in the PSP
+	  for confidential VMs. This provides at least two kinds of signed
+	  reports using a GUID scheme to select them. There are no extendable
+	  measurement registers.
+
+	  Reports are available in user-created directories under
+	  /sys/kernel/config/tsm/report/ with provider "sev_guest".
+
+	  The /dev/sev-guest misc device also provides report and derived-key
+	  ioctls. SVSM service reports and manifests use the TSM interface.
diff --git a/drivers/attestation/amd/Makefile b/drivers/attestation/amd/Makefile
new file mode 100644
index 00000000000000..6d19574ac814a2
--- /dev/null
+++ b/drivers/attestation/amd/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_ATTESTATION_AMD_SEV_GUEST) += sev-guest.o
diff --git a/drivers/virt/coco/sev-guest/sev-guest.c b/drivers/attestation/amd/sev-guest.c
similarity index 99%
rename from drivers/virt/coco/sev-guest/sev-guest.c
rename to drivers/attestation/amd/sev-guest.c
index 5fade6cc135727..2a32b5bbf198f7 100644
--- a/drivers/virt/coco/sev-guest/sev-guest.c
+++ b/drivers/attestation/amd/sev-guest.c
@@ -612,7 +612,7 @@ static bool sev_report_bin_attr_visible(int n)
 }
 
 static struct tsm_report_ops sev_tsm_report_ops = {
-	.name = KBUILD_MODNAME,
+	.name = "sev_guest",
 	.report_new = sev_report_new,
 	.report_attr_visible = sev_report_attr_visible,
 	.report_bin_attr_visible = sev_report_bin_attr_visible,
diff --git a/drivers/virt/coco/Kconfig b/drivers/virt/coco/Kconfig
index 5329f82c2b1e6d..bd226c6ddb3fde 100644
--- a/drivers/virt/coco/Kconfig
+++ b/drivers/virt/coco/Kconfig
@@ -7,8 +7,6 @@ if VIRT_DRIVERS
 source "drivers/virt/coco/efi_secret/Kconfig"
 
 source "drivers/virt/coco/pkvm-guest/Kconfig"
-
-source "drivers/virt/coco/sev-guest/Kconfig"
 endif
 
 source "drivers/virt/coco/tdx-host/Kconfig"
diff --git a/drivers/virt/coco/Makefile b/drivers/virt/coco/Makefile
index ea4e27a5ce5040..dee8fb922755f5 100644
--- a/drivers/virt/coco/Makefile
+++ b/drivers/virt/coco/Makefile
@@ -4,6 +4,5 @@
 #
 obj-$(CONFIG_EFI_SECRET)	+= efi_secret/
 obj-$(CONFIG_ARM_PKVM_GUEST)	+= pkvm-guest/
-obj-$(CONFIG_SEV_GUEST)		+= sev-guest/
 obj-$(CONFIG_INTEL_TDX_HOST)	+= tdx-host/
 obj-$(CONFIG_TSM) 		+= tsm-core.o
diff --git a/drivers/virt/coco/sev-guest/Kconfig b/drivers/virt/coco/sev-guest/Kconfig
deleted file mode 100644
index f615fc9409c86f..00000000000000
--- a/drivers/virt/coco/sev-guest/Kconfig
+++ /dev/null
@@ -1,13 +0,0 @@
-config SEV_GUEST
-	tristate "AMD SEV Guest driver"
-	default m
-	depends on AMD_MEM_ENCRYPT
-	depends on ATTESTATION
-	help
-	  SEV-SNP firmware provides the guest a mechanism to communicate with
-	  the PSP without risk from a malicious hypervisor who wishes to read,
-	  alter, drop or replay the messages sent. The driver provides
-	  userspace interface to communicate with the PSP to request the
-	  attestation report and more.
-
-	  If you choose 'M' here, this module will be called sev-guest.
diff --git a/drivers/virt/coco/sev-guest/Makefile b/drivers/virt/coco/sev-guest/Makefile
deleted file mode 100644
index 63d67c27723a60..00000000000000
--- a/drivers/virt/coco/sev-guest/Makefile
+++ /dev/null
@@ -1,2 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0-only
-obj-$(CONFIG_SEV_GUEST) += sev-guest.o
-- 
2.43.0

