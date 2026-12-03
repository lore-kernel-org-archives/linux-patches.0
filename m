Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796277764;
	b=xb2tAYANHJwICtcOCuU6X3mYcj8RqFgwkYb4nDkwoX/wEsqtdrI7oDGciK51t90r7Hdr
	 aBuRhpnApKnghhKja+pjDUD58tGvsKl2QtScqkd0Ow10mlcecGTceddCOKzt3P2RJwt20
	 1uj2htxWMS5IKokLWqtK6wSi3Q29mYrJ6r7owP+wwGD/YorpiWP8HV2u1a5Ob2Vyyrc7z
	 6pbJBb0PUIRv8GFZxBC36CQO9/yhKgnvbrzoEsk9DyPD5tE4V3bLCrpPTjdIwVmIJFlgQ
	 heEDnvp2iQhOSV3e3AVEYkorlCB8FhE0ZYCgJG73Hj+mCXtr+wGhYEwMK1jDXc7LUIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277764;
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
	bh=rmyuwgYyuXMMVyTQgdbVAXrt659cqa56AvpthXKT68Q=;
	b=TXFvd9vUtrud6izyWuySR/052sxGgfvYrktzqVVpqXFHUYSTlcHVBdoOVPHxuJsqTcyL
	 xlWq14isif+1S2Dc7cJ1RZtZqBQMogMAQ7kx+hSXoxxinCD/zSE6MowBXLnqU4MEIhj4A
	 uEOZqPFNwvwBrGcOpMfIXG+krl8nb0rn4ZfBGKOLWou8NSR/yjpyDwu1L0Z3nSCx154wP
	 a/zeGBH214CxBsiE9Y/xC82yZVU7lSp0hwbRgIp7EvX/WulPnVOfuKvJ4nFkA5P+2Arwt
	 PoBMrxHDjRQScbOaJoezxI4c5DUEdPibLcAfYtqfA/In5OPaMyAW/eR3DbmzLHhY5Zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=huDcuDq1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2B7606A322;
	Thu,  3 Dec 2026 06:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A2B7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=huDcuDq1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796277763; x=1827813763;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=rmyuwgYyuXMMVyTQgdbVAXrt659cqa56AvpthXKT68Q=;
  b=huDcuDq1VJOjG2soeImS2Y4Qw6HtBHyLTm8Uaa11G2fVqL6QrhsRo0Eu
   9VGadTkS2ZqnXhHwQlPADF38MTRsKYngSr5jRlQtu1IDeqmezdQUiT8eO
   /thr5jtC3C/L1zms+MMl3FhS9XzeJ1vq/BFvzETxhQqbmOg/aLrrM4iLC
   Km5iPPugqLrzRrD9TR3O2J3cjzHe97tyxLugWvzF3od7oEHJsTvjd9Hs1
   i91u2BkSflvXgTSVa+mzBcvQhEF+PkWXsTwyS+FLxpZijGHc9F/pYuiNp
   leSSlgK2IGRapzgthK+yoX+CvYnyR9vrolwZYpqXsN7jZDtdupKxoLap8
   A==;
X-CSE-ConnectionGUID: FJkqR0VaSSi/ALuhXNrdJw==
X-CSE-MsgGUID: 6JjtuE4eTVKZ0ytTAUEJtA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5084451"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5084451"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:02:42 -0800
X-CSE-ConnectionGUID: 0G5H/VXJQiaCGH3tmEkwJg==
X-CSE-MsgGUID: DGEijZbhSmCfXnBz4F/7zQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14284724"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:02:42 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:02:41 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 22:02:41 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.54) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:02:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vKrJw0Ty3YL6LEvSvbchq/Qi2WuOtaFqiBnz6mp+y1tQuVfGkIc/36Bu8mMeQoO2/+DBJFNqrfANXkfe5gF0Zj4rauz7QepvwL+DmgfY2vosrKyjYk36GgD3db8DyEepy9QpT7bXMgyRcbZeXewwILqdRCBkWwXXz9nAnaDsfDZh78KHP9Wfx/tpeRZogfaWmF12TBrnXosWC1FoRuT7rZB6872PoUSuTnuvp36ozo5tBsM4ZFMCDNTWyOJTZK5dhBXjo/m/ZPELL2m3VJ1xfEIpUBp29oWB0BNuSpKvXZYr5Oi48OKsaeneevbdXL0JyTNVWneGvqYoN6wIFh1EqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rmyuwgYyuXMMVyTQgdbVAXrt659cqa56AvpthXKT68Q=;
 b=TSzgWvBBin0FTSN4fug2TryE0PxoQeCIjxfx+TB5KAlrTtLSGpU08hr1yYOlMYuNqILpIJ4UBPtAObYMnYQYYEcKGYvZUSd5ohccF08baaqWz98kLcPxR4IhTXwAO2FCp9k+kRQHcfHS9nEAc1gvwvzq47XQtMx1fgPIk6flZKifyGNFebLfp0vlIj3RLw8bCAvEtCb/V5Amy4DfADfNF21VdsxXVgqLZmsnyBivXRlA85YoiHaXupykKG99bttE8TQ1qICr8Tjr/RFtDMqkORC6MQQpM1XLyC51ryq5sQtKP5iso7g7+9WEhYwJVfKDAz7jvfXswa6/fTgqxqKfnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA2PR11MB4844.namprd11.prod.outlook.com (2603:10b6:806:f9::6)
 by PH3PPF4E874A00C.namprd11.prod.outlook.com (2603:10b6:518:1::d1e) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 06:01:35 +0000
Received: from SA2PR11MB4844.namprd11.prod.outlook.com
 ([fe80::61e5:7b38:b8a4:1abb]) by SA2PR11MB4844.namprd11.prod.outlook.com
 ([fe80::61e5:7b38:b8a4:1abb%7]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 06:01:35 +0000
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
	<patches@lists.linux.dev>, Lu Baolu <baolu.lu@linux.intel.com>
Subject: RE: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
Thread-Topic: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
Thread-Index: AQHdfLThHjZTsJyR4EO3e7zffgWnzrdK3QAQ
Date: Thu, 3 Dec 2026 06:01:35 +0000
Message-ID: <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-9-aneesh.kumar@kernel.org>
In-Reply-To: <20261125081121.379481-9-aneesh.kumar@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR11MB4844:EE_|PH3PPF4E874A00C:EE_
x-ms-office365-filtering-correlation-id: f5fb402a-9c59-4373-17b8-08df5102e342
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|6133799003|4143699003|18002099003|22082099003|56012099006|11063799006|10067099003|261102123227099003|261022075727099003|261021121427099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info: S5lq8LFJOcTIx7Gk25t9Q7oS1VQugLVveVXXDEpBvbw75OW8Rm7ObVcZlNduCFP8bfFsxybuJoSVKyA9IuJmy1AkWkjB1/pNSYca3arMrF3f2+76tPvHsHdjDaNIJRXDAc4b8alrRERNlj/J7P8dMi2hoxuD/iaUrLXp70plnARWAQFUlL69vQOaSiYySrZtzgylmQtDxgtM7xy72fOnI7e6WzKPMRCKo4d2oojso4viI1zZ7UcU5/uGuPl0kajxN/njaAhAui3qqrw0Tk/YOWGep6udHBel+mn9Taadlpz5xdxrf7o3OcyCv3xU2wWLOeqm9HZuBBQ9YEq1y11tVIs9LbmB37lASwrbYDGETI6ur7bCe+7oy8XCCyyNXcraRCZsMDtMc7TPa4ceVXTNVVcmF12fM1CDx0fQtMHSYEwTn70hBMPyiOrsnoUQfSYVYELGveWkuueAr8wKusEDfwAxZo7d4rgTeGBzKjnOKjdlVBwbwgrPj3VJlZrGF5eyXAV8/FZpCaNyzi+A5mZaS2aACUoCq9xbX77OhQ3Gf8UIVInCqLTd6yiYchx8mw5HXeXesvl5kdWXy7sK+Jw2MmV/hrq+kfnpIbsIm8FLiJTlHba+NJXtwYz8rv7LW6+thCjIVEbp9wTO5zk14ETdBwYiIcEU0cAYbWZWgh+y7WFYbBkEkhOe4wqsxT89SX+UMq6gx98VosPX9o6EQqkgDRuAdoFZTzhZHVOpiQcR7Mw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA2PR11MB4844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(6133799003)(4143699003)(18002099003)(22082099003)(56012099006)(11063799006)(10067099003)(261102123227099003)(261022075727099003)(261021121427099003)(261009223027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?rAQypgVkmcRuYG9f/0j1ododH2DMIKCA9uaj+pVEsQT2hFqV6AV+SXaVArBN?=
 =?us-ascii?Q?uxfxRu9Yar+cA/aLapWYC5DdC0js92YE/OucviOdviY8o4GerTZJWHijQfBF?=
 =?us-ascii?Q?sYsekV+hwGiufx5aZgPrYwDPI0ObaInELmlVs3js+975a47PCRsxXHC5PzR1?=
 =?us-ascii?Q?QY+mFw0RGZ5EIoiKSW2vi9XUOfn4vLoRnZvALJTJwYHmE31rzUJucVIHehzO?=
 =?us-ascii?Q?qWmvyxR6RSMfsnJ7Q7gjcNO0GFigqqmBkJsMv5qtjOsAihpH9KLjjbBSUU3v?=
 =?us-ascii?Q?1uPmnVa2E3DSSdAGqZdBjbVG41mesN8fKYd9Q2X6Ou/yYPa5eZOaRPoER43z?=
 =?us-ascii?Q?ate0QCDGCmpchb3sNEP+G00RCDs5hfBTJWHPNLrWrzsJfJ9UaYWrZFp2o7fQ?=
 =?us-ascii?Q?rFRBMHqWbJm0McT/8V2mpDMZDOY+RPuqYWW9KWOyPlnvMGdd3FWIxqyvUIdY?=
 =?us-ascii?Q?hcsBFb9sOpdulcxipBJyO6ezrcUp3AF9ErVGqIfY0pXVNpQfhcIrTXBcMSQ1?=
 =?us-ascii?Q?XsJWa7sagxCDB7CWa15MtxyNrzAdoH5/BIQTFNbW05na2rWpZksdcqm/OpPZ?=
 =?us-ascii?Q?rZGaYDtqD+HIM1uj8p5ThUjmLwCEjUxrSZjG8RpcX9yJC7l5SgV3Nx9OFLS0?=
 =?us-ascii?Q?1jduvUOxmBt3OQNBHj3h/J8+HyKIuxcTZnxvzDgGEp+/EFk3pMW+D93wlqr0?=
 =?us-ascii?Q?Xy7ZR5/DhzXvu409kBViL1p4qqbihn6M2cWn1+e84YjZIMHKZbrjUFjuchIU?=
 =?us-ascii?Q?TZfPR2ou0GuCNmFophIV6iUhZKQUd5C/9wLhLB0dVOgX+t013f+DhevGNVft?=
 =?us-ascii?Q?PPh3UsxMMvsehYQwZCtZNgxaPaEfoDPYwEwopEIKat3ddlvSEFk5h/aIFZ+p?=
 =?us-ascii?Q?MIEeKN00ZcnGw/UmmWLmpLxYbsPPI/NWhIusHks5Q7HulEbpg826B5K2AAd4?=
 =?us-ascii?Q?BiSV//DxOakNiMdqVTDBOvPktP8ei0X+Yrf68KoEwMZLTZyomOdrKMCEAaG5?=
 =?us-ascii?Q?7MnrDpr4nm1XgZ9V2dHDweBq+gzyr6v+EBDxPN7nmXywgKSJJIfpnx4zJnu+?=
 =?us-ascii?Q?u8Jzcw6cJQIE3J9tM1aEOEuhR52jl0fbqfW6lvO8LVfzVPqwrvCDDVgd4ONW?=
 =?us-ascii?Q?LD4/KjABvVQF7audsfJrYDWURAnl6eGyvvTf2nbNc1SlAEXUoOpL9+U3QWU4?=
 =?us-ascii?Q?8ipwCgKcXr9ZYzyQeY5rzf9Stf7cP1w5lw0t6uj9AMumYuPXHp46gqwmHu+3?=
 =?us-ascii?Q?BPWJFU4mOSDtt7j60Q6LXrNwhUEG28DOQg1MkANxgm9OLwxv42so3eRK0gNU?=
 =?us-ascii?Q?n6KRIwS4ln64FLQ62amM0G0/f1FgVb4n9YdiPlZTzopbMyUph/K8aUwVnuwS?=
 =?us-ascii?Q?6L6TELaTA1uFv4WW09LQk+pKVSlkpnLgAJ8umkOYbIi/WLV9F/p7MbLTFt5I?=
 =?us-ascii?Q?wquG34gjthwYgEmWvd0tKwTsz/UwGy5RiDU3EEn8pv28HEKdzB4XKvuhEGvZ?=
 =?us-ascii?Q?vh9BIPORblUc/B8cMXlSeXsfxWj9MFVwBxTaKsCUxfXun0uCHM/xgimnqc33?=
 =?us-ascii?Q?Wuyr94rzLcXIbw8/rnbLSIxVRV9SyEAdXXOan43O6lz6Ol3bwEI5QZvGpipa?=
 =?us-ascii?Q?e96sKpTfeTh91fwbmuHnoobkjkmDtPUriVFcu75t52fdVGd0CJvhzY4Ky5oQ?=
 =?us-ascii?Q?4LAuKImYWhqSVFbKaZDZ7NYxnIYRRIGwhd77Rb56Cm0FBs2SHeuKQJaQF2vR?=
 =?us-ascii?Q?B76fO/dZbQ=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: TMvKRbQhEmRXsLK2PtDnZAcbmrAL0cbDZUOUIo6IqzlABUgImmx8UWZT9vB5q/ifjhUWoMfAFMmSDRXcvxpezOSFyYjgT3UkUDByY3HWpYL9D6ksHMtuop0Pi84+h47//RLa7vHf/Bg/GAmnYrcJ5flTFYTOEag8B9viRghsJgDN3sIcdz4ms8FHi6Kwg0cYKadhza8OUgi3T3KFkhRKKjveiylBRHeQqwe7gG+8bOD38BpTLihClioR8kv3fZQLQWXYfPO2FXgKavH5SK4WEF5jvhHWAVXJnDecGqrjTCbrqf8dd79oWLsO8jA8/XCbUwYWCcEMKSETgQf+T0rxZA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR11MB4844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f5fb402a-9c59-4373-17b8-08df5102e342
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:01:35.3583
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +QaRihtFxE/j6RJMuBXPF/S8zz8FGiTqnGWZ3fKYm6BTeeEP+vWMP+8xL5T8HT5HCShXbYjgcVoOKOIVux2uVg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF4E874A00C
X-OriginatorOrg: intel.com

> From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> Sent: Wednesday, November 25, 2026 4:11 PM
>=20
> Add IOMMU_VDEVICE_OP to execute operations on a vDEVICE using
> separate
> request and response buffers. Each operation defines its request and
> response formats, with response capacity checked before changing device
> state.
>=20
> Look up the vDEVICE and check its supported_ops mask before dispatching
> an operation. Reject out-of-range operation numbers before testing the
> corresponding bit. Backends set the mask during vdevice_init().
>=20
> This patch defines no operations. The default dispatch returns
> -EOPNOTSUPP; later patches can add operations independently.
>=20

Given this is a tsm series, it'd be clearer to include related ops definiti=
on
(e.g. IOMMU_VDEVICE_OP_SET_TDISP_STATE) in this series instead of
leaving it to be dig out from your cca repo.=20
