Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796086351;
	b=ZhXcW1CRIQGCM/sGZ5DIIueZYxmPDwkSF/hOscZP79A6tdzO/5pBlrLrb9RbeB2RFiJ6
	 spdNQXvCieUY+FopOUDXK/PfdX8J7JnV6AL2OKlX1z2DG2jUlPoeVNd0OveRa6npgtvQk
	 3O7iZsymwRO4oRC58iAm9vFHFbuXbQMJItWLlL7w/d6UL1mNWxkmf+dMndAp/lbO75dmg
	 7cYuesK1B2a/WQS+60FMhayGx0rI4EONZg2qKZhT0r3xLZBTy8RCV6SoQrMP/t1aiJfcU
	 w5VniJeU84+Z9H5gPmKbiaZwEOF5wMJq3zbDih9OX9bL5B21WFARVJw7DhR2AqSAwgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086351;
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
	bh=zq+r7WIcdN5jVOeQ4LcqX3cNCGI9yHGuu/X/yP9NZEE=;
	b=Azc5wc5Z83fbZC2yqmGzJKCgbDPcCgQaLLXgX0EbtrUupovBJyXZLct5+lvDYQCRhTrp
	 x4OrmYGhjcbe0LF/RiV/SoswSW/If4osl7RGfQ5DzRWxUQRX5Wxgjvf899PlB+hmyiFtn
	 ffCTi5qIctoYIANk1A9XpXXUt3ObOZKEi5KXi1pBf+8CIkhsJBHgukRSVs9ZG1sednjpV
	 osM4ar64Q8qx1uV7zo7LoVMdf7YB985xb4y3u3N9AU2njWl6BZWu2KhKaEzqXna0lLiqr
	 vKliUcaXxLBw9EWxfCN3wHT9EEpMiE5ltbmE0Cep1Uipxdm+p/9f+9o09JVqH91RthA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oANpPGiK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.27
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010027.outbound.protection.outlook.com [52.101.85.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC99A606A320;
	Tue,  1 Dec 2026 00:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC99A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oANpPGiK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vbsF3b/D2FU9WT67fMU1/BtPSz3e0CBxrTMOBgeXHAIsTzNevse5bX3U+nw84C9cNUra41Xv9IDR/c4JgYHj8/EaXeuxFz9ShrGFRXr3Q8LEI23ll+ikOY3kRM+eOI3Q3WA5ur/zAuT/jzkd0vmX7sWur2pvdhfETmhemu2lzX1em1YgZKLmUqeTbIIylMV3rQ7WrpD3EjTuJiLM2ONfJ6acsZ2/51Oixg/4FL+PqqVNfQCQwP8dQoNRzeIkblVHNfO954PGGw8TtpNqnJoIJvmKHxSZj3FihMdq9jNN9nW4O5XZ7UkjT8bQi76Yvw6rbj8+xq2a0rKMEDJKCWcvSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zq+r7WIcdN5jVOeQ4LcqX3cNCGI9yHGuu/X/yP9NZEE=;
 b=vvZM8W86xLMhz1pG4YnVSKotzUvFpy8/XzyIOGrCbn7inP7cj80OaPeEq9i7/KcZaN/YGJ1OdW6dHvLNva/QObbFSgXdgmB3mbJ/ITHx2GTzaR1RCWVw/rnRE+Xca8OcQWr+vV9dwE41AXWBMaVpy+ZmW8IZp+Pql/E7mjZVhmY1DS7e14zB1wRp+nEs2akwvAshGnFlEKmUw700MimUsbfOBuFUWFw6glkzcbXuBUv4FOYQLlfxxu3QBkbAKL1c2PFI+dsZXxsjSENmsPnuDtWEQYq14fgH4x6LOh0adqdFBodgT242Phr7O6bDDUf4jUsd30zdnKgg+bRFLRw7eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zq+r7WIcdN5jVOeQ4LcqX3cNCGI9yHGuu/X/yP9NZEE=;
 b=oANpPGiKuYVlKK0MR8beuBrgxMal7tXR/uvz+7mQNk3pWTMl6/v1k8Amv1I3YUdhZjXUpcSqNxKj/b57d3GIKxH4U+cvxsbL7fJ10+RRGQslFlsmJjDY18pM09ORfswO9YtngUt7ffdXoQDLV6yksuc5NO9d5N3+irUTfGAvtficFGe3P5cyjloTytkSuEyUq+boi2Ktrk0X7kC6Ycy82p1As2sQWY5C7D6cf2t77hPrgtPRZ6k3wMyAnbW9ixenthgjZYkqQEkUfihMRAJAbyMGN19DPMO8zH4lqcv1znacm6a1FKBeMyqUycL8UPxmj05wh5d9+YJ5jCjqF9ISsQ==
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
Subject: [PATCH tsm 0/4] Start building drivers/attestation
Date: Mon, 30 Nov 2026 20:52:20 -0400
Message-ID: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: YT1PR01CA0136.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:2f::15) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: a51f7df8-b58a-40cc-1e85-08df4f455dfe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|11063799006|6133799003|261009223027099003|18002099003|921020|10067099003|56012099006|261028144727099003|261102123227099003|261022113327099003|261022105027099003|261026140227099003|261022075727099003|261026121527099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	bRX5ku4Auw4Xp6F4JvLa8J8jdoBXNrpU8bws+Cr0NeYxheAZ6+R5ZTMyafIFPGeiV1OgARnQcBx/IbyVOXLGTgCooAkhUs254mIDupUEkYpxR1YfdYwYJyQPU6DbHmKhZUpRZm5SVPManIpCurTUT9uZEgIRO9VFqx3GhI6vLW+9kpcvbpfAzjz9x3JO/iBJLYop3GFpM5hco6O48ReFUCUCVxoot+ZlRt5qMqMKVXiO90vTYH/2391AttwAv3/lHyRGrtZKPQclOCvB0CSOMORG/rL2ETJ0TQvuOPO6RvTOTYqtMZpfzqXraJKrifuoeo6IpzzwDYlOgLgBpeIU3friIeRvGx50Mcqz+It+jgbiFyCSVat074P9h84gYNI0w71eJ/D3FOuqXeBS14nIiZdkgtZM0qTVaypJKsDcepnfO+5dDSxZgTczhknpK089MtoN2Slj3SVD2M+PjfRQ/IbpeFCWbeKL2SSRtMgpWv4YwMZPg+E0oZxI2JcjUi+RG3E8R1hzSHUCEvDVQYunwWexmcn3XyMSe6+7jDJXVbqriPjeI0+LLxYukBnAxDsCUOHnxyi28hQjplMF1snI3g671GvXREdib0HUHOLglMX2oBJogms10CEhuRxKBDCLGiASxpXZYYuiTqoci+z/wEW1BkkvNvlNqof0yxAZLozF3E+sHf3QbhzxJ9KSde4r9VnF18gcUzPJVlkt1N7VZg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(18002099003)(921020)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022113327099003)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?lXrf8QIrvNBwyjbY7EcdfetFxuf/Dwjk2KAiV4N0GwDQ/l3XVV1RYLNcm0Jt?=
 =?us-ascii?Q?8cAIMSwt/GXAl97k7BFEglO7zTdaSWSHRGlAYC66JHXLGWIksqBXzJywgGpa?=
 =?us-ascii?Q?2v3bbIvSeXZc9kXYf5gCVuVe9KIfQyhPfBc6+zAG9rRaVhTdnPYDQcldfbem?=
 =?us-ascii?Q?I19CecDa5qcS3vm4t4NNjoZg3pR1m0sA/2k/BaTMR9C5gD59vrb1iZBB/sef?=
 =?us-ascii?Q?fbUp6V+vhydvhdkD3ueUdpwRK3rS7J3oEPZk69B82Bp05fNbGWeRgGljMQ6+?=
 =?us-ascii?Q?cycFUnruMqJt919c+7UqXfXMCSIL+EEhvtmlL6vMM47A2waKIYg3s/GAo2CR?=
 =?us-ascii?Q?4eWUKAMyMKfDbMZDezEjeZZxtDH5piPNXOgh3M8XdSmUrRCI181+3c+70VaD?=
 =?us-ascii?Q?yKZhkK1WG+b3J4iQnyB9y9/EBmH+c0aFOri5M3IhojcmVKv5rmmCJTlntB5Y?=
 =?us-ascii?Q?hP9WFeOlVDW1mAzTNLKNegi0OgGBiZiZbpNIeULW1kegzu4sWmQB3yLOwKq4?=
 =?us-ascii?Q?3cNTcsPoGhThZv33qD5pXFZcyzv90zoSfNpigd1tcCyS1stcmsYLPI5klfpn?=
 =?us-ascii?Q?hSIaAWNXA8/uwX/KOXwV1/pnkbbJqzwkM7Q1AtcTHZ3bDSUKTUWfZQvzErz5?=
 =?us-ascii?Q?wFC/DsVutXCzyaqos9gyVE0QwHuoR++71Fhd8krUQuAA5rdD2gX9RWSjNRyH?=
 =?us-ascii?Q?BHxY9CDLZ/MVVGXEgwCQQAXj/FWnJ2lCIDzKqIdUouSHOEfz8l9RtE1KZgFH?=
 =?us-ascii?Q?2IQ4KoNCEOs7xt5khCf9ps4o1D3AKfQSm1aderIyWaiyZUeG9hU7EYKeUa7Q?=
 =?us-ascii?Q?ojqnjKB8UZgHn4r6WzvMwO3QQZjN4wM3t3dijC9bR8AhAzm/sGrhGijwBxaL?=
 =?us-ascii?Q?W77oeS8A5tC+GWu7hWeC5kWsN2E5yu+hW3hGwMX/rLWn6afMSZ/OIIycy6E3?=
 =?us-ascii?Q?r5/1J/rBXMyg+7vvjjD9BcDoo1ETxsVhI5Fp/5zlWy9ZIeWRT9Ps6Vc8/SPQ?=
 =?us-ascii?Q?q0IB+pNFBi+xdcfuHIEGrlqlwwQLvKI84Tp72BX2ZMaOEHksqOT4ykUItDMe?=
 =?us-ascii?Q?acdOhin9rv+9XIXrLuLrmSuI5LHchMY7w/c1jQTS46YgJ6MTssWos2yIO+wW?=
 =?us-ascii?Q?bLHEMksK4m9oqn3NBzOK8VTK1HTwmwoMGuAR25hsQAotG0qW9p8hU1mRfvuk?=
 =?us-ascii?Q?Acox+2V1ovuv8PuyFj3EZVtzcIiNRnFjHrDpx6BCV3PBsfLmD6JaYmf86HFu?=
 =?us-ascii?Q?rZC5UdYHX2AVb+0CD6nqMG2VNNxUlK2rZeFH7hPHZ7ylsGJ1ropucDmtPjce?=
 =?us-ascii?Q?Rsu5TH+MjBJoCK3rD9APO3SNAB9IQSR2kBTjbXBLfLQDwlnkFFqn4Yshg5mP?=
 =?us-ascii?Q?sCxLjswwz1wqT+yxjjAWF+wX68qSVM5X4WfWGlMMiyEmOLikXUVGFR6ADeyl?=
 =?us-ascii?Q?3qaYweocOBqJjsa8n78BjwLMKrhL+8sC1phi5RwP0406rAI8aIptH7i88/Qu?=
 =?us-ascii?Q?ehzHNcZoEbCzpLMrUXWC1OJIcosmd/g+La6j4lo9H3CYYzawTpf2m6zK2pex?=
 =?us-ascii?Q?UVawJFhthOXPC7CD9dklZyVQnsUUlCJJtwjXPwni6YGx3PBguEpVOw6Z3gfB?=
 =?us-ascii?Q?1Cr3YF3uqf/J1NxBMW7u1QmxFMFvjNjlgAZgrxtExaXqDPPZvfQiznl6jQvH?=
 =?us-ascii?Q?ndzNWWRR1oqqTw25VD9OV+6SHenofARodjGNjzPlLi+YUq88?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a51f7df8-b58a-40cc-1e85-08df4f455dfe
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 00:52:25.8912
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tPO6gg2hXKR+fVD/VWa2m+pKuP8WBNlcA3/F0np1ZOhzpImggHjZolxo4/aW2pIl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8648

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
 drivers/attestation/amd/Makefile              |  4 +++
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
 34 files changed, 138 insertions(+), 114 deletions(-)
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

