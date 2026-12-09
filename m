Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796793680;
	b=ttnix36O5ig8fKGlykoQETVxcT1GWQglovOHv1cVNc9Yy2eoC3UaAa+aSrK10nIQieNW
	 TtChpIbzHxFVXLGxdVzWdz99UndRLFk4amUvM+Xv+iNQfhgEy8e6fmwuLHHmHYlqvqhWT
	 siNWTm+QcHY1K4AXbwLOrUTwSRegKHbUMmal3/17H1pi8Fqfqfjb+Tdv0W0I6A6OGaxBf
	 FYcSbdqsgnDkeWElJKJp0ZEqtRcrhYoVOZmXSjhNNo4lMbQ7hSe67DtfvJ839X6uNR5oG
	 5C+KVCONUjsVwl8nF1dDOFlmo89YaOy1nHj+L9itcg14/vXtG1vNLdMg7m0bg9DXAWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793680;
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
	bh=9gqVTfcKtjdLlU8OPEqpcp809BG7rGMn7eJxIi7PQIc=;
	b=yp7yAGybI7iyyMtjPmAD285wSleMrsmEZxGg4w8DDae075ty5bLbLjkvijkoS4HZbas0
	 zCCbTferlBNcs3jYk9AD3uizsec1Beqpt40sVXNXl8OfVoDPuD0bNsUUwTVTNiRTAxvrU
	 E/SjLgioQSfjwDC22/DD/LVwjqyI+Ruf6aUSXtZbw7V3F/sUpwjWSFBrgN07NmGx+8kPb
	 Pk3MUdpRbPOzp5nXhrlJDo/n+ClAn7Zlwo3Sm56VchEysrk1vyvaGhLYaadsam/kwCJzz
	 cIaGUG3HWLV30RKoScf3dD9gOkw/rUWP6EIHBgqL7fj8XO3OturtKRMRHuYK/NTHcKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jXx9UtpJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE1C606A320;
	Wed,  9 Dec 2026 05:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE1C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jXx9UtpJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796793680; x=1828329680;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=9gqVTfcKtjdLlU8OPEqpcp809BG7rGMn7eJxIi7PQIc=;
  b=jXx9UtpJ8MyI754UoTfw75L6B3HztiCdHD6zMQ1dp0vpHVVlZ1sEg4bA
   gMusjHOmpi4e0ocivl0rXfM9tBPDwqWrwocT8VBTIKJgoASjK4k+KRvL0
   IMiMe4Lf97hWleDP+cbq/ad4OOzZarnN2fOHttZC1j7KuKYndCYE1kaVA
   WF28Ub2T5vwgrkmeIjO5Vrpz4CNWXDRhaocJVUcIiRC27WFR9p1f4bUPs
   qCm+zK44T7P8URdZY568A2cnDvdqEigJ169Z6HqxU9PT6gmo4ajvYD8vj
   1OSNH6IXauTbcQ6N1Fl/yXQHGNBW6iddhBqKG4DwQd4s4SZjDDHr8dN0A
   g==;
X-CSE-ConnectionGUID: f22VQCLyR5Gx19MT+Rd0NQ==
X-CSE-MsgGUID: bILo81I1SQab0rsK1FtI1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5654294"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5654294"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:21:19 -0800
X-CSE-ConnectionGUID: dhG50AwwTOWddHLGKcuEmw==
X-CSE-MsgGUID: fp3XG5O+Sd61VJA9QwpwHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15292030"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:21:17 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 21:21:16 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 21:21:16 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.35) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 21:21:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jmk+goPyFTQqnFcZPmUk2cIJCuylyxj3Vzdih1KHUb0BWJMDss+6qKYwAxXOt/F80D6G+6KMxMCEkPicBeZVdYy125n2g21Ip6HsmeVf9e2EB+1A2yJtzQkHniL9VPSc+OXU7GxRps+sGhks5sKvNWysyK+nhBNARhaKX7dCcfIrhn1eFjzBgOYk6smEgYDpKMjF2ryq29De9HjdhSMIX8Vblih7EITl5B484mFFMtqy9J5LZnIpeyQTz9jHcKT8NttrSqRui85KX4bQuBtbsTFQuOBkBhjnH61eg0Hnb7ktR38ZeQ8+PWZLHx35jbkIv+FpUAk344E2XsFzCJD+fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9gqVTfcKtjdLlU8OPEqpcp809BG7rGMn7eJxIi7PQIc=;
 b=bK0C5t6POyYWYNMdX9wIJECX9YByjzsUGz9zDtXn1u3k6h0WQ+MARjFWQLJWRMGyu2l9HJh1I6ZPRt+BoDLswyLb+BCFgPiffrA5mk2WC6apUdnm7w0XV1WW8w2LqUGA+8L6yTVkw92GcOpMYWDleXRlI5ox/oiiLv5ZzKqoBw5/p0/qKspM94SBLXqUJp1rD+8l1V0Kej8gyu33v3OBxFz5Lp7ddYcslddyGPUu0seXOueCPWOoe8p+1nb2S7Ckedo6c94bAijLxk7ilOeDYYS+ccUlKS44/4PYe9rs3QJQaAzE8n7bHlMPaGco9lpPimYjDHSXy6SeURWnOFUTaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by DS7PR11MB6064.namprd11.prod.outlook.com (2603:10b6:8:77::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 05:21:12 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Wed, 9 Dec 2026
 05:21:12 +0000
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
Thread-Index: AQHdfLThHjZTsJyR4EO3e7zffgWnzrdK3QAQgAAm8ICAAAH2IIAAf7qAgAC1RDCAAP+TAIAD6vdQgAFBSICAAdbjEA==
Date: Wed, 9 Dec 2026 05:21:12 +0000
Message-ID: <CO1PR11MB483522F605052D97829C26E98C552@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203160113.GF1074888@ziepe.ca>
 <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204180444.GK1074888@ziepe.ca>
 <CO1PR11MB4835DF264E9146331CC14A738C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261208010423.GS1074888@ziepe.ca>
In-Reply-To: <20261208010423.GS1074888@ziepe.ca>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|DS7PR11MB6064:EE_
x-ms-office365-filtering-correlation-id: b02734f2-bc28-4ca6-d58a-08df55b43d9f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|4143699003|11063799006|5023799004|6133799003|261021121427099003|3023799007|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022115727099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info: cTapMWucDkiI+sakqxtqiTxUCnCUuRURTTBeiJ6t1zgWHfq+WEdaBZDJpzBw7fSUykhqM/0gtnb4WWDaSrIEPxk5MFVfwlsIvHN/2rlscj/SwGaP5RG0NSFkVXcbY8QvU9wet1atmLpog7OeoJcfJm714dmPp16P8gym1IP0CPQyYVJn2o4f4kVz6ObwkLzQvw3VXrWky8pSa/wUkdfWAEktjMREssaZ6vjGj78zhEefXpdOmAg2Fj70o2lSnOhoZF27jWRK9K8J+PQiioNW4O73l25gpIvqrBeQb8rZelbfyisgtWaK14zz9dDQd8ICvPRX0bUJjxloM+KydiD99dLzRFo4w4u/UnxcwKu0gb8O9Z/4eVKEt0NBGMTcCHOJdRRSQCEhpEur0D9tGIJnoHTrWwHniCR9bLTRlutlHG6TDCy3F5ZyzqSnAUgvSuxDTbX/poPit6+eKgcQo54nbxKM5enCnX4VQxmu3+sc9FWJvV8kDk4D4/ker+IfOe/fL50z3vRA+GAzlVBQXiy3QRCmleF/3wVbIZb/7DJo3SZ1r2ys6glS0p8RCVzIEmHQIHHAdZkomM+hrJkvCv62vQJSt2jlmSyszQpVGvmXEDR7q3noi4kPeDDSUXsTqvisMSN8A3+zYXt6pWSUcrFC8NqnlWoACPy3kFI0bw4mmpPLrFRK/UAEpJ+6ZXhTPS4FbRJNm5kpJ45fQecJoQZF1jdOD67BSjqYgjnnAkxZVMQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(5023799004)(6133799003)(261021121427099003)(3023799007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022115727099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?SyAgcg/8TzqG2ZGEQb1MDLHD6htCirM50EP2XAHLAUcxY6WZh2vw9reXpKr9?=
 =?us-ascii?Q?581kS/h+G1GgMuFOB/nqzwVIjr200wvAxdyo+qvIE1TpezTO7u8HrQ0s2zAu?=
 =?us-ascii?Q?hMTI0ZAcF2IesCTBYQ7tF0lLDjjffpFNHMuESmTfP7Lc5K8Ej3CLR5aFuNg0?=
 =?us-ascii?Q?QnMVA97FPZYmnoGu4ul1+uqYvLo7KaU3ALYdiAnjjhxVJtK+E3QdZ4WsRZpl?=
 =?us-ascii?Q?Imn8H8xyE2eTT73AB5dA2nKq62cWiU0/73qqP/GepjiJJ+A3L0OI9yyWf/eV?=
 =?us-ascii?Q?2iirPfaePd9P9lUfNjwzgiPuw5yMq7eVu4viEu3iawm1gpkFzd/Sj/aUOJAp?=
 =?us-ascii?Q?eUvUSZovw4LX33Fkd7k3owH7S3JQXypFeQEftZFkeri0w7qE4c2N4NFeNF8R?=
 =?us-ascii?Q?CmVuVzx/j9X4tVLNt8Oc9AJj3mlJ3MxaQuoJi1D+07MUDx0WyLJ2JGAJIBY+?=
 =?us-ascii?Q?iNV4JsMgGszw36zpsFpmnMu/JVwl4+NAA6hKcDEoabQPO4XZnnwLNnkTC7fn?=
 =?us-ascii?Q?WyQGuPfBk3BPQfXCzpq4er70bsmiFz8AX1vmhWllFRkcK7HSoZuqgLBYo9dB?=
 =?us-ascii?Q?dN39I+SJYjb3RK6nz8oQnsZ2v4KgUr38IYIW24TzbcodXlRkuoiunE87fs+P?=
 =?us-ascii?Q?QHh77HOdAnXM/G4q2QnxNfOSg43Mt6HzfsuxNUQngibIGFtFK3XDyp1EZOX9?=
 =?us-ascii?Q?QtJW1K1lHz0tb3jsu2HXxYDnrd24OuW71x7tL3KUne6r5C6zlS1qwE/mEvzL?=
 =?us-ascii?Q?Bu8BXMZla8o3+CXcOGuSsG+l94pquxL+HhzJLoO4+Wn4bxpi4g6RShwDN7fo?=
 =?us-ascii?Q?5bRcMCbn5sKC5MeVkJZtfIpQnmF9lfpuhEsT5zDRJS+6Uvrz0U8sPi1NaTdY?=
 =?us-ascii?Q?jgfsO6XuUw/SV7wdeVW9G4mI7lr3ONSM3zUewU6twOLNsucPBWbpfejh8+e7?=
 =?us-ascii?Q?M6JNsV5+OyHzM/q/Jhk68OaFuGrn9ue7BFkCReZ3WbUFWGMk7QOIaWlOBf44?=
 =?us-ascii?Q?7X4eSRz1TPMvq72sIJ6qjQ5UpLY6aoLloG/MFmHaJJ/uMA16bAkb+Z5fiXpx?=
 =?us-ascii?Q?HN+WulZ5xnL9g8bGWGxQehHruLCR/UwoN4OTbu+B5aeUuy8fkStvbfIxvk+a?=
 =?us-ascii?Q?CQN8uqdogN7ZBaxNMeRyMMezUUDOljK8ZHc0/nf1/76x7BdmXXK9wIOIGqhV?=
 =?us-ascii?Q?iyavTGXTPXzOmsCWL8d+ffE9E5KmlJcbKLi++wBF4KdkDeKUKUEBzT+pdrlJ?=
 =?us-ascii?Q?LGY81fmIi6K1vEsZUUx4HAQnWZ8HdhlqL+xeQeGOuPRmdwg8K0Kjzi1DmBno?=
 =?us-ascii?Q?y4da2m46EISNF+3trJ+mqs88uJgHi91eVo3nqlv7Jk7qNW3zgJ92YczIPWLj?=
 =?us-ascii?Q?Q5QR2W0Cg5287e8hD4wzMee9IY85TMAsC4eSY0ANbyJ/l7X3HKhsoCGzTVzE?=
 =?us-ascii?Q?EKFhbxegUSaTQb49BR93X6bRdUpfVDDmPLwREr0kNUqQtCI/3HwxbD5KXOd8?=
 =?us-ascii?Q?UePyaKmR+qEoDQdbHBMmEnL5tklnyq0eQppXTvDV6AYG3E78TXgzRl4pNOZr?=
 =?us-ascii?Q?SySmKzneVX61pChr8s+ZWzoH9zGUWVAgsBkZ6eGpZT8va+V221l3EaQktnWZ?=
 =?us-ascii?Q?J2mQWg9vAmrRVDYJynbIN6LHndc8zN76CjLbHAcrmwMtTIBpoAnPCFhEWveb?=
 =?us-ascii?Q?wYjMav985RhupjNqqs8vUS8avP4xSve8QsfnJ1X/JbUmjJnaBACQAnEVw33G?=
 =?us-ascii?Q?sxakwkLQnA=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: iJVtSGQ+5sICtt2thZ/5yaRqlAQcVG0I9sBLayBWn9FC5h7xzufluzzKL7UCJw/hMlxLFdJaJt8mIMGSmal7CLOTOzdqdRQcNP1FE5rWuYmiU7si33VapXbY5U+mXxgqWKz7WkzKfRXfyHXI1zGCyY6nOZxVNlZaFKzFffP3jNoQ+Eu8qB2AaQ+EIonyGUZN1k4PipZb6ffO6KYQ7qiqosELQH9zNIlgvN2Gvgm7Wwrs7Y2HMn0AOvsChtLQ/JkD1n5TDWzGu0zce9ZEqJaI/qRuWEsjsFQcI5EZnLkObUFOkoEVx+/1wN5NNa4eTdiqz9YqV8srJWDsGyJkmy21lQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b02734f2-bc28-4ca6-d58a-08df55b43d9f
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 05:21:12.6153
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: h1O9O4w5GaOeA/prYHdYW8vu6YLLGsNoSFIqgxgAVjx6tZau2UjLG5zbOiQ9lG8N61Ecw8SD9x3iLCEmbdQGZw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6064
X-OriginatorOrg: intel.com

> From: Jason Gunthorpe <jgg@ziepe.ca>
> Sent: Tuesday, December 8, 2026 9:04 AM
>=20
> On Mon, Dec 07, 2026 at 07:03:41AM +0000, Tian, Kevin wrote:
> > > From: Jason Gunthorpe <jgg@ziepe.ca>
> > > Sent: Saturday, December 5, 2026 2:05 AM
> > >
> > > On Fri, Dec 04, 2026 at 03:24:55AM +0000, Tian, Kevin wrote:
> > >
> > > > I didn't follow the attestation part closely, so may need more
> background
> > > > to better understand the open here. I vaguely remember you gave an
> idea
> > > > about returning a ctlv fd in vdev creation, but not sure whether yo=
u
> already
> > > > covered all your thoughts there.
> > >
> > > Yeah, that's a bit separate
> > >
> > > But you can imagine the system as a tunnel,
> > >  1) The host gets an attestation FD it reports SPDM information and
> > >     the host accepts it
> > >  2) The VMM gets an attestation FD and it gives the same SPDM
> > >     information and maybe a bit more, scoped to the VDEVICE, not the
> > >     physical device. So collection actions on this FD (only) cause
> > >     guest visible changes.
> >
> > so this is expected to be collected only when the vdevice is unlocked?
>=20
> I don't think it matters, guest can do collections whenever it likes
> after it starts.
>=20
> > >  3) The guest guest an attestaion FD, and it shows the same
> > >     information as #1, in the same way
> >
> > I guess the info is closer to #2 instead of #1, as the guest must know
> > vdevice-scoped info e.g. the tdi report while #1 is purely spdm...
>=20
> Yes, the TDI report would also be present.  In theory the host could
> see the tdi report too, just nobody will implement that and it seems
> useless. The extra things on the #2 FD should not be presented to
> guest userspace, which is why I pointed to #1.

I need more study on this part.

>=20
> > > The attestation FD is reflecting standards based stuff, so it turns
> > > out all the vendors have or can align to it, in all three
> > > presentations.
> > >
> > > Then there are four attestation ops:
> > >               Physical                  Guest
> > >  prepare      VERSION .. GET_DIGESTS    TDISP LOCKED
> > >  start        KEY_EXCHANGE .. FINISH    no change
> >
> > 'no change' implies  no-op?
>=20
> yes
>=20
> > >  get evidence GET_MEASUREMENTS          GET_MEASUREMENTS
> > >      	      				TDISP INTERFACE_REPORT
> > >  accept       Load IDE Keys             TDISP RUN
> > >
> > > and the device trust sequence:
> > >  trust=3Dfull
> > >  bind         pIOMMU to DMA             DMA_ENABLE
> > >                                         vIOMMU to DMA
> >
> > why is DMA_ENABLE not required on physical when transiting trust
> > from none to full?
>=20
> There is no such thing as DMA_ENABLE on physical. DMA_ENABLE is the
> command to the secure monitor to permit T=3D1 DMA.
>=20
> physical uses the pIOMMU driver to enforce this.

In the end the secure firmware still uses pIOMMU to permit T=3D1 DMA,
but I see your point on this.

>=20
> > btw how does mmio accept fit in above sequence? I can't tell
> > whether it's relevant to attestation/trust or free to be done at
> > any proper point in tsm driver.
>=20
> I don't know we had that settled, Ankit had some sketches.. AT some
> point along this path we have to validate that the guest understanding
> of the device matches the trusted understanding and check the
> interface report.
>=20
> That can be done wherever it is convenient after we do accept.

make sense.

>=20
> > > I don't know how the VMM will relay the TDISP locked/run ops right
> > > now, but the guest/host side seems to be working out.
> >
> > seems relay is all via vendor specific protocol right now, though a new
> > discussion just arose on whether to standardize it in another thread.
>=20
> Yeah, but it seems like AMD has a "forward encrypted RPC" as their
> primary protocol, so it is different..
>=20
> > > This is also convient because the session binding from LOCKED -> RUN,
> > > that proves nothing unlocked it, is contained entirely with a single
> > > FD under a single cookie, which seems much more robust than what we
> > > had with sysfs..
> > >
> >
> > btw there is one open (not sure whether it's discussed somewhere). Do
> you
> > expect this LOCKED state recorded in struct pci_dev so other drivers (p=
ci
> core,
> > vfio-pci, etc.) can block certain operations which may change the locke=
d
> > device state as defined by tdisp while a device is LOCKED.
>=20
> I was not expecting to have to do this? If guest userspace does it
> wrong they get to be sad.. The driver trust level is the tool to keep
> the device isolated.
>=20
> I know the host has to do things like revoke the MMIO, but what else?
>=20
> If the host is buggy and plonks something then falls out of LOCKED/RUN
> then host is buggy.. AFAIK nothing happens autonomously so the VMM
> would have done it?
>=20

oh this is about the host side. I wonder whether host pci core etc. should
be aware of the LOCKED state to prevent inadvertent (not buggy) changes
to any locked state as such attempt will move the device to ERROR. there
are so many locked PCI config fields which may be touched in various
places. I'm not sure it's reliable to rely on the admin to remember not
doing any operation involving those paths. Having the core to reject
such attempts would be more failsafe.
