Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796086354;
	b=V91h3m5jOa01t+zDP5DbN1zivThhNxFes7dR509/v1GufpeG4QyMW7uPBB+M362OKQdy
	 B6DdP2jTHspEFmzgYSHXlrzDgmnuEz4Hyjlmnobg66MqBY62+k9nWZdIF/cmO0/hVexRj
	 3/nj/lmDBzdxwGGrrUAsOKPlJWd/IcTClJwtyRU6nTD9KVaJEDSAeH/hr3U+OGM5Pf0Gy
	 zTU+GAgaKZJKQHoC5JmmcejUX/1NDf0Ft094U4YyjbTilBstywwxAwrjV213JHMLCVqrP
	 w4t5J6De0wzLtypeicJRgNzv2BEsf/3fqxZ9vdYn82EWoZsqByNxzO3rCqjIczYmVHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086354;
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
	bh=us17ihr8FdA3qlAExPA03sfpxn8n3z/qKO+ndDJzAaI=;
	b=azMo+1xYHUnI0l7UDRTRkV9Ft8zkqxWYkYeFFMNn9d/7jbKKTBVjppbtK/wgXpTnPFUt
	 F1XwwsAPfb4HQlBWLcO/rJI5xlv3SkGgJlQDc5D2hE4nKXsslpQz1Om0h+NwSTSSgHUYU
	 0f8VbjeDW65gr3VRvgZnafXiKWKUHMxYao82LnaheZtmEb4N5Z3vanwAbsAWIsTr8o85L
	 CVZLeAQWekiik15JCxfsKpuc8CVklmBiVQfIczeT/EhRnExp3Z6Sa+6QNRazl7U5HMttA
	 OORZdoEIdJR2qzzjITslNTz3XA6/jZdKy3AHELQC3FcPiNy5gHr3qKvZUIhud8xQXYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gKh3VPMs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.27
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010027.outbound.protection.outlook.com [52.101.85.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C748606A683;
	Tue,  1 Dec 2026 00:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C748606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gKh3VPMs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dOnfl7sccNuz7ojYZwOQadgmIA9dtdST6KNxGwOmvlt7iYVI09ZGesdBaB/GyE6+uC1nGbIL7qDqgP4It2HYtRSjMCK8v9RVSIr9LbjT8vbBZ0PfWJDpoWerrfNwtCzmWgQjFFjnFiqt6teUtpc2P4uoGHkinvBTI4lsCFH2ZzT/7Af4moPpEwaoia64ju7BQ/zE+/hQSSqwl2nwNSSm1i4MFL1H9iO8k+U4XZ6ptEiye2a57k7yVAr0fM+47bmf1TB3GD2PZb1XoBX9PYSlCXtUb3RBBXFG7pZJt0AnC6vuaixBrlEbVTaCrdsi95lX9zWMeB+jRxVn+tFWCNa0DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=us17ihr8FdA3qlAExPA03sfpxn8n3z/qKO+ndDJzAaI=;
 b=es5/e5/DLrhRvHE1EiAzP7dHBBcclSBdednfAnI3nYU/79xeUSsnim576Izqe/8cGFgmfPQPIJ5z4afUYz2O2ch57y2sprCcQ5K6JJCR0Be6bXe7GS2s8YFgEaOnY7ZLzdHpmDQY1nnzbiIimexaheU4f5fWRhsQn4BFpzy58Z9xbwaC1Nor/bVQAHe5wxgsOZgLy/cShtU2auXb+Kd0bmJkOoZu6yyY2KaYwFeNmFZlouVRtNQTX4Z4oFhpa1s//jO/8S8si2fzWoy/BVZKCO7HhmlOTzjsK93rTjlNG3fp3HxquqcOE7ZkMZBy3EgrnrjTBtPx126UsnC0xLRu5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=us17ihr8FdA3qlAExPA03sfpxn8n3z/qKO+ndDJzAaI=;
 b=gKh3VPMsSBo5fxb/tFcaV3OFnYEtRh0XrsTdr1Wu0nbHondGzB7aqABCO5ADfoU2C7Pi+sgeMHLgGLqiG/SL9GKE26Hvb3AFjamf0x+HimXZh1H8HA960xgSQD36DsEAFImcO+lUEVdvan6DGOOH6NLIGcMOr9BiyJ4fYa57sQNF9JvI1n+JVV4jmSMVrJ02WNCQzMcdfVrQ4yLSmvz5/UazhiR0+W3OrjjK+X74cNfeDJOeFnhoEybnsZpPoAQvU/Z++UZNuj5OyCCtMrF7OY5mjCeQjZLTmO19k9pYA2X0Ut6ayQPrc3dgq0Sf9MgD+ObRdSDYqDhm8mZoN3kQJw==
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
Subject: [PATCH tsm 3/4] attestation: Move Intel TDX Guest tsm_report and mr driver
Date: Mon, 30 Nov 2026 20:52:23 -0400
Message-ID: <3-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
In-Reply-To: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: YT4P288CA0062.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d2::17) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 8b604c63-ce9d-45c4-7aa2-08df4f455e1a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|11063799006|6133799003|261009223027099003|22082099003|18002099003|921020|10067099003|56012099006|261028144727099003|261102130727099003|261102123227099003|261022113327099003|261022105027099003|261026140227099003|261022075727099003|261026121527099003|261021135927099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	Ky4DD9fhNoFZZdMEWVTDgu2Fw0QHZTpnfgBLxtGU1NZXJPjMwLzNGnIwWz0Y4nRuu6IihEVRinjvstjUt/tArZm4YoL5RioIiVosyD7dMXj7iOLAuhBLGIvzdpjk6il/8mjdyIVkc8m8vI4MR+P8hv9DzItCW/Q99pA/Y9FWDyetO4D63cyzVmYf0VchOEkSHW6ZKlzUO0J1SLaOEN6omy1Z8L+RbKRRcBJd7DPg8U9Glgi2F0hvkNxpTtSsoC40vF7XKaLhIRqbTz2GckOdC23ntCDX23JQSxvuiU8ddcWNe92Nv9atNJxQ61U2Y/QSBId76md4Pertm/lgTbvI/a9ZUjnYSK+wQxrwu2X+ZYEIBzW1PRSx9Wxpim+idcAKM/NI/xLylIQeRObIE9ZcpRlABoCjJjlw1bGVz1NnQfl5hGauIJR0USh3bAuIKhsts9474CPipySpcPzRdm03dBEH0vikDkQxtN/U+VBgVrvXmpI7zkUQ59+5C8RVIK430840XHGZJBmlzgS5SO209diJEkzvShV+c3udC3E9frkST85zjgljfCxYrXlgWzPE7m/AGGN1g0IMOb0b0x9oMnBRnNjPiHeqlSaTcYa1/G0rIotmHNmuBDXuYa8YyJZIu3GoiCWpRrzJalpvjSF1UC7F6RBJ/26KyF+8Vf+XfJDttYLVBsje4Lj4HxxevCKzztPMiv47/XB8Xpqo/Ygc9g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261028144727099003)(261102130727099003)(261102123227099003)(261022113327099003)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(261021135927099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ypJ7zdM51R7XttXp0wmcpBIQiy2lhI/VUMgZn0p911A811rbbwzEo85dAK1m?=
 =?us-ascii?Q?CU2rRE/I6QpnOfBlKhYTUvQTCqehhB4z/AEARMq0vs9PkH7vu6JDx3Yoah2D?=
 =?us-ascii?Q?JH4LZAHyaky4BdcZ1y/OxT50mciUH/hLlm7RLtfeAjG7fXoAOQus0YGFi3rh?=
 =?us-ascii?Q?axPkCZpLj8sdpDx441FCSrZM6Vmtqces3asUbltk9HbqKMnv0NcGOUHmYpH0?=
 =?us-ascii?Q?81y9ab4Zn/vw4O9C6pWtlokB1Q107nD+LWyTHSH3qBKlGWO/Gl0K4M8RjU7O?=
 =?us-ascii?Q?Hs6bGZacZ4HUTdZigQVGozzDzYQiGcMyXWYnY2L6CcPZ8PQaplMjKOhZWP3B?=
 =?us-ascii?Q?l4olJVrEJdh6b1eVMgz5GWIMkLwsbmFRfu+61xEBIPc7ErZ9oE8VN+GBgF0a?=
 =?us-ascii?Q?8lAHp0rYNoja0/F3BlX9+PSXSkr535R8Sio/AG1UY8M1NgXhYkWASN7nUB81?=
 =?us-ascii?Q?SeDz1rvVRIxL9G7An5n+ExwtlzmDZcQiXOmZVjQsFSsz9sKLVdSUn/Xb6AYo?=
 =?us-ascii?Q?EkKmsTwBmX1Fb9U6afG8O1eZenb6WEz5wZG4ALpCR7sudMB3RDwNDNFOtmls?=
 =?us-ascii?Q?dqxj6N1uB2oBaFKhxYGIP4KzaurZLi7tLeCd3c/z1wQmWniH/Syg9cAr7nKQ?=
 =?us-ascii?Q?UT5uIMjcJ5/6McBfx2SBsUL87xiYMn9nRkUPnyrbY+P0cl5rH/kbsgqQYXd6?=
 =?us-ascii?Q?UFseOlLO+ttdgcQxf+yTjFGWq+aLkVQ4iOVHpU65gk0JNSmxB+t2yu2k0vej?=
 =?us-ascii?Q?t7taqYNhbP/6lxOhwVMLTd82AuEt9Ny5v9Gufxzxh8PWp/31OoqIRPklr+e+?=
 =?us-ascii?Q?GEai5uwYh9qfeafdLqxB8g2nCou5O/pVJriZOk2OnhsoU6ELEHDmM7XNtGoN?=
 =?us-ascii?Q?LdDESS3T7zPlAmXT+M+0eQ31gqpzZ2SXJqUjCeqAe5Ofu99h9/4Xtk/QQTmF?=
 =?us-ascii?Q?PZ3Ip5Iwe+DzJtVg9GEJgzQG3iC+4kfziifUukm76VNklvJSA5s/yeWXNcmt?=
 =?us-ascii?Q?wxZCOaEP9RItRmxzVlkFOBVK8zZbjzUHf5hm/OWEhMwY19mNEAxeENqOQSLo?=
 =?us-ascii?Q?QH4r19mY4zglC3gQ250sfB1B+X58VZXnVdD83VZZ5MbvaZcCt4X1L2jC1Gxy?=
 =?us-ascii?Q?fpA041iDQGPVBlXhq5h+r7jk+4wV3x9ffK+emTmppayTAGf6QUGxSmUGpxYt?=
 =?us-ascii?Q?rjCg33POFyLYBHwkzdHUT2YG3VjbHTZ7o5VMMF76f5ge+nFdjSlLY10kL3JU?=
 =?us-ascii?Q?QnYkN/boddx5vj/SUH0hTegxrKwyldP6aQcVYmDOl4CEkiBcJLbWwG4lPWAn?=
 =?us-ascii?Q?If2T+cfE+WIBK7UjBDl73ZYt1n5hN7M/IZosIDMqksSfiiJ9g6FVf0zG28Qb?=
 =?us-ascii?Q?RzTZGmaCXZov/NEadliZU3fMnMcuUkx0gxR9jhHHRjPlya74inX69+4yCyJS?=
 =?us-ascii?Q?RCGZHFJVK6YIqxPKsBExdUkXj2wh8aZ9l/Aj8iLqu0GkeBhaA4AZjSRgnzZ5?=
 =?us-ascii?Q?1DQq6/84XsyCXseulzJ9Z/Dsn5V2ZQIm6EJUzWHoNz2pl+d6P+GBDZcQ/av/?=
 =?us-ascii?Q?iCSUyAiVKU3GD0A/qBDXlmQT1S+SbvUQJrAmiMB/3Oo5QjEjfvqyCLQdc5P6?=
 =?us-ascii?Q?ki7rHUr2R1xv9WvSajw4uqk2rjvhh88tN8SqejHPNgeEJc4Fm5Tl5RUFUAlC?=
 =?us-ascii?Q?yrG8daKiITGLPgoaI05gmD/r76OrB5iH1BIH14/XgD5LLa7T?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b604c63-ce9d-45c4-7aa2-08df4f455e1a
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 00:52:26.1598
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tMe/AqWd6oycVobxTQS8cNrwkdPmAd5OuZjBl5oH2bEs5zwX5ICaj4oesd4UoiTh
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8648

tdx-guest.c is the driver for the Root of Trust inside the TDX module
accessed by the guest.

The Intel TDX spec supports two token formats and 4 measurement registers.

Move it into drivers/attestation/intel/tdx-guest.c.

Module autoloading continues to be triggered by the x86_cpu_id match
mechanism.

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
index 00000000000000..18a6a2b87e9188
--- /dev/null
+++ b/drivers/attestation/intel/Kconfig
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config ATTESTATION_INTEL_TDX_GUEST
+	tristate "Intel TDX Guest Attestation Driver"
+	depends on INTEL_TDX_GUEST
+	help
+	  Driver for the TDX guest signed quote from the Root of Trust inside
+	  the TDX module for confidential VMs. The quote includes 4 measurement
+	  registers.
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

