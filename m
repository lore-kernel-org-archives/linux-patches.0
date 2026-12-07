Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630727;
	b=Y9VpyqV60+HYRrv8fNMVLBzXTrbS7nswfzYC0Yl9g52R53QIobtH+P9Hr4jXvW3zGPJb
	 8fCfwT9QDmsa0iiA9XslzTqwCE1dnYK/7cpiMn4IhNV6nmFjhy0FtljqODwS7gmcY/TpQ
	 g+dw/f1jWT1EfmziZYdfQYofNX7a2anRG42UmPhu0xyt61uSKtaUt+1TeojE7tPe0e2nf
	 OWDZwa7ovbk3gY4eunmjSqXf0xiP7M7YJ5u1a6zxf8DJ6jqkEU096tpp3VHeR/ZVA3Wrk
	 II74Hq3loA+W9DxABqiu9YG8oBH0hSv1K125a6pN17KKfz4VkpbLFf1G7hjsEoR6mEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630727;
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
	bh=ny5keeBbR5XRJCbjEnkZSWkRygnbm9ShD1mkEmUQ4HI=;
	b=338Eq4lJnOyFrzVq7xOMCCpFVQ1H5aeWfK1YMdGysVjVqpjvMUoW3u1vM/Wj3oW6lCUd
	 bIkl7VslwjKHG+UmJsjp4qyjPOOFAnERvSg30o9TTSyX7+nJqqttq6LXiDMjn4WwxxEdo
	 prdQFl4RsT4LTqP1r8Rpsg9sAIN/gIWuY2dlr1lFeHZSpt+wtOXh5SEHoGMYD9ZN8jt9V
	 iC9bKh5MFoJIfCZA+EtIh73TbsM2MReD+RbJEkUuBzlIL/S0A/cx9xsL99o9WPi1aAgLL
	 1EWG6O5dpHDiIvQ3xCWLM7/FU7P3wx5669xh+no7xG0+U/XMnbRgY/wFMvDxetKPfCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fASgEi+X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5156B606A31F;
	Mon,  7 Dec 2026 08:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5156B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fASgEi+X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796630727; x=1828166727;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ny5keeBbR5XRJCbjEnkZSWkRygnbm9ShD1mkEmUQ4HI=;
  b=fASgEi+XKErZbfoo7hNIKFNfD1C5yqjIcryYOrRUMa84qNTbEuFku4zG
   +V74vU3igDM+1GRRb+IdjJN42D8XJidqeNA95l0xb0KO6evFL4Sq4yVr6
   +TO0qZASsRSCn6SVCgoMSkDfng6mUDjr6tqKZ3GUQ/YatizP3SKA4/qSU
   K6scAdyLv2h+5PGHzg9pk9uICfsbTQby110skJGyeQEnQQGoVKd/HFIVq
   P/JSntF7WoFwfiRtJkpGwJMm3LWDEpiym6QQAA3l3lM4xSmJZN9oM8AcM
   w9Wp8l+P/GmBDzpa4jydceb2kaCrqoZHHsz5pPsC7dH2To+zSqmcpW37a
   Q==;
X-CSE-ConnectionGUID: onOcqO1CTCq3aUIgwaGrTA==
X-CSE-MsgGUID: ki12V+JISzeDu6fiTyP0cw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="283266"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="283266"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:05:23 -0800
X-CSE-ConnectionGUID: ZHokGxYyT4eYrR3vJzhB7w==
X-CSE-MsgGUID: RnU3lVf7Rt+qzHUnxL+9Sg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14500797"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:05:22 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 00:05:22 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 00:05:22 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.18) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 00:05:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Iw4xTa4mtdDJCrqUoSj5HvCyMe3hQp4+94l7UgOcCvJuCyEV0ocgYB2OEwTxaT4RIGsv2naBQ613ju9UpQUzmZ7izPYDcaKhAumzJnhvbJgTLJ9tdX+e1NZHm/C0j1mAKi7m4bCSs+1K0xa/zrycT90fPJLD1kQtpqTvHC1/flb7w+iSDqKXIYwgcPMn/1YuTE2GHpZNF9JY5960+cqvPyQqcxIU3u/YZv5QVkYF9skCQ2aoyhiHuUpjl6GIdvSi6IoG+v8QkGP5JStND5szzOy3MlS/fGgOIlqgGH26Iz2xuhOQlIfMjzRt0mZ9O4pwhutryJZCWzWNqylkuv3qsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ny5keeBbR5XRJCbjEnkZSWkRygnbm9ShD1mkEmUQ4HI=;
 b=ptUMvc5O6ZNl7MUzsMZDWYOd1I+DomnUx6nUgl7b0ek2eoTdrtQDVUCFDnJ0fk590uWL4ZcpwuDIJvC9vG2qsc6u9gnNRpH0i/c8b+Uvyh5UmsiJpkF7pmJqg1cQPomiImTdVr1F7cBW3C02+dOBXU9ErASE0jJYYPdaeTGG6NMagO8SIA5AU+QDZy89D1+ZCs6+ae1IqOtSbgICQWk4/EXqVJoXLSHF73zFBzxVtBoGLUbiXBhd5+se2Zp9G8hVQyInuoIg1kCLyJTGUoelKUzGQ4++f9RN2z9q85clAZIHyqut+WU/TT/VxLy3KpaBJ0ANO4kUkjjrfvQ3TS1TtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by BL1PR11MB5255.namprd11.prod.outlook.com (2603:10b6:208:31a::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:05:13 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 08:05:13 +0000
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
Thread-Index: AQHdfLUlCtOGZZzz9EaVDDeUKDc1pbdK4cdAgAGk/QCABJsQQIAAD4sAgAAWQlA=
Date: Mon, 7 Dec 2026 08:05:13 +0000
Message-ID: <CO1PR11MB4835213FB8A3A4FE1944ADE38C572@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <yq5azeul1pfl.fsf@kernel.org>
 <CO1PR11MB4835E28E0DD69128E26D11BC8C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <yq5ay0a1bnqd.fsf@kernel.org>
In-Reply-To: <yq5ay0a1bnqd.fsf@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|BL1PR11MB5255:EE_
x-ms-office365-filtering-correlation-id: f5540066-d610-44fd-5109-08df5438d230
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006|3023799007;
x-microsoft-antispam-message-info: 81DIgoxGTkrNo/KvKw9GjJevZSS+oISluXs61IGSVEY2rPqEWdqgFCyVXyU7IsbbNNnWDOO2o0RIAKWlOHEZoJdp2BaVDkrcQCnJZlb7HNk0ZWOqzqrt03qeMbm86HCuFeesiwPs2ppje18Y2cfCq3IL2E9UdYHsTQcwJxaboqedKSq+joEW+mO07kKIXGZ2ZE37yzeeDhlhACML8LwdkOBDrNd6Zm/oXWy54mrfIajTa0iXqxWNBt5Af7LS2hC2k7JJvAkaL5glRKpsDq0MxKoNp+1vSB1eMYRn4jM+QG+2B1lrSZCZj+qyXjlXdpbdPV1cpY2Hf2AjOgJgKVxhn2suQncYQ9jbuP6Gh21/tCB9Q1w7Cfnd0Y0StV9dYeWaHnbSSis7KV3DP2Z7Z8xwOUkY04PM77Cp0O7Ux2rrSixLgJU067dMi3snJiPHwfcUHn+472FWvCtLp7QJyvWgk9+cynqBlbqzHsP/v8JIcKLcc0akvyAaKDs6uDw5TZ8ZwweK/6W+7QzijHi7tv6ZHGO1r/6AHKzJT4aTOQs3RZUEDeOkCQCtk2dle40OOIswxGo/C75MKkSS1bKsvDF5LR0pGOr8JBjS7e7N4mLAl6AGe6MBmZF+SGoc0hHo3K6MN8j0L6HlG3KGfFOnFoMd+/ux7m6Jk4e8u5pKrMBfYWQgpQWmkbQgskJ+Kcss5ERY
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VzhOekVoNm5lKy9mNDJaWVBhdks5SGJ5TjdjOWplMVplTGJLSlVlVDN0aHhZ?=
 =?utf-8?B?eXk0dHdLaTRaU0Q1Wmtsd3hsdFIzMms1b1Z3MXlMOUs4bW9qc0dzYmN5SUJB?=
 =?utf-8?B?dUxVL081bHpyMlJOVkdhb2xEcjlXczcyeFUyMSsrMGJCc1ZVb09ucWFqK0RU?=
 =?utf-8?B?d21VTnFKRHNvY3lrYXBVeG1qSVhNZEg5QW1BWS9CcHNkaUVGUERrTTVienJk?=
 =?utf-8?B?WG5zaGVuTTdhWjhuSUtkTEVGTHhPRTNwYW5VQm5XNEozc25YS2N3TUpwdlRQ?=
 =?utf-8?B?SVliOTdUQ3p6dWcvVVNLTm80VnhwVWhaVGR3Y0x3Q2ZxNmRVQTJvZTREVVRV?=
 =?utf-8?B?RzduKzdVU0VVaWhSaEFOSHpKYzNrWTdwWmpEQkxmeWxoOVQxMHY4cWRDeDNR?=
 =?utf-8?B?SlZldXhGYlYvb2U4RE5LdmNmRWlkK0xIb29UZUd2a1RTd0puTnhLZ3BKd0FZ?=
 =?utf-8?B?U0Y3VzJLMlJZQ0RhaGwzUXNFUW9QQnYyT2Y5cGc2dEsxdE9HWnRUYWlBOTNU?=
 =?utf-8?B?ZlNOc2J6YzBONTNTYWw5SjVVbkkxWHJOOGRuUHFEbW5aYk5XTktoZTlQbTRl?=
 =?utf-8?B?UmFkMFZhRm9xNHdzaEZYYmxRbGQvNkd1QmNVSUtldkxSanczbGZ3Z1VySTJD?=
 =?utf-8?B?ZXhlaUF2cXN4cHNSVmRFOUgvMjVZNzJVYUFiZTh2S3I4cVhFVHU3aS9mbW90?=
 =?utf-8?B?eWtxRnVBNXZyOHVGTlR0Qi9kYllQYUJWcVJib2kxVUlqblZPMHl4d0l2bHRQ?=
 =?utf-8?B?eEtNa0RTSVhZSGIzWW1jb0hCRzlJcHRlcG5PaUhkdnZiU3R6RWsyczJhOXlp?=
 =?utf-8?B?b1dOL1MyRVVBWXd4TTYrcDl4TnczejV0SVEvbUNPU1ExLzBkRFNOK3pkYWdz?=
 =?utf-8?B?eStlTWdIV3VwSlJpVE9FVlRHVU1wN2FEc3NrY0VFZ0JkblBreFlmQ3c4NWFy?=
 =?utf-8?B?MGRqRTNiZG4rMmdBOHcrU0YvVndWd1lIeVVuZDFkYmViZWhobGU1NmtYc2ZV?=
 =?utf-8?B?b01rRFpESTN2d0lrQXQ4UGQ3Z0JOOVdmWDNSZ0JpMXREdUJabmhTa2UzcXQz?=
 =?utf-8?B?REV2cUhLY1dOaldEcUE2blRzTDU0eEp3Z0tUL29CeUJKTFpzSE9jQmxDWHo3?=
 =?utf-8?B?YUp4WGVKT01WVmw3eW9qaGFKMVJBdFFXRXh5ZnYxTFNDWkNWTzlSdTgzVDhk?=
 =?utf-8?B?Z2l5VEdqclFQQzFrMFZ0VEZqMkRnZlJNQndQUmROV1RBK0c4S21MR3FRSlhQ?=
 =?utf-8?B?Z1ZJbnd1YVFXSm4zelc4UVZ1NHAxZVhqZEVnOTFWQzRvcTBxbzdqMEZSVlpi?=
 =?utf-8?B?K0JtKzJxcmxRa3BVMnE2WEJQeWhxbFVjMW85eVZrVGZRemJ5OE9UWENRVDhl?=
 =?utf-8?B?TG1WbTVKYmJwRm1RZ21Fc3d2SGRWMGZKU3RkYkg3RHREa05yVHFGL1dUSEZ0?=
 =?utf-8?B?TmR2M1k2ZVR5VndNTXdhNUdWaUdON2E4UDFhTVluKzR4bklPdmNiV0EvRVY1?=
 =?utf-8?B?WklhRUUycVNnRDdXY25hSXNhb0crQ1M4RzZCZ2Y4YUZBSElsNWFrL3BMdUR2?=
 =?utf-8?B?RFdoKzZscjQ1NG9oUFdpbENZU2dMbUZIcE1TeFVPS0NkVTlyQ1V5TEFvN1F4?=
 =?utf-8?B?RE1zMVN6TGk3STAwK0w0aEtPQ3JhVngxcWREWndXUFpDbk1EelJ1RkNybXd1?=
 =?utf-8?B?a1JmMzJxLzYvWVdIa2pJN2MreGIvTzgwUS8wSFRVUmgvSDl3RW9GTGNVREk4?=
 =?utf-8?B?TWF3N2llc3IwZzZrbWQ3Z0hjUmI4b1FURlh0TXBKL2hCeEVpckNoS1VIN0ov?=
 =?utf-8?B?cGpIcUcrcHBFenlobFRESk9nVDNXUE40Z0pzZTFVODAvR1hHNHVLdU1hYUdl?=
 =?utf-8?B?S0Q0OEFFakg1N0U5TlBsYUhxM0xCeUtwMGlrancwSWcrcFZ3UlpiQjN1Z3Bs?=
 =?utf-8?B?aHlabG40SXc4MW9IUG1tVXdTVTFSS1BuakhHcnk3SzdWS1Y3MFRjamYvbkFh?=
 =?utf-8?B?UGVJYzgxdzN3SjlqcXhlaW9TSHlaWFg5SW9JVDZlR1FhbHZmVFB5SUU1ZjJT?=
 =?utf-8?B?ZDdGVXdjMWJUVGJmaFhZYUpJdkJTMnJ3U1RsMjdVY1NhYi9Id0Nkb05PSG5T?=
 =?utf-8?B?YkM5clVyZmFjeW8wdkpTWGpBZnFxOGxsUkdPM1g0TXp5OHI5akJnZnczeUFC?=
 =?utf-8?B?MWplT2hFVGE2Uk9HbytmSllkUUdBRnhsQzB0Ykw1UU5zM3hJUWYrK0VFM3B6?=
 =?utf-8?B?MWpKQU02MWtKUGpvemdzWmNYcUNQTTFyQmxIQlFzcUFZTC9nd0w1L0w1NlZD?=
 =?utf-8?B?dmJxMDhKMGdZQS82ZUJCSHdxUGVRc0xMY0lmeEZkc3NKRjBrSTZ4dz09?=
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
X-Exchange-RoutingPolicyChecked: F8UUfZBzYRcBgvuRYe57py0XQb/mzU9HUwlpjMRzbuwYx0RYV8kOzs1l4dn9JaHo0utK/Rpl1aZzzXwCwk8NdYaiPKhpUv+icyZvXgs0a3YnsGasYk9emiHWcXPdS3okgHqAqYPLT8jNmshYRoR4PO8vWJROI4XR2wmYq3ibCdr1C/K8fUMBZ01jyrNP98UAJgCihq7tDMzvD1sQzA/plJU6F0dVH0MRNZXwnmwBfNt/NYzHrd8Ykw3W7ROGgkhxfDws2IqKy9q8T4IVSqPxxvDiPhSIcKxLCx4qxrM0pWriWaE6hOCXdEkHds5Npj6+JbVqTrXmfhpzenit6Ii7KA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f5540066-d610-44fd-5109-08df5438d230
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 08:05:13.0701
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Z+D87CB2fvrw9dA87kAC1qb+U7jGSVc+4uS4qsxPNHXfhPf2Ptmcg++0MRRVYh9qi7dadOZAO4rufQgZdO+npg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR11MB5255
X-OriginatorOrg: intel.com

PiBGcm9tOiBBbmVlc2ggS3VtYXIgSy5WIDxhbmVlc2gua3VtYXJAa2VybmVsLm9yZz4NCj4gU2Vu
dDogTW9uZGF5LCBEZWNlbWJlciA3LCAyMDI2IDI6MzcgUE0NCj4gDQo+ICJUaWFuLCBLZXZpbiIg
PGtldmluLnRpYW5AaW50ZWwuY29tPiB3cml0ZXM6DQo+IA0KPiA+PiBGcm9tOiBBbmVlc2ggS3Vt
YXIgSy5WIDxhbmVlc2gua3VtYXJAa2VybmVsLm9yZz4NCj4gPj4gU2VudDogRnJpZGF5LCBEZWNl
bWJlciA0LCAyMDI2IDM6MjIgUE0NCj4gPj4NCj4gPj4gIlRpYW4sIEtldmluIiA8a2V2aW4udGlh
bkBpbnRlbC5jb20+IHdyaXRlczoNCj4gPj4NCj4gPj4gPj4gRnJvbTogQW5lZXNoIEt1bWFyIEsu
ViAoQXJtKSA8YW5lZXNoLmt1bWFyQGtlcm5lbC5vcmc+DQo+ID4+ID4+IFNlbnQ6IFdlZG5lc2Rh
eSwgTm92ZW1iZXIgMjUsIDIwMjYgNDoxMSBQTQ0KPiA+PiA+Pg0KPiA+PiA+PiBXaGVuIGFsbG9j
YXRpbmcgYSB2REVWSUNFIG9yIG5lc3RlZCBIV1BULCBJT01NVUZEIGNoZWNrcyB0aGF0IHRoZQ0K
PiA+PiA+PiBkZXZpY2UNCj4gPj4gPj4gYW5kIGl0cyB2SU9NTVUgdXNlIHRoZSBzYW1lIHBoeXNp
Y2FsIElPTU1VLg0KPiA+PiA+Pg0KPiA+PiA+PiBUaGUgbmV4dCBwYXRjaCBhZGRzIHZJT01NVXMg
aW1wbGVtZW50ZWQgYnkgYSBUU00uIFRoZXNlIHN0b3JlIGENCj4gVFNNDQo+ID4+ID4+IHBvaW50
ZXIgaW5zdGVhZCBvZiBhIHBoeXNpY2FsIElPTU1VIHBvaW50ZXIsIHNvIHRoZSBzYW1lIGNvbXBh
cmlzb24NCj4gPj4gPj4gY2Fubm90IGJlIHVzZWQuDQo+ID4+ID4+DQo+ID4+ID4+IEFkZCBhIGJh
Y2tpbmcgZmllbGQgdG8gaWRlbnRpZnkgdklPTU1VcyB0aGF0IHVzZSBhIHBoeXNpY2FsIElPTU1V
LA0KPiBhbmQNCj4gPj4gPj4gcGVyZm9ybSB0aGUgY29tcGFyaXNvbiBvbmx5IGZvciB0aG9zZSB2
SU9NTVVzLiBBbGwgZXhpc3RpbmcNCj4gdklPTU1Vcw0KPiA+PiA+PiBzZWxlY3QgdGhhdCB2YWx1
ZSwgc28gdGhlaXIgYmVoYXZpb3IgaXMgdW5jaGFuZ2VkLg0KPiA+PiA+Pg0KPiA+PiA+DQo+ID4+
ID4gc29tZXRoaW5nIGJlaGluZCB0aGlzIG5lZWRzIG1vcmUgY29uc2lkZXJhdGlvbi4NCj4gPj4g
Pg0KPiA+PiA+IGN1cnJlbnRseSB0aGUgdWFwaSBkZXNjcmlwdGlvbiBpbmNsdWRlcyBiZWxvdyBm
b3IgdmlvbW11Og0KPiA+PiA+DQo+ID4+ID4gKiBBbGxvY2F0ZSBhIHZpcnR1YWwgSU9NTVUgb2Jq
ZWN0LCByZXByZXNlbnRpbmcgdGhlIHVuZGVybHlpbmcgcGh5c2ljYWwNCj4gPj4gSU9NTVUncw0K
PiA+PiA+ICAqIHZpcnR1YWxpemF0aW9uIHN1cHBvcnQgdGhhdCBpcyBhIHNlY3VyaXR5LWlzb2xh
dGVkIHNsaWNlIG9mIHRoZSByZWFsDQo+IElPTU1VDQo+ID4+IEhXDQo+ID4+ID4NCj4gPj4gPiBp
dCBpbXBsaWVzIHRoYXQgYWxsIHZkZXZpY2VzIGJlaGluZCBhIHZpb21tdSBtdXN0IGJlbG9uZyB0
byBhIHNhbWUNCj4gcGh5c2ljYWwNCj4gPj4gPiBpb21tdS4gVGhpcyBpcyB0aGUgcmVhc29uIHdo
eSB3ZSBoYXZlICJ2aW9tbXUtPmlvbW11X2RldiAhPQ0KPiA+PiBpb21tdV9kZXYgIg0KPiA+PiA+
IGNoZWNrIHRvZGF5Lg0KPiA+PiA+DQo+ID4+ID4gdGhpcyBwYXRjaCBhbmQgbmV4dCBpbnRlbmQg
dG8gcHV0IHRoYXQgY29uc3RyYWludCBvbmx5IG9uIHRoZSBsZWdhY3kNCj4gdXNhZ2UsDQo+ID4+
ID4gcHJvYmFibHkgYmFzZWQgb24gdGhlIG9ic2VydmF0aW9uIHRoYXQgdGhlcmUgaXMgb25seSBv
bmUgdHNtIGluIGENCj4gcGxhdGZvcm0NCj4gPj4gPiBzbyBvbmUgdHNtIHZpb21tdSBjYW4gc3Vw
cG9ydCBhbGwga2luZHMgb2YgZGV2aWNlcyBiZWhpbmQgZGlmZmVyZW50DQo+ID4+IHBoeXNpY2Fs
DQo+ID4+ID4gSU9NTVVzLg0KPiA+PiA+DQo+ID4+ID4gaXQncyBwcm9iYWJseSB0cnVlIGZvciB0
ZHguIEkgZGlkbid0IHNlZSBhbiBvYnZpb3VzIGdhcCBvbiB0aGF0IGFzc3VtcHRpb24uDQo+ID4+
ID4NCj4gPj4gPiBidXQgbG9va2luZyBhdCB5b3VyIGNjYSByZXBvLCBjY2FfdmRldmljZV9pbml0
KCkgaGFzIGFuIGludGVybmFsIGNoZWNrIG9uDQo+ID4+ID4gIiBwYXJhbXMucHNtbXVfcGh5cyAh
PSBwc21tdS0+cGh5cyAiLiBzbyBpdCBhY3R1YWxseSBoYXMgdGhlIHNhbWUNCj4gPj4gPiBjb25z
dHJhaW50LCBidXQgeW91IGp1c3QgbW92ZSB0aGUgY2hlY2sgZnJvbSBpb21tdWZkIGNvcmUgdG8g
dGhlIHRzbQ0KPiA+PiA+IGRyaXZlciB3aGljaCBkb2Vzbid0IHNvdW5kIGNvcnJlY3QuDQo+ID4+
ID4NCj4gPj4gPiBub3Qgc3VyZSBhYm91dCBBTUQuDQo+ID4+ID4NCj4gPj4gPiBXZSBoYXZlIHR3
byBvcHRpb25zIGhlcmUuIE9uZSBpcyB0byBpbmhlcml0IHRoZSBjdXJyZW50IHVhcGkgZGVmaW5p
dGlvbg0KPiA+PiA+IGZvciB0c20gdGhlbiBhYmFuZG9uIHRoaXMgcGF0Y2guIG90aGVyd2lzZSB0
byBub3QgYnJlYWsgdGhlIGV4aXN0aW5nDQo+IHVhcGkNCj4gPj4gPiB3ZSdkIGJldHRlciBpbnRy
b2R1Y2UgYSBuZXcgdmlvbW11X2FsbG9jIGZsYWcgdG8gZXhwbGljaXRseSBtYXJrIHRoZQ0KPiA+
PiA+IHZpb21tdSBhcyBDQyB0eXBlIHdoaWNoIHRoZW4gY2FuIGJlIGRlZmluZWQgd2l0aCBhIGRp
ZmZlcmVudCBzZW1hbnRpY3MNCj4gPj4gPiBmcm9tIGxlZ2FjeS4NCj4gPj4gPg0KPiA+PiA+IGFu
IGV4cGxpY2l0IGZsYWcgYWxzbyBjaGFuZ2VzIHRoZSBmYWxsYmFjayBzY2hlbWUgd2hlbiBzZWxl
Y3RpbmcgdGhlDQo+ID4+ID4gdmlvbW11IHByb3ZpZGVyLCBpLmUuIGNhbGxpbmcgdHNtX2dldF9k
ZXZpY2UoKSBvbmx5IHdoZW4gdGhlIGZsYWcgaXMgc2V0DQo+ID4+ID4gaW5zdGVhZCBvZiBjYWxs
aW5nIGl0IGluIGFsbCBjYXNlcy4NCj4gPj4NCj4gPj4gRm9yIFRTTS1iYWNrZWQgdklPTU1Vcywg
dGhlIGN1cnJlbnQgY29kZSBsZWF2ZXMgZGV2aWNlIGNvbXBhdGliaWxpdHkNCj4gPj4gdmFsaWRh
dGlvbiB0byB0aGUgVFNNIGJhY2tlbmQgcmF0aGVyIHRoYW4gcmVxdWlyaW5nIGEgcGh5c2ljYWwt
SU9NTVUNCj4gPj4gYXNzb2NpYXRpb24gaW4gdGhlIElPTU1VRkQgY29yZS4gVGhpcyBmb2xsb3dz
IHRoZSBlYXJsaWVyIGRpc2N1c3Npb246DQo+ID4+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2Fs
bC8yMDI2MDkyNDE5MjA1NC5HQTE2NDY1QHppZXBlLmNhLw0KPiA+Pg0KPiA+PiBUaGUgVFNNIGRy
aXZlciBpbnZvbHZlcyB0aGUgcGh5c2ljYWwgSU9NTVUgYXMgbmVlZGVkLiBGb3IgZXhhbXBsZSwg
Q0NBDQo+ID4+IGNoZWNrcyBib3RoIHRoZSBkZXZpY2XigJlzIFRTTSBhc3NvY2lhdGlvbiBhbmQg
aXRzIHBTTU1VLg0KPiA+Pg0KPiA+PiB3ZSBjb3VsZCBnZW5lcmFsaXplIHRoaXMgYnkgbW92aW5n
IHRoZSBwaHlzaWNhbC1JT01NVSBhc3NvY2lhdGlvbiBjaGVjaw0KPiA+PiBmcm9tIGlvbW11ZmRf
dmRldmljZV9hbGxvY19pb2N0bCgpIGludG8gdGhlIGV4aXN0aW5nIGRyaXZlcnPigJkNCj4gPj4g
dmRldmljZV9pbml0KCkgY2FsbGJhY2tzLiBUaG9zZSBkcml2ZXJzIHdvdWxkIHJldGFpbiB0aGVp
ciBjdXJyZW50IDE6MQ0KPiA+PiByZXN0cmljdGlvbiwgd2hpbGUgVFNNIGJhY2tlbmRzIHdvdWxk
IGVuZm9yY2UgdGhlaXIgb3duIGNvbXBhdGliaWxpdHkNCj4gPj4gcmVxdWlyZW1lbnRzLg0KPiA+
Pg0KPiA+PiBTb21ldGhpbmcgbGlrZQ0KPiA+Pg0KPiA+PiAgc3RhdGljIGludCBhcm1fdnNtbXVf
dmRldmljZV9pbml0KHN0cnVjdCBpb21tdWZkX3ZkZXZpY2UgKnZkZXYpDQo+ID4+ICB7DQo+ID4+
ICAJc3RydWN0IGRldmljZSAqZGV2ID0gaW9tbXVmZF92ZGV2aWNlX3RvX2RldmljZSh2ZGV2KTsN
Cj4gPj4gLQlzdHJ1Y3QgYXJtX3NtbXVfbWFzdGVyICptYXN0ZXIgPSBkZXZfaW9tbXVfcHJpdl9n
ZXQoZGV2KTsNCj4gPj4gKwlzdHJ1Y3QgYXJtX3NtbXVfbWFzdGVyICptYXN0ZXI7DQo+ID4+ICsJ
aW50IHJldDsNCj4gPj4gKw0KPiA+PiArCXJldCA9IGlvbW11ZmRfdmRldmljZV92YWxpZGF0ZV9p
b21tdSh2ZGV2KTsNCj4gPj4gKwlpZiAocmV0KQ0KPiA+PiArCQlyZXR1cm4gcmV0Ow0KPiA+PiAr
DQo+ID4+ICsJbWFzdGVyID0gZGV2X2lvbW11X3ByaXZfZ2V0KGRldik7DQo+ID4+DQo+ID4+DQo+
ID4NCj4gPiBHZW5lcmFsaXphdGlvbiBpcyBmb3IgZGVkdXAgaW5zdGVhZCBvZiBhZGRpbmcgZHVw
bGljYXRpb25zLg0KPiA+DQo+IA0KPiBCeSBnZW5lcmFsaXphdGlvbiwgSSBtZWFudCBoYXZpbmcg
dmRldmljZV9pbml0KCkgcGVyZm9ybSB0aGUgbmVjZXNzYXJ5DQo+IGRldmljZSBjb21wYXRpYmls
aXR5IHZhbGlkYXRpb24gZm9yIGVhY2ggYmFja2VuZCwgYXMgdGhlIFRTTSBiYWNrZW5kDQo+IGFs
cmVhZHkgZG9lcy4NCj4gDQo+ID4NCj4gPiBhcyBjaGF0dGVkIHdpdGggSmFzb24gaXQncyBzaW1w
bGVyIHRvIGtlZXAgdGhlIDE6MSByZXN0cmljdGlvbiBpbiB0aGUgY29yZSwNCj4gPiBpbmhlcml0
ZWQgYnkgYWxsIHZpb21tdSBiYWNrZW5kcy4NCj4gPg0KPiANCj4gT0ssIEkgdGhvdWdodCB3ZSB3
ZXJlIHN0aWxsIGxlYW5pbmcgdG93YXJkIGhhdmluZyBlYWNoIGJhY2tlbmQgdmFsaWRhdGUNCj4g
ZGV2aWNlIGNvbXBhdGliaWxpdHkuIFRoZSBlYXJsaWVyIHJlcGx5IHN1Z2dlc3RlZCB0aGF0IGFw
cHJvYWNoLg0KPiANCj4gIg0KPiBJdCBzaG91bGRuJ3QsIGlmIHRoZSB1c2VyIHJlcXVlc3RlcyBh
IFRTTSBpb21tdSB0eXBlIHRoYXQgc2hvdWxkIGdvDQo+IGRpcmVjdGx5IHRvIHRoZSBUU00gZHJp
dmVyLCBhbmQgdGhlIFRTTSBkcml2ZXIgc2hvdWxkIGludm9sdmUgaXRzDQo+IHBoeXNpY2FsIGlv
bW11IGFzIG5lY2Vzc2FyeS4NCj4gIg0KPiANCj4gQ29uY2VwdHVhbGx5LCBhIFRTTS1wcm92aWRl
ZCB2SU9NTVUgaXMgbWFuYWdlZCBieSB0aGUgVFNNIHJhdGhlciB0aGFuDQo+IHRoZSBob3N0IElP
TU1VIGRyaXZlci4gV291bGRuJ3QgaXQgdGhlcmVmb3JlIGJlIGNvbmZ1c2luZyBmb3IgdGhlIGhv
c3QNCj4ga2VybmVsIHRvIHBvcHVsYXRlIHZpb21tdS0+aW9tbXVfZGV2IGZvciBpdD8gRm9yIEND
QSwgdGhlIFJNTSBtYW5hZ2VzDQo+IHRoZSBwcm90ZWN0ZWQgc3RhdGUsIHdoaWxlIHRoZSBUU00g
ZHJpdmVyIG9idGFpbnMgdGhlIHBoeXNpY2FsIFNNTVUNCj4gaW5mb3JtYXRpb24gZnJvbSB0aGUg
aG9zdC4NCj4gDQoNCklNSE8gdGhlIGlvbW11X2RldiBhc3NvY2lhdGlvbiBpcyBmaXhlZCBpbiBo
YXJkd2FyZSwgbm8gbWF0dGVyIHdoaWNoDQpzb2Z0d2FyZSBjb21wb25lbnQgbWFuYWdlcyB0aGUg
dklPTU1VLiBJdCdzIHNpbXBsZSB0byBmb2xsb3cgdGhlDQpjdXJyZW50IHVBUEkgZGVmaW5pdGlv
biB0byBrZWVwIHRoZSAxOjEgcmVzdHJpY3Rpb24gaW4gdGhlIGNvcmUuIFRoZW4gdGhlIHRzbQ0K
ZHJpdmVyIG1heSBhZGQgbW9yZSByZXN0cmljdGlvbnMgb24gdGhlaXIgb3duLg0K
