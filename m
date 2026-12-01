Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796086353;
	b=q1LyyIezf2gUXguQHPh4lzftW/a3wB0JR9I8svGzdcbZgdgdJFspAv2nv8ifgpZ2yBi2
	 TxNYD2lDelnn/fj5llklm6MwBFCD9SJxlrIE2YMrv3fw8jSv1KxaIPRMOEPS3Tc7RTvO9
	 fLWeuDwyrKyL8RVuGuBdyxsXBncS23agPaK6pkr/pRMHomP2/o65NoIrXspquN3vQhnOc
	 Nq1rNZ8wUQEmUZFlliHjwGxkHENPhxRm+w/DXmxN/NrgW0OXw42tEZuMvVCqRaZdDdntv
	 ZUpYZAhLdZu6jXzafVsPL7XqNu1kVS19fwjkUkHdm0GY+1MlGO82jiQnxB0jtmB3F7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086353;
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
	bh=gmLi7P2vCvYnJkVDeMoGCXZLxfgX6nvnQkKOCcqWncA=;
	b=oT5V9uQGOUgM0hiG8rmixRle4pvf7Xexnww/oKbgvxFQqxgLSjc2cnDncPx5EYlmisXC
	 RySFAWdXOF1Uxif4FKJME7jSVG53UVopJejWo8BnXc5XH9QNXOxmzlBg4GWciTVy/K7Pq
	 1WhAVqSaZ718U+yQLB/dGIkrKuIts0WOvHzGb47iGLesFpmz0m6PlYIMvRKzas9NE35Yz
	 6bBvmluZ2RiYd/FLXsLWVeQ9Uo4Y8KWXFjapRkKndkNwiRUZWyiSeo6LmBE2l0WVokjTw
	 sU5xlInR2NvD4EzeyaJIcHg4rmL0HtChh583ycQY1LMz3d2xhHTFSOi+sb/+PgxjHhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="ON7/hbwk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.27
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010027.outbound.protection.outlook.com [52.101.85.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F2C606A33E;
	Tue,  1 Dec 2026 00:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8F2C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ON7/hbwk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JsxBUIcBqCE9KmSpWjJBmofpCWOCRE0L4AD/G1HzHV7Y64GyIBLZZZ9gGdAOP4YnrwOVXe/IpKJNjLslA+GZoqDyqO+wgBON6LzIID6jRkBBgAmlW2hylBa94KIHovhDU7s2e01kLU5Nqhg6+puGvXmM8+lTQXVK5gVib/DIBFHvX/szk+v69FrLOpnb6wIv6xX5noSDwpUBUo1/jsKegAsQr1qIN+88snRqEhIkDNW//LUwM9Mhj0fXr33fp7ght08+U5LIehzkJrIpAAWxSyznqqq/cApQn6gNtCZOTusTO5Svbmw15URGOyfw7vDu9dUvcwkYea+LS0EeK8mdaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gmLi7P2vCvYnJkVDeMoGCXZLxfgX6nvnQkKOCcqWncA=;
 b=ZbIlc3DwNh0f9EfcfJUq4eIalE6sA3pjtnNJm6K1xYB+R4QXwC7wgNjyF7EAYFZo5tHmHbR69UjUmXrWiFEQ0GFDjKe4A15Cn/+HIWIQ2jQFZtLzyMOZ51HuqREJe+fl1ft8nkLU3jUSNdoQbkcNWkwT2z4fWt5JtZDsj/JEicfbeCA5GZJBmPuY69DRrxK8kerVXI6QAidVWbK1IQyU4Z5ikpUOPeJFQ4gP7Nt+qSYNbyXUxgSm+zHiEJZR5dtxydix9MvIKiiBJ92nWJIgwHXh016Lizj/SMaH3E7ImCXn+UOHjmtYZxoiwVLrGNW8muylSqWKTW/eHp+LfrFvCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gmLi7P2vCvYnJkVDeMoGCXZLxfgX6nvnQkKOCcqWncA=;
 b=ON7/hbwk8dJATp5Fw3zkwYu2EuKR/7h2G7Ii77a/GSldel9UjduN+SU41Z0d5z3km+utp00kka2fm1jcQxKQYKDeJo3b5uiW1RgfAhGOkJYQ8PvZQ9kn/RfOmdlJncN48HnR/75rK6i2S1T6NdJ+eQuenyrW9dCqrnHSa3eDEVnJXE2/qP2wfMNn3KZiaZsjQl6lqc6cresco/zsLHZmszG/0ZjuOVY/rhP77DmQsAIE4fqJT7G2weqX9S/l7LyqfEkbkQ27dGEhBk8UeXT/I+73ItxDnrCyfirgDpDeVEVXLtTIX4Uuoicsv72lmlBS5vA1H5Ff4OkAriVzz6cgZA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by IA0PR12MB8648.namprd12.prod.outlook.com
 (2603:10b6:208:486::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 00:52:27 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 00:52:27 +0000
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
Subject: [PATCH tsm 1/4] attestation: Start the new subsystem using tsm_report and mr
Date: Mon, 30 Nov 2026 20:52:21 -0400
Message-ID: <1-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
In-Reply-To: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: YT1PR01CA0146.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:2f::25) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: de0a1cd5-843f-422d-c263-08df4f455e19
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|11063799006|6133799003|261009223027099003|261009221227099003|22082099003|18002099003|3023799007|921020|10067099003|56012099006|261028144727099003|261102130727099003|261102124527099003|261102123227099003|261026130827099003|261022113327099003|261022105027099003|261026140227099003|261022115727099003|261022075727099003|261026121527099003|261021135927099003|261021130227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	jVU9M+UxouoOSRpUsd+Pb0K4fNULHwOjdp+DTwTW2KorA0hS0wBLUDLLswgpdOAoWbO8ek6qeXVkkxIKlf1bAzq9XPvZWlxhBNkup8T9mUSGEJM8Fyfy6LLC65BMZsnfrQw8P14eYegKdrZr5yjg4lEee6aR+9EPEZvC9egUzXJ5f+htoLQzloLjnjOvBCtNoXl/X/SyRBf2q1Q+wp8RA5QAFqG1yOO3THdwXCMVQucWf0QLZjLjsizXZLLxSNmhXcqlcn1ltYrn/g/YV09aGNMrWeXmAG73VP/ktvkGLhJC+iQ7SBqiSZTavYeVVBssumwSvg5KI4GIarlgHaKTr+jQ6Kr9JT/EENtB2JRTvJ8qARkB0TghDE84BK+iw2EH9sZdnHd9trFkfMnO466A9TmgWIXnOrepXYuM+ndN7esWTOQqQhsa5jcMumsVPx4c4GTaFpubo0ecl5tmLDGcrbh7tCKr9Pos84syMHzD+JHjzLwN3o8dcLJytD+Hk97WRiUxox4Lt3btgnCnk6jrtkFCVtFRwXNMsg/J3sqNF07WKoHhIpKqHmjXtW4nYRUTwvnoHqmcu8hbeHl2H/h0D/X+jWe0zequ6t6DMMB2TiwjusR5rTWOzY/rlmJdwbnYfXS4dS+956rpSGftvFPUOt/DB2Cg4DtZBgupCTh/TLiJq++o3a98QJI2lfXpP/D2JVfG/kdpRKg0pm9xomZYIQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(3023799007)(921020)(10067099003)(56012099006)(261028144727099003)(261102130727099003)(261102124527099003)(261102123227099003)(261026130827099003)(261022113327099003)(261022105027099003)(261026140227099003)(261022115727099003)(261022075727099003)(261026121527099003)(261021135927099003)(261021130227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vFG0Wi7gyzAQPdWu7fdPTnfprLyJe6ms+qIW41qKvJd9DZ9kfXcniiRF/Jwn?=
 =?us-ascii?Q?xOXzpeBn7T6WUWYs9vAPC6YQ12B+4IthwugP0wxwzkPl3ZKxlnq3gfALLyjI?=
 =?us-ascii?Q?rz0vGGUmmsy1ZZkbXAhCC4OqmqVBNqSOg8HMTI5hZLtQZr4baWtktzF80wjB?=
 =?us-ascii?Q?pfaRO+BZsTq2ix+0te1XfuvWZ3gI/E9qKpK7bs6OGu+JQf0XSPB+blW/m3Hy?=
 =?us-ascii?Q?gcre/vdOGmn4J4riztCoCHYyQ9m+C34y2vgj2cfQYqByrOfJ8S9qLTFdoIFM?=
 =?us-ascii?Q?JKLU7c/tvJQ7iwoZGxguFLV7a4nEkujUhDJh6de9wdlEFV+X/eKqJU6H8Uu9?=
 =?us-ascii?Q?BqQbjLWJGPE9odf1+/5rTUvJ7XyAcmsBTEzlo8ilXVFa47mxLUkzLzFL4j5m?=
 =?us-ascii?Q?y4s/xOtUyuSbldhNaOcQjihrjw2wPNBx/Z2UINewwCZwEt98Cw2rK53KaweJ?=
 =?us-ascii?Q?w4jSRFoMy2yF7QdkWLBRFvb0DIjWK/ugPv5pyAnc2DxQ1Tpn/7YxJBo61pAs?=
 =?us-ascii?Q?cyhIhknSVFojM1+Tfc51ATuorLOeLyr6H9oT5KG2Du2sXeLxQ2XgY6Y8LNX7?=
 =?us-ascii?Q?zbSwBKS4VU4i1T1wbK0co6Oj1ySR8fintyLpjfWGd804T7ljlSowiHcYXD47?=
 =?us-ascii?Q?C9pyQBnBaR6W9jza3uky236fLCxdhutPqB9yKW9wJ8q0KlYzP1VSW/5XYu25?=
 =?us-ascii?Q?MfQPgdW8ttPkDKGF2AdO57e2h/kzOkko9AujXqdTZ/K0cXS9BGWSp1dWxUPa?=
 =?us-ascii?Q?fr5F/ee9h3PSsmf0CYeeF0GC6FKWBFLmi8dLo7DLUjyO301MLFVmdP5/50+b?=
 =?us-ascii?Q?iGXwiZh5qXHDEMKoTus220vtvSPiNUroRvMycFnkWoJ6vMQc4s5OucPbM02h?=
 =?us-ascii?Q?C76OTx5g/dpvcTdILU/lcKY1NsCVMur7+OU4Q2iBIeO1BdcvAKHIbOUolYH2?=
 =?us-ascii?Q?X83kQNM2X7Z7DPniehuDOy5ME6tOJav4eLay5CRhNnSAEZ+IW/4gcRqzIVND?=
 =?us-ascii?Q?wQ/1a2CUM8oZvKtbJaTgieP9YiZfenrHbPaDR6JWHg4x8LiAv5GaxL+2aLkY?=
 =?us-ascii?Q?LtIkY6oX1i2OwuY2VZxol5HblJR9lGYDB+Md9PbQDUu37uNUQ7lqCsD0OhE3?=
 =?us-ascii?Q?8WWU3FOIXP0Gj0f/dT78IC5T/yQxqE1ZbzSQrTyWf0q4cUwv+vMnuAwGtAAg?=
 =?us-ascii?Q?HGywPWGFCYAZwux+Hwk47om1tA3CFIlw82biuVeOhbD1p/olXqbAWjGisqQj?=
 =?us-ascii?Q?2TyOCVBkpP5GlA8Ibj4IkEsJq+AZwbFJbVUq7DFJyOxaN8weQz6oX80OAato?=
 =?us-ascii?Q?tCG9gWZj5vE4LtJw3gIborqkq5Rj7u/iuY1k7SW3FJN9GlL5tWkA9Z5H8T/G?=
 =?us-ascii?Q?MmT3vqcajc9sdCTJ5KukCXAqzPRLCq1gf+ebLshHih3w9rVfmxztoDpcWwZo?=
 =?us-ascii?Q?GEkKDCVMp7XB6USszTliwv0Ub1xvx1n8S8a3ETKTKEWSakwpRiktpHo7MShp?=
 =?us-ascii?Q?2xJ5esWG7gQUymgSov85ywA0E+49MmXwnNtCFI9d1LkGslekgxS4zmVf6O0/?=
 =?us-ascii?Q?ARQoh3ioNI1sXBLVPU/H6VR+uiygNxx9fUuwaQ1GWYXMhGC5PW5oVJPtMUpI?=
 =?us-ascii?Q?1tS1dUVUUioQHuRg63n9f4/uI8q5A1B9aivZFYO7OtOaD+JKcYwe+eHoEaoZ?=
 =?us-ascii?Q?POtvfmYYin7wNlbMbQp964toGET6ljVJae2id0lQl812Ax28?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de0a1cd5-843f-422d-c263-08df4f455e19
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 00:52:26.1243
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DyS6QN6oxazhYXAG4jZHaoU4NeEUHtjLOdWOVj/0/pzDLYdemVrSmOcgO56oIFds
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8648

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

