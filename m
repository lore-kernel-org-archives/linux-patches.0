Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848154;
	b=4RQF5GykUYL4Kos+Grt9dTt3RE+lqesxkqD9INBoqjaLZuyXjKZkN8c7NLTer+Vswpi1
	 BZqZqDpS9kT40ew1OjeP1o/n6ZWUKuRY+W1HUTTNqBmA0wBgRcBupFp2rVnjr3etByWjZ
	 PDt7uCo7aGygan5F//UnahIKBwflxn/dq+W3fXei/CKPVgHilkC1szWqjQQoVLTuaojhV
	 tkM9MbrpzIBs4M7hTm9An5rayDJS0lgZErvU+q89FeB/JYQTChO9FLCdCCjhYPdicvVCv
	 iLgnyUf1GKYHbSRv8lGdmN83XMM3fF4TqhEWQYzdfKwKA6c39Jd9jmbOw/qhMleBIfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848154;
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
	bh=YbD71ad9wVRmCqLPHIMeiB042V48CAPAXCP6CLS4ZUU=;
	b=Gx4CzILwhUButhm5TYV38RBhS7MLYO699dIvwOgaB5/L1zy3WAyZmMjU3hTefBWT85+0
	 6HbdrxRwXzdNx9oEMz3wp+gZi+histTPUcC14vnRi9hor8bQSXFMXa16VHx4+Q9rPZ7c7
	 7TvcmMn/ZkKPBOmbRehoxkXFYnhcIWpXhDTl9jrqnmXueQTFAl3RbCHlPDfC3ewDOI81t
	 8E1BaZUvAjiYY7Vjq+3Lb0W0bKR6wGRuoakaoECytNbUPaXziY40+pKbs1aNGqxonqNUO
	 RCtAwhERaux+M9G65qq7gmRMrBTZD60zmLExH1ZWv6beRUHNNWAeL+ohUnysJ6DjPSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PpZGZvDX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.51
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012051.outbound.protection.outlook.com [52.101.53.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B603D606A31D;
	Wed,  9 Dec 2026 20:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B603D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PpZGZvDX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yP3Qeesye2W/pA2wdrJNvauxbuLjNc0C/UkgYcjcIINA+MyHhKFRxIHyjI8r47+lic+wJQuhQ2qB5z1KIiAKoU2WlMpKQjJfP9r8Dwr6RGQYMbkLjjeh3wLyV5bI7wpCBEWLMgbOBmPW9olnciS3wWPIYDjJ9AN4jFG1Y0MiCoOQi6wiPr9G7myCoeavIae28xGS5ogc4Mhe+oD3o+/lxmFAkFWR17kLYlEVdBYpqyzrIrkG5AV2nqpWSUgKHGqn7vbSK2HlIuia3eupJIBo6U08x2Ip3RFMuHUrYgPDRrseL5VmrAs9b3WX26FHX6ALogPDaLjje4F4tQ0H4pbpHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YbD71ad9wVRmCqLPHIMeiB042V48CAPAXCP6CLS4ZUU=;
 b=cdYQRwjf5rzIUTXIKEbjwBWW5Qb3Nqmtd+dz3qOv8TjypLdVofmJHLHsbdZgIP22FgweXyq0jBYfiurSbtlZ9b5MAcog0tmDLlt2Wr4zYU01Kl3jHxoEY+BVrMLq7ubo7ZU7OkNg3b921sMpHcCMC18Mgv7Kuh4Fg/peN6WCJ9mqtcdRUX9WQoDB1wVG2LSW/+IKq/5/bVN9wKR9kBp4Llvl1qB6bQ+zHlqkaZ68W0/6SMx5BSl7kTN148rOHyIF1LyEUkYU4kJRZUsj81VEA08wIQ4FUu8Kcf8pyv1CZehujTrfMbDKpZ9eHJ3JwSdWeAgpslGP3yc3biBdr1CIQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YbD71ad9wVRmCqLPHIMeiB042V48CAPAXCP6CLS4ZUU=;
 b=PpZGZvDXlpGtp/oVaAymODjKC3uCGZPAumJ5twjd3d64QWFZlYgKqCgThYlKnOrQdymiARwqShGc8A75JV6JreuiWc2WPz5+DmWQtnUboRTwLIfJy5WmNZpcfnHsfkyOD7CZj/97aJ9V0raFplQFx79M+SqXdxIYdObjm9YH417S9/TKd5r4a0W/5UWb1sTU5vF7bd+4Z8C0zvLvM2AIW9raXZAXTD8YvLYvt2si5ZvDX9Amiw/Rk14SPpQEyGg9A2eeOpaOuEjPhimXPGusKv4DESGvnYKQrMTAhZ1Cfa3/9l5GDk+7akbWC3p3jEHTlZ1YG8WAgS9uxKamhbautw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by PH7PR12MB5781.namprd12.prod.outlook.com
 (2603:10b6:510:1d0::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 20:29:04 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 20:29:04 +0000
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
Subject: [PATCH tsm v2 2/4] attestation: Move the ARM Realm Token tsm_report driver
Date: Wed,  9 Dec 2026 16:29:01 -0400
Message-ID: <2-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
In-Reply-To: <0-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: YT4PR01CA0286.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:109::6) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|PH7PR12MB5781:EE_
X-MS-Office365-Filtering-Correlation-Id: 1cc451fd-ab42-448e-f799-08df5633111f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|7416014|23010399003|18002099003|22082099003|10067099003|921020|261102123227099003|56012099006|261022115727099003|261022113327099003|261022075727099003|261026140227099003|261028144727099003|261026130827099003|261026121527099003|261022105027099003|261009223027099003|261021121427099003|261021123027099003|261021130227099003|261021135927099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	B1U38x6kKiSHWOSaCC7/SS7JN8xvDZ9cHVtCyHYF2Pl8v51fi9hK+bqSaSD3ga6LfcL5BumNVcjjApDOOwyM1hlCOxnZ3McmTHvNvzNH6tKhyr+GoP9L3psH3hZXYu0Rm6sFNgR6bW7P1r7kq4qJxrGgQO/kJHQZntGN31HHfSyX9WJD0d/6KNjGFXdV4cgf0FIOqAxEgufVe3i0LE+RVxt5AXkSAiIrsvutUrgyOmvWZ7O7CQGpLaZOptSF8wIUMooiCMsw3wgSJ+T1Y3sKTtQUVR3g9d038mv/ycMa5moWWcE955KgbypceQoEEv/PixHxqb8hotBjhsIqGcU3CrfZdPQR+jOzILGUD3BR4ZdQgl6CMZD6I25PjJmY5/VLUC8Fds9OSpaq3EdpfSZMJIZb7HJrVKdJHqIGbX1YpKde+EveoOWQLtnsPrk9UKExflvefOCIhAuV2JQm3rHyGr/PRHa3GaHLg63vUlkrRssYle8FsZsbY+sSG0wNq76ZBKyDKW6YAcPJ/TW/pM5UJBvVwfVvd/FQRykT0Cj4eo5H+pvWX7RKbeiCqT/boXKsDgHtte/mUIU4WfChT0jM8Ob+yMdcMMLtIg36uQMAi3RP3jP3JP1RFHKjSus1mEyQUmDwHGUmJ+b85y+1CEegQQEu/0MiHvXKDgXjQ0UwH+6iZ7xQy8U3QREvsKwXycSpUU8rc/cgSE7SYJvWW6RTkA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(921020)(261102123227099003)(56012099006)(261022115727099003)(261022113327099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026130827099003)(261026121527099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(261021130227099003)(261021135927099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kHD0QtTOHcPDkr+022cJF5A0Et/1HZjqy4RvCuZGJbCChhsnhWjTowohG5oS?=
 =?us-ascii?Q?j8XcITqCW0HS8d4x4YqVR8SL5HwR4nNFOLLpGDrq/iHdVN3x5gICn0bRQ4Io?=
 =?us-ascii?Q?bGcPi01EbTcFGrs8ucEv39wN+3ltY1TnmIPNkyrohTnQ3QSLyDr84ks96mkz?=
 =?us-ascii?Q?J0vZVK/PHV0UxwxPP6fhrA6DSDgy5nc/1extrCa537OM4tHJSfg+s0i9wWq1?=
 =?us-ascii?Q?V8KrVkfgYr8eBszFcbfauVPz59EqHGrUbcilW6afTGWH4kbp6i9URoIg+iBO?=
 =?us-ascii?Q?GFj67CJUUm5ehz23w2LxZqzMkU7QCZ1EyCOHvVoXRGfr8/51M+wQFFWqwiU8?=
 =?us-ascii?Q?rd6l10WJ0rKMWZ528aaVrqJAqJfdiHB4X3IO4mGhnjgO5gcuCxw8VvXEgZVu?=
 =?us-ascii?Q?p5z2NzhlaSsP3oQAYAuRUudKdilHXFCLU3TXou9nUK4OLEdvmf7Tgjh1Z2cq?=
 =?us-ascii?Q?51ibpEKq4sL/d7iqEtJIh5on4UZ0lkHjlIrgrRyQc60fCu+nOMqUZuRzMCMi?=
 =?us-ascii?Q?Hk21Xq7NKLvVvJn/bADtejSiBIZuR6YAmDihzsyO0PENjEACUxEnh1hlTUJz?=
 =?us-ascii?Q?yWA4QdTUR+6COtCkajHe7RmsokPPjpWZgrc3CKhzsJh9rMK0B98kmrEM9BBm?=
 =?us-ascii?Q?JF6va8nU3w/WVc0nT9YQD0lYTjDo3CWIBS/uMIda5SS5sGnhSBrQoZ2/MhyU?=
 =?us-ascii?Q?BCWPXN3HhHZ1mYhbz+L2lFOC42dLQilWZOk12sFYrQ3MlUAGzj+8ty8srZ1Z?=
 =?us-ascii?Q?F+JRchg8oHKSbmb9TB4W5FfaDccgaXZ40GrfHcQkGZ9Nm2ldj3ZjpoZk72XO?=
 =?us-ascii?Q?7xvJ33q3WmKSQNkuK7iFo7hO7PwH6d0N+CisiZVn62wQsztLQB4zQqBR4NXP?=
 =?us-ascii?Q?OAdmfniDCj6kRWskR9dT8EjP6SQte0QfeDbuoViHc+70Hw27CNM0VFZ4pTjR?=
 =?us-ascii?Q?tiv4p86VgCGcR6Dz7FCzcAri7xdwfBdf2pm68OJdgFzYtUV1VpKPj858LKZA?=
 =?us-ascii?Q?LiSVehkr5A6iFgFAm9QGZdb75gk/qANVsJsnbePBzcSIZSIVR5sSqLQH6hen?=
 =?us-ascii?Q?wKnCUr1i3Fnj0ZuT3OPuo9vHWpKlPFme9LaRpGczVdsdHIBAGsWDZQWpYBGW?=
 =?us-ascii?Q?ST25Wvuo4coLFkoHwDLs7PaGFoZomBmM4eXNZQDoVXeqotfD/minNZL1x0v1?=
 =?us-ascii?Q?vVKc3CWrxbA6nEmxjUbfp4vyJVnvz1VvxN05QZ/mRkXF10HBmU3uy2avDJjC?=
 =?us-ascii?Q?n2/pgS2v9OqiivY+uBhmivy0DIpJh1F5wE4el7l7hTTDRhSxofq6zoRlj/ED?=
 =?us-ascii?Q?QdILRd6Jnacsk7wYadK9JRTfubJ8aP3Dh29YAr2a3wVdWD55f25WRwqkkIe4?=
 =?us-ascii?Q?fALT3dPO82ALfHOAay0S3FCL4VCIAcInJ/Zt7hToM7Ckb+GSSnvYwmKKNWMV?=
 =?us-ascii?Q?glk/iyrtLQkrW2EHQCNmGJDFt62s4RgiaWQMXlhc327FroLzagFF9Cc9MUcv?=
 =?us-ascii?Q?dTnt8y03aievcXAN0d2v0UE57FDuBZ6fNtcobX2Bj3dqmIt7ug+l1E504nG3?=
 =?us-ascii?Q?5xLW0AUf/oS0OFGgLaRsj62Q08pYg5Az8Uvm5EJYjTD272vLgcpp725QV5DX?=
 =?us-ascii?Q?IP04KGWwMOHKajGFBCdCrU3eOvLcffva8ad32yXK+D1dWsz+0zq6xecyZF7M?=
 =?us-ascii?Q?TUHm34PcKpllRs+ZnbfsyJ8mNhQW5QLw3QJeLuHsd0Xbb8fO?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1cc451fd-ab42-448e-f799-08df5633111f
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:29:04.1476
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QkEKTnh9foVb11IBU3fhB8lkHYc1KmrjVb5OdxqlU5Fw07aE9zLnk26q/PnBJJUI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5781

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
Reviewed-by: Jiri Pirko <jiri@nvidia.com>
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

