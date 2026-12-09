Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848156;
	b=ahHeLrArYf7K0XNe62hlGGiLGgo8tfMRJ7CKCaac1MfaZ1uYzPPpUjopd6At8UAeaEmH
	 pldjJFAhnyKH/ULMHtHKE6nogaGC7/+D4+/Gvqku2QLuOwuCIyz9xBPMs3qVZIW+/O2Il
	 GgGHmTz2wjMORfpoU5K822KuzjHOO3vHUG9hwlicW8ASs6y8Vu7Pf4bRMULtK4+QdAcOr
	 osWchypmNdc7Y+wGvPkU0MJA7/F1waqS9UQnJinwMpsFssS/zQH1MlYHAiNLUkP/6U410
	 T7sNpvc6S3YVEzoz1zDm8IHMEJjWg3k+VlwLjSVH3RjbbKOfcsUpb/siph6yPuszLYg==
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
	bh=WlH8+75FMg0JRnPiGysZ5nEu747ka14/lvlz2y8MSxM=;
	b=BsjO9rldDhKmjRioGZhPtbbHEGVd8vqp84Rjbtm/Gz3qpc6Cx+L0oKggw4e0Ub1APZHn
	 l1oihX33xEXtd6H+gbipmyYm74eCt/aH/37caOBMQqBkQ4G+uUDk9FPcrUQTKrYAqkada
	 5sjMxvUIqoL3SP/sHmt6b9XoCXnhfuGKmgZg8YsQ7zLbcbCTRduwAvuPYZkqLh1preuLf
	 I4sbvGaMEfMFSVCSGBV4swXxBzW9UvPmitcxH84u9R/6aA/5D1qtB1Hh2JOCtFTOFKu0s
	 SMzdxjq0EIG6Ovmaxn2eW2QjibijqAD21af3LIL+dGF+Qnwk+bjJ6erRMac2VVEHYmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ASk6LGjU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.8
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011008.outbound.protection.outlook.com [52.101.57.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DF6606A336;
	Wed,  9 Dec 2026 20:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42DF6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ASk6LGjU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xClnBlZ39TZk9c0fTbvLhQmiR9evGEs4IYb89OlA50NXcw/2kOIXfmojpk22c0UYy8IypBSQmfC7kcFtwtwZp9xMHOVK5M/12xYCUnNdJxCKvVDDmWkA0ki2qtgRClBDubbyMWvKBESj90Rc8x9fMoySj6YV1TXIh/82qPIRaIfR9SzNggb9z8vVjYM4tO+EvP9gS3S5f1gI9bAXnepDtiZ8qdygLvkEDx4wqx2HRwgkK6ZdXIX/FTo3ou7t395kMfZsxudB3OOFYiIh4TYR7aWmUe0y85q2hYdDdQzK+LvV1oTgrEl6r70q6SPsQ8B21JejEqIYEBmYemipt8wTcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WlH8+75FMg0JRnPiGysZ5nEu747ka14/lvlz2y8MSxM=;
 b=ycHsUb6BWFzo/Ldh/NXwNK8p4fG0G20gHa8gFI3uOY1boumKog64tLpl3sTtN7YkbpmfPLNGFGPo39Kfkzk3sMjAePDVbkVEGtdIzOdxNxl5BliNQjhSNBToEbizdTDpxkkjk/DWIaZ45qOgx8VFKCFjzcpkQ8JMMuNNlzBYBjkAWU/ICbEHOTHK+bVdeQCyHqwDCeycfcSzLluWm6TAx48FwGyDNWxvM1Se/f2lViD+EeJXItfOEFsKtuwSSsvin1LauBWBJitq5biSVLzRCgKUJTQ/MrlCJXpuuiBqYKJ2tZP2SuvOSjySktJww2gSg+cPAhg+0MvOhaLk6XulHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WlH8+75FMg0JRnPiGysZ5nEu747ka14/lvlz2y8MSxM=;
 b=ASk6LGjU61mGLQHIvxucrgOBUpejTmbbBehdrCgurIcx/QM7/oN2wjWExcTgkh7A5njqqp34LG5fVhUstXJF0ciMEoELCVcr9PlEKye85RxfGXdh5ezbTZaDNVsffx/phSRlpNPobAZlavUtpv0UDbPHvBJyIBBEZIj+2qJu3gg0SW7noXkdTTmrG0VTgVrRwDegOtgOmPA6bdUvrSlmvgZyj+EHnb/VXAs8K/BYUZ7ZWL+uIUBb6GWqEhK52if4SaCEPAEuw6hcAUAHMYARrr3Y+x9YarJGJ2fdpp/w9SPvJCcleM/j8LAH2aBTLPvsFU9iLSpry5L9y9kbrL//nA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by LV1PR12MB999305.namprd12.prod.outlook.com
 (2603:10b6:408:3f8::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 20:29:06 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 20:29:06 +0000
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
Subject: [PATCH tsm v2 1/4] attestation: Start the new subsystem using tsm_report and mr
Date: Wed,  9 Dec 2026 16:29:00 -0400
Message-ID: <1-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
In-Reply-To: <0-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: YT4PR01CA0112.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d7::11) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 13e98db1-3994-44d5-89f5-08df56331148
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|11063799006|6133799003|18002099003|22082099003|3023799007|921020|261022105027099003|10067099003|261022075727099003|56012099006|261022113327099003|261021135927099003|261026121527099003|261028144727099003|261021121427099003|261026140227099003|261026130827099003|261102130727099003|261102123227099003|261021130227099003|261022115727099003|261009221227099003|261021123027099003|261102124527099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	Tovz7izLVs48C/f3Q0BTHvgr8a3KbZ27F1x1Y/UKA6IxlYmfrh3TK6muike6FH6Uo6WsHArf1Oej+nyjCHEM77kLN4Dbvf+8cPM35q/XPzhq/NhLSmNvKErH2mvqLgqRfHgqPSNzhxUcA8d/KbZ92XOAgJNX4arvHok2lfqjt3dl1UjuNEQ1450jiWPyOeuapgX8Y8djmYn56jkDi9y9WAzHQi/gtier3wpRqeXeVOKA0mXk+tN6UzgqXgV48GL++Fi29zhRbjSxEkLm/iXjjJwjKbDJK/VjEZca8iehECU6nSE72JLfMeI8oLktiFsoWsqW3ki7dNKRuqsirRCsMjjvpiTv8EfSP8YcYkHaWZ65LQajIerhBur5/AV6DdNx98stjcZtXSvqBhBnmGI6ah8EfEBBFaql9O09t54gOJncqK9m5mlElvX3sdwG4pzWPCqVDlj3xhVD6Hk5KCIQCPy5sqOIjAftw7zUjYpQKniyHV9BCF9xBbDbRSzpkC4fvAgLJc3MOnHQ9f5spXS6idOTgls3a2gvUB/fgj/Mq1s7L4ppe7hFN1Csld8paKACKyvhYDB98wB97vS4kdggj69HTGvAPmLQImg2pt63294foC/+NkHsM/C5CFxmD2sNELMveznn/jUWnFQmulU6uMc6eqpx87F6HWLvEc4W7OBAxVv/F7K9sFSCdhCEQ6aEJ6tiC5OiEJ/Vtc4b2sQQ6Q==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(11063799006)(6133799003)(18002099003)(22082099003)(3023799007)(921020)(261022105027099003)(10067099003)(261022075727099003)(56012099006)(261022113327099003)(261021135927099003)(261026121527099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026130827099003)(261102130727099003)(261102123227099003)(261021130227099003)(261022115727099003)(261009221227099003)(261021123027099003)(261102124527099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ieAO6PF62rFVREZVISiwhNEaHcZzMPhDgopyhBCGuw/JaS0cywcpZl8jZx5Y?=
 =?us-ascii?Q?JYz0KUz67pjTodbqBMN8fFAxa/mbifPA3qqGPS3u5Jw9GEPMV4pHGMaISE8c?=
 =?us-ascii?Q?EvBxgkPNSs57QpV3qWzVG6vMf48PTElTY57+dFUa2OgAVuslYOM3gWzaMPZv?=
 =?us-ascii?Q?C4GReFdB/0L9T1i4kQbvUjBwcNicL/InI/x6/MJVBB8gAS59q9ctk6fdpuN8?=
 =?us-ascii?Q?eV4sAGslakGLRO68Qn1PQsm2FayRosd/26KuRAQDjgClDOofr7dcGTmvimlc?=
 =?us-ascii?Q?Qlqd3t5H3xvb4wpCmwzOQDm8yxbxmqQCLvBp5Tb4q7PR5nNRq7WUA9NMIHWL?=
 =?us-ascii?Q?vunCoJBPsNuhhr2XA4SGBXdBkL84p165UgxdvvKM0Z+aTzXrY+rPnQLj+YSd?=
 =?us-ascii?Q?o/GlbZJP6s8ih+5PBrIy1YsZ+jnH8A4olBNn3Fw77TAlLlP1ki7iNRd36uUo?=
 =?us-ascii?Q?YmlPcqt2jO8ytH49vLzwpEoUF5wrjsRAKBTOEWQKPfmnmiDMjP8vMkhb1dKH?=
 =?us-ascii?Q?C7A7c//ebHOkQLWfd4xAIiKEtKhwKEVKko1qh5N2+MCJyoPe7p/4qcwT8Vux?=
 =?us-ascii?Q?lPCHpu19xtaKBb/lCOlPVswT98RpKRPVTQESl80Fg5NVGX/bbsprm4/H8IYh?=
 =?us-ascii?Q?9Xd8ZVsRjyC81HtUt2U7p/qB3xqVqPL4AyBg+1Ibbswobpx91y4gZ7IjxSfS?=
 =?us-ascii?Q?UNBIju1fbtSqHrGCTXIUzELUji9B1KUiqDSKYuy69FvDrGXx0Rozmk/9Qvss?=
 =?us-ascii?Q?UNEcy50+c+ep+MewuSizgcp4B17D5biWC16jX429cM2x76Op/HwkNihlJ3Im?=
 =?us-ascii?Q?IkvHOQrbro0nna2P9HpnW4iB0FEsoF/m6p8ngATa/S52y/tVED9CFk0XfC3c?=
 =?us-ascii?Q?1khY8XvfZMxhMIMm17iNK9AIV6lXjVvUnQ5bidmWWDQZI/X21Om9B/Bg19nb?=
 =?us-ascii?Q?At/9ex2BboHoKTXS0KMGHsAWJ1l7LOeCBx0ANdbh5XnlRqBipAKTDPR4ri9Q?=
 =?us-ascii?Q?59X7XdMeb/wqgqY++zUNWkVXa+tfZYyQi6XebH4BLm9WbFAZMY4f9e0YOIsa?=
 =?us-ascii?Q?6Q1ff9gdFVwO9gT1InSOb86cMgj91QtIbtcX6EGzIJgkLr4SsShBtI7Bsrbn?=
 =?us-ascii?Q?13V5T8EQnjPe8u3Xctduk7xLz62cYXe8jZdIuf3ODo5ihtKfXyqK4QiixtAr?=
 =?us-ascii?Q?cpoBgu+ZvO5NZV/OFfP8tMvyqpqISRx5QIos4XR+CTcR7F1uZrsFTOuiQnGo?=
 =?us-ascii?Q?qosVi2jUjEKF6cQzrGA9aFetSrgER0+hizMgYAv+WJmrN6rwIAoqKz82365d?=
 =?us-ascii?Q?oYI9+BiCgwe1nXOHkMeo+afTSnHalZ/Ae6g4gOLXAHKvF0mBs5tH9JE0Ux68?=
 =?us-ascii?Q?DsHaokjQdBZALYsFj0PSZbWSoj4aM+WIARmpXXA1zfUh0i0W40YU9ItYYx4a?=
 =?us-ascii?Q?lsLx/5k6n8xO3Q85O34xvSv3vDWAmsxtlgCYM6gVkxO7vcNauvTZPekHCiaA?=
 =?us-ascii?Q?SOh4EK2u1jgOwX/OHg2WMRbBS/MqksIp/h4woLDTsUvZeuwDhj5arg9JF2Up?=
 =?us-ascii?Q?d107CNC3bcIxv2c5Gv//wcEYkxPqEwjtWeqk9aPCXCF5ZLlM/x8CiaPBGYUN?=
 =?us-ascii?Q?SXwsgf/EEgl6MVCs2TNFJt16ZmCTx3mjYs79J1vWxFmat01FrMLBK0VBiyXI?=
 =?us-ascii?Q?f3S2ggpEStNPFY/kUn6T2o3wR9T+4YEcRBTOkTJolzB9WWIJ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13e98db1-3994-44d5-89f5-08df56331148
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:29:04.4769
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KQALxK8J+0+6gnKBsvqQ6qq20/VLz2VWRGDTJdG/lIoOZJlxvGqW9ZkDY+KUwWPU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB999305

Create a basic starting point for drivers/attestation by moving the
tsm_report and tsm_mr core code into drivers/attestation and revising the
Documentation.

The attestation subsystem is intended to support drivers for all Roots of
Trust (ROTs), both local to the CPU and on-device ROTs accessed through
SPDM. A well-known example of a ROT is a Trusted Platform Module, though
many different specifications for much simpler ROTs now exist.

In general, a ROT is a HW device that securely holds a private key, can
generate signed evidence reflecting its current state, and often includes
a measurement register system to create a tamper-proof log signed by its
private key. Sophisticated ROTs may also provide functions like sealing.

ROTs have become a significant security technology in the server space.
They are used to ensure the supply chain has not been tampered with and
to confirm directly that devices are running the expected, untampered
firmware and software.

tsm_report and tsm_mr each implement half of a ROT. tsm_mr allows
manipulating the measurement registers that tsm_report produces signed
evidence over. As things are restructured there will be one driver for
the ROT, and the two uAPIs of report and mr will continue forward using
that single driver.

Ultimately the subsystem should encompass at least the following devices:
 * A simplified TPM interface for quote and PCR extend
 * AMD CC VM signed reports
 * ARM CCA VM signed reports and REM measurement registers
 * ARM FIRME bare metal signed reports
 * Caliptra open source ROT
 * Intel TDX CC VM signed reports and RTMR measurement registers
 * SPDM protocol over PCIe DOE and other transports in bare metal
 * "SPDM" evidence inside a CC guest using a TDISP device

Reviewed-by: Jiri Pirko <jiri@nvidia.com>
Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>
---
 .../sysfs-devices-virtual-misc-tdx_guest      |  2 +-
 Documentation/driver-api/attestation.rst      | 36 +++++++++++++++++++
 Documentation/driver-api/coco/index.rst       | 10 ------
 .../driver-api/coco/measurement-registers.rst | 12 -------
 Documentation/driver-api/index.rst            |  2 +-
 MAINTAINERS                                   |  4 +--
 drivers/Kconfig                               |  2 ++
 drivers/Makefile                              |  2 ++
 drivers/attestation/Kconfig                   | 17 +++++++++
 drivers/attestation/Makefile                  |  5 +++
 .../{virt/coco/guest => attestation}/tsm-mr.c |  0
 .../report.c => attestation/tsm-report.c}     |  0
 drivers/virt/coco/Kconfig                     |  2 --
 drivers/virt/coco/Makefile                    |  1 -
 drivers/virt/coco/arm-cca-guest/Kconfig       |  2 +-
 drivers/virt/coco/guest/Kconfig               | 16 ---------
 drivers/virt/coco/guest/Makefile              |  4 ---
 drivers/virt/coco/sev-guest/Kconfig           |  2 +-
 drivers/virt/coco/tdx-guest/Kconfig           |  3 +-
 samples/Kconfig                               |  3 +-
 20 files changed, 70 insertions(+), 55 deletions(-)
 create mode 100644 Documentation/driver-api/attestation.rst
 delete mode 100644 Documentation/driver-api/coco/index.rst
 delete mode 100644 Documentation/driver-api/coco/measurement-registers.rst
 create mode 100644 drivers/attestation/Kconfig
 create mode 100644 drivers/attestation/Makefile
 rename drivers/{virt/coco/guest => attestation}/tsm-mr.c (100%)
 rename drivers/{virt/coco/guest/report.c => attestation/tsm-report.c} (100%)
 delete mode 100644 drivers/virt/coco/guest/Kconfig
 delete mode 100644 drivers/virt/coco/guest/Makefile

diff --git a/Documentation/ABI/testing/sysfs-devices-virtual-misc-tdx_guest b/Documentation/ABI/testing/sysfs-devices-virtual-misc-tdx_guest
index 8fca56c8c9dfe6..44f7e82cc316f5 100644
--- a/Documentation/ABI/testing/sysfs-devices-virtual-misc-tdx_guest
+++ b/Documentation/ABI/testing/sysfs-devices-virtual-misc-tdx_guest
@@ -14,7 +14,7 @@ Description:
 		https://www.intel.com/content/www/us/en/developer/tools/trust-domain-extensions/documentation.html#architecture
 
 		See also:
-		https://docs.kernel.org/driver-api/coco/measurement-registers.html
+		https://docs.kernel.org/driver-api/attestation.html
 
 What:		/sys/devices/virtual/misc/tdx_guest/measurements/mrconfigid
 Date:		April, 2025
diff --git a/Documentation/driver-api/attestation.rst b/Documentation/driver-api/attestation.rst
new file mode 100644
index 00000000000000..15092bea90f770
--- /dev/null
+++ b/Documentation/driver-api/attestation.rst
@@ -0,0 +1,36 @@
+.. SPDX-License-Identifier: GPL-2.0
+.. include:: <isonum.txt>
+
+=====================
+Attestation Subsystem
+=====================
+
+Attestation subsystem is intended to support drivers for all Roots of Trust
+(ROTs), both local to the CPU and on-device ROTs accessed through SPDM. A well
+known example of a ROT is a Trusted Platform Module, though many different
+specifications for much simpler ROTs exist now.
+
+In general a ROT is a HW device that securely holds a private key, can generate
+a signed evidence reflecting its current state and often includes a measurement
+register system to create a tamper proof log signed by its private key.
+Sophisticated ROTs may also provide functions like sealing.
+
+ROTs have become a significant security technology in the server space. They are
+used to ensure the supply chain has not been tampered with and confirm directly
+that devices are running expected untampered firmware and software.
+
+Measurement Registers
+=====================
+
+"Measurement Registers" (called a PCR in the TPM standards) are used for
+creating a tamper proof log. The register stores the current top of something
+like a Merkle Tree which chains cryptographic hash functions together to reflect
+the current content of a dynamically growing log. When the ROT generates signed
+evidence it will sign this value which allows verifying that the associated log
+is unchanged.
+
+.. kernel-doc:: include/linux/tsm-mr.h
+   :internal:
+
+.. kernel-doc:: drivers/attestation/tsm-mr.c
+   :export:
diff --git a/Documentation/driver-api/coco/index.rst b/Documentation/driver-api/coco/index.rst
deleted file mode 100644
index 783c8b033547ef..00000000000000
--- a/Documentation/driver-api/coco/index.rst
+++ /dev/null
@@ -1,10 +0,0 @@
-.. SPDX-License-Identifier: GPL-2.0
-
-======================
-Confidential Computing
-======================
-
-.. toctree::
-   :maxdepth: 1
-
-   measurement-registers
diff --git a/Documentation/driver-api/coco/measurement-registers.rst b/Documentation/driver-api/coco/measurement-registers.rst
deleted file mode 100644
index 962a44efa2c027..00000000000000
--- a/Documentation/driver-api/coco/measurement-registers.rst
+++ /dev/null
@@ -1,12 +0,0 @@
-.. SPDX-License-Identifier: GPL-2.0
-.. include:: <isonum.txt>
-
-=====================
-Measurement Registers
-=====================
-
-.. kernel-doc:: include/linux/tsm-mr.h
-   :internal:
-
-.. kernel-doc:: drivers/virt/coco/guest/tsm-mr.c
-   :export:
diff --git a/Documentation/driver-api/index.rst b/Documentation/driver-api/index.rst
index aaf5d76ed074ed..3f32af5ac8b91f 100644
--- a/Documentation/driver-api/index.rst
+++ b/Documentation/driver-api/index.rst
@@ -80,9 +80,9 @@ Subsystem-specific APIs
 
    80211/index
    acpi/index
+   attestation
    backlight/lp855x-driver.rst
    clk
-   coco/index
    console
    crypto/index
    dmaengine/index
diff --git a/MAINTAINERS b/MAINTAINERS
index e8059b3d7e6efb..841e21afde3d82 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28543,12 +28543,12 @@ L:	linux-coco@lists.linux.dev
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tsm/linux.git
 F:	Documentation/ABI/testing/configfs-tsm-report
-F:	Documentation/driver-api/coco/
+F:	Documentation/driver-api/attestation.rst
 F:	Documentation/driver-api/pci/tsm.rst
+F:	drivers/attestation/
 F:	drivers/crypto/ccp/sev-dev-tio.*
 F:	drivers/crypto/ccp/sev-dev-tsm.c
 F:	drivers/pci/tsm.c
-F:	drivers/virt/coco/guest/
 F:	drivers/virt/coco/tsm-core.c
 F:	include/linux/*tsm*.h
 F:	samples/tsm-mr/
diff --git a/drivers/Kconfig b/drivers/Kconfig
index f2bed2ddeb6628..53b21efd02f649 100644
--- a/drivers/Kconfig
+++ b/drivers/Kconfig
@@ -143,6 +143,8 @@ source "drivers/uio/Kconfig"
 
 source "drivers/vfio/Kconfig"
 
+source "drivers/attestation/Kconfig"
+
 source "drivers/virt/Kconfig"
 
 source "drivers/virtio/Kconfig"
diff --git a/drivers/Makefile b/drivers/Makefile
index 0841ea851847e8..4b471559773114 100644
--- a/drivers/Makefile
+++ b/drivers/Makefile
@@ -159,6 +159,8 @@ obj-$(CONFIG_REMOTEPROC)	+= remoteproc/
 obj-$(CONFIG_RPMSG)		+= rpmsg/
 obj-$(CONFIG_SOUNDWIRE)		+= soundwire/
 
+obj-$(CONFIG_ATTESTATION)	+= attestation/
+
 # Virtualization drivers
 obj-y				+= virt/
 obj-$(CONFIG_HYPERV)		+= hv/
diff --git a/drivers/attestation/Kconfig b/drivers/attestation/Kconfig
new file mode 100644
index 00000000000000..86672fa9477b20
--- /dev/null
+++ b/drivers/attestation/Kconfig
@@ -0,0 +1,17 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+menuconfig ATTESTATION
+	tristate "Attestation and root of trust devices"
+	select CONFIGFS_FS
+	select CRYPTO_HASH_INFO
+	help
+	  Attestation and root of trust (RoT) devices include a range of
+	  hardware used in machine attestation. Typically, this hardware
+	  protects a private key and can generate signed evidence to report
+	  its state. A root of trust often has measurement registers used to
+	  create a tamper-proof log.
+
+	  The subsystem supports drivers for devices of this class and provides
+	  uAPIs to get the information out to userspace.
+
+	  If you are unsure, say N.
diff --git a/drivers/attestation/Makefile b/drivers/attestation/Makefile
new file mode 100644
index 00000000000000..3f89f690089e8e
--- /dev/null
+++ b/drivers/attestation/Makefile
@@ -0,0 +1,5 @@
+# SPDX-License-Identifier: GPL-2.0
+attestation-y := \
+	tsm-mr.o \
+	tsm-report.o
+obj-$(CONFIG_ATTESTATION) += attestation.o
diff --git a/drivers/virt/coco/guest/tsm-mr.c b/drivers/attestation/tsm-mr.c
similarity index 100%
rename from drivers/virt/coco/guest/tsm-mr.c
rename to drivers/attestation/tsm-mr.c
diff --git a/drivers/virt/coco/guest/report.c b/drivers/attestation/tsm-report.c
similarity index 100%
rename from drivers/virt/coco/guest/report.c
rename to drivers/attestation/tsm-report.c
diff --git a/drivers/virt/coco/Kconfig b/drivers/virt/coco/Kconfig
index f7691f64fbe32d..b8960a9e27df61 100644
--- a/drivers/virt/coco/Kconfig
+++ b/drivers/virt/coco/Kconfig
@@ -13,8 +13,6 @@ source "drivers/virt/coco/sev-guest/Kconfig"
 source "drivers/virt/coco/tdx-guest/Kconfig"
 
 source "drivers/virt/coco/arm-cca-guest/Kconfig"
-
-source "drivers/virt/coco/guest/Kconfig"
 endif
 
 source "drivers/virt/coco/tdx-host/Kconfig"
diff --git a/drivers/virt/coco/Makefile b/drivers/virt/coco/Makefile
index b323b0ae4f82da..0dcad65fdc376e 100644
--- a/drivers/virt/coco/Makefile
+++ b/drivers/virt/coco/Makefile
@@ -9,4 +9,3 @@ obj-$(CONFIG_INTEL_TDX_GUEST)	+= tdx-guest/
 obj-$(CONFIG_INTEL_TDX_HOST)	+= tdx-host/
 obj-$(CONFIG_ARM_CCA_GUEST)	+= arm-cca-guest/
 obj-$(CONFIG_TSM) 		+= tsm-core.o
-obj-$(CONFIG_TSM_GUEST)		+= guest/
diff --git a/drivers/virt/coco/arm-cca-guest/Kconfig b/drivers/virt/coco/arm-cca-guest/Kconfig
index 0d4ce72e2d8622..cfd6e3d9730092 100644
--- a/drivers/virt/coco/arm-cca-guest/Kconfig
+++ b/drivers/virt/coco/arm-cca-guest/Kconfig
@@ -2,7 +2,7 @@ config ARM_CCA_GUEST
 	tristate "Arm CCA Guest driver"
 	depends on ARM_RMM_RSI
 	depends on HAVE_ARM_SMCCC_DISCOVERY
-	select TSM_REPORTS
+	depends on ATTESTATION
 	help
 	  The driver provides userspace interface to request and
 	  attestation report from the Realm Management Monitor(RMM).
diff --git a/drivers/virt/coco/guest/Kconfig b/drivers/virt/coco/guest/Kconfig
deleted file mode 100644
index da570dc4bd4803..00000000000000
--- a/drivers/virt/coco/guest/Kconfig
+++ /dev/null
@@ -1,16 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0-only
-#
-# Confidential computing shared guest collateral
-#
-config TSM_GUEST
-	bool
-
-config TSM_REPORTS
-	select TSM_GUEST
-	select CONFIGFS_FS
-	tristate
-
-config TSM_MEASUREMENTS
-	select TSM_GUEST
-	select CRYPTO_HASH_INFO
-	bool
diff --git a/drivers/virt/coco/guest/Makefile b/drivers/virt/coco/guest/Makefile
deleted file mode 100644
index 9ec4860bd213ae..00000000000000
--- a/drivers/virt/coco/guest/Makefile
+++ /dev/null
@@ -1,4 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0
-obj-$(CONFIG_TSM_REPORTS)	+= tsm_report.o
-tsm_report-y := report.o
-obj-$(CONFIG_TSM_MEASUREMENTS)	+= tsm-mr.o
diff --git a/drivers/virt/coco/sev-guest/Kconfig b/drivers/virt/coco/sev-guest/Kconfig
index a6405ab6c2c37c..f615fc9409c86f 100644
--- a/drivers/virt/coco/sev-guest/Kconfig
+++ b/drivers/virt/coco/sev-guest/Kconfig
@@ -2,7 +2,7 @@ config SEV_GUEST
 	tristate "AMD SEV Guest driver"
 	default m
 	depends on AMD_MEM_ENCRYPT
-	select TSM_REPORTS
+	depends on ATTESTATION
 	help
 	  SEV-SNP firmware provides the guest a mechanism to communicate with
 	  the PSP without risk from a malicious hypervisor who wishes to read,
diff --git a/drivers/virt/coco/tdx-guest/Kconfig b/drivers/virt/coco/tdx-guest/Kconfig
index dbbdc14383b132..bfb7e6787ffc88 100644
--- a/drivers/virt/coco/tdx-guest/Kconfig
+++ b/drivers/virt/coco/tdx-guest/Kconfig
@@ -1,8 +1,7 @@
 config TDX_GUEST_DRIVER
 	tristate "TDX Guest driver"
 	depends on INTEL_TDX_GUEST
-	select TSM_REPORTS
-	select TSM_MEASUREMENTS
+	depends on ATTESTATION
 	help
 	  The driver provides userspace interface to communicate with
 	  the TDX module to request the TDX guest details like attestation
diff --git a/samples/Kconfig b/samples/Kconfig
index 00eed83c07dfcb..c4a6b6a7b2b427 100644
--- a/samples/Kconfig
+++ b/samples/Kconfig
@@ -195,10 +195,9 @@ config SAMPLE_TIMER
 
 config SAMPLE_TSM_MR
 	tristate "TSM measurement sample"
+	depends on ATTESTATION
 	select CRYPTO_LIB_SHA256
 	select CRYPTO_LIB_SHA512
-	select TSM_MEASUREMENTS
-	select VIRT_DRIVERS
 	help
 	  Build a sample module that emulates MRs (Measurement Registers) and
 	  exposes them to user mode applications through the TSM sysfs
-- 
2.43.0

