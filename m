Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796352581;
	b=dR3HHsL1ojIxqpjZW8h3DySACh/lTqARtc8Hll9D/rLc1s6TobtQNan12NmfGKTqGDJU
	 iy7s8bV6YzocWoxydL8rdmDHKyDXbr34NIM1kXnu56/ROE6LKi90g/Ul1mmTy+nEC3QZd
	 +s86xyOnafQgqFvXizb5xBy2fvPa6l4Ith7nc/FGO8qy4pd9/4g5A+pGVw4pKzpDGEgGn
	 UdQ12ioho2BEOOJJsFOIN/gAy+sVP6hInDAlivnorFuha6j8LW1EpGBAoibxJ1JZOtAml
	 lWBrpchnMWItCWXbNe7LY5xbq5nOYwOylDE64lRf4nJxwwItmyb9KNNkqE8G5Tuawpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352581;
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
	bh=a3g/fhEJHr9fRMBAJbqhz0QRICPA9SjoW5upDFgD+N0=;
	b=BLsEZn4zPuLkwCE945xZtXQ4IckgVK1hvW4SWyA6/KZPGhO5zK643y7pqUs1hsTJwgIp
	 s67jiKIAi0qEJYFTJkLZPzU5tpqLiflWajVcTmRRrKl1D4vUVSJsJRPhhOJjt+SKFrwja
	 lRReb/bMs162UfOvpei8uDoiGDnmwkLWF16i801MVZqMXIB/bfeBSRrjcTfVgaHxPITXG
	 BTr65bRBbl8SJCxe3Qtr25SWMc5LiFzGxsNchYXpsAk8QM7eHNvUK8y+8UPwO6IgyVsQH
	 0jjJys2xucNHEuA4HG+I3e3qGx4UpdscbeL4aDarNx45uWcOXp2z37eZ/Daxt+zZWEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eyBzf6ab;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6C3606A32C;
	Fri,  4 Dec 2026 02:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E6C3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eyBzf6ab
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796352581; x=1827888581;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=a3g/fhEJHr9fRMBAJbqhz0QRICPA9SjoW5upDFgD+N0=;
  b=eyBzf6ab7cs1SYjgfXDwZEjBXQ0UvdeGuvO7HFWfsOrZV3Yh4FSztpxG
   EHIEEp7JM+Gdg+chSn0ulbmyFly5qCk9nyZ66k3zIYSQsk2pjjzSGdM3O
   RxISG6hH0iVae0cobT30gSRg1Vk6NwEH5jpiESl1IyJ/BF9rHgkYvC+/P
   EKncOHRHWGviAwKbvol1Ui7AKLCgdkPes4YzAG9yEiN6eBu2mwCyVtOBv
   puosNQUAhU01hHBO3EjhBvALKILRfU0zQZKuTUK2KI0CpNTjL9/PeNapX
   /9lpliZikeWdrQxl9o8jBrOzqa6O6OYwx/OtNmoKnntdVieqI1DVQnE0V
   A==;
X-CSE-ConnectionGUID: V/fcfb/nSX2jWFQFXUMRnA==
X-CSE-MsgGUID: Ufq0op0iRm6VOM8OsES9nw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5301436"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5301436"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:49:40 -0800
X-CSE-ConnectionGUID: Z3/LVvdqQOexm565QahR6g==
X-CSE-MsgGUID: uAEZW0KUSCyqlSpHRMoHyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15730980"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:49:40 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 18:49:38 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 18:49:38 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.24)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 18:49:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BPEynenFTc3iyOSMJTI8MZCrs+WwRIsRMYwHFLvJpuqrkiNpS7cW+vx/74E3+Koj+eKpUE5yxyOqVmvN+zZB5Zzesj4gROxqt/U8Tw1BvUjgasTEp/GryUbob43pnuJub+75nLr0AmeciazkDx2bK4lEC7KFmEkXAbGLOE5Xxj1j6EdtF9PUFGfrthE2zhLATvQFoGv7U9VkrA69OrbvgQDXEejaqdX3NgtWcovsXrNHwzsnm3/HIje5YGy/95WR56oeEDG46UHXb89rbAF1jquefzVF9vcskEahN7tH8UFYYQSJrAMuWgBSAXz0uMVSJHspPqUaoEVH7VHELEmTaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a3g/fhEJHr9fRMBAJbqhz0QRICPA9SjoW5upDFgD+N0=;
 b=JbX972++xbqT2gSD81PxMjQ3fEW22eA5NLa5MHS1XgJrC8mq46ed8MfMhvHtWKEU8RYkV3gD+oTQlKw3FWQgkFjGTYmg+h4Gps/dM4UiIJ7m4zJ229WEPI72+CvD8JjGTne4y+ePUYTTQTEZ2VAHLnQ9B6TzryaFOIRpzuJZRDwc2HiSK8NKkuLPbJEM5tLJtThEAE/IZ24f72dGF6NfrcpAdZ4VILGeoItFqmpGbWekAKlJ7s3891mIwLAiuKapRpNgtT1IyaJUgNSDj26rhGL9X0Resn1ppuVKBkCdHdn/JhSmGql6JPviILEL0nVDghy+6SiueIj2+A945ehRAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SA0PR11MB4559.namprd11.prod.outlook.com (2603:10b6:806:9a::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 02:49:22 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 02:49:22 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
CC: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>, Alex Williamson
	<alex@shazbot.org>, Alexey Kardashevskiy <aik@amd.com>, Bjorn Helgaas
	<bhelgaas@google.com>, Catalin Marinas <catalin.marinas@arm.com>, Jacob Pan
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
	<patches@lists.linux.dev>
Subject: RE: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU backing
 with a tag
Thread-Topic: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
Thread-Index: AQHdfLUlCtOGZZzz9EaVDDeUKDc1pbdK4cdAgACh7gCAALYRMA==
Date: Fri, 4 Dec 2026 02:49:22 +0000
Message-ID: <CO1PR11MB4835B828576D75D3BB1E62CA8C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203155422.GE1074888@ziepe.ca>
In-Reply-To: <20261203155422.GE1074888@ziepe.ca>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SA0PR11MB4559:EE_
x-ms-office365-filtering-correlation-id: 9de498bc-28fb-4bf6-ba6c-08df51b13393
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|22082099003|18002099003|38070700021|56012099006|10067099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|11063799006|4143699003;
x-microsoft-antispam-message-info: roXdYmqn0kSEtcZebUNMdoHNuLx3PPbAQR8wYV6ipGKSwZlrP/XmkLLLKocLWgPZuVJhzskkMHRdbwJbPSvi8p2CTX5VrO4s8Xx9HZPz0cZbAaOWoxFAMLnNuqpkhU5k9ww2XcBivb9vqNx0Cf+X97wOuk6MDqi9YBh579MP7oVxupB45vdcX/oajOkj0L5uzRT1JqFAtFQ0bNYCZiJKoXSr01OmxoXOVQL2ZO2eeIpaVIO+GCkYW3uTtqnd7qIexGn7Vfp88fkjhckuig/4+gaJvMuk5youmWX0amfq1KfmUEwdzZgkGbgYM/5NR6pHKCpbQSYdZA9adSSW/1NPyXPgMlu4e48e2uq6ddWu2N7TI1ab/EjK8NMmdJCN/x7vVjskWs0a652FZ8/RJc9sX2lIboi14O75L4p9fLL1UNUoCZHCWKYU1S6OuC8qeSF51yvY+6+V6CzKWDlM6IzBeNPhC3RHkhH6lke+65fe/nPWaUwt72Kiahl0sz1DCyjbfeF0vtN2hIAi8c7szLCpCjCD7CwZv4lv2QhJOzP0ntrb8tY61++gjSM1PWipXsxQ7o94Uz4UlT14ErzC1wYrp/oFbVzZdYBhGOIX6+Vtodz2scg/t9gXd6xSN6L4IA8NJBOXPA0W9+EI7/KMch38apP1XvmhDa2m0GCjO35tnvevtqeFtVIEG2j1rWZXbmo2ntZgjhc9pQzjx5j2oFYbw9RypXQcriv8Uh9UgVUUZfk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(22082099003)(18002099003)(38070700021)(56012099006)(10067099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?GBD1iL2ilHTsrdCpdNtHuX31pQtbggDP4TzUhKfdgbQl0M7Y5ps+DVHKhp88?=
 =?us-ascii?Q?kDTlp6zL+D3awqp+vnvTMblSf+uF3BOPMRkLgMSusK37a7Gi4USl/5+HO5UO?=
 =?us-ascii?Q?wB1tc5YK6dM6g8Jwv4eD9dOLyyNJEFG39bnvISAFn1ivRyRMAVXw4gx21liN?=
 =?us-ascii?Q?ZvgvHfbTZOqRFYuBpN3QU3MbYzZUFkAKmW1qlWJ9NWTztBo3ZYJA6VkOutF0?=
 =?us-ascii?Q?bQJ8AAwE90LRwz+dHv+dSlItAkVESqj/z5Qq4VceujGG2Kvz1bri/RSuZu5i?=
 =?us-ascii?Q?Vtgxwk8DGVR7RDl9+LhRjbjJdlLezOLJvw2Dnl7A0F5SOAWZT6pcZymITekU?=
 =?us-ascii?Q?TVirdug4S99ymqr0tPAWPwxM/G4XjcvjIuIg7fhNBanl0/9HQa9+qkpVT3K8?=
 =?us-ascii?Q?WGBPxF66lj1hxbZAwNZXXWrYFsxIsiL14iLx4KiKUmFsSU1Oxjsu0P8GZSVj?=
 =?us-ascii?Q?Z4H9gM6awChkeRj726QdUzqnJe1+T4hFiHFo7NM3q7Q6f74N99oQoib4Ddip?=
 =?us-ascii?Q?gZoSQUqae10sQ4+KyhI/5rr6agOZe4pOM8G7cWf6U1gqEupX1y3vdiBHO+hx?=
 =?us-ascii?Q?kV6EEYZSBKTM6VB3aS/sCiz5MwN4vvlOrmMIFCd5NWnfJM0SvnAgIkoJIqg5?=
 =?us-ascii?Q?0noqTM8z6G48XmPddB8a39MKa8++YFdyiigtuezY7RR0EtxVdcW8Tg6Bz5nt?=
 =?us-ascii?Q?n647YbK0xcCcrF2KGMyUNfbxNjXbWKzdA84sJm/fs3cRZ8pU4vAEEL19pdTV?=
 =?us-ascii?Q?KYB16F+iXkc6yZDdJwZLQnjEunOME4q00geOWj2K3xuWjV+iuYna/QZdAXId?=
 =?us-ascii?Q?QrJOgolPmkrgKHzXP7aI3L1RjrTOshtlehVyJmYGPW5Sd4iTtmuW9A+oI8sK?=
 =?us-ascii?Q?znE5dkQ7/78x7QWYvae5XLEM7iomcMPPmd+79Pk94YeGHv2q34T7WHyUAH+p?=
 =?us-ascii?Q?oiffovN8WPUUHAfEDxS00yfSjcGSmOm611rA0U7dGh8A6tgagH+oUh31R7mJ?=
 =?us-ascii?Q?mATEnZYs1QY1j/kyhJh4EUz0bOAUHLoib773I9RweL5QMe6hfbsO4Xcxragf?=
 =?us-ascii?Q?w5Rfe/dtPJ9DCYrnW6QiUnkWI8YPgqay5q/6pF6lHqHXJapbXh1DEuK/mW38?=
 =?us-ascii?Q?Rl/ScrCuLOVhppoisi1re6Fy5AEXcw6Ee1WgEhqH5UlPbm46EM+rfxDFZODU?=
 =?us-ascii?Q?U4sWOLCJl5w1tAMBCLEOKVuLDoUYNxoKoTv6xjrRUHzmWqqgwxEzcHFZyRPS?=
 =?us-ascii?Q?bTnoLn2V4L/0kvWqpRDnT50l2gcczaBXJhMaTfX8ByYB6sck6BEYdu7a0C+x?=
 =?us-ascii?Q?Wt7yGQXJIy9E5QsGlmkXJz8hHKhJvrsBX6TcLLQMPrTfydMWyelqnhng2M3E?=
 =?us-ascii?Q?m+KEf/VkoWEfA4JtrIebCi3GcZYTnbHIszx69WdaTKLstWx4WduRXKGPxTC3?=
 =?us-ascii?Q?2/5hrrLbbv3VImmszAvy+6IjFPQwPLrhffj41rdnSHwZnbIueGN1IbNMLF7T?=
 =?us-ascii?Q?H7tgBnBczaSo5LOcoc4NOXhrt/dt8wZiRuZdv2b7szC7qZF7ydFfZbhQ930X?=
 =?us-ascii?Q?ne3ybNwVjFjrHWJDmV433rovInC7c846Cbcg1Im65EcWjMCSRoKKRpxlRUSj?=
 =?us-ascii?Q?hYm68Z0kGAKBxaMb4jcDt4BmPRS02yL6Qgtn1S7IM00lRtRbu7JGpY1YQCSO?=
 =?us-ascii?Q?kHbQ6BeC9x4UxVR+z/3ZUHqGyGEl6lcD919IUjwcsTyUnGADf7rUP0qfWJn/?=
 =?us-ascii?Q?B+d7Zz8u5A=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: PbvyaUAFWX5RUNAzmcnLRxVnBCMr3pyGECHXbWTnDi38asS9ceOh2vtJKpRboLRJ0j2+1qTZU8t68uTH5bR8Zd+sVg1Am2HxzAMCxhcA/LqjB39daTN7BmzGrvrEw6ftTr+QYwsDtc4bNEr5bV87e+d6xyDwQ5j+vhELlMq+fxcMSc8B7P+1JY2gn53JTnMOAvzgn5+X/YAnJbk3IFu9fKpd6nIwb8VCdDnwi0Gj+gn6GPHxOGLUbYUpgRzeHNMoRHvxG+3iX8qZnLmRdmH30g8jJcaM2KLFnulbgCCOkSewnABKD0veghb8ckOoxFRmStIQlQ9ovNuHefQyBhx5tw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9de498bc-28fb-4bf6-ba6c-08df51b13393
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 02:49:22.5908
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7Uub1ex6QQ4t4GsKLr0z5L+sD+w+DAk2DcO4s8ACk5tED1SSL0qIQ2AMaMRfRZgcOu1pjbs1oUgLDsw5RSTDPQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4559
X-OriginatorOrg: intel.com

> From: Jason Gunthorpe <jgg@ziepe.ca>
> Sent: Thursday, December 3, 2026 11:54 PM
>=20
> On Thu, Dec 03, 2026 at 06:42:51AM +0000, Tian, Kevin wrote:
>=20
> > this patch and next intend to put that constraint only on the legacy us=
age,
> > probably based on the observation that there is only one tsm in a platf=
orm
> > so one tsm viommu can support all kinds of devices behind different
> physical
> > IOMMUs.
>=20
> That won't be true for ARM or AMD. Any viommu that has a direct
> bypass command queue to the guest must have viommu 1:1 with piommu.
>=20
> For these tsm cases the viommu driver should be selecting if it is
> compatible
>=20
> And maybe that is the proper generalization, make all the drivers work
> that way and the physical drivers simple always require 1:1

yes, that way we keep the current semantics. No need of various backing
tags as done here.

>=20
> > We have two options here. One is to inherit the current uapi definition
> > for tsm then abandon this patch. otherwise to not break the existing ua=
pi
> > we'd better introduce a new viommu_alloc flag to explicitly mark the
> > viommu as CC type which then can be defined with a different semantics
> > from legacy.
>=20
> Not sure I see the uAPI issue? The VMM basically needs to know the
> rules for the viommu it selected when it selects it. If it is a 1:1
> with physical or not is baked into the selection, I Think, or should
> be returned by one of the driver's GET_INFOs ?
>=20

the 1:1 restriction is written in current uAPI description, while this patc=
h
seems to violate it for tsm viommu in iommufd core.

I'd opt for inheriting the 1:1 restriction for all tsm viommus. It's simple=
r.
