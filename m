Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796627027;
	b=Q5d3PxXD83X6nqnyA0c9EhBWSaifrb9GAYMfOVxkiUyTF/Rropd47AARyRGB935T5ocK
	 L+r6EN1x6SqJmso1ZBb+99BX1gHaKhfyx+tfNmVX98H/zMo15bxlTD1/w2lTHRav3H1r4
	 wLwsQc7H5yOTPV7Nx/aCxYm959JcG/T3FzPJIVhRXsn6XL70I6PzL6Dr9nX5rgLXr9qYV
	 fc+jreLxkx/XX2/ILTgjEKP2OSN5E9HiPV/pxQU7bhNk0pk2RGHdAWF5Ybrtxe6yhOQ43
	 +TVV3ESzNdWxrPO+V22sMaMwkRFcHLMkKPdXCGIq11/CgHNFydYe4OXiOtLKG7/s+yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627027;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=inyOItrD7rH6AXIJaYxjo/MwNURfUJHTspSEX4U+WTA=;
	b=3F9abLpZPCs7lJ9yxvfkZEZjb3BZ12oGirj8EHRehrdnI0nsuTorXNhvvun9GiJBzYrw
	 c//UpSWTkdkq/riAQkJKUseDcTY93Jm1Ymno0nikYjCg4CrbkVi0zsto6ew2njtvIcK+T
	 pMiPvGo5B3jJx3W0dD5FRL8GpKPUn/uRmgBzDI2Yfj298+dkwwr7x6lmwBQ+jm0rP1hQf
	 WV7S1E591QuUJIQL+TR2rnjkw6HVhOeXrIveHXT+sDbi2jR8jJGq3FCXSoSadtGWI0LrR
	 6WNdGiIRdUc3WRtarZmC3PjoUZakWZLvx2IgoaH0bmBsPZVPFvNLyowoGU5Pi0Fe7tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A5eQ+CFx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52969606A324;
	Mon,  7 Dec 2026 07:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52969606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A5eQ+CFx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796627028; x=1828163028;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=inyOItrD7rH6AXIJaYxjo/MwNURfUJHTspSEX4U+WTA=;
  b=A5eQ+CFxrRVLavM53u+lijfenZBorJ/WdUBGwER3qBmGrbd38dZ+b7+o
   /PHD1ZFL72/3XJhQ+pjCDKhCjjHhyMORT2Z5QR2bqAEFc5a+JWH1a9tYe
   FNnIqO7tZMc7Oir1UgJb7C/Dm4rc9wjaVkUAdLpScSpHQ79pXCQeEV0Uv
   zLTY6sdpRPMRJc1Ff/E42eN1iwB4JDJjehZ1Z1qeKJNvQP6tqpuGOgtac
   bi5GCuzpgnshvIKFKcrggT3s3iPtkFWE3tHbYYpHYnnhzbKp2sG7LdRII
   GSlfwTvvTfZflD2cHzElIFfqUL4o+GdaytNCwI0/7pw9rNbAdkSOwaHLq
   w==;
X-CSE-ConnectionGUID: VRHrzjxyTzKPoipJOh+VAQ==
X-CSE-MsgGUID: mjH66WIvSG6YbT2sEpyY3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5428788"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5428788"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:03:46 -0800
X-CSE-ConnectionGUID: GsC1vzKZSP+67OVFYu7H+g==
X-CSE-MsgGUID: oEwiCUp2Sn6UGHrwDtiy8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14434369"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:03:45 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 23:03:44 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 23:03:44 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.46) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 23:03:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e29zt2T/rpZjNcSS9JcGAo1eJOp5Pn6ylDyAAAyb2EBt45XhB6/dq4pvoE4AVJ/xvnKI8jae/jA/WbvuHMrCnMbiisZw3+WdugFBKBMxXnXP28oCUtpQvljN0z2I/Cn1+XfPQf8mx/DnF8M/2p1BYPy/3MFr0r4OwAdXGC22/cGC0qUgzyDPt5Tdnzme3XN0Xt/VyzRUuMRPaPW9N32AOw44evCiqMCVGsVbJKNUU00+f2wXMCUeQfcbHYFTB489b1GhP/bCY7OZYLxlOwQBIh6nttCRHLDAgqThNbQpCk5kgpir1V1vv9cOLY3rNAgkbXCwQydp2xZSPmUVlyOKyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=inyOItrD7rH6AXIJaYxjo/MwNURfUJHTspSEX4U+WTA=;
 b=JuROKe00MsPdy2kfcnh2ohDZRdutUn944xEpLzs0rLs1bRqqt2p7kEinRfk1k5K7ShYVE9KdiZj9AfBl+D1/5yRjMfCh6W3lBAElV8pfGPMZcu2ZiBhMTtVROcdiPp7dkDRMg9ZSnXjz2PrkZh3aDt50r8knrlVFDvEp7QvqFrCEf7+Ik2A37QKb5pO1nDDwByzXce9Dcat9qvn65g+Ml266PTRTdxlzqzdGJs2q0kiwGXQEhZaBKTEW5n73ASO++P3RcTHimmqOq1ENwZsQmdQQSaNbpm5WBpQlW1zedtR2O15bkKpfhxhJ6I6iLgrdiav435IV6L7xMCHhmWjrLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by DS0PR11MB7998.namprd11.prod.outlook.com (2603:10b6:8:126::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 07:03:41 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 07:03:41 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
CC: Aneesh Kumar K.V <aneesh.kumar@kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, Alex Williamson <alex@shazbot.org>, "Alexey
 Kardashevskiy" <aik@amd.com>, Bjorn Helgaas <bhelgaas@google.com>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Jacob Pan
	<jacob.pan@linux.microsoft.com>, Joerg Roedel <joro@8bytes.org>, "Jonathan
 Cameron" <jic23@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, "Krishna
 Reddy" <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>, Nicolin Chen
	<nicolinc@nvidia.com>, Robin Murphy <robin.murphy@arm.com>, Samuel Ortiz
	<sameo@rivosinc.com>, Shameer Kolothum
	<shameerali.kolothum.thodi@huawei.com>, Steven Price <steven.price@arm.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>, Suzuki K Poulose
	<suzuki.poulose@arm.com>, Thierry Reding <thierry.reding@kernel.org>, "Vasant
 Hegde" <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>, Xu Yilun
	<yilun.xu@linux.intel.com>, Ashish Kalra <ashish.kalra@amd.com>, Herbert Xu
	<herbert@gondor.apana.org.au>, Jonathan Cameron
	<jonathan.cameron@huawei.com>, Tom Lendacky <thomas.lendacky@amd.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, "iommu@lists.linux.dev"
	<iommu@lists.linux.dev>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "linux-tegra@vger.kernel.org"
	<linux-tegra@vger.kernel.org>, "patches@lists.linux.dev"
	<patches@lists.linux.dev>, Lu Baolu <baolu.lu@linux.intel.com>
Subject: RE: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
Thread-Topic: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
Thread-Index: AQHdfLThHjZTsJyR4EO3e7zffgWnzrdK3QAQgAAm8ICAAAH2IIAAf7qAgAC1RDCAAP+TAIAD6vdQ
Date: Mon, 7 Dec 2026 07:03:41 +0000
Message-ID: <CO1PR11MB4835DF264E9146331CC14A738C572@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203160113.GF1074888@ziepe.ca>
 <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204180444.GK1074888@ziepe.ca>
In-Reply-To: <20261204180444.GK1074888@ziepe.ca>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|DS0PR11MB7998:EE_
x-ms-office365-filtering-correlation-id: 774ac10f-4e1d-4af3-056e-08df543039f6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|7416014|376014|1800799024|18002099003|22082099003|38070700021|10067099003|56012099006|261022105027099003|261022115727099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|4143699003|11063799006|5023799004|6133799003|3023799007;
x-microsoft-antispam-message-info: 2kJ4YGPT8d3HTcpwrQtjwrC2dvnfmr41Mv+TkO/vQlFmWuCmZCf1O5Elp362u0iEBX00V+OC+bFHbE67UtvcclZ6JQg4Z1C+vu+CkBCPOoi0EaC0iv2Hy1gWO5bBCrtqezy3fSNtBN+k244m1J3b0JVaWLdCTfS51JgMhV+PHpXyUX3KNOpOoYuj+HmV9Afr3ZWe6x1PHzt1/E1/Vg+D8gPSS5KbbCBDcTuMAEWJoJGAzBq5caCPGTZ8a7kpKpliDdmBclsPTfGEoJtUVd4ppUvCYnPAr8lTXCHqE36zrpw8kKKQEBHUWBmPSW99Jd3KRrnkBOTB7WOvEPAOJ0iOnrGnUQVvMaI4iLnneWMTQaGzyAeyXt6nPihvkZEBOT+635ctoBioAoo1btt76d5gkPaEUF5RtSE/OiZ28whtbsfQnpu7j1pL8BYAOVajmodNp7umGyNX5PJqkLdyl/uOl5eggEi3hZ4A1pPN4YJL4CULkcDNnk/+yLk1nXmolra61jnRFPD4yZjwqJSAoXu4334NVRks5MTaXjdRkiGCn666M/M0gDfXY2rrNZcqrZ6f1k6Vdw+TiHzKnCxjEVRhuzfE8iuy8F9BVnkvIrBKwWgkB0mI9snLjASToUv24DMk7dXUwXKJbZZOuYds6qYZUXKxwy9skzJ5M9Ni+BmYQBSySVyhTdoWVG/Sxf0d5ckztMCZLFjVLJVzMCs+K+4sXNMvP3DPCMuuQvgbkFx13Nc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261022105027099003)(261022115727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(4143699003)(11063799006)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?N1p1BphuHuZ1Lvwi/3rPHYLwsEXxKypZdzMuRFOj1UlbpVE6OKoz2RIJKEOw?=
 =?us-ascii?Q?0C5i1fp1+dCLIMplsSGjvjvYlNux6CI1Wi/aY75q56NKVUx3bJW7GoK3MNZ9?=
 =?us-ascii?Q?h+AXzyiw24/Cpyf/jqcYx6XmBf+0p/JdFSIgu4mE+Lek0kcF2cSwMhjUf0+m?=
 =?us-ascii?Q?CMvHeoJXWDDAhllscGWOd2tkPAfTRcZEoVTWCaaTihr5PjgO5MxqpQa5CLdy?=
 =?us-ascii?Q?3zWIqTODJiAyR8dX/06UPuDjqIwoLtf3vZOULYOVrjwxbuQgQE1G15NiUWmh?=
 =?us-ascii?Q?BzQ7Ph+hIlI+9xe2aeKyzHyVsKWgzPY5svd/PFzKiDKm+ZN29pA8mr4+Kf3p?=
 =?us-ascii?Q?GWslRS8eF0smz9whwfDraZxtoIOoSu+YXIN3juNaQOdoa3D86KhMkQuOIAI4?=
 =?us-ascii?Q?+4y8ukobxXhVZ2pkN+wdaCepERlL9l17pWGRuIupgUFWT9IE0Cas628b2iSc?=
 =?us-ascii?Q?fdSM1nkZMx+87MczyE7Sv1QK+dMwHkNTCktM8V8d+8rqLmbfX9XLYa7klH2X?=
 =?us-ascii?Q?c0OCV5/cdlYdiatPiH0J2oyWwZ/Rq/vgqyEUjEwUUHGlWWix9Bd/fD0J6leA?=
 =?us-ascii?Q?RMJ0Ei9qipu+WygwGWE1pMuHRaW3XMPPomZ1GvB4qZORZW2k+59K875skH6c?=
 =?us-ascii?Q?B3Oo/XeGKZnOqnBZxQeLxo5LSnCN0jrL2d+inl/zTO69eeF6NK5EO/q6ioMz?=
 =?us-ascii?Q?F+IWyvNW56GJztLKG9kzesxwDIgPhmOwLVHNeTkKnruGLrlUzmZ+itWQOJH3?=
 =?us-ascii?Q?QJIKylhfN6Tamwp5MpOm7NdQGTbKlKRiQn13EXrOoc+EjuwTqYmU3ZCXNE//?=
 =?us-ascii?Q?iHVAufwkXMdw6z++Ybc3lDSpBkbF95I8QvOVgw0diFxe+kRnw8PDfZYv544B?=
 =?us-ascii?Q?Tc7nJSiY7lXuswXcG/4JvU23sP1gBrBZN5WVWeSf43cocN46zeOIhU+9UWQI?=
 =?us-ascii?Q?FmVjhnWSxouHDVQ/J6mYh/ACeYJJGXjelXAkcAuWQ+2xuL/liel9DPp1E+gO?=
 =?us-ascii?Q?q5WvRGDixqOaeZ5jOhxBmnrl/DJAV3ZGqrvI4+90vdieKlAzn6p/FoZVQe7W?=
 =?us-ascii?Q?TtbDOmuvZ1TEwlm9FzPqiHSprFHlRFDGvLCPY4rmIjZeKoTM827WqFtBY6Ff?=
 =?us-ascii?Q?e12EEYAHLtdMTwID0sLDLNKazw3qT0PcRCQYxZxHLfR7CrH589Ml9mPD4pz9?=
 =?us-ascii?Q?1oEQFEAqN2BiT2ujE0SmDxhRFxwi03GJOYjFGJuanU411dDCAKxma3WDjYtF?=
 =?us-ascii?Q?D7DgoF5aoNxT/8kcmqQkoqH/n6PpJkyzzG+EmvqgdSkrEcT/rpWTUTgABpDM?=
 =?us-ascii?Q?1+yq/p5WEr6q0UAoyOXS7tGh6QDt80R674dwGYr81DjtwukROjFhVDpt1Jie?=
 =?us-ascii?Q?AxLrhXs93K7/NqN0n+3lALgIDYpFGitdngI9NQF1rgsdHUv6zRDEzyD2hvBN?=
 =?us-ascii?Q?Mgd/SDQZ0SrvdQZutcrDt67nq7ZnF9m2XikKh7el4IPrGHMvoTYXlScKKv+A?=
 =?us-ascii?Q?cEMoMV+LDojUCizB64ByHlsYhKQP34pqXyhkyMV1vVZmlStJal3gUlX5aw1F?=
 =?us-ascii?Q?erCbDyW5F14jcBbohKTU2mE3mvYRZ9VbKUB/N2j83LRoB6a22vGkdYgJNhHt?=
 =?us-ascii?Q?breR39HA8fj1RIplEXKo55g0GQL+0wwYFiXQpiZMudPLDiu6rcxxeYQbh9/S?=
 =?us-ascii?Q?MqT3g3eeqyzNM1OR84UJKxBQco0JqHwJ59YDgS4Iszyf28LRojgk7VYw6rC3?=
 =?us-ascii?Q?Os2jwjllfg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: eod3nJ5wA7MiTJG4p5b7MFOkSqkXsvKtKfdIqdq0HPArkQ1HyK5pHP9iKdW512fzINeS9Oz/djbgtC+sGbQnzQ92XstmrZ/OOzbKaaFoXOrI+AzXh4mJ1rrzo+ipKlBD1WV2jA0UDxV+hUCUlrE8Kgpgn3N8VN8gaJwBG0t4sZBRb0U9E6RhBRLg4dGAjoNLSNMPFIw8PVRNLk1n68VGgnnF2qW8CscHgQp7glphF9mjkxnkTyN0keSlPrBWMqo6/93tHZEiGEIr3uo2/4piftdFvf+J2BZWUolg36lknSl2vTfAX8BP1S0USCz6k2DRnJhKarhh52r1R1TUADXzPQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 774ac10f-4e1d-4af3-056e-08df543039f6
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 07:03:41.6915
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Qz0yhOwqiKGT23O+ui+acBMgTe8TJnKpExUjHj79WlQSiQIkKMe262kKyd+c8pHjsjwpp2tbfzv51L5owooEDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7998
X-OriginatorOrg: intel.com

> From: Jason Gunthorpe <jgg@ziepe.ca>
> Sent: Saturday, December 5, 2026 2:05 AM
>=20
> On Fri, Dec 04, 2026 at 03:24:55AM +0000, Tian, Kevin wrote:
>=20
> > I didn't follow the attestation part closely, so may need more backgrou=
nd
> > to better understand the open here. I vaguely remember you gave an idea
> > about returning a ctlv fd in vdev creation, but not sure whether you al=
ready
> > covered all your thoughts there.
>=20
> Yeah, that's a bit separate
>=20
> But you can imagine the system as a tunnel,
>  1) The host gets an attestation FD it reports SPDM information and
>     the host accepts it
>  2) The VMM gets an attestation FD and it gives the same SPDM
>     information and maybe a bit more, scoped to the VDEVICE, not the
>     physical device. So collection actions on this FD (only) cause
>     guest visible changes.

so this is expected to be collected only when the vdevice is unlocked?

>  3) The guest guest an attestaion FD, and it shows the same
>     information as #1, in the same way

I guess the info is closer to #2 instead of #1, as the guest must know
vdevice-scoped info e.g. the tdi report while #1 is purely spdm...

>=20
> The attestation FD is reflecting standards based stuff, so it turns
> out all the vendors have or can align to it, in all three
> presentations.
>=20
> Then there are four attestation ops:
>               Physical                  Guest
>  prepare      VERSION .. GET_DIGESTS    TDISP LOCKED
>  start        KEY_EXCHANGE .. FINISH    no change

'no change' implies  no-op?

>  get evidence GET_MEASUREMENTS          GET_MEASUREMENTS
>      	      				TDISP INTERFACE_REPORT
>  accept       Load IDE Keys             TDISP RUN
>=20
> and the device trust sequence:
>  trust=3Dfull
>  bind         pIOMMU to DMA             DMA_ENABLE
>                                         vIOMMU to DMA

why is DMA_ENABLE not required on physical when transiting trust
from none to full?

btw how does mmio accept fit in above sequence? I can't tell
whether it's relevant to attestation/trust or free to be done at
any proper point in tsm driver.

>=20
> From a user flow on the attestation FD the same code works on guest
> and host just as well.
>=20
> The goal of the secure world is to provide the fullest API surface and
> make it 1:1 between guest and host.

Above explanation is very useful, thanks!

>=20
> I don't know how the VMM will relay the TDISP locked/run ops right
> now, but the guest/host side seems to be working out.

seems relay is all via vendor specific protocol right now, though a new
discussion just arose on whether to standardize it in another thread.

>=20
> > 'lock/unlock' sounds directly related to attestation, but I'm not sure
> > about 'run'. Is 'run' state triggering any specific action from attesta=
tion
> angle?
>=20
> For SPDM, to be general, we have this notion of 'accept' which means
> the userspace has looked at the connection and device then approved
> it.
>=20
> Upon approval the kernel does 'something' defined by the driver
> that created the SPDM attestation interface. So it is fine for Guest
> TSM to define its accept action as RUN

make sense.

>=20
> This is also convient because the session binding from LOCKED -> RUN,
> that proves nothing unlocked it, is contained entirely with a single
> FD under a single cookie, which seems much more robust than what we
> had with sysfs..
>=20

btw there is one open (not sure whether it's discussed somewhere). Do you
expect this LOCKED state recorded in struct pci_dev so other drivers (pci c=
ore,
vfio-pci, etc.) can block certain operations which may change the locked
device state as defined by tdisp while a device is LOCKED. It may not be
required in the initial support but there is a big table defined for tracke=
d state
in the PCIe spec implying real deployment may be problematic w/o fixing
that gap...
