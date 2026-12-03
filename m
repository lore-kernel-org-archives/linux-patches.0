Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796280184;
	b=GRbyOYRlkFRGWWGcbKpmeSFpYqKrZSzJXmLHApnTOIOU8JJUcuqKQ8wYvQrE88UiMrM6
	 WRLkixRXGQKl45zHQxQsrdGQEPF2fZRqLeMuecO7dklJDmHkvOZkp9yFSFO24Bad7bQZ6
	 f2b3AnEF0XxTKex+FQx30VYoIdZsWYMVWuIoeRP55mY0HVAqwVSa48Kf9wjwn+TTINZKT
	 3p5+BY5lOcm3GIdxl4gzwp7q9fUwmVoaBymAF1coeQUZ0CDS0fa4+qlBfZ8wuVv0W71mh
	 DD4/L5krL/YD5mbJKdUaY5hV7LVlSFTAPJI4mLJFcKG3zECLs315Wr2syWUrTY7ZKDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280184;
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
	bh=ZoBVhBkRZxv2r73wORphw4UGFM4kWkCWFrXRhTbH+2o=;
	b=ANxd7o9130rCoBtr0FGP1ZCAeVoKjxokEfHM4b1lE9tn8xTqeSsW38egiS6GgM/5/FQk
	 peFK5BEkrhG0V9Zav6+d19gv0zRRorMAr0X7u36e6ssDdIUw2WrysmKUIByZKydtdVOiS
	 tuU6ziG1BXaQ7fhxfO18cTacLR7aUN6JK5gXFXp76tIJMjsBTMN5rmwNWxOxLvCpnxhxY
	 XOyLFD0qnSPEwEjga1xT3L2WYiPz/yTLk8gBsj37m5djwvaH50tG695X3HPS5UVceu0kD
	 3Epnu3DLMUPaI1FWBF8LeIlziXQ83Tm5QEmyXKOqL2Qy0dpQpC539vUcfwmdyKwKkJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P+xu4X8X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8FC606A322;
	Thu,  3 Dec 2026 06:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8FC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P+xu4X8X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796280182; x=1827816182;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ZoBVhBkRZxv2r73wORphw4UGFM4kWkCWFrXRhTbH+2o=;
  b=P+xu4X8X5XW8iArl3VGvvmBo6gcQRz9SK7J8eiod8SGEyOK0Tz39rMlB
   L6nOc3ZdYPgFtYVOPpk7Uvoe/c5EJJiqdi8N9IHUYU7pOUqZrrBF0S1xx
   jrl055EIZknDMc4RZTk10zpRtVrQJILjt/vtmPOlsRDSMUO1+5n+eEHxl
   Q/+F44tpck+Wg3QSCfAeljsQuIw6QP2bZDmbeV2MgDFHY6xQ/bgLiKrcr
   CrpG+JskRhYD5U7Dn6xDcmyJG4QFRudBiOFeklf/XLLnAlvKObbO2Xr7I
   F5CkEu5t5xgMhZTuJQxpJ2liBODhi91L0Pk8hSJQ074L1s8+DOvK5svUq
   Q==;
X-CSE-ConnectionGUID: d5wNreLlS8G+Tkhhqi8YZQ==
X-CSE-MsgGUID: bit4WC4ZS2uMolodSNVOCA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5113297"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5113297"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:43:01 -0800
X-CSE-ConnectionGUID: 47D6EMMETROw8yqOeMB6SQ==
X-CSE-MsgGUID: YFcd4fsjQo+P0IHrVx7WwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13936558"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:43:01 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:43:00 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 22:43:00 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.57) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:42:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qzFFWoUOoBlS1RWHGhAdHJf+oA2brfBVcU6vliaLgRt2x29tCoKAeR9AWEHe2EhpVDQx8CC7TyGbEp+JY2UO4Na0+nwu+C4B1/MfNn0HjfcSMUGQfqnA9d4yVF/M4HFivniPXYoESVle/bXoYJsjWNLtsYy3SM/fm1QVvfju1GDJv4hY/oIwB58wFAgBZxL1WzSELUc0qI6yE4CwK1C25mgHktelBnCThlG05UTrQp41bp8YaNppEfeZ3JFkp4m06fU04ikfq7QGmcdHKX9slma8YervJQXgHLVHSmK161VJ9NhxfnUAN6fhw6VRvJKB7DyCRniCWUUdqtXPWe/2hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZoBVhBkRZxv2r73wORphw4UGFM4kWkCWFrXRhTbH+2o=;
 b=WVsvvbTyQ38FTNBlqtoSqz4l9jXaFuCmki52WIjDZUOfNTGP2BpLSkq+C/dCb1Scs+upeMT5N/WDPzHW998iOfP36zYEldtZcoGN3O7n0OR32TcUkEHq7gn2vS7TLqX5xaxFiWkVYEU0VnczHJOla/M0F/xLyFbGSDVFlMs71wXOq73qgDP3O6WtSmWvhkaXBpGPLmYBHoul/1pXhPJcMv+LKHETciU6b8W9JVtVnp5HlIU3KGIhjpsO0b1kKk7SZhNtq0uFxx+wegZl/ICmWKHcJPJiX6aQ1z0mg2EBn8oq6Lylv/ETobl3+lATp/MB32rf84FLZZEFlqI/7JyK+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by IA3PR11MB9423.namprd11.prod.outlook.com (2603:10b6:208:582::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 06:42:51 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 06:42:51 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>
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
Thread-Index: AQHdfLUlCtOGZZzz9EaVDDeUKDc1pbdK4cdA
Date: Thu, 3 Dec 2026 06:42:51 +0000
Message-ID: <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
In-Reply-To: <20261125081121.379481-15-aneesh.kumar@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|IA3PR11MB9423:EE_
x-ms-office365-filtering-correlation-id: ad40b067-c451-4f48-117e-08df5108a6dc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|22082099003|18002099003|38070700021|56012099006|10067099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|11063799006|4143699003;
x-microsoft-antispam-message-info: u990sESiRzioyh/Z2HzwNL//jPvydpv7tkAzOAGzFrkFK+LbBunqbWfYHB0Ad42xeWAMFXQSsIQxvk95gktqOd2fDXUBfOcQvjgqDJtSPNiXYInLn3N6nOESH3UEtghBI7nmNjpTYkI8SNhNehe7QVgV36vjHyRua8AoM0V+moDDWSFE/qN5G2ZU9t8kpY2gYlLxgtEsLuZO1wWDuPLeF2YTMF3Z9b/IiCanU+aT15b3CROtTrA1HAE259wxwqT9nBLYzJQpUJzlMG6meN/8rhzK56KnN1ttVm0q0+Jy5q3ACSQlmK42Ydr3TvAeuCOQO9tGP6w1sPybUlOCHL7XmKa2IBtfARXFvdQkSnljc/hvlM/oHg0PPk5McYgyfHL5Qf3mmDU8UZjlCCW7q8rHwHv9N07085GLP9BYpGX2FEhuGXrJqlp5/XMBNgrEm8iDxldTYkLbWyqpkPSp12gEi0uzysDYYZKWa6hX6f+tgrWjwKeSey4bBMTlwQGjP2+lcRJWkilSCODrCzWyP4g+qXanWXey/SHGzw4T6Z8z2kEJR/LudQpcxmtMLJC7+VImVrWNHLvMx5orSSyd9IczzlaVdnGd7+2Kdg2NLlau7QM11QeEssKeztbN971v/I/IGkxrEFM1wNJM5ixbmqZDKgbpycbrWgSsE7+lf+1L0kU9iQT3BHapXrMxL6Y+DRd0uhfvzlSH5C7LpSjm14RBZTkmfx3bqbElgFTaKS5QfOA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(22082099003)(18002099003)(38070700021)(56012099006)(10067099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?MF7kVrdP5wCDTQHHuoeDh3GXs3Q8OLAlFL5ogKqP4GmK1+L8eihJnY6v3B9V?=
 =?us-ascii?Q?sEM6AYKh9lEPP71+8BpveH9CXKbpC7QkVrH4DmeaD2OPt8yADIHiARTKOxnx?=
 =?us-ascii?Q?oDlGkFXi8ewrhtjYP440EcOaHQUYI7FSPaoqh2ir0wx5HJwpWjnDXA3UJsfz?=
 =?us-ascii?Q?3Uxd9TBv2Z5TimyIPq1o74bMrKYT6uxZzpIdhMYAeMppxYt3MKQQNCiVq7Yy?=
 =?us-ascii?Q?YGlgzck3cqOfVVawOLzdpYgqgQHijHoQaw8j17cRxO3KUTj1S6Ng01iPEsSj?=
 =?us-ascii?Q?IpjMq0KIDpENxLoiMr4mRa1CkpT7OMKK1+7yl+W8kNAKDIDJhk/K5TR64xRR?=
 =?us-ascii?Q?OgaNGV0zwe1xrt4ENy1FCFQk7BqiH5aZC8HVE9BeMbl8su1Hl10oYM1T5BRu?=
 =?us-ascii?Q?0Z8U4ye5oGhB934fswBmhqcuWZn/F1vjrT9xqA+s4oGRTZ0nsNpuAGcIDb3F?=
 =?us-ascii?Q?M+PUDLbsHvIUasJzrh+aTvZJu9Ta0vtCBNAE1Cr2x2Vc/p/UA6KG2FFPpl2M?=
 =?us-ascii?Q?N5d26ksweXCuK65oQ1sVGDDHpQPA+5TW6gd3dyLdEzqXgqsUhdpFP6Fk8QQT?=
 =?us-ascii?Q?Ex2d0ktYTQ0Xp3jcR9c6IDjNFz15qD15st23TXb+yMPA++gKelbq8sYeJJJa?=
 =?us-ascii?Q?xbKRAMNGpCp5rXLK/oPqmQ++FU7ipPqCSxc3qiiQZOsbwyBKGBpOW+bPgFsO?=
 =?us-ascii?Q?D7+dd36TE7dM/ysJPgAVfoRBfM1+m8Xy5q0ILhTSV32KvECHTgyMvs5Z5C6y?=
 =?us-ascii?Q?oETst9gGO7P+iO4gdYvLX9lNngjItkCZ0+lI8Bk5y7Rviu6rGsBxj0XXU9Gh?=
 =?us-ascii?Q?F3q7ddMg3feKqNXd4V1RhgG+6VBDgCxpFx/fqMUN1B+xzcDtdy9jvNXOqWxq?=
 =?us-ascii?Q?PGRQJM8IoHYeiy9Q3eT3YJpj16Pj1xveE8dgwB7RzCu9dM3SSOxEM5BiYdXK?=
 =?us-ascii?Q?PNHdqi4sSgpkN7kfLE3+ly+us+WkR/fCPl/anLlRDjTQxt0a/zS4lxbj9xBE?=
 =?us-ascii?Q?dB3eWBpT821Tux9Mh5oUyqpaiMQDaUe+WLvTMm9ZeLdyV34p6NvBEwq/Ip8H?=
 =?us-ascii?Q?LXYoAhv4vSoyvNyUqMyhaMtE+Anns58AOVjZC1TXAowE7QUw3LZLh784LMc2?=
 =?us-ascii?Q?Oagcm4s3QCcyq6KKOgfqGCC8pROi4/l+VWLKrDB95VvAy/wqQi02GzkNmEdm?=
 =?us-ascii?Q?3/CRk3UiFANGWMYPtVRl1sr5/e4k1wzeB6ErW9a+AC9Mlf9ivPKQ/Not/Q+k?=
 =?us-ascii?Q?fT6Ct7eRpRu1VSrhYsCIeYe4x7r/S3AIx/aoxP4tvqHYzSPb4NFTXE/fdscj?=
 =?us-ascii?Q?SFZm+r+v4GnS7u16f0MeLTQSwGogvVR5PvO1+SeD/YctI5n0MwLOxxIVHegX?=
 =?us-ascii?Q?WpkOVtVWZ97Xm605Ltdf6pK+8g1XYGuUwzFdlb4kS7qW/7hEx6xDBK/FOx2I?=
 =?us-ascii?Q?bzcl7e/EP6DxchN+ytBrV/t7IZRp0DylC/SdizL1nOT9BYzLHY2UQ2lyKcuu?=
 =?us-ascii?Q?XR/E+Q+Ms2E2FveVWVryPS479DVlT8csf15TXePdyhBcczm90IGewrH99SgO?=
 =?us-ascii?Q?uSZglCLuMqTIevfhSSn3j5jC7wc/mXh5uApLB/oFoJTR8EYM1MP28ssrpbK9?=
 =?us-ascii?Q?juWJ27ITzhGVSppXi0VGOp1kFElip7e6FfAwnArFTNrZRdyUb1o3mDEQBlBa?=
 =?us-ascii?Q?l64bqMzUhpO5G2AI+fKcyQ1LG8UcEiZ13wHk0XXc2sTgmrXW?=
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
X-Exchange-RoutingPolicyChecked: eET8h4kpW7p9/GH9kD4+kWLq6BVT6gbgw1x2E6ibPe/CU/S543Yv8c4G2YtdOYor4JV7dDujhwryRva+keFx07Rs2+4IpXapQ/8XT8XtXMibju2kVMGq5iTJ7LJb+MMG0492W+qNIi9xzovOwYJeIYv4fZ2GF9zvY/cMuCuMHRqB3aSviRfo+CUdmNnHFnODm7qV1Vg3K7SPykPtFKJHEBkKwViNhj2k0BC2zU3wmdCR85E+Dh/+YVWf52Qi08BhTA4AyfHX7huxrV3PPmo4U1c5bs2i9pUae5yCJgaMLIgk9M0s9ZRmSbhQMaPMYxOUHQEKikNrTZiQUKr6UMwD7w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad40b067-c451-4f48-117e-08df5108a6dc
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:42:51.0537
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LmluZAvGXgCOxWObqXUz+3qU/zYv5tDEqyGzt7VMvPGCdIJB3LIv7UGhfQY4RibeYggZRHesmQi4zo2XPgyGVg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9423
X-OriginatorOrg: intel.com

> From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> Sent: Wednesday, November 25, 2026 4:11 PM
>=20
> When allocating a vDEVICE or nested HWPT, IOMMUFD checks that the
> device
> and its vIOMMU use the same physical IOMMU.
>=20
> The next patch adds vIOMMUs implemented by a TSM. These store a TSM
> pointer instead of a physical IOMMU pointer, so the same comparison
> cannot be used.
>=20
> Add a backing field to identify vIOMMUs that use a physical IOMMU, and
> perform the comparison only for those vIOMMUs. All existing vIOMMUs
> select that value, so their behavior is unchanged.
>=20

something behind this needs more consideration.

currently the uapi description includes below for viommu:

* Allocate a virtual IOMMU object, representing the underlying physical IOM=
MU's
 * virtualization support that is a security-isolated slice of the real IOM=
MU HW

it implies that all vdevices behind a viommu must belong to a same physical
iommu. This is the reason why we have "viommu->iommu_dev !=3D iommu_dev "
check today.

this patch and next intend to put that constraint only on the legacy usage,
probably based on the observation that there is only one tsm in a platform
so one tsm viommu can support all kinds of devices behind different physica=
l
IOMMUs.

it's probably true for tdx. I didn't see an obvious gap on that assumption.

but looking at your cca repo, cca_vdevice_init() has an internal check on
" params.psmmu_phys !=3D psmmu->phys ". so it actually has the same
constraint, but you just move the check from iommufd core to the tsm
driver which doesn't sound correct.

not sure about AMD.

We have two options here. One is to inherit the current uapi definition
for tsm then abandon this patch. otherwise to not break the existing uapi
we'd better introduce a new viommu_alloc flag to explicitly mark the
viommu as CC type which then can be defined with a different semantics
from legacy.

an explicit flag also changes the fallback scheme when selecting the
viommu provider, i.e. calling tsm_get_device() only when the flag is set
instead of calling it in all cases.
