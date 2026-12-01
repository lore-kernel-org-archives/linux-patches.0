Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796086352;
	b=HQw10Fna8ETV/eiXSaTIsg4OycQdeKPLnEnM27sCobde1Y4BuT1oSVQQECG+iA7pmSYz
	 SLvM29NkDZxuoTh4orm+67R4oUtcJUyAcozVB9ilk7Rd3DDQHRY2vcmxOAQQr7ad08nbo
	 7k0b8Y8bHWrrwcRLq4XT7ZZSYYAznPb0c96nsTlj5bvUqoRbPaGcj9cLS3mrwjqhPwuI5
	 uwQedje7X9f4HfH2S+1F8i3Ls/C67SHfQuiVBkagveG0xP1hXouquM1eUGmtm14csHjNV
	 ZkTG7grXvcSMqLNJBGiKhhf8CcBlS0L6EuoXjfgq/2jaJ1k79fzeU3y1zkbvmOcA4Qg==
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
	bh=wQf7AGatJhbCGwTOTTh3wJiCZZNivWW0Bl9OUz3LFVU=;
	b=ic3rLke4+/7w8v7DfxQLHYRlg3ZNvAxWGNuCLO9v7RftX3u02CjoG4PaAGGuYN3CXnny
	 o+enbiqfvIQcowlLNDVNKXtOORg/2XASQyo/nIoOMCe08yKrjcopXuDZHUlR9CynDYdxu
	 O1ebB73bYnDRIQOxF+nFcaf/RNf04vOlI3Q4fHrvUe6Su58Dns2qp1lKOEigSwLGFpcKI
	 6IygS26mRdRjG8TvKgGH6LR9gKwlpprv9DTLnZ9VsxQNXvswaKdz2Q508KvZSQfefvfAa
	 FgM5cu/VYmKgKEnuYSD4I4uKpEhqvMC5AZgIbIAKrTDGpwwb0movXCEhzgyT+slH7uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lwJjY0Qt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.27
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010027.outbound.protection.outlook.com [52.101.85.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38427606A335;
	Tue,  1 Dec 2026 00:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38427606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lwJjY0Qt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jmj1dDTCPhJXvnIYWLk2Ym6iTRaKOE1YIUqYKEx5kgIWwKQ2wfpKDYveeWyC6BGdbvDbWnZLgXBQVXZ9ZDz5GQ/+EOnHJZeKpIqK0swJqawZK/M+uATnSWgFxFA+4Dqjgi44NpdNwMT3rKoo5eYWxxfbG2pQDgbmRDjXr6HvwObpbb2fL1sWGDoFFGVirg1mL1MOnYttxz6mDm0r5pVLHQ8uJv3+87QcVHyKQIMbBJFioWAGe+tundT18UjZSj9p1s16+7N/lhNjFvX4ZUTA6pekFcwN5rhRl1jj7OyJ0fgY246VeI2zFN7EFBxmJA805lJMdhaYNOhYc2V0bvXHgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wQf7AGatJhbCGwTOTTh3wJiCZZNivWW0Bl9OUz3LFVU=;
 b=fcCa4DFIy0f4JnzMQpLPPrDvMNjUwQnkMVmw8/968mKGkQp+0y0SkkgMAL4GbJIcOCZHgJNeLdPgz+Lq7kUQAF5gKX+fD/y8NMEiC8ROxriOJCc198ptRdDbWzfSXWxD0PflqwmSw20yoPliFyJo2V2EXZmYzpVEYz02tueaC12df5GazwqWXDWB/z9WF2lv5oSJzCEe2A151gV1ROBPF2tcl/jokTDKMUoSG8lQwx6bL844Q5x1PoGL40ioFOy2GEqmVv5G07CZWxYXU/7SbXLcP3jPW0w+qwiZuhQPKt2ro6grSsgw+QvNUgfJJYHIcd29mq1DKBGJcg0A4ps0Rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wQf7AGatJhbCGwTOTTh3wJiCZZNivWW0Bl9OUz3LFVU=;
 b=lwJjY0Qt0ExvwyULsWvbLoBCPXu7LduPEA+Og6bnnQrsvyfVmybP2oQrXaTDdIbR04+Jo8XpzgM6Mxm5pFQfu/R4knTKEBRo/OXPoh+Sh9Byd/Cr/EaUzmZd+sswGOhthOf/3rIdgKQDe1hueFH5PDlJgy0Z17HHLs6BwtjoF+I5RNn6x8GJFDYtyqV6YiC/1L80+wZLpldsvyIiJATbgnvDZ6fHNvUi80nldO1TsljTDpt3xlG+1v/3emN33HC48oDD1K6y2qdtAZCZPr2hPi4n6GMqyt5WdBjuYt3KjGb4poY29QmXvV8sXfGFbr/TV60hj05UsyedE0UCTFMRrg==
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
 00:52:26 +0000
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
Subject: [PATCH tsm 4/4] attestation: Move AMD SEV Guest tsm_report driver
Date: Mon, 30 Nov 2026 20:52:24 -0400
Message-ID: <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
In-Reply-To: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: YT1PR01CA0137.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:2f::16) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 053cf5f0-f685-4579-b1a7-08df4f455e09
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|11063799006|261009223027099003|22082099003|18002099003|921020|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261022075727099003|261021135927099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	9KVAXhGgFBHk+pNRt1piryjQvy9lunq8dor74L/heMsuueOb6Y0JUFRseyCgzcxwt/o6vzcZtOdiNnUqmx1+EvlLtytlBMIVZBL3QzEjAdHyOpV+KsrmCPrmfD5Sh/cBzCcZ3AoTGAPjyZWbAJI6ESTu0fM/6mjwfLeaLdTfsRMXX2nB7mE6FKNPU2yfXmAYNQz87d5Yv8syM0/Rx6NXiYANGDWrdI84Kohmnv9/ceQ50Si2BclvEh2gUoT5JLehX3jtDWkmLE01OhxyFroiV1i5+ydwCIbCmgRO1ZiFcDSjJGgkW70wnhiMbA45kZkyTqo9uezIjzg7nXJbeyNF4CCkbpsrKcvkDgqpIQlIcP4zZc9DBUKaZnxqKUnQXdkfxXX4ewMmFGEVauSDv1fuwSVcYbdwYKT0ZkmQxHk8U/WpUBE8HG9CiJBjJzzfEchFOylqkAr2fupjF7DnVWN4f4MH97f5bJgFYP5CmvHqwDlG6cuMBtZLd+m4UQWx/niFF8IMRSYwoK69ebR3qcNoUkS+qC6GiSqee0L5UdVaxBNrgaAKcg91TZR1iWTHp+99ZMyqOlP1w1rYeAU4yLAPClWDKgRyHTySHmr4WkLcWGmLV0npHvoISezcEdTBpLRezBzlGyvsOXz1QdQ5FtQUoWPtWRDWSultRsOpzx+r8a5W82xi1V6vaahRXtyFUIhk8UPbetUi/kUH0j8QfktAdQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(11063799006)(261009223027099003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022075727099003)(261021135927099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?eZT3E6ZdwuYZ3w75/Jh/OrXRVLPFdnR1uFsEhT66NwbfZ/9RXCweMVSpi3hk?=
 =?us-ascii?Q?/z0zwFH/P1DD+3k0iVod0zIRs6yv4G5dwBeiJ2AsHA0L7fMDSWEDo5ZkZS8T?=
 =?us-ascii?Q?3T/pNpwgRBVCgzhH204TTXN7bf1kRuMRGHjHtA/lYt9SR1sO+bWMt/GGyATp?=
 =?us-ascii?Q?RMMOogYETN05Pw+K0xYrhmgIvyg65A1hz0mNF8rJ6c48dNTDzcOHzUObN+Y5?=
 =?us-ascii?Q?sj/GU2omeX1kCc7Ac4QodV59AK6SqoQlBBA3g4PACsSRwWE0qmQkOID0irVI?=
 =?us-ascii?Q?Ws3YiuRfTeqqMfpmJlD3A1z9H6/DKbPIuaS/YO/OFTIDM7os+2JsPdOE4qW9?=
 =?us-ascii?Q?ry9JcI0+j8blCJXRRJqzaAKGQ4MXERoXXCRPLYRZxd3HF1ksnhMrKnC6zIWo?=
 =?us-ascii?Q?k8iPktZn2pZrx3oqxfszJYzLfq3XXI5N/4j73gxVgUVZe3ME+4m6cWQnjB19?=
 =?us-ascii?Q?f3FD+8IIEenZHcM9zvzTgEZXfV1LVGuRUtwWPKuNWspqYnGSgad0AJqBdNff?=
 =?us-ascii?Q?BVVvb0UWyS6PKirRcGCyajssL+nSgmyfo41fKzkJdK2SeTA5SA464dEqEHS0?=
 =?us-ascii?Q?84YzT36TMPH5+ohxEhM7p8QN8ZlysJbC+lJZfukuGdNH/hGiqVvRdUj4HH4y?=
 =?us-ascii?Q?nT8psyjhYdOLr9/NyArEooaEKEf9uZgGP6vANt43DQoMks419Y7wLYplr9S3?=
 =?us-ascii?Q?tFHQ7qQIQhNRiMxXpXaFXGr05AxQiSgZtC7TlXGLOnifKsokETXuQhHe+w0/?=
 =?us-ascii?Q?G97b6uP4dOlX2pDuWc/BqhGmL4+VyUcejJjkMiaCHx7yD46oq5no4zbvB5QZ?=
 =?us-ascii?Q?g1Jc+hXkWp+3rS6mr2pqSUhktLNhsLQnw9Lgh9mJDQ6wNhZrSVgcqNNuMQWP?=
 =?us-ascii?Q?i3Y0sVXC7uWoEWDg8SLgVtRwTzmJ62IVlMyKumwwrx3pRCf2ncNAHwlK1llw?=
 =?us-ascii?Q?51+KRDtqraJvIiaa0pyYzadoqlhFkeu88dFNpHZzkjACNbNvjowoXMcUzZnx?=
 =?us-ascii?Q?cG7vwPDV+GfkXGij5rzbx8/GixYTgk8/vv/38cABA/fMbEL/uJSNyCi9smBP?=
 =?us-ascii?Q?9s/pRdQnp9M8X7NQwfK68/ZWSC1EsHIhWulxK6n9irsP3t3PVVZ6r2rEfYf9?=
 =?us-ascii?Q?PAa4lYGRiKetppuD1WDdAzqz7sWQNcX9XLL1KVjzsGRyGWJx4tWk+iSJ3O66?=
 =?us-ascii?Q?wfzkzE30QDBdHzOkgsQd1CcCvBnKleogjYzgzJfI+FQmJfyEyR8E9gMHfFf4?=
 =?us-ascii?Q?VL+8+P5PV3XJwOVUFatI6EThMH1ucByxwtxUhQTMIgf/JkIa8dGwgS33MSSz?=
 =?us-ascii?Q?WAYDZQfV32YRbuzSKOEYd5iI7HJZRkb0pTmREJ/U9HNBwBq33EoJTHmUF3Qm?=
 =?us-ascii?Q?sQE7pqTYEDOapajifFcQltFe9jh/hIbIIz0qH3dCN2UO+5/rQQwEidb3VF35?=
 =?us-ascii?Q?kXN0rwxJAErLjuVkOCJ/aMPV8/DM+r2IdZOPboFXLhCRq+o/IkX3yGagPoeS?=
 =?us-ascii?Q?XkDYFub77joHDX4aygXKY/4LaU9ivdNE5LFClsasL8XEWjgWx9e3lCVE9e5T?=
 =?us-ascii?Q?lNKbBtpvatcoL+TbtZYSOqgWXC+g3XXHqtAvXaippsMPNMdVovAj/qCbpb6o?=
 =?us-ascii?Q?H2BWRVV5AUXui56y1yNnlUIB51Gjfnu3gmjjxdAG1eq2B8fQ/OxdOV4BlgyB?=
 =?us-ascii?Q?/Eu2YHP3YjHMpkfGNhXogeiEnF0iTgAvqBKZs7X0J5GLS+PF?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 053cf5f0-f685-4579-b1a7-08df4f455e09
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 00:52:25.9610
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O/7bN/+LRqvuxpD+p2J3CJedLU6oSkSZFVcVCcvBDKXLVHUW+Asg8NYVno6UD5cb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8648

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

Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>
---
 drivers/attestation/Kconfig                       |  1 +
 drivers/attestation/Makefile                      |  1 +
 drivers/attestation/amd/Kconfig                   | 15 +++++++++++++++
 drivers/attestation/amd/Makefile                  |  4 ++++
 .../sev-guest => attestation/amd}/sev-guest.c     |  2 +-
 drivers/virt/coco/Kconfig                         |  2 --
 drivers/virt/coco/Makefile                        |  1 -
 drivers/virt/coco/sev-guest/Kconfig               | 13 -------------
 drivers/virt/coco/sev-guest/Makefile              |  2 --
 9 files changed, 22 insertions(+), 19 deletions(-)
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
index 00000000000000..c3203d2f184f0c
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
+	  reports using a GUID scheme to select them. There are no measurement
+	  registers.
+
+	  Reports are available in user-created directories under
+	  /sys/kernel/config/tsm/report/ with provider "sev_guest".
+
+	  The /dev/sev-guest misc device also provides report and derived-key
+	  ioctls. SVSM service reports and manifests use the TSM interface.
diff --git a/drivers/attestation/amd/Makefile b/drivers/attestation/amd/Makefile
new file mode 100644
index 00000000000000..2d2f5ca188813b
--- /dev/null
+++ b/drivers/attestation/amd/Makefile
@@ -0,0 +1,4 @@
+# SPDX-License-Identifier: GPL-2.0-only
+attestation_amd_sev_guest-y := sev-guest.o
+
+obj-$(CONFIG_ATTESTATION_AMD_SEV_GUEST) += attestation_amd_sev_guest.o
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

