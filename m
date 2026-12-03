Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286357;
	b=oaXjAy+XRnl1wzy96iHyzp7Ji549DHX6D2s4iVbKIGPOi0r53YTRvs/ruyWAA7nKgPAS
	 +LvaTd9giWe3fy5TPnKAwPEFqFDehiEdnsonkeo3CWtIkxS+8VJ6QtBilJ5T9Cnc68t8C
	 yFLCgzGf/DQxHKXKTteQXPEpLiPhqtG3Ap7dsRFa08uy40G9qjyP9gCbV5w1actZ9946q
	 w1T4WQgTVPJOLy4S+apOOflK9EgbEsbvBaQQO3VUT0JTevJNJpucOo5ZGZpWG637aPaFy
	 6WIlrVhVXEKUVhr3S30l9ZeejAdcfox4501OigTwdf+Ct14wQGvq/ffN4oCC211u0Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286357;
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
	bh=PpvbSOFJkuNSK2YnEHkVqB+/vRnK/ZL/RVSnWJI+znw=;
	b=HY9ykyb3rWudRamFZ4HFvVnYVkd01c57fqo4UVUWMoCu+ypnTgYEiT9F9ErOWNgAGxMX
	 Y0UlvmhKGkahYUsL+VPpilCGnVnAO1EhU8B1jFQcWlKg6x9zENN0VeIVta5I/LfSftbIo
	 H0X/XwsX4FwE7Zt/fvBdGJbF8z0yeF9pbPDG3js5glVUGDA/pAftKvPZDjsWBeZ2YC9W0
	 1tvaPH8cnQx23yXjfNbDsv4hn3GVuMeajOFwCYYQjSm3JBQw1BKkv31lC1LROUKC+YWDG
	 iuzANCOJn6E89zN6Y2UYnZQTMyaWId27bH90rXa3aUVpUz9cXsrmj4DBU+YnKCGzx8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V0shIt0r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC0C606A32C;
	Thu,  3 Dec 2026 08:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC0C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V0shIt0r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796286357; x=1827822357;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=PpvbSOFJkuNSK2YnEHkVqB+/vRnK/ZL/RVSnWJI+znw=;
  b=V0shIt0rKyV1PzF0+15AADSZdGNOMMXKx2FQF1EmbMhoahjHw9s867x2
   eJHZnSl1nxXq8VW7sWhtF629qbaPyCcYNSwsJgHZmmU1rvrPxS38kp7eM
   LInC3DsSHMxcutpSN6Rljp1g6SOfHqnIeWfVUn+CHX/6y/gXTBO167INH
   J1e9O2rmHhNyM9nI2swZH9m2wwyeVzHBEMY+8KKJA/tsbABO6dqvFLv1d
   OFWZEw2ZXjnLXY0UZMr63BYGW/dQqlVlpLkvlqeu9MsRqFcSP8n+qiOcw
   K6zBhJbnRHfaa6l5AoF4HYUi/GBZcbiE4EoQLsTohPkVoYQ+MeRou5rkT
   w==;
X-CSE-ConnectionGUID: Gk8cLaW7QaepKLYKnASLDQ==
X-CSE-MsgGUID: eyxoLjPjRq6qBooScHk8hg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5096564"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5096564"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:25:56 -0800
X-CSE-ConnectionGUID: lV/Bhlg8TU+9J+Rmpj580g==
X-CSE-MsgGUID: fHogG4j7Sm+m4DcQkv1Q4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13953206"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:25:56 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:25:54 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 00:25:54 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.50) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:25:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y/Y36+tZuaNdEaYNfJaRqJ0MMvXRaYkBi4aoRdoNCe6zPfazSiYXt8utqJzKYgCkDAvww/do+RudlLmoAzviRuLAVURa6GeLirQ9zs9q9vIwtzVcZYw5X41GAmY3gJ8WYVqpdyXt5/DIzb3pNVU8Q2xhJ4bmRgzZ5R3cIUJyX2Y7wesVUAqzTbvR8rETPFRf25a5Tlmk4OJ2DiREEcc1xMgAKdJaLAWw8Ud9Eh7dujPeoQbm/h2dO3CXYoQ+MnrcVjoOv9lkCd95IYN7njjoj+GxEb2zjaj6tHAUJ68+h6kdrgGpN28pGXBMSjH9Ew/MeFBQI71Uba6/fC2t8aawPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PpvbSOFJkuNSK2YnEHkVqB+/vRnK/ZL/RVSnWJI+znw=;
 b=txsxfBstA5sT+najYT3dfzPUof+CD138ou9e1GPj08ZUgWEn3Bu5wCgaxdjrNVYmOrQMOS6QsyBaTXV2MGPkPJWZNjXQdzTSU75sGn1iVyrkA0qplvXlHDWk/s02xX3nSjGZ9zh6TTxv7ZgjhRDmbZD/1f6MOwrYtuIB5teVsb3ndb0we3yPLQ9TLbUQN5THJll/PagyJwrL76LLulY86Kkeze7k07HS6dWW60Bl6gha0tdx7Dr5DIelPx4FaVNS4xgMn9qsnxe3zRncc9oNBrRU46Lr+O0O+OhI9WpytWgmn6QLHp2oEfBnryLyPHtfmbPcNqv7ObgIBoF0tjp8og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by IA3PR11MB9087.namprd11.prod.outlook.com (2603:10b6:208:57f::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 08:25:44 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 08:25:43 +0000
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
	<patches@lists.linux.dev>, Lu Baolu <baolu.lu@linux.intel.com>
Subject: RE: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
Thread-Topic: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
Thread-Index: AQHdfLThHjZTsJyR4EO3e7zffgWnzrdK3QAQgAAm8ICAAAH2IA==
Date: Thu, 3 Dec 2026 08:25:43 +0000
Message-ID: <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
In-Reply-To: <yq5a1p7y4w3k.fsf@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|IA3PR11MB9087:EE_
x-ms-office365-filtering-correlation-id: 9eeb4d3e-327f-4da1-b814-08df511705f4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|38070700021|56012099006|11063799006|5023799004|10067099003|261022075727099003|261021121427099003|261009223027099003|261102123227099003|22082099003|18002099003|4143699003|6133799003;
x-microsoft-antispam-message-info: fqr2RA7pQki8D1BfnUviSEKPVwnmzag+bir6N3/G1m+ZCFu7PCdoa9kIYdwVXqriBcn0ZFg5HWXHfQhXPz/XWQbPVUrxfEm8iAjyxeg+qh9l/5cN8botjEb84zthckaPpxTCniYAXORpz1DsMr6zhccFUMtJmBWKhEPiErIcostd3WHybdqMhxLCyf1pfVO6VbjmnMCLruQFU6ez+Xfjd5H0Dke33D+oIiP4cV6bYgp22ODfq1ttZ8jTiyinqDk/B4K/JfFsJE2GSJbrFiabyfe7WzGrHI1X3UpJyGx8zMkZ2nHwWCOdwIBKtKQe8nS5btQmdpynsdlIfooSMxA3kGCt5aY0woUYP0UoomjPLL+x9A7dGOMeQM8NbShS4L1w3+vNLoi/lyl1FwoqNc4Iw4W2wavoPYMChua3O42dbU6DCfqd45KmUJxuOpgSOf2sl+78UThGVZGy1SKy3kWNRU9075vXaMVAE5GLIHE/E4Zt/wsVU+xxZibv7BKv6uz0EHxHZ7Wf+oYx1kENNnDrO+el15K1WZK1LFPMjTz4YgMn/av5UMdVZdhPJEg9BC7bOwHY1Tb3RHnj9pHMLHbfZmoS9ZuM4CYFqcnETeytvb+2jQy7U9wAtsYNNkGMkzCyLDmsWi23j8+H2oVRfj8vXXl7+4ARGEUCum43m5BAHqKBX4xLmNgC9HHWCaQ4SZ9fOPrbD1nctDtwIBY5HMOEzqHOS9AwolaPPmykTXikqpw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(38070700021)(56012099006)(11063799006)(5023799004)(10067099003)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(22082099003)(18002099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?N3016viPw4IrN+qbysPahx5+Cunlm0/uJghNKUgXob17P/NCK4R2S5vllNeC?=
 =?us-ascii?Q?GLYgBxLli+4+BqJyYEAc3dCvj+rATPcn8Fz6G4qGnAiVsNmiajXZUWW1QIBc?=
 =?us-ascii?Q?E1YHa60EZqu1ZaaSoQ4ItYuLE9J5a3kAkTB/B4H3mnbXuyZc5nnSqeuytGj9?=
 =?us-ascii?Q?hDAzkOn7OEMGVp3WyY2qWTtW1PY7F0HWJmvb9MNM2ZA32akfsUcHtEwEdc97?=
 =?us-ascii?Q?I2tSuBVp68LFKuaMHla+94UeWKhLDf7uSjQb0f2C7eWQmWvmLCjMYahhkqgr?=
 =?us-ascii?Q?1Dy6SWVJVlYruEZL0Uu/DwjyKERH1GM28Bd4tcU9jj8+j5oFTHU/xJnqZmWE?=
 =?us-ascii?Q?hGZ6Rl6zRlpxyY2yWz83IM+vDvdthUOhm8IQ7NskGb73nw2IbBNMjYwkv0aO?=
 =?us-ascii?Q?7c6hWFvyn+uTN+j7b9KuB+VMMI/d2qqJ7w3deVRBLkJZNvMEv7fGzLisLthF?=
 =?us-ascii?Q?nTN7JoS0lXwneZ9ymqzkmKKALMB4EQzd2pQkqnamTRO1ZVi/hU6KaZ9CFWrC?=
 =?us-ascii?Q?kN+VZsJoyOJEh2svEjNv3Tm44Ur7iqld8rRNbCcfh1BwYYzY6hpA91A7m77x?=
 =?us-ascii?Q?hbq57jVnQQoZi1RH+kGZMcFUUcqhGGTlGEC9f2JvzFDKg8zd7IraMjxZTAMY?=
 =?us-ascii?Q?GQe00pqeKW98bdXNtvqhV0tFwoH7HWl7STIlwXVbfzbP+T65XwGyFaBYs+Y3?=
 =?us-ascii?Q?oQGLPDfePb49y8+KMQhqZTRFESg9avLqRhG12FdfkrTSKnsOh4/jOa9SIeCl?=
 =?us-ascii?Q?o9OIkn6yxxMOHfoUuBke3IZXod7HdDe99ju1Ifkp4fSyYmtQlF+FTcZ1kQTA?=
 =?us-ascii?Q?4fJ8+KaDBKAuVUemQESsmn4sV4X67X1tPNkmiy8yqlslU4Vz1VQVIkVnwg86?=
 =?us-ascii?Q?NJ6qcI3omz+Hue3JGEsoHcsVbvv5wU+pmK+vQLxgZ5//tXnWCIG0mciDM1u/?=
 =?us-ascii?Q?CJUt928RCnRi1yiDG0bXUgHZV/pnWXkNnVcQNoIzksJTN681m+/m7s/MqpU1?=
 =?us-ascii?Q?Em6fxVg9X0Fx1lNeh1qfm1KVUJP8VsV5dZfsvrnzQ1hqPmorU/AGP2UF/GWk?=
 =?us-ascii?Q?ib9iPEw10qnctNlf7UzGxR18aI+3QacjzKP8zmAKU2aLy6NbQNebL43nTNMN?=
 =?us-ascii?Q?Be+pfAJbhx9pKVdRs5HJbsMP2udU7jvQ+J/gVQiBhmdYG7uohjYyStV9Ukrn?=
 =?us-ascii?Q?2JZO1nNXcM1kYS1hnvn8OAPqYAg/McV5L0XY8oHBBhoRc4PEhYglPHBCBTu3?=
 =?us-ascii?Q?Y4YTLqdYpMChK+pl3wybFUBlU261iiM18ZKpBogk5s3KNi0VJw3RtpcDY0We?=
 =?us-ascii?Q?LY+qugSwuquWgtjNHEAvjtbu0yljFKTpsNP/JYfjyvewF0cjuiWMz2OOGZuv?=
 =?us-ascii?Q?g4233LHmaS/GiV9oGqSvwqKgDOmC4LQy0aVEUeIjo1EnLWiKx5AuZyBHxKB/?=
 =?us-ascii?Q?abzugIIkIXkZzViFwTrholvR2zHvp/nrqFPsmAmgYTXWTJDpyMDKTuzy9Pdo?=
 =?us-ascii?Q?c4/MP6q83CWPwnUjIgJas3tnC6tnM8KdZ5nekg3Dlm08oAv0ilarMREqeweL?=
 =?us-ascii?Q?TnxQHryL/cc3wndKme5XgMgj7D0vFM+O+xI5HGZ/UqSxO7kPlEtnmh77ZiuI?=
 =?us-ascii?Q?fkHzx7yZUeWC/dFptuj6/n9yEAH/FLv4gAgoZ5GHAwAO0nWPM7HZiKifegAN?=
 =?us-ascii?Q?nAz7fbe7k/udDzJiswe76auoKPye9S9SEx0MOV5MNkB7QKHW?=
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
X-Exchange-RoutingPolicyChecked: NGAfQlDkiczem9tLwht6PRB8PNZpVX8u0uKSe98402bmESoPT+0pDV/eI+io78bymrck4ho5eJc+LZC25O+ID6IwZy0NnDqZfb0irG5VlDgsD8RDbZzkT3LZSVBFxtJJ6y8eA80DeLUBIjbZIT0Niryofif1XfSOu+JDmiPfXujYRqzzQlSMVzOV2Mbn6U/VEltrWgays4GGoOYnYc9N/173Vb2nwib0UyIdK0j/1Grc3pdtHN+YN6SCaC52bJujxUFvCw/tXiYK0GoyC57dzvEWs7yxtsI6a7Ox7n8k7Sn5exwlZ2atIV8nishBP9joHfYMJ+OmwAQby0JZgW/lnw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9eeb4d3e-327f-4da1-b814-08df511705f4
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 08:25:43.5595
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: riBT2EFnKMeyYzA79tDRl3aHM58m1+s+cIAkB/c0si7bUcvw0uwKAWlO0kdSb/hw2logEL7OecHCIDcGipSVjA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9087
X-OriginatorOrg: intel.com

> From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
> Sent: Thursday, December 3, 2026 4:17 PM
>=20
> "Tian, Kevin" <kevin.tian@intel.com> writes:
>=20
> >> From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> >> Sent: Wednesday, November 25, 2026 4:11 PM
> >>
> >> Add IOMMU_VDEVICE_OP to execute operations on a vDEVICE using
> >> separate
> >> request and response buffers. Each operation defines its request and
> >> response formats, with response capacity checked before changing devic=
e
> >> state.
> >>
> >> Look up the vDEVICE and check its supported_ops mask before
> dispatching
> >> an operation. Reject out-of-range operation numbers before testing the
> >> corresponding bit. Backends set the mask during vdevice_init().
> >>
> >> This patch defines no operations. The default dispatch returns
> >> -EOPNOTSUPP; later patches can add operations independently.
> >>
> >
> > Given this is a tsm series, it'd be clearer to include related ops defi=
nition
> > (e.g. IOMMU_VDEVICE_OP_SET_TDISP_STATE) in this series instead of
> > leaving it to be dig out from your cca repo.
>=20
>=20
> The conclusion was that the required set of operations is still unclear.
> We initially had multiple operations to read or regenerate different
> SPDM objects. After switching to an attestation-based interface, the CCA
> series now has:
>=20
> enum iommu_vdevice_ops {
> 	IOMMU_VDEVICE_OP_SET_TDISP_STATE =3D 0,
> 	IOMMU_VDEVICE_OP_GET_ATTESTATION_FD =3D 1,
> };
>=20
> This was not included in the series to keep the interface open until the
> TDX and TIO implementations help finalize the operations list.
>=20

this series is in-progress so nothing can be considered ready. IMHO
including it helps understand the overall picture. You can add a note
that the actual definition is not finalized.=20
