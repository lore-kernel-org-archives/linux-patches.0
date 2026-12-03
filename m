Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286486;
	b=QwiLrKIBnbdWpGe2qWFn1v++aSqp/jfGfIB3F2ZA3qby96sX20AFYKuUcFlHR6+ALKJU
	 61NIs80PYpjlOKFGUs+VVsP4fMwJCBWBbWXfLmQdTL/4HlVnDVmuAOK+I/LniNb/k4fC0
	 9yd4AiYDEtoB/KSn6AMRrcw/3A284N98wV34G3CtlpAU5w+KwqrkcBi7tG65YuvsTuvz3
	 G6c/2vwvsW0WlFzBYEfzoUlVWPIjKSIX7qn2jiukccKzspy7r19pLxQe0vU1kltNaF5OD
	 R6XHOjhN4eR/16IRWKaGmfOJ+M8qpV11O6D+xYlcDMALEefgKVm/7tEF1sb4u8AnypA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286486;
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
	bh=RU+eHeGjR6NknwP3W0Tu7ZDkI1vFuhBVH4ef3HbsSTQ=;
	b=c4dh/zluFmuGVOws81WJLaI3DOWRSR9Yzvch5kDp+svjaTBjR4QqoCKL8UC8PWZtSlM7
	 vTZZjRecE284lhd8EsYsH3rHurpsrK+lYTKas/jEaIgt9P+5JCvqG/g8k3dW53ltMhj2c
	 3GYupecWD026VW8fw+byiM+ca0fixqOKuB3moGufRT3Rwv15SCKCnAdjqoA/7P0KPTdyQ
	 nxKvAGf/2sbi9nrLjvFNVQwAWQ8iuzoYt8yKB0vmwpo38ChuzRFykWGGNuBqRoQI1jhk9
	 hb2sqBKp8VlURnceXgAbCesguDX++SY4XFLzP/HPfUw8pBBSWd9KCAHXN5Sp/pzMNFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n7te0TGZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC1F606A32C;
	Thu,  3 Dec 2026 08:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC1F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n7te0TGZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796286487; x=1827822487;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=RU+eHeGjR6NknwP3W0Tu7ZDkI1vFuhBVH4ef3HbsSTQ=;
  b=n7te0TGZOTu7R+PBhsyvWVobLq9Yqjs6Zja26NAV+VzECbpIbPoEgVom
   wIcJvRqfydLQKrsVb3bfra/ef6Wmem+tcfBz8LUC5XV+jnsWo3OPK8uZm
   xPaOA95Jz6BWzq3LK8S62EZbi/e9KO7yt+T9KgUPhfAi85MnbuQtM5jJP
   4UCLdvEQaAJxLkAZWFsMMR/qM2B1V4TisryIESBQqT8O6DpeB0VHSMWqu
   OCD/osbTYdnZQ76oczPnUQcSdYteK7PlQwy/etprj9dk1rIt1a+Bkypz4
   48s9Pdl+pFqLwe2cCFdtuOe9GPXnIRhJDlI60atwAXdZ4+IWq369vq+2b
   w==;
X-CSE-ConnectionGUID: 9aHLSuipQZ+b6JUfFjP79Q==
X-CSE-MsgGUID: 0JPp6rUDQRK6wjkL8CjgvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5096957"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5096957"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:28:05 -0800
X-CSE-ConnectionGUID: 1SP8vkohQKK00HB8noYiLA==
X-CSE-MsgGUID: JFoCJxUiSEa69bxwBYtpEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13953790"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:28:05 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:28:04 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 00:28:04 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.37) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:28:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rSYOhxQ+fPqM6lcaIH7SAOukTG7JElZ/+uvJWIp3fLuOSPh8ot3xFdSqdNxKKtYsr+WrkAcm597dW/OPEDqELP+CggGO8O+XjbEgKJlrHtWN3IXOs32oH1k1LDDiHHjczAY54Xl256A7SWe9xvRCIktUdqVghjy6lqNKAdpdbb2zKmwpQ9YSzTuO09YODrte4ogerfO4m0uTU/dT7v+MxbQQIVHnGRkU3FOS0yxptPddgMBwlVvXViDTBSyMKns1ipND3ycq7EBjXoLKrWQrc8iRX0RmVit3APtuGD23TIJ6YL2jfrDx98Garln/yalyCckHSAr3uFzbHrfjxk9b6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RU+eHeGjR6NknwP3W0Tu7ZDkI1vFuhBVH4ef3HbsSTQ=;
 b=ImaueT36O8ZVM1NCpbrB0ZI2WE6UWnaJz87FgZwVzsJ026z4vO8Wjw20XH7DA6FpUyXpHEVKPy6Rgl4ahsDJDG7s0ogNnGmZuI9E6asAhtagaV7BHYNoMJelOXJ82fMQaiWixdrrwAtsLWxvIiVLAjXwGxByfOJJdI8ScFTAyKsZ9DyUMNzDh7OjHY+BH1ACzUVz3srZ6QHRo7U3PM6UbMt+HGR8zDJRpA/I/zlT2A5gXpV9/x5xZpbymcYO/9tff2J9MW5vfOcrlyrXA/iN1QCdixBx41Beap5RHIpeQaPk/d/hsWgoa5QeA6pfF/JlQ6RTOLOzVQaG0ekFCX9Vhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by IA3PR11MB9087.namprd11.prod.outlook.com (2603:10b6:208:57f::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 08:27:59 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 08:27:59 +0000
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
	<patches@lists.linux.dev>, Lu Baolu <baolu.lu@linux.intel.com>, "Jason
 Gunthorpe" <jgg@nvidia.com>
Subject: RE: [PATCH v10 09/18] PCI/TSM: Remove the legacy guest request
 interface
Thread-Topic: [PATCH v10 09/18] PCI/TSM: Remove the legacy guest request
 interface
Thread-Index: AQHdfLTlYMhE9mnnI0WKkt16X0xf17dK3jPwgAAmXYCAAAHUUA==
Date: Thu, 3 Dec 2026 08:27:59 +0000
Message-ID: <CO1PR11MB483595B98783ABE4A12A15FB8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-10-aneesh.kumar@kernel.org>
 <SA2PR11MB4844593AA0FBB3F61577767F8C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5ay0a63hfe.fsf@kernel.org>
In-Reply-To: <yq5ay0a63hfe.fsf@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|IA3PR11MB9087:EE_
x-ms-office365-filtering-correlation-id: d3c1b181-e319-4ef8-e0a3-08df511756eb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|38070700021|56012099006|11063799006|10067099003|261022105027099003|261026140227099003|261028144727099003|22082099003|18002099003|4143699003;
x-microsoft-antispam-message-info: ppo7mAgWiTPa9l2TJ0UEQKwvqVQC/Zh83IOQhk61gWs9wnlEXvNzBlfVeON4F9WW65WMMpSzM3gOazzQkvbV6p85BhP4MVrm/xUdmuFCvspsC+ouG4pE7yvdmnG8IWXggdyHztzf8Vb3yB4eBYpt2tvVv4fCiWmnos+9IDYwm0mrLF54v86AzfW4ylkiu93Co1/m8Dx6ewXeLxPEnfnnpbDSFFturKii953EwbAr/j6T8XDogQl7OfsWTZneGot7GzUWObHW9wnIpakRZJYAeQUlqGy2zXTDWLe5j4lXYdJmXvvoeVFL2hqwikLjGMwf830H1zA3p8w9bZyZuw57ca2Pmrqh/8qGjIa1Jxdv5H3ViEObDEkOFIN0lKFedcjfUqWIqWxcooBbgGAhROW1XrOe9jb5P4/eHGnpdhxiPerUzoPrzFFUggjUBvjACqwNHIeOZMSe5I3zOKf/5FI2x2pRJKpVB0zUIx8QLiRm4ToaqFjW1fkfStM5iTTvJoWxkYXWDO7mMO+qbUslpBZs3oZJaQQ1x6wMd/Kk84CR0yPtnQW6i2VE1f4jSEy+gL1+NG6MvNBPoGPMGEO16q8vAs7DQc6FR49XkKx/AiaFMHHQnWzR6QFD5e0Zs56LUOwrjFDBukXTAA52NjORSxArUq3wCkNkDOupDMjGclzPbPjK/zAt1qYBEzciKUE5Akw7pocxLFdfabaqUIQK8tqbF6oJIPbLUOW4BWXoy+jcS6Q=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(38070700021)(56012099006)(11063799006)(10067099003)(261022105027099003)(261026140227099003)(261028144727099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?qfurBsi7+mcv1RVEWBT1PSG06D/yuMKQufpxIYi/F5xvRisyRNeBWGzek/ek?=
 =?us-ascii?Q?RugOMTKN09qq7sD5ie53wNk6CH5bA5/30rHbha8nWK5+bEIqU8RfMgDuqbtx?=
 =?us-ascii?Q?ZDECNQkGZ29tHPsCTrMNXS5eWDWVTvJPBcA5pNW3Ot/GNTyjyLrMVyeGzaPu?=
 =?us-ascii?Q?678gkHaK/o2FCcILC6NxwYUAtM+9xhnXRMy8WANQEBRdsKwjFBR2f4KfMqHw?=
 =?us-ascii?Q?eb8DR/1dHyKqv2jdRywuC10FWOGt0Ys1kq8CKnyDvKlAlC1aBl5U+P7vdf/M?=
 =?us-ascii?Q?SroGmhA06xe38M8aIW9wAf3RLayY9hSTZpju+kJIaYdrwtUIeTUidlmITcHn?=
 =?us-ascii?Q?T/bkcvgH9PUiOfhR5i1wYXV4+/yvLjZT/LRKgLtSyP8RYxI3AxVE48lPteGO?=
 =?us-ascii?Q?RhPCgPvHZsk+mB3iZyz+F1ozMuEjTYW4qkumpE6C5H4pW6iJ4XQERFCHDVYG?=
 =?us-ascii?Q?5uVEIuhxrWaEWPrg9/4OLluYT+lBtNgXU0mdKR+yDcFqM6amD06s5BED+/Ts?=
 =?us-ascii?Q?iAQE2WAMetB1pDvNFqNsPKjO0vdYJ9Gv5IBtQZ4lgKAPBR38yYLIcvc7PNmt?=
 =?us-ascii?Q?VJH8fMgvEcjWsUlLd6Y2JUMl1GlnwcYxVsQFoWcijm+V1dY+7F0jhXQMf9RA?=
 =?us-ascii?Q?XjpqnvE/opkQfTjHymx2J91Rcj+9xAeTkBwmffiB6G4Cz+103rz7jo8h4Usd?=
 =?us-ascii?Q?lzuDBDM11gEn+NiK2laTUkT6+1xMSuDEsrO9ygxs0LQK4Op1oR6os6FQSty9?=
 =?us-ascii?Q?+C1h3rzrDvBCA9dFOu3ZbCd1aKn6Kbb8uAWXHV4KgmZklLJHJ6F+Vjaz/u+k?=
 =?us-ascii?Q?FaCrMYzzeWNqrAhe+wzUHGMf5jFbntRP3gCyWlO3NkrZ0Xs2tT1oIYma0Emm?=
 =?us-ascii?Q?nXMfTCB26/2PaTnTD4YR9kgp7nSqT8i5zvZn6n16SAMlekv4hXgTD0ZH0VEE?=
 =?us-ascii?Q?+JW7+o4Up3fYHC6YQPqR+h48EQS9ORxQmfdUp9bZIEibKsjHOVQBtWSkeU2x?=
 =?us-ascii?Q?vjPh4G/MRqj7t9cuVuVSvrq8dY+oIO71phplsK24mqKp62t3RZAWzvitwRqo?=
 =?us-ascii?Q?XWJiCiIErvAPFw7bPzu0yPFGBUjT4dNc6O2jnQAxxIYc7O6O1ngEGcTDZwZy?=
 =?us-ascii?Q?UsydBPL9gCJM7Qd9nOZlghzC5dnugdHyfHN+Sz2kUi9kZJO2VH2w52LZwDVr?=
 =?us-ascii?Q?bX5OPvIb+NlUsQRG7NZ3/7lpV7RYhUK52N2aFA8JbZeBqexK9bW7KZAGW3Yn?=
 =?us-ascii?Q?vmAsET5+5ae55hQ24aLkkeuTatwfIgMnY45prtHId0uuwGiX9bVVxStgXRaE?=
 =?us-ascii?Q?95nm7hkcvTuIzK5GtRQJpsnVWYUeZHtRqt/wgGwXkaUXVfERVMjqy207kXrb?=
 =?us-ascii?Q?CfO7CtOl55u2OgaG/12rr2fYSW01wrG/ZxXgTPrWjwKu2tZzFJrl130iB+y9?=
 =?us-ascii?Q?+IwYdntqpx9LOOf9DVGi1M8nOdP8Ll1pSJGrn6/GHD5rp3DScGUSTWX1E8nt?=
 =?us-ascii?Q?rDSKKqntBcjt6PisJker/jLedR0d6+qVB1riM2abIiX6AiSc860ERORYYstR?=
 =?us-ascii?Q?hl0NgMszXJ9e+h66MH3QJBNaL4LS5te37/4gnd9Ok8qXay32CyyBeYQQge3u?=
 =?us-ascii?Q?gUNb90DeqhNPEUhOBrnLx8/rV+3e2aoj5C6EEM3BHXkf07QtwlL2WHSbPaLI?=
 =?us-ascii?Q?d/92mwoubAOF7rPwjRiHPJ8lhdih5I89ROSdSfQ9keCgvYC1h1FXywlz/yBP?=
 =?us-ascii?Q?s+yqmirAjg=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: RblwCAd9UN5rdqk+q1aijWX5Z2rCAc213CUsetiDaKfBAfuOTm9bliv5aN+Iw/0UGJqiiJxTF3DDyPzenXcaqsqplsjjNUQP6TGQCB1zSxavSYe8MuGxzgOehdtXpNkv4EOMWMH3izfAyJIVP+NR7gZyDZLKkTvDGAtFbA0NzC/Dmp75jTy6clwU7ztbvk/B9NY3x9mPfLecK3r/taFLH/5h6LnXCD60bfnDkyv1gzJxajWLXdTixXlUjtnJjXKFiPgOg+algFs5OWFxRRPWBQwJ17ArNQVK9TVwCUN1cRHdJO3GutWfL33GQ4ymi52pwxsHhkDIK5aw2tlwDynWSA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d3c1b181-e319-4ef8-e0a3-08df511756eb
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 08:27:59.4022
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: H3uZXD5ue3n/E9v0775XrlJ0fInUFG4zRzLjZbGaMsH5ygDVVmvkkAZxg3KU2VUS/NPD9mvXpy8ZzKZI8C0WPQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9087
X-OriginatorOrg: intel.com

> From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
> Sent: Thursday, December 3, 2026 4:19 PM
>=20
> "Tian, Kevin" <kevin.tian@intel.com> writes:
>=20
> >> From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> >> Sent: Wednesday, November 25, 2026 4:11 PM
> >>
> >> Guest TSM requests can now be dispatched through the IOMMUFD
> >> IOMMU_VDEVICE_OP ioctl. Remove the PCI-device-based guest request
> entry
> >> point, its scope enum and the corresponding PCI/TSM driver callback.
> >>
> >>
> >
> > IMHO since the legacy interfaces (this and bind/unbind) has no user we
> should
> > simply remove them immediately from upstream kernel.
>=20
> Are you suggesting that I send this patch separately for immediate
> merging? I'm not sure there is enough urgency to justify that. Why not
> remove the legacy interfaces as part of merging this series?
>=20

Honestly speaking it's a mistake to merge code w/o an user. It's dead
so removing it is always welcomed, especially facing AI pressure on
reporting so many bugs nowadays...
