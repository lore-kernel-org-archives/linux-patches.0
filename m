Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796622470;
	b=sDxIeOT/swUwZ+cMtKlkri21RKaBz5IJvMyALlahyNLfuwiGcDcrHDfbmUjPkd7PyWSR
	 mQ371eovOtAVbt07bAg9oEi80n3evTphojXLZM7ZhRRoE/eyTMQW+7RohiMyLmT22tuRA
	 cPvO/SvMnMHl52HKetlS27SWaDwhl5JqvMV9l5Ne4sGtx0ShWAe33o+5kyq+Cb4BvsLfG
	 RpZtylkkSzOMchj8oY0HNDZ3mQfgmQnyz57wZ9pVo4l/Udnm1Z6lsThhRooBNSXYXglGW
	 cQR+LU12W9mXuqX4fxz2gfUqdBqUhOD6oSQZWNp9v71ml84ORba2W9BSnbrMwmE70ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622470;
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
	bh=CeOoiQQI89PSj3q2MlX6E4bx5fW1SHbNHP2Y9uIo1Qk=;
	b=mFo+JXx6L8+tdN/qGRjEC59qN4GAETRQzYFcTWUqgIWurLIdtvxdLJJXBdxKjL1EFxeF
	 61M7Ek/fMuv3Y1/u5H+Ipd2tkk2+RtBOxfwqFf9//IYWOPiZs22lWn2PB7DtQqIx5Bak1
	 4dcP3SB43u4c0EQ17rpZUeofK+vdL+dKkqsDSMN9w+SRSx8/W/VpD2zuiSM0fG9bFR3Ln
	 ds8cKT932M5KB5Huyd7yqplDrvmaOcoyvVacFn1JYu5kdqFIQh67Ek3f4gWFDhgCo7uBT
	 oIumjkTe0QzPGv0JMD4wQx3cx7iHsEx59SbG3k28ffCsmCfFmCgWVA/baHwhWJedZSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bLgpknR9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39ECA606A321;
	Mon,  7 Dec 2026 05:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39ECA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bLgpknR9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796622470; x=1828158470;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=CeOoiQQI89PSj3q2MlX6E4bx5fW1SHbNHP2Y9uIo1Qk=;
  b=bLgpknR9cYwFdzyhp4GDpx/wtC3cjahalGk7+lfezOQaYGpHQSz7EhPX
   VT4FezV6hwxRoCVMSFgt5PeJLxLkzurIq9Akz1xm4DOIyWkvEyO/RLbp3
   l828fda32V+Oq3bfMhOAPQX9I0xeSD73kif0BJ138xWbeoo/xIzff/kr1
   6S8Og0NNNbg+7ibwc+Xj8+ZP1shYphlH9haWc7/Wu3JK9Iv5e7ne8d3Os
   ZBczHTIEbfb0AdpH3ZWfX57PZ9Dd4Rh/kAmDwYl6NuqXRedYxjj5pV2kU
   z8xQji8xCrR3pJQV+B0dkN8/pO2ioaNbFZr0QMC8iYQ5XWIV4QmaJZsSr
   Q==;
X-CSE-ConnectionGUID: o1BaaBFeQI6tkZgKNbh7+w==
X-CSE-MsgGUID: OZE+s6BtSiG/GNhQKaOk3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5444935"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5444935"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 21:47:49 -0800
X-CSE-ConnectionGUID: BNEc2OkDQte5OQJcKR2Uzw==
X-CSE-MsgGUID: FcRYMxRAS/y/fj2jj9FqwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="16241977"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 21:47:48 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 21:47:47 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 21:47:47 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.42) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 21:47:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DhR7jS1A6atKRKiQLoYKAXUucZcG0fK6KyDqnSzZXITIQ/U6JrP66gOdonUtdPlbIUrLMoY6xYkNlbUKxABll+8nS93XOa+F4aW9r8MeabMlTXg2c1yRAVP7eH20eG0PHBggpgCrt3vy9fNEcbZn8zbXhq8cywSEDbZ3sISEtLEm1k7GLqmkNIKWuXzUSfY3dbn6OVsgyuFpptRGu3CaPdLw3b0GjzaAdRPS+/+uwjjYXkLhUcHEKxa/eCN+OmTVB7R4GV7Rjemj3nAHQPyWDLvHPETJq0iUDItyTdu2b/iGyuQ7iwxkbtPPnTfXDIWKCU8UwvgmLyAtOEnY15EGeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CeOoiQQI89PSj3q2MlX6E4bx5fW1SHbNHP2Y9uIo1Qk=;
 b=yBqtZtE2wa47zkk4WWBPwIuSQkoUriVoOnisPDRdRueyn//udkXqu32osAKEu3gLI7wHrz7TEn7eWvab2R4/MJJTCQS6tdZYrhUHRuGTb0cOy2/UOZ9fNSGZPfIg8bMWf2qnKrYg7H70HdsAPKTZ1njHkKd6uqmPYVan0f8PoVEb7RK99cfC3mYOHMtUwdJam+ESroJYsgUBjOgECLlVEFZU69tFDFKd8QACNnIKe+Qxj1rD//4rKOlfcV1YO9nZKFKoll5/gQkSEdnzs3Mb15bRdg3P6qj2r3l/+2o+XcFWdNIDP5JI7Gqoh2YgOPJIyAV0i6ncnJfREthzgYFMJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SJ5PPF5DFCDEDFC.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::82e) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 05:47:44 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 05:47:44 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Aneesh Kumar K.V <aneesh.kumar@kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>
CC: Alex Williamson <alex@shazbot.org>, Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>, Catalin Marinas
	<catalin.marinas@arm.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, Jonathan Cameron
	<jic23@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, Krishna Reddy
	<vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>, Nicolin Chen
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
	<patches@lists.linux.dev>
Subject: RE: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU backing
 with a tag
Thread-Topic: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
Thread-Index: AQHdfLUlCtOGZZzz9EaVDDeUKDc1pbdK4cdAgAGk/QCABJsQQA==
Date: Mon, 7 Dec 2026 05:47:44 +0000
Message-ID: <CO1PR11MB4835E28E0DD69128E26D11BC8C572@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <yq5azeul1pfl.fsf@kernel.org>
In-Reply-To: <yq5azeul1pfl.fsf@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SJ5PPF5DFCDEDFC:EE_
x-ms-office365-filtering-correlation-id: 41151188-1b78-4b02-d67c-08df54259d6f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006|261022105027099003|261022075727099003|261026121527099003|261028144727099003|261026140227099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info: cP7hhMMqOGgTUjUR+AdZ5W1OLGAcR+AP5Ou7rTFwXJRGGRndTIyOOtvWHE+ZDk1mOi2Di4c1g1g+Z4cXXiYGWU1tOZPietV+DDxQOBpQBp3QuiefzJ6DPl5yLHRyfbionzAZ/2BHAA4aF4IMqUafALv0aLgU+/pLVrK9dpGRGidt9ZIIm/IsABLp/eg1b4/LPL6PgvfpavLJFQGdrY98/X0VnkA7tYG2fU19xfKTmf1K5f4UIu3I28TWSgbo8Cw1vZF4YuXmh4ODnJ0MiFlqYhAxdfcpwEvu6seAJRF1eOpLZ+gZFxlAbABMwHwOupNy8AcShFOV4lYmZovGAIoj1EDak+O75Zzsu+iZofh1qLWhfj1FU7vaI2k6pgfaSiwyNN+PzIb+tKVNaJJMTzd3/i4TQKNeEv44U4eYYI4xK885d2fNb9ZB9bIzPxt99JULwko9JooT6h25T9jWUe6iR8C9PzGJ8SyeadYMLNRr6+7T6ila9q9OAE0Y1bGblZfGWlXi4MUJJ655yGjAe+rkThaY7k4oDP7ifYGCwLY3q/WXtUfhQSkCEY8RQR0KdIeDkyOnae28wlakzIhU8/USMoKRj3bl6NmM34CenWTDlBd12/v2VUDF9maZKErAWFyZHv4oS0J8NByVQHFtqLMLAM4qHMx/ysOvTzAlzy6/+LF4f577h2jAHHoEd7mJIyJD
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261026140227099003)(261009223027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VVVIMmJnck1wWDU4aUxvUEV5ektTaXV2UjlSUkNVeld2ZnEwZktFOFdOajJz?=
 =?utf-8?B?SXdROFFEd0VCR3hSL1Z5NDNCOFl0ZEQ4VHlOQVpDbldiMWVLVjJZaFZXLzd2?=
 =?utf-8?B?cjNhY1EzSEJFUFN5TksvUGxlZzNGK05rUnBPUVkzTmZWUGh4NXB6eWd5Mjlo?=
 =?utf-8?B?SlVQZVVUeEk5QlNJa2ZpNCsvbFpyUEZmaWlrWkdkVUY4bkI1L0I1c0w5TWI1?=
 =?utf-8?B?REd4aXpzSlRZUFVwSkR0dDJWcVB0cVhWalprUk1pdFV4MU5LSzF2RXUzNStx?=
 =?utf-8?B?UlhDajZhYSs4bS80dm9vaVdtN0thUytTMHZCYlIzM1Y4Ym04a3VnSUNaWWV4?=
 =?utf-8?B?cEZPeS9Pelc1bFJtSjYyZllvSkhQWExOS1NyOG84dFZhQmFwSjUyMER3dzdy?=
 =?utf-8?B?L3BQMmhtanU2SE01VzJVYStaMm9za09sRTRQNm5LQWNWTlJIYWZSUnRNeDhF?=
 =?utf-8?B?bUNNQ2dKODNJck5lZGw0STlYTVBMZWU1cjRiZTJKdHZZWHNRczAyWEV5YmFQ?=
 =?utf-8?B?S2tLTGpWMy9RcEZEaEVYUm5CaUNUM3lEaklPUm1XYlFEemxBb1p1emJVRG53?=
 =?utf-8?B?UUhKRlk2bmVmOFJTZG9wdDlyMWZMVkZNdm1ScXFzdFJRV0lqVUZMbEhFZDlo?=
 =?utf-8?B?Y011d3p2N3VpS2tUSTFQYzQzaXdWQzRhTEV4MnhmTWtPU3RSbTVlVjkrUlFp?=
 =?utf-8?B?cnZjTzE2L2dKaGR5T2pDeWhhQmpGdzdWc25aTC9WMS81V0FQTG1IamMrQUtK?=
 =?utf-8?B?QnErajhidndINzZVTmZDR2N2VzBGa0dUQ21yWm9RcTRwRmJmT2h1QUVKTHZ1?=
 =?utf-8?B?cnpkekxQbWd0QjA3dFBlcnJoQ1lpZGFlRVlJY0N6R1ZYSC8rMDBrcEJibGla?=
 =?utf-8?B?cHk3Y1QrckZBdG9JT2FhWFJINmVaQlVCWE9nNEtuUE1PcFFzSTBGNHBKOWZm?=
 =?utf-8?B?dXE2RUhhdG16THRrTlVPcStrdDR3T2dsTXZDUDAyaklBa3RRVWNlUXFDakM0?=
 =?utf-8?B?Z0h6TlRKbGhHa0puSUN0UGYrR3VndTJTbURRWFJTaGN0Y25kelVkcFJpWWoz?=
 =?utf-8?B?WHA0OUVaYUFaY3FsODZBRmgzTFpUOTRua1JHUTRoemhxRnpaY2ZtYm9JYlRV?=
 =?utf-8?B?Zlc1TG9RTWhmaE0ybDNhQzNwbWYrZHhJa2tmdFl1ZktGLytIQkoxL3BNQXlj?=
 =?utf-8?B?Y29TcGR6alpPdXRuVFljSDA1bnpDS255T0FNTWM1c2pLSGxTS1dUQ25KYUhF?=
 =?utf-8?B?cE1qbDVIUStScWIyOTFmcHlUTTNsZSsxMkE0elA0MTRVOFlpU0RkNUZLMUlm?=
 =?utf-8?B?L01WOHFyeWo2cm4vTy9HT053RG9YZkZnOURSZjlpUGFQaEQrQ1lBdThhdlB2?=
 =?utf-8?B?dDNLNUZQN2xrUXdtRTZhSzU2RlJyYWgxMHlFVk1mblpvcGpxQzZ0cFJSWFlD?=
 =?utf-8?B?NE4wVU04Q2loSVJhTHJ1R2ROMnM3WHhOUXJQU2RGZTR5SlZWVHVYUXVjZHZa?=
 =?utf-8?B?K0FKZUdUWkJNMGIzbnRpZGpES2p4ekNjUW4vNVBIK1l4RTJDamJnbDdHSEl3?=
 =?utf-8?B?VzY2SUlEWTRrUFdweVNLZTkrNkZJTXFYTkdKdnp2SW9PNjJ5S1VQY3JlRzlh?=
 =?utf-8?B?TG5oeSs3SGRTWDB0SjIwZmFwejM4ZHZTbExIMkFTV29BY2pnY3BKKzlIeXJW?=
 =?utf-8?B?T3lLa0ppRmpLL05JUFNpTnRBOFVSWkl3czhGVGU2SmhNbm5DU0VvNjR3UWZ6?=
 =?utf-8?B?ZDFBUkpKc215ZzZadFJXcFA4ZG1jSDlIdXVRU2E1YTVzd1pVV2xkV0JEVnE1?=
 =?utf-8?B?QkUxWGlLZkowZjJnYWdUb1EwOTRmRzgzTjF0MlludElBeVl4UE1iNGJvRGVl?=
 =?utf-8?B?bTNyUFUwaU13VFhrd2pEN1UzYjF6SmltVW1TMTExOElxdlRwSTFlMGpUN2xW?=
 =?utf-8?B?SjNxaDJ6aklvdlZsMmgvYnkzL3V4REc2eUFnSWJTL0o1VzF1ZEFvNDd2WGUr?=
 =?utf-8?B?Ty9LM2ZlL0k1YkVVbjN3UXhNSkNMTmNkdHNZa1I0TUVhQW1LN05xUHNsa2gw?=
 =?utf-8?B?NmMzbzk4Sm5VZ0dQeG90WWJVVmsrNU83enVQNHM1WUpXaFJBSXNMVVBvS095?=
 =?utf-8?B?UENxcHlST2RXV0pPdTRWTVFqQkNwUmNGN3h3K0haeGlyeDBvUjBDU2x1Q0pV?=
 =?utf-8?B?dTUyUThybjZOUmh6K3BKUURsK2tpbFRUTzZUVElEVXB6RkdWRGY4cG1QRGZT?=
 =?utf-8?B?WDBXbVovbHlJaHVwQXdBeS9tazJKS1dwSFNhK25UV3hLZStHN1dGWUNSZEhC?=
 =?utf-8?B?MHFObEo5cG40MnUvdWVXaHZKS2lQZUpaNWZQemNKdEhCbTFFdGp0dz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: jNgR/J+UPo5YknQGFWVn7jBawP1A9IbvFFPXCZqjPgrZIPT17lon2CUgCHNmr8hxd9ogx4WkbIKqBBx8HlPeZddg1yF1fPSdj1u2fEMDZEXwMxK/9thEOKBrc3Uk6Mu+++AupLsVsDm6BmDIIj8HACA1HZcionHQw1RPJSMYG+yzXD/wtj1oN6/Ovs86WK/BYsTdKDjB9vmcYqNxM6pitkbzz6WBnqwLx+b/yHlKg6CiDUDtrx1p3+VjLAXevMwkpMElJ9IDL2oOiquZQYGZFhcStiP2bxmr9/qXchhkm13bGzWXBHCuGBpNsehlKYRYzzuxfqbBC7sQNKh/h3tEjg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 41151188-1b78-4b02-d67c-08df54259d6f
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 05:47:44.1302
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sEXThF6ecTlMvxnTtkcXSn9fVyURShJUrCyX+lY63ScSreLhuuUXEm6ghFW0KaKo0wbdDLMmRXs/UK9sVJvxOg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF5DFCDEDFC
X-OriginatorOrg: intel.com

PiBGcm9tOiBBbmVlc2ggS3VtYXIgSy5WIDxhbmVlc2gua3VtYXJAa2VybmVsLm9yZz4NCj4gU2Vu
dDogRnJpZGF5LCBEZWNlbWJlciA0LCAyMDI2IDM6MjIgUE0NCj4gDQo+ICJUaWFuLCBLZXZpbiIg
PGtldmluLnRpYW5AaW50ZWwuY29tPiB3cml0ZXM6DQo+IA0KPiA+PiBGcm9tOiBBbmVlc2ggS3Vt
YXIgSy5WIChBcm0pIDxhbmVlc2gua3VtYXJAa2VybmVsLm9yZz4NCj4gPj4gU2VudDogV2VkbmVz
ZGF5LCBOb3ZlbWJlciAyNSwgMjAyNiA0OjExIFBNDQo+ID4+DQo+ID4+IFdoZW4gYWxsb2NhdGlu
ZyBhIHZERVZJQ0Ugb3IgbmVzdGVkIEhXUFQsIElPTU1VRkQgY2hlY2tzIHRoYXQgdGhlDQo+ID4+
IGRldmljZQ0KPiA+PiBhbmQgaXRzIHZJT01NVSB1c2UgdGhlIHNhbWUgcGh5c2ljYWwgSU9NTVUu
DQo+ID4+DQo+ID4+IFRoZSBuZXh0IHBhdGNoIGFkZHMgdklPTU1VcyBpbXBsZW1lbnRlZCBieSBh
IFRTTS4gVGhlc2Ugc3RvcmUgYSBUU00NCj4gPj4gcG9pbnRlciBpbnN0ZWFkIG9mIGEgcGh5c2lj
YWwgSU9NTVUgcG9pbnRlciwgc28gdGhlIHNhbWUgY29tcGFyaXNvbg0KPiA+PiBjYW5ub3QgYmUg
dXNlZC4NCj4gPj4NCj4gPj4gQWRkIGEgYmFja2luZyBmaWVsZCB0byBpZGVudGlmeSB2SU9NTVVz
IHRoYXQgdXNlIGEgcGh5c2ljYWwgSU9NTVUsIGFuZA0KPiA+PiBwZXJmb3JtIHRoZSBjb21wYXJp
c29uIG9ubHkgZm9yIHRob3NlIHZJT01NVXMuIEFsbCBleGlzdGluZyB2SU9NTVVzDQo+ID4+IHNl
bGVjdCB0aGF0IHZhbHVlLCBzbyB0aGVpciBiZWhhdmlvciBpcyB1bmNoYW5nZWQuDQo+ID4+DQo+
ID4NCj4gPiBzb21ldGhpbmcgYmVoaW5kIHRoaXMgbmVlZHMgbW9yZSBjb25zaWRlcmF0aW9uLg0K
PiA+DQo+ID4gY3VycmVudGx5IHRoZSB1YXBpIGRlc2NyaXB0aW9uIGluY2x1ZGVzIGJlbG93IGZv
ciB2aW9tbXU6DQo+ID4NCj4gPiAqIEFsbG9jYXRlIGEgdmlydHVhbCBJT01NVSBvYmplY3QsIHJl
cHJlc2VudGluZyB0aGUgdW5kZXJseWluZyBwaHlzaWNhbA0KPiBJT01NVSdzDQo+ID4gICogdmly
dHVhbGl6YXRpb24gc3VwcG9ydCB0aGF0IGlzIGEgc2VjdXJpdHktaXNvbGF0ZWQgc2xpY2Ugb2Yg
dGhlIHJlYWwgSU9NTVUNCj4gSFcNCj4gPg0KPiA+IGl0IGltcGxpZXMgdGhhdCBhbGwgdmRldmlj
ZXMgYmVoaW5kIGEgdmlvbW11IG11c3QgYmVsb25nIHRvIGEgc2FtZSBwaHlzaWNhbA0KPiA+IGlv
bW11LiBUaGlzIGlzIHRoZSByZWFzb24gd2h5IHdlIGhhdmUgInZpb21tdS0+aW9tbXVfZGV2ICE9
DQo+IGlvbW11X2RldiAiDQo+ID4gY2hlY2sgdG9kYXkuDQo+ID4NCj4gPiB0aGlzIHBhdGNoIGFu
ZCBuZXh0IGludGVuZCB0byBwdXQgdGhhdCBjb25zdHJhaW50IG9ubHkgb24gdGhlIGxlZ2FjeSB1
c2FnZSwNCj4gPiBwcm9iYWJseSBiYXNlZCBvbiB0aGUgb2JzZXJ2YXRpb24gdGhhdCB0aGVyZSBp
cyBvbmx5IG9uZSB0c20gaW4gYSBwbGF0Zm9ybQ0KPiA+IHNvIG9uZSB0c20gdmlvbW11IGNhbiBz
dXBwb3J0IGFsbCBraW5kcyBvZiBkZXZpY2VzIGJlaGluZCBkaWZmZXJlbnQNCj4gcGh5c2ljYWwN
Cj4gPiBJT01NVXMuDQo+ID4NCj4gPiBpdCdzIHByb2JhYmx5IHRydWUgZm9yIHRkeC4gSSBkaWRu
J3Qgc2VlIGFuIG9idmlvdXMgZ2FwIG9uIHRoYXQgYXNzdW1wdGlvbi4NCj4gPg0KPiA+IGJ1dCBs
b29raW5nIGF0IHlvdXIgY2NhIHJlcG8sIGNjYV92ZGV2aWNlX2luaXQoKSBoYXMgYW4gaW50ZXJu
YWwgY2hlY2sgb24NCj4gPiAiIHBhcmFtcy5wc21tdV9waHlzICE9IHBzbW11LT5waHlzICIuIHNv
IGl0IGFjdHVhbGx5IGhhcyB0aGUgc2FtZQ0KPiA+IGNvbnN0cmFpbnQsIGJ1dCB5b3UganVzdCBt
b3ZlIHRoZSBjaGVjayBmcm9tIGlvbW11ZmQgY29yZSB0byB0aGUgdHNtDQo+ID4gZHJpdmVyIHdo
aWNoIGRvZXNuJ3Qgc291bmQgY29ycmVjdC4NCj4gPg0KPiA+IG5vdCBzdXJlIGFib3V0IEFNRC4N
Cj4gPg0KPiA+IFdlIGhhdmUgdHdvIG9wdGlvbnMgaGVyZS4gT25lIGlzIHRvIGluaGVyaXQgdGhl
IGN1cnJlbnQgdWFwaSBkZWZpbml0aW9uDQo+ID4gZm9yIHRzbSB0aGVuIGFiYW5kb24gdGhpcyBw
YXRjaC4gb3RoZXJ3aXNlIHRvIG5vdCBicmVhayB0aGUgZXhpc3RpbmcgdWFwaQ0KPiA+IHdlJ2Qg
YmV0dGVyIGludHJvZHVjZSBhIG5ldyB2aW9tbXVfYWxsb2MgZmxhZyB0byBleHBsaWNpdGx5IG1h
cmsgdGhlDQo+ID4gdmlvbW11IGFzIENDIHR5cGUgd2hpY2ggdGhlbiBjYW4gYmUgZGVmaW5lZCB3
aXRoIGEgZGlmZmVyZW50IHNlbWFudGljcw0KPiA+IGZyb20gbGVnYWN5Lg0KPiA+DQo+ID4gYW4g
ZXhwbGljaXQgZmxhZyBhbHNvIGNoYW5nZXMgdGhlIGZhbGxiYWNrIHNjaGVtZSB3aGVuIHNlbGVj
dGluZyB0aGUNCj4gPiB2aW9tbXUgcHJvdmlkZXIsIGkuZS4gY2FsbGluZyB0c21fZ2V0X2Rldmlj
ZSgpIG9ubHkgd2hlbiB0aGUgZmxhZyBpcyBzZXQNCj4gPiBpbnN0ZWFkIG9mIGNhbGxpbmcgaXQg
aW4gYWxsIGNhc2VzLg0KPiANCj4gRm9yIFRTTS1iYWNrZWQgdklPTU1VcywgdGhlIGN1cnJlbnQg
Y29kZSBsZWF2ZXMgZGV2aWNlIGNvbXBhdGliaWxpdHkNCj4gdmFsaWRhdGlvbiB0byB0aGUgVFNN
IGJhY2tlbmQgcmF0aGVyIHRoYW4gcmVxdWlyaW5nIGEgcGh5c2ljYWwtSU9NTVUNCj4gYXNzb2Np
YXRpb24gaW4gdGhlIElPTU1VRkQgY29yZS4gVGhpcyBmb2xsb3dzIHRoZSBlYXJsaWVyIGRpc2N1
c3Npb246DQo+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MDkyNDE5MjA1NC5HQTE2
NDY1QHppZXBlLmNhLw0KPiANCj4gVGhlIFRTTSBkcml2ZXIgaW52b2x2ZXMgdGhlIHBoeXNpY2Fs
IElPTU1VIGFzIG5lZWRlZC4gRm9yIGV4YW1wbGUsIENDQQ0KPiBjaGVja3MgYm90aCB0aGUgZGV2
aWNl4oCZcyBUU00gYXNzb2NpYXRpb24gYW5kIGl0cyBwU01NVS4NCj4gDQo+IHdlIGNvdWxkIGdl
bmVyYWxpemUgdGhpcyBieSBtb3ZpbmcgdGhlIHBoeXNpY2FsLUlPTU1VIGFzc29jaWF0aW9uIGNo
ZWNrDQo+IGZyb20gaW9tbXVmZF92ZGV2aWNlX2FsbG9jX2lvY3RsKCkgaW50byB0aGUgZXhpc3Rp
bmcgZHJpdmVyc+KAmQ0KPiB2ZGV2aWNlX2luaXQoKSBjYWxsYmFja3MuIFRob3NlIGRyaXZlcnMg
d291bGQgcmV0YWluIHRoZWlyIGN1cnJlbnQgMToxDQo+IHJlc3RyaWN0aW9uLCB3aGlsZSBUU00g
YmFja2VuZHMgd291bGQgZW5mb3JjZSB0aGVpciBvd24gY29tcGF0aWJpbGl0eQ0KPiByZXF1aXJl
bWVudHMuDQo+IA0KPiBTb21ldGhpbmcgbGlrZQ0KPiANCj4gIHN0YXRpYyBpbnQgYXJtX3ZzbW11
X3ZkZXZpY2VfaW5pdChzdHJ1Y3QgaW9tbXVmZF92ZGV2aWNlICp2ZGV2KQ0KPiAgew0KPiAgCXN0
cnVjdCBkZXZpY2UgKmRldiA9IGlvbW11ZmRfdmRldmljZV90b19kZXZpY2UodmRldik7DQo+IC0J
c3RydWN0IGFybV9zbW11X21hc3RlciAqbWFzdGVyID0gZGV2X2lvbW11X3ByaXZfZ2V0KGRldik7
DQo+ICsJc3RydWN0IGFybV9zbW11X21hc3RlciAqbWFzdGVyOw0KPiArCWludCByZXQ7DQo+ICsN
Cj4gKwlyZXQgPSBpb21tdWZkX3ZkZXZpY2VfdmFsaWRhdGVfaW9tbXUodmRldik7DQo+ICsJaWYg
KHJldCkNCj4gKwkJcmV0dXJuIHJldDsNCj4gKw0KPiArCW1hc3RlciA9IGRldl9pb21tdV9wcml2
X2dldChkZXYpOw0KPiANCj4gDQoNCkdlbmVyYWxpemF0aW9uIGlzIGZvciBkZWR1cCBpbnN0ZWFk
IG9mIGFkZGluZyBkdXBsaWNhdGlvbnMuDQoNCmFzIGNoYXR0ZWQgd2l0aCBKYXNvbiBpdCdzIHNp
bXBsZXIgdG8ga2VlcCB0aGUgMToxIHJlc3RyaWN0aW9uIGluIHRoZSBjb3JlLA0KaW5oZXJpdGVk
IGJ5IGFsbCB2aW9tbXUgYmFja2VuZHMuDQoNCklmIHRoZXJlIGlzIGEgaGFyZCByZWFzb24gYnJl
YWtpbmcgdGhhdCByZXN0cmljdGlvbiBmb3IgYSBuZXcgYmFja2VuZCwNCkknbSBpbmNsaW5lZCB0
byBkZWZpbmluZyB0aGUgbmV3IHNlbWFudGljcyB2aWEgYSBuZXcgZmxhZyBpbnN0ZWFkIG9mDQps
ZXR0aW5nIHVzZXJzcGFjZSB0cnktYW5kLWZpbmQuDQo=
