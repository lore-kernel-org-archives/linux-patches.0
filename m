Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848150;
	b=vnEiuNiDYg3laNWOzkPXOpo2/e71yc1L+4rUNeD6z/ZnpwkVK4lJAS42FQ63S1j/TQ/u
	 M3Rzl8NJ+CqjavamLdOnOBKa6V+h+uQ+SKTKxEnA9BHHQUPowo2maw/+FD/FSzlAVK7gw
	 GIH9mwJ/dvXYcSXFIWGJqx5MasrcV4bApPp+njOWKeNSFBntl6Dw7Qn3gyv65y9fbsRSj
	 MdecU1nHJcCvltT2OaiOX0ebfV8H2OBFRrTNA0pAWP2voC47OyXHlUDWGeL3LHtdwSsKr
	 1c0soCeBUeEK9BhZQC4MKfuscj5f0SKVvHPz07of6qCGRIHM2m8uTBW7ZGLM/xTNRzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848150;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=wxTTfPcjNxEYU3XCXksY7WJWLbuvX3eJSJgjzSgDTsA=;
	b=YDb2YR2b/19xfXHdZ6H55qQqJDJc83pHnNkDdmoVsr7ZuEWSUI7zSPm57IAwvjVjAVLS
	 LnoJdwgkHUamUd46fMu0fnNolgQW5Qw+v+fQO4CSCJT8tInNoXS2Y2HvcgrrcF2Q7E89P
	 Pf0drEcaO7hRzjGTI9AmYlqXF6jmFAhmjs6bgu1ZOVfH/eajcgNIk5p63DZPJCmwmNKGc
	 OXsSuxpAUF0l584lDizSl1IXpocHWKBURgUiv7yVXgflsqRVZ0Sf888l8DRyNWqi9qgJA
	 6evt0QFC4hhfD9aFqYhuknNcB0TN1G5jhlDQ3BgG3RiCZj9HVcuX63oEdlVVkyatIDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hubp0tJY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.8
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011008.outbound.protection.outlook.com [52.101.57.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AA3606A681;
	Wed,  9 Dec 2026 20:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3AA3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hubp0tJY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=inaSLSoqwZgL6rbT+358bAKXNjYT7ldBk4PQjxmwdX23qMP+qHgBFjriegtwrCPqU3SA7JCc0LUsMRvk7OytZdrh3E8ByP/O7edbJ5n3W6ZbXWnutpaTKY3w98eaJIvEgmo9G30HmN9KExbjElyLm6MRkQRd518O6fImaqRp00D42J/jh5FPlwywb/YNWFCfZ1rukgTEwttE2OVk7bSi9iH4KW749gaOu/gKF7duhzGipCL3xVuPM/kuiQd7IS2pkMalrWFCnmHhen37fHHEn9pdNltwEoE3Ytoutp8eL7yrHe4QK1XLZ/dUDF1Wsw4jJ7CWOLuftWBlMVlPrR3D7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wxTTfPcjNxEYU3XCXksY7WJWLbuvX3eJSJgjzSgDTsA=;
 b=l5/yLLu9GV6D43AW3Irg0k2LvwHNq5xg4CO93UmzhdZAB9dJcsDpZmqV6CoOoFzyxe/mgXZyV+hiy/UzhjbWFtlI+ftp/Wg3KBdOiN2p0JgVB1xxr9JhFm9WjHGvC0K2jyOTXjNxdggWPvpmOVVI4D7VnVAaklwX6rCiFI6sBKQ/SAPClwiytVXYD822ejlfhMP0Of34zoQnNkuxxyIu6IM+XlbGLPmbJCQl7J81yIPQ29CebdBUbIhsNUzkWPzr0z0vEDjdmLgTb2gPgH7cef17q+tNSQzRAINwCtXNob5zxZ8dW45nrlrs+VDnocFVwZ0tSLrzagmi0Vpvvb6KAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wxTTfPcjNxEYU3XCXksY7WJWLbuvX3eJSJgjzSgDTsA=;
 b=hubp0tJY26vSMJKcmQvhe2eaWZi1oM0zNhufjXXXfuueLMuV4v6GNM6SzQj927spG02YW2k0V29R+zdB9g5D9mOrcRw7fJnCHIVX1x7BI6NudweP8Nq6H4QPrHIftr7a39wp5zdfbN3pzIYUjSFl8BamRUhbroV1EZVt3dWRiKg67U3CJPbidMHHUWHOelzf85yyPPzWhhvz6A8tHNGo/bA9DN63Kf8l48CGeQfvAP4ZZlu3kaL/8J6s06b4a+ERiGpkusj/ujBplwy0dz0NKvw2rzuhZWkn64eQ9ITqypmAVrPbEi6oWE9166i3SDhsOQDheY3qw6YJ1ZRvLNmN5A==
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
Subject: [PATCH tsm v2 0/4] Start building drivers/attestation
Date: Wed,  9 Dec 2026 16:28:59 -0400
Message-ID: <0-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: YT2PR01CA0015.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:38::20) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 1cf90ca1-f531-4bf4-a010-08df5633112e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|11063799006|6133799003|18002099003|921020|261022105027099003|10067099003|261022075727099003|56012099006|261022113327099003|261026121527099003|261028144727099003|261021121427099003|261026140227099003|261102123227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	EjU5xFLo0QxC7/EnDkHOCUmXOG+MaA8v9FXW4oG6f/52BH+JiS5DKUEZOJUS0Q5yY2OsfwcmiW3pmPvpdeA7tORz4GdcTaODlM0ymftR3ZYcmMhL9Sg5dxm6p6r5ed4DmVY/QimxqQzv5aBdbOOIlslAeMcN3pgD9gWPYlOUaucwqjzbG7SV7Ki1wMF4M27JCn4TIXDcg8pSulUQ6jDZgG00ffWb9gdRW45TlOt/0mED1nWNz79aiJdjbJOXlBSaaZP41NpzLJm9l/QG9soU1BeBzPqNdmJ36pRG/VzuG+6n1FLpblDX9iQVX141GWb/KEqY1ua8IBCriN9VUL1AZtWZfaPzwnrRXqU5ixOTbTAtQ9DxO9D+aZ9Bmxm9bpaheyTN3ogQ0CW45rxAkKgfoXQOY3Nad+6UFBTJ1rE909UnmH20/nMWD92ujHri48G7L/2WVB8tEmwu5Nt5cGcux3bjP204lWNpRn3tjcg8kVupyOUv1ZU+WS10jwcYsBFVCzxhqP0YglRbDBF+oNe+A8vouDagBrOtNPCMTBGqWX8icnrW/JwuR5aAU9014d8cnOVjdPB0MlRYU3l8yLenuilwt7me2WmxEVYkx/vIcNW/aSSu8hoOh2sPZ1JfeUbxpHckTo49AE2An601eforuka4NTY6Hz9eqQ5WK3/1cPQ/fq40Wn5MTu0Nvyr558r+K8rfz8D0CcmH+ta6pYnHFg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(11063799006)(6133799003)(18002099003)(921020)(261022105027099003)(10067099003)(261022075727099003)(56012099006)(261022113327099003)(261026121527099003)(261028144727099003)(261021121427099003)(261026140227099003)(261102123227099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?h0ghnCgJv6xLJNtxYNePUmdAzO+p+3DItPNx3lcZh73/dFSPjmHpGqmayDUO?=
 =?us-ascii?Q?6rJy1ifIRHYsJgmeclXcvbekZiMXz3F8cz9Zv/LHIwppFWT4C0sSIjj4//lm?=
 =?us-ascii?Q?SDMHNVWz5+HduA7dDmTAw2oCwC1lsV5qMcqQLLpi/zC+nzlHsouGHzxYFFxn?=
 =?us-ascii?Q?N1YbPKx2AdWsP+zYTKwA6t7ku2naXZ8po7oxTKB05mLMdMFP2Y63KegzCNk4?=
 =?us-ascii?Q?lSjNlJ4+6dQZLLnf8ZCy0iJ6MpxHV5xPJqaAfmAqGRsob6HfRxudbd0AxFuY?=
 =?us-ascii?Q?RaHCQb+/iebiXmTkEaFEWoCItXUsT1ZxjxuvSTsB9O/SUwMQklnBUSKQiU4k?=
 =?us-ascii?Q?pLYCJNEtUJKEKfz23cqU1QI4tMUhZLm7mopRu65fhEMULd0uwUmJcjEr0rg3?=
 =?us-ascii?Q?RiN7b8cDhao8i7oDMpTMD6+DYqIlqWMyAP0ukKQY47J0yNyzCiwNXbBda2pu?=
 =?us-ascii?Q?3gjHt9aunJ05N6dgQwqhx2o90i3EOJxu5gg03/fK8ekyCFhq1JHxuZCcMvna?=
 =?us-ascii?Q?rMZ4g6STbGZ5i0MS/WQIwFbmsUzBquqerIbP6s4lMR3PHYs2BkM1Y9kgSCFo?=
 =?us-ascii?Q?Cd+YzPLv74wu8Z4mLuIXZUCyqgc8a7tFLzW/3YEh23lGfTxFxL5iWYZTP5sC?=
 =?us-ascii?Q?5f20hIpoBI1QiNUFaNGb5GtkJ6SF8AXRv96dFzEF+PpjhyXffKrWnAUZszH4?=
 =?us-ascii?Q?xCbellZiUhHBnW5Dr4UBDw7yP9pIWCeqsxjNaH84F1UIW4zVR4UFaTN4HNUy?=
 =?us-ascii?Q?mIMl5x09v6t0usCKtzBSIP6vsH0wSmWtdZNjuGBXtZ27BWMHSCTGM6f8Bn4P?=
 =?us-ascii?Q?pCMJLfLeaa0pKKFhphEIl9SwglQm7bg/WOrN9vaVumouu9xRpmP6ZA6ZE6VA?=
 =?us-ascii?Q?PH0dnbwcZK+63mRFlSf/uJICdBsLd7JoKcigYtO6qdiTCU9g1NuS6hQCnhY5?=
 =?us-ascii?Q?5mtiLd9SijuZCGAzSIFTGY3/gUz04upcwjsL3qkiTMqUTyU6LsNt4TVtIiZ8?=
 =?us-ascii?Q?p5PfpJ6wfaxMwprvLZxwu2QMp7iae6LLajHPUZddbyCZFw4CJ+1DaZ4sMn9x?=
 =?us-ascii?Q?Vx4cqKJTOpQhfNFvpSe9uAmwvi1BFXcDMCvPyNLShfeTyZ2ukQWIodmyVECH?=
 =?us-ascii?Q?sAg6v5/AOEFIKKVisaMqlygyqNhV7gAGm3/sLUIIESxLnbvjZugQSfmsdCBZ?=
 =?us-ascii?Q?ah3VMnCqehIFt60FFcToYI0PGp+Kq6a8dGEyDLxwQ0UhZAiVb7Mdsl4dwMrU?=
 =?us-ascii?Q?1NPOxlX6dAEd+PbH/L3faqhRDuLuOs4PYjiE3PfxU9N4QUDrg9sEEwMSLVwc?=
 =?us-ascii?Q?TcyVI8Lr9WHDE6O5ab1QfxD4f4IFHmPKWfEvNeJ6m86Agt5nDqeczs91BqNf?=
 =?us-ascii?Q?X4TxcXQgCJGoe5iMekfYr+O9yzz+4xzFyuatl6Y+V1Nov3j2s0Xlken6RKav?=
 =?us-ascii?Q?1rkECSyTLuVaDQwf4dVp5h6KC79QqkWkjfOtW0CQ5smd9ku1IX9AMqVeRWMV?=
 =?us-ascii?Q?wk2xDQs9o84+g39cEdoYPhic4Hx92341FscBQNVj6QoO9kYBtSGa2TyC0Lpd?=
 =?us-ascii?Q?yjtZ6JGc4NqH1W6SqpLJoOnlCRNK72UiOoYzSaoQX6rQ/Wc33NmBXVRgrXtP?=
 =?us-ascii?Q?3AfFAMo8wmou99HbGnlX1uYudDE7TnZduLU0FcOryNvbVN7oPQsO72sf580+?=
 =?us-ascii?Q?DRM8H9S5a31jqnzEoUOpBvMc+qWebo2lFSEe1GycpEu9gyz6?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1cf90ca1-f531-4bf4-a010-08df5633112e
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:29:04.2352
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Hf3Z/PjsyHJ8m3t7bgeKk63Yr4AYhPlurPtZq2Hmohx5PyYnTXWFZIoe2Pw+aul4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB999305

Move tsm_report and tsm_mr, along with all their drivers, into
drivers/attestation. There are no functional changes, but some modules
are renamed to consistent attestation_* names.

This largely just moves drivers/virt/coco/* stuff to drivers/attestation
and makes some adjustments to have per-arch subdirectories to hold all the
stuff. virt/coco was OK when this was only going to be used inside
confidential VMs, but with the new coming needs for bare metal and host
support under the same umbrella it isn't a good place to build an entire
subsystem.

The attestation subsystem is intended to support drivers for all Roots of
Trust (ROTs), both local to the CPU and on-device ROTs accessed through
SPDM. A well-known example of a ROT is a Trusted Platform Module, though
many different specifications for much simpler ROTs now exist.

The existing drivers are all for the ROTs integrated into confidential
VMs. AMD, Intel and ARM each have an attestation ROT linked to their
respective implementations.

A following set of drivers, like ARM FIRME, will start to bring in non-TPM
ROTs on bare metal systems. The kernel SPDM implementation will also live
here and use the upcoming enhanced uAPI.

Eventually we hope to provide a kernel multiplexer so that in-kernel
users, like IMA, can access any attestation measurement register instead
of being hardwired to use only the TPM.

Several reorganization and cleanup passes will be needed after this to
turn it into a well-formed subsystem.

v2:
 - Update TDX kconfig text
 - Preserve sev-guest.ko module name in the unlikely case case someone is
   using vmpck_id
v1: https://patch.msgid.link/r/0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com

Jason Gunthorpe (4):
  attestation: Start the new subsystem using tsm_report and mr
  attestation: Move the ARM Realm Token tsm_report driver
  attestation: Move Intel TDX Guest tsm_report and mr driver
  attestation: Move AMD SEV Guest tsm_report driver

 .../sysfs-devices-virtual-misc-tdx_guest      |  2 +-
 Documentation/driver-api/attestation.rst      | 36 +++++++++++++++++++
 Documentation/driver-api/coco/index.rst       | 10 ------
 .../driver-api/coco/measurement-registers.rst | 12 -------
 Documentation/driver-api/index.rst            |  2 +-
 MAINTAINERS                                   |  5 ++-
 arch/x86/coco/tdx/tdx.c                       |  8 ++---
 drivers/Kconfig                               |  2 ++
 drivers/Makefile                              |  2 ++
 drivers/attestation/Kconfig                   | 23 ++++++++++++
 drivers/attestation/Makefile                  |  9 +++++
 drivers/attestation/amd/Kconfig               | 15 ++++++++
 drivers/attestation/amd/Makefile              |  2 ++
 .../sev-guest => attestation/amd}/sev-guest.c |  2 +-
 drivers/attestation/arm/Kconfig               | 12 +++++++
 drivers/attestation/arm/Makefile              |  4 +++
 .../main.c => attestation/arm/cca-guest.c}    |  2 +-
 drivers/attestation/intel/Kconfig             | 13 +++++++
 drivers/attestation/intel/Makefile            |  4 +++
 .../intel}/tdx-guest.c                        |  4 +--
 .../{virt/coco/guest => attestation}/tsm-mr.c |  0
 .../report.c => attestation/tsm-report.c}     |  0
 drivers/virt/coco/Kconfig                     |  8 -----
 drivers/virt/coco/Makefile                    |  4 ---
 drivers/virt/coco/arm-cca-guest/Kconfig       | 11 ------
 drivers/virt/coco/arm-cca-guest/Makefile      |  4 ---
 drivers/virt/coco/guest/Kconfig               | 16 ---------
 drivers/virt/coco/guest/Makefile              |  4 ---
 drivers/virt/coco/sev-guest/Kconfig           | 13 -------
 drivers/virt/coco/sev-guest/Makefile          |  2 --
 drivers/virt/coco/tdx-guest/Kconfig           | 12 -------
 drivers/virt/coco/tdx-guest/Makefile          |  2 --
 samples/Kconfig                               |  3 +-
 tools/testing/selftests/tdx/config            |  2 +-
 34 files changed, 136 insertions(+), 114 deletions(-)
 create mode 100644 Documentation/driver-api/attestation.rst
 delete mode 100644 Documentation/driver-api/coco/index.rst
 delete mode 100644 Documentation/driver-api/coco/measurement-registers.rst
 create mode 100644 drivers/attestation/Kconfig
 create mode 100644 drivers/attestation/Makefile
 create mode 100644 drivers/attestation/amd/Kconfig
 create mode 100644 drivers/attestation/amd/Makefile
 rename drivers/{virt/coco/sev-guest => attestation/amd}/sev-guest.c (99%)
 create mode 100644 drivers/attestation/arm/Kconfig
 create mode 100644 drivers/attestation/arm/Makefile
 rename drivers/{virt/coco/arm-cca-guest/main.c => attestation/arm/cca-guest.c} (99%)
 create mode 100644 drivers/attestation/intel/Kconfig
 create mode 100644 drivers/attestation/intel/Makefile
 rename drivers/{virt/coco/tdx-guest => attestation/intel}/tdx-guest.c (99%)
 rename drivers/{virt/coco/guest => attestation}/tsm-mr.c (100%)
 rename drivers/{virt/coco/guest/report.c => attestation/tsm-report.c} (100%)
 delete mode 100644 drivers/virt/coco/arm-cca-guest/Kconfig
 delete mode 100644 drivers/virt/coco/arm-cca-guest/Makefile
 delete mode 100644 drivers/virt/coco/guest/Kconfig
 delete mode 100644 drivers/virt/coco/guest/Makefile
 delete mode 100644 drivers/virt/coco/sev-guest/Kconfig
 delete mode 100644 drivers/virt/coco/sev-guest/Makefile
 delete mode 100644 drivers/virt/coco/tdx-guest/Kconfig
 delete mode 100644 drivers/virt/coco/tdx-guest/Makefile


base-commit: 08b2d931027c237d749c934bcad406a79818123b
-- 
2.43.0

