Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796354704;
	b=zHfjse+pIT1/vgKOkRudEMtiOIHwhKdBqwl88tmFmt8rApUWAj+9NBlebWY6nXRe48Wu
	 iVJcEoutnoeaoCyl6TzuMMojEt1G3//6ATxEXAry8dvJcaSQbEgxuMVNQrGlwFuHFGMmu
	 pA0XG/ebDioXoMXR57jSv1F2OIIQSeJi9R98gYhwgBKPDIMPXaBCuGOfgxV36qNyamdvD
	 BqZRr09Xe+dHYqzHtj8f9C3M8sZF0ZYwEZL+NEgMmBRkpE6FeNydFAJJ7w40C3y6xkDq1
	 4wOjKSeIUnCZQZb+/6155GuMfiFXIOsvUNGhDDYlkp9QgpIGWANmuNyLQ2xC5fumm8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354704;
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
	bh=aeQI5FCaw5rvotC5LlwrPsvKVXjj/sg/zmjVlSucdu0=;
	b=SKiNWPeOv6Si4zPwG1sn10yhczolo0yhMpYCi4IJhk6Gq1J4kv/xpvSpTg9nl3SFO1pz
	 eXEJiEArhmGc4Y5YLD42do9YapKqENyFCVGe/y1ym3giUiXDorxyTd6q5k65JPhboXXHu
	 pQ2Y8q9t3mYLyP+SFj7jMxrwgyEfvkT1bxK3CiGwhjS4twhzXd+G4A3MOy7Q4vYAleRIB
	 dxJahk+EsuGM3ouEz5M9fOJYBUF7FWzQSJ5iXKzWYH+botBj5kAjiTC+jFjQ1m7QQPp5v
	 GtVOObIYPG4TUVcAwnrHHtqM2/ADiaBwzJAkX2jjn1OcLytdc2SUhEijRpFJvjpqD7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ap5n0qyR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FE2606A333;
	Fri,  4 Dec 2026 03:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66FE2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ap5n0qyR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796354704; x=1827890704;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=aeQI5FCaw5rvotC5LlwrPsvKVXjj/sg/zmjVlSucdu0=;
  b=ap5n0qyRZ6APxcdyo2FcEyDCqaNImG6+KlsXXKx2XcvfoAjCp5gWDzx7
   sSOsNqKbU0epHJ46BL5pccpZ0nf+vulIvcnxjvsa75X+3opyjm0uvy+vy
   PD13mIdzFeVCeWL8UtdeD9W5IqiXxGJJntKXXu0d1IFvtvKRuvJFgK8xD
   JGwnI5i/sxvDTjOg4VB382bp3hmtrBLfR2zq90Xblz+qXWwhxeamrQtuo
   XmctazkGNFh4eZHKjNy7T9Xu/RzeDYblp6BfRE4bWiMjkB6XnQjx8AIlo
   hVZ//brFeV56ZHyVS56H5VEWfxcL+poUnc4UeJHRXcHXdEMeirIJ1Mbhx
   Q==;
X-CSE-ConnectionGUID: I2ZDlL0ATBiSQIi5lveq6w==
X-CSE-MsgGUID: A01X9rjARtOxKSnbEtDQRw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5242997"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5242997"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 19:25:04 -0800
X-CSE-ConnectionGUID: Shg675BnQmCOl92vXcSlRA==
X-CSE-MsgGUID: COaR8j3ETES1Lf4O1T8zRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13789314"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 19:25:03 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 19:25:02 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 19:25:02 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.29) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 19:25:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HNBAVuTEFPZuYOCfTbghZ192kJh/6UdnYWqBZOpkL4Lf72YHIbCzdW4/81Q6khvIhAHFmrwdmhi/2gpKrtqQ1zfZqCBU5MGG8y2i97WyZnIsPGEyVcC2o1gmRGpL/FNaCTOo6vwJ7Kr6ymNLenyjlF87okV3ywhVraRtI/8dkL21tGeKlbjtx34n41spz37Pg8nYsNy9T0EA8xKM8Y/KLP1Ku3LMAUqvn+IbJl4lXo6Mx9yRD3zdwqyOquz4KzdwAmvw+R3ogirc8ahVO51kvH4hTgYF9h5UEHOCNOMQoRwgAgyHlAwmRO30nwWLr1xPZNLpYBoe0e+uNH89U33ljw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aeQI5FCaw5rvotC5LlwrPsvKVXjj/sg/zmjVlSucdu0=;
 b=uvvZZf0+B20OGE1YtKaQdIPq364PczzgzVi/uhx4sDRBqhqQZSPbQe2N8nOjazRIca4Aek+PpjKQnSz5dmBAw1MBtT0ACb85STNvRrQT1uXYNOItEHak/yxGeAOS8TbdAyX0gV84/VGK+kVooAm1dmM+s0nCkaTEQghKfeGzOGGo+RrEnMhX/tQ6DJBdSIbDFCjrZxvyJrXnQEJWh0QnIfpayE/rtODtwspwM/egKC/5LgG0ZWGrATvXfSzYzssroFhTRGu4Do1wZwkln7brg8e/nCiE4pdbGifXsv9gMJUnrzwhPnLB/6pzPwmWZM9Vk69x8flFA+a63ID53gfG9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by PH0PR11MB7563.namprd11.prod.outlook.com (2603:10b6:510:286::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.4; Fri, 4 Dec 2026
 03:24:56 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 03:24:55 +0000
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
Thread-Index: AQHdfLThHjZTsJyR4EO3e7zffgWnzrdK3QAQgAAm8ICAAAH2IIAAf7qAgAC1RDA=
Date: Fri, 4 Dec 2026 03:24:55 +0000
Message-ID: <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203160113.GF1074888@ziepe.ca>
In-Reply-To: <20261203160113.GF1074888@ziepe.ca>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|PH0PR11MB7563:EE_
x-ms-office365-filtering-correlation-id: 31709f66-577f-4b8b-3ff0-08df51b62b0c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|1800799024|366016|38070700021|261022075727099003|261021121427099003|11063799006|261022105027099003|261026140227099003|56012099006|5023799004|261102123227099003|261009223027099003|10067099003|4143699003|261028144727099003|18002099003|22082099003|6133799003;
x-microsoft-antispam-message-info: ZwwD3WiRbzQe4zOTG58gvaYRk1Qa4oT2XiTWDakzsQS9tQ4mInvi5I1er+vHo5hMd4yzrEM5boHoUFJHVwrnZV3ipn6Ut8Em9zzKDfROL0uBiK2WXurKyLurFlFFKZka0ic0CuBu/X8DGqNutqO94+au1mnaSfAknmeizfKy8gRPQxsS2nv033pudwLvWsL2XS37dkDYx2Lg6SydtAg1/ZvkHsflSk89BVhPe+8MzdatOv4puvpTuJJ8Wl/qDxSvXsvsF+Yn8yoi9viHqTLiXi8dGc/RaPLPLiwX5boa8zDaBA+CA3JHnZYdKldPhQwh0jTR5wGwoHZ47PIWmN5F4s1fuem9wVL0mc3Q3K30nNSVx30tPlU6CRMnG+IYHKYtYVrzmqbEoly38FJ/e2W6ZJT0Q4DUbwX2XyW5aUt8zirJ+qFq/CEgGdGVWH7VMIgtRJ2GbZuzWnTMGNPzG/a8pL4Q3RuRt7yTP3U16ns8jl1Zdi3eReSIXggetnLWZFy8JpiWQ8D5kYC8eTEvakec02fVJRQVcbpUamm4XGn9+0LABe53zjI8KGIebA9KkuAMKYU5GUvW8UTbN4Ut5YpbOFBa28T1AOEffUPSa4EGJXyclATdVtrm4vtpu6I9BpglLwTk6GaOFivVKNQrAurfUlu8OZVJAcES6q/6oiybUocxinhppR1SzfDb0qAqC5Y8E71kobAnJKyVh1EJAdBlWJjeF100C5LSHAhvMSpldnU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(38070700021)(261022075727099003)(261021121427099003)(11063799006)(261022105027099003)(261026140227099003)(56012099006)(5023799004)(261102123227099003)(261009223027099003)(10067099003)(4143699003)(261028144727099003)(18002099003)(22082099003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?0uuth5pONSAgYP6mI9qohn/yNbIrE4mrtHW5DAcxXx6SjFNOfHFjIA3ZPF1g?=
 =?us-ascii?Q?3z5mjhEjSZFAk1DjdM0iHOucpbQD54yAC3Engy5Wq0Nl6Z5/dtsxvt0p2Xqs?=
 =?us-ascii?Q?SUM5W7vdFngIiTWc6qbp1s2NHrt2TYJpVhPzqbdeeuWkEqARZmqdmRyaPAO/?=
 =?us-ascii?Q?V8SN86ObVVjW4yP+l5NSyfMJ7pJgf47OxgLyHbTxGiKpkJVqFisDONT008Ij?=
 =?us-ascii?Q?y5baUDYWk0x3kA0OEUK2w/iaJTMZNdkWSik8sHRPdXrqu52JABfXMY/fZd4e?=
 =?us-ascii?Q?kygPoGIhEnxzDU55I5NiHis1NU+8xMuQ28bb7XnoQ+YtE9ey51ibOs2Ng6S4?=
 =?us-ascii?Q?pkJZcnBjo0mm+Tw+Eq/6wZpyhe4DKY9KVbapmlEj2xTWMV7u/FlDPGzVonBF?=
 =?us-ascii?Q?aBe3HMybK2JgrktZHfN+zdWOHH515BqZmW67mDsD1XZKBepT+F39I5bexR+h?=
 =?us-ascii?Q?EWrMCm98gx2jGc5Qdy1HBGcjnUgctpxwSVMLEVARezen4q8u7ZEPejYHeRe+?=
 =?us-ascii?Q?werQyHaoxPNPLHhcDZ1EHNy65YPKbL9l+SUxmeB+sO4XcI8qqGeBvSW69YUt?=
 =?us-ascii?Q?omfuqYDphPoxPY/CAsbkwl5VcK/t1AXkRxp/qiJoIodutXn5dgh7yC5rUr2r?=
 =?us-ascii?Q?O6MnpjL7n09y1LG3vNb7uPIAMn2qNekZQdgj5AMFhw6MqXaYGIhv9EvheoPu?=
 =?us-ascii?Q?fEJcOGqk1TIMshW6ShBUrtcgKwCoYc96EYGWzIAl9hxrZ8yUBAFw/w5dgkjK?=
 =?us-ascii?Q?AO9c0H4imW02c4D7gorM5j/oX0W1n1yNpM427sLj2MUUgCky5CPDkaqee33g?=
 =?us-ascii?Q?QomTwWqrTkqGUGexA0pXWZhjzUaxXcM3+yFge7V+IRAfdAVRJZV5tERNepPc?=
 =?us-ascii?Q?rUxQtvRquHLY3TckgPAtRsOdWkejzX91Hifyv6BXK2UBbNrDk/Im1CMYJFoK?=
 =?us-ascii?Q?B2cRT5p2kF9mNDO2lzTV196Qd0aXCFzr/CobYzrS5NCoF10nBgZzWlXlosii?=
 =?us-ascii?Q?uDIaSFw9G8ZVq1h8iDuH2TqG8jgs07k3dosxMA1+kBNOCJ8YQE9m1qGYKNke?=
 =?us-ascii?Q?I+a60XA+xTptVZeZmagRGcbbVKjGr3XlEctHDmXNeT8KbfomnrICaqYZCx0D?=
 =?us-ascii?Q?PRcU1SK851cL3iIIWEtbG/G/HQM+mPp1SrHG52AazSkXMDPPp07nyeGbMWlb?=
 =?us-ascii?Q?kaOdQbgi+tI487mSjSdAZ+yi6PDZgJI3UXZSojYeDgp2OAeTzrxdvv5crBUy?=
 =?us-ascii?Q?OFPMh0FNpyiKZ1MlpemIxB/b+/ytEbGMWBtV2NlJ4BCgATUcGNmjIigWQvGe?=
 =?us-ascii?Q?0LSGy1JPrSKTa2DcicVj/cyTaeZ5Er7FJNPQKppIgLNQ9ipw6z4vZE6XY1Tc?=
 =?us-ascii?Q?ktlyb9/JT76oL7nftRjjG0/o7l7Nhcfg0TsarJMSKqklbjvRjKzbZOAbtjg8?=
 =?us-ascii?Q?jNDF2BAfY6/L4gCaUZ051x4YBnpH5df9gsB9aW27VhQhYvpYNJGEBB00D0sw?=
 =?us-ascii?Q?ytTqk+oPnOeZ1rPAAWOQxPG4B6XsFyt/m9ikm0ZGNFmhmfvc08zm6mx8aCuz?=
 =?us-ascii?Q?3tPZyW4nSPt86PQRTvaVqHUYu8uvvrC1UB9+NI37AreYVz9ARzChVCpQK923?=
 =?us-ascii?Q?+lKWsjQNZYpHP1GS6Rdp4FqhsN+Ef/eirX+vxxFMlWx30MFTHwvSsXmUpuKd?=
 =?us-ascii?Q?UBiBzqEfNykUEywzuG18M8KDiNI1nIAuhb24oZYOZt9OTkCXSTe64HCBzUG7?=
 =?us-ascii?Q?twwAqJF04Q=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: QzgCykkaQe44HJmOIv1G8M3h4xeWvUZQAHB1gzuLMhnBddTb4hXqi3xBncyI7y1KLnMnucmUNAejjUAJtY7FDAX9oO2ApaMgiypOKyHoTzl1yTS6KJxzFVHXuC0GQzIPreMvuybWi0rkitXtHy/y7wFwmZPriN7G2NicbWapgRNyGtWebKavWFgiLLm1/G+U99rlnY0aQPiMYkQYkbhMhsQleGSSkuvmjA3/H4E9ZSeHThL/vA0ISTi9+nON/x9HvBly64TNG95guhu/J3/jWGGh2Whb1NesSCB79ralHMvshr5JWxXnupJjutPZjRRginzF26irqjeGgqjF+MErTQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 31709f66-577f-4b8b-3ff0-08df51b62b0c
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 03:24:55.7377
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: l0nM1aVOuJXntJS57fXsI5S2M2FJrTML87q0AtWKQbuiMMbOHWYWPUfPO3ltvN9PYJOQK0W6tDi5RCxTCoxbbw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7563
X-OriginatorOrg: intel.com

> From: Jason Gunthorpe <jgg@ziepe.ca>
> Sent: Friday, December 4, 2026 12:01 AM
>=20
> On Thu, Dec 03, 2026 at 08:25:43AM +0000, Tian, Kevin wrote:
> > > From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
> > > Sent: Thursday, December 3, 2026 4:17 PM
> > >
> > > "Tian, Kevin" <kevin.tian@intel.com> writes:
> > >
> > > >> From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> > > >> Sent: Wednesday, November 25, 2026 4:11 PM
> > > >>
> > > >> Add IOMMU_VDEVICE_OP to execute operations on a vDEVICE using
> > > >> separate
> > > >> request and response buffers. Each operation defines its request a=
nd
> > > >> response formats, with response capacity checked before changing
> device
> > > >> state.
> > > >>
> > > >> Look up the vDEVICE and check its supported_ops mask before
> > > dispatching
> > > >> an operation. Reject out-of-range operation numbers before testing
> the
> > > >> corresponding bit. Backends set the mask during vdevice_init().
> > > >>
> > > >> This patch defines no operations. The default dispatch returns
> > > >> -EOPNOTSUPP; later patches can add operations independently.
> > > >>
> > > >
> > > > Given this is a tsm series, it'd be clearer to include related ops =
definition
> > > > (e.g. IOMMU_VDEVICE_OP_SET_TDISP_STATE) in this series instead of
> > > > leaving it to be dig out from your cca repo.
> > >
> > >
> > > The conclusion was that the required set of operations is still uncle=
ar.
> > > We initially had multiple operations to read or regenerate different
> > > SPDM objects. After switching to an attestation-based interface, the =
CCA
> > > series now has:
> > >
> > > enum iommu_vdevice_ops {
> > > 	IOMMU_VDEVICE_OP_SET_TDISP_STATE =3D 0,
> > > 	IOMMU_VDEVICE_OP_GET_ATTESTATION_FD =3D 1,
> > > };
> > >
> > > This was not included in the series to keep the interface open until =
the
> > > TDX and TIO implementations help finalize the operations list.
> > >
> >
> > this series is in-progress so nothing can be considered ready. IMHO
> > including it helps understand the overall picture. You can add a note
> > that the actual definition is not finalized.
>=20
> We need to make a choice if SET_TDISP_STATE is an attestation op or a
> viommu op.
>=20
> Anyone have thoughts on that?
>=20
> From a guest perspective I am thinking it will be an attestaion op
> integrated into the standard SPDM workflow so guest and host have an
> identical SPDM uAPI flow to accept a device.
>=20

I didn't follow the attestation part closely, so may need more background
to better understand the open here. I vaguely remember you gave an idea
about returning a ctlv fd in vdev creation, but not sure whether you alread=
y
covered all your thoughts there.

quick feeling - if all tdisp state transitions can fit into the attestation=
 op
then it is an unified interface used in both host and guest. then we avoid
introducing an iommufd specific route. this sounds positive.

'lock/unlock' sounds directly related to attestation, but I'm not sure
about 'run'. Is 'run' state triggering any specific action from attestation=
 angle?


