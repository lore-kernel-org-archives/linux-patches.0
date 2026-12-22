Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797920122;
	b=fj4EtzkWf/1VEi9aqXDbZ6/Vb90p9624w/5hwrD8wolc4064jZEFWmfsMaxaoAOe4jIJ
	 zV4UO9Caynp/6cGd/UONBEmGWVfEjUXl6iqeXt4E1mFUzkp3AsjqY+U4piKzQ0/cyRBS3
	 e+DTilLTu1ptAg0L4aESnvRUEhd3GP6OzE+5W5XdeiHafM7rBeOx5iMyfYDx5EIJx1/fQ
	 RUDcWAVWGuk57iT63gaNj3j9XxIDnvz6uCL1YMtS1GnYU5GTgwmGJx0QsDlOmCmj83nJv
	 gg3wFb9aCU4jEadSmZbM7OAPGPEulzk7Kuo0EtghIJHFQ51ePVij1TBZ4wT44nE0tDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920122;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=LG2hFPT86a8xNKi953jk3Fpdk5AsUCoe5nbRaOhhQ8E=;
	b=e44SuQLSMUVLL6sAs+bk4FBhTT5PRDGbWrmfLY3Aaw61ihlt+7oTepUa0g2Rf+LRItNl
	 OeQrNadrplZNYGYGOf7P25SrSkkp4utaRBu8457Sq2umvqIV8BXweGoOsG2fljqyOFvrY
	 czB7WXf5v3PYAapF7rQgV4uzekArOUUVeLUd+OKvIqZRbGgvHgReza7vdmnVXpg9equ1C
	 fruMwsPJjIMDy/rJFr8ttao06JyKsdoSQLwbE9lp2kJcRW7o0vKSUD43qAzO/OMIe8/yz
	 Gg5hDlCBQmy+uMzhC7549x3L7ZBmhYPNvR6OyNvaODxpoDbV/kjfbAyirSxQLzbNWwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RZzI0aJu;
	arc=fail smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBAD0606A333;
	Tue, 22 Dec 2026 06:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBAD0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RZzI0aJu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797920123; x=1829456123;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=LG2hFPT86a8xNKi953jk3Fpdk5AsUCoe5nbRaOhhQ8E=;
  b=RZzI0aJuC2Vm7uUsVwBkWmIwiZcMAX6yEKtbFu4u2wJXhrIMfSgEZZnt
   hsi1zSNGUhi+HOkXaPW8X2yTzhdQ4gB8oVmvhlby+uiuDzJMAjDjXA3kf
   h80Io5Ie/3wlqQ4KKYmc+5IAsVBs7E/nBsBTQL6r+fjz1bXE2nfbKRcEc
   D9uKZON7FaLx3jphwRLUOe8zKSolMjlPQY3cyC8NhgcX5craWn4cCHccb
   vvX9gezm/YnhF0Q8zP+8kttGy+CHJAqphCVNaVV8CAIT2/WX/gJ1Bq9VO
   pZSTj7O1m1r092JBRbNDIYgAaz2wsT2LI5b8dyCNWP2NYbVXGCzVapRyk
   A==;
X-CSE-ConnectionGUID: p6w2JGlPS7qsZ7I3Aoq63Q==
X-CSE-MsgGUID: rDDBDTSiTAmnIEoIt8JyMw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6882896"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6882896"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 22:15:19 -0800
X-CSE-ConnectionGUID: FjCXMlzgRmmW0DQew7u2BA==
X-CSE-MsgGUID: 8/BUgCluT7u8ENU5gIEhJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19003916"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 22:15:15 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:15:15 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 22:15:15 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.26)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:15:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RhhaJVT5T2B7090y83pFaQ3b6QEPCQcpVqVYc/p3pdB4OyV+I90MjtqiVGCPQmrMA1k6Yd9F98WZR+R3X90+WrhGwPb4Mlo2gb4dlTN0hnXWee5kXuuVAYLm7ZLSz2y8SWRduQRHtDf1900ALw9QubJLvfV5C7FIJr23UpmjMCVAAU1puYduzKUGTP3+bknYj4x8J3c4Nou7E6T7/WAjiToppTxrHcR917/mqJzHMnAnOLSdQ0rJJ9PhwcgQjiiBE/hU473kbAMa+ML7AsLUdJ1KDWt000IPIr3sG+Y+2qFzn+2jtUrrpqwIrBq+vv2+lEJHLmiCK1SQNoHwrvA/xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LG2hFPT86a8xNKi953jk3Fpdk5AsUCoe5nbRaOhhQ8E=;
 b=wHeGreUl4FhmJUBh4S2/nfQviXyBbkY+UNFuNV5uehDoWjijoQxYogBQp0wFIYEz4X9q4jxK8tujoSKURD6WFSz7/N1wntP7RVH7Xz17qKHV7uDtQ/OmU16Gf0aYihLe1EWc4+kUjTEOxdvlRPd6CU54047FL7hIeukhQsw076Ez35DsUd+v53S9Z7dSZ8l3EbscdqP1UDrS/SgwyzFHbebJb4OFLEuAoNztsyIiqVvE0s6IQbfTDykErJIZ8X0fQW5+uw/OoUgb5I8HUbihj/3g4G6DpNQkP/SNNDwpxKGZrlK92g8nXqwq9NrJjM80VPanhoGpbfTujz/67bvdrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA0PR11MB8302.namprd11.prod.outlook.com (2603:10b6:208:482::10)
 by SN4PR11MB9967.namprd11.prod.outlook.com (2603:10b6:806:4fe::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Tue, 22 Dec
 2026 06:15:04 +0000
Received: from IA0PR11MB8302.namprd11.prod.outlook.com
 ([fe80::26a4:25ce:2ec1:26fd]) by IA0PR11MB8302.namprd11.prod.outlook.com
 ([fe80::26a4:25ce:2ec1:26fd%3]) with mapi id 15.21.0731.005; Tue, 22 Dec 2026
 06:15:04 +0000
From: "Reshetova, Elena" <elena.reshetova@intel.com>
To: Jason Gunthorpe <jgg@nvidia.com>, Alexey Kardashevskiy <aik@amd.com>
CC: "Hansen, Dave" <dave.hansen@intel.com>, Borislav Petkov <bp@alien8.de>,
	Aneesh Kumar K.V <aneesh.kumar@kernel.org>, Catalin Marinas
	<catalin.marinas@arm.com>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, Andrew Morton <akpm@linux-foundation.org>,
	=?utf-8?B?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, Joerg Roedel
	<joro@8bytes.org>, Marc Zyngier <maz@kernel.org>, Marek Szyprowski
	<m.szyprowski@samsung.com>, Robin Murphy <robin.murphy@arm.com>, Steven Price
	<steven.price@arm.com>, Sumit Semwal <sumit.semwal@linaro.org>, "Suzuki K
 Poulose" <suzuki.poulose@arm.com>, Will Deacon <will@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>, Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>, Christian Borntraeger
	<borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, Dave Hansen
	<dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>, "Edgecombe,
 Rick P" <rick.p.edgecombe@intel.com>, Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, "Haiyang
 Zhang" <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, "Cui, Dexuan"
	<decui@microsoft.com>, Andy Lutomirski <luto@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>, Alexander Gordeev <agordeev@linux.ibm.com>, "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
	"x86@kernel.org" <x86@kernel.org>, "dri-devel@lists.freedesktop.org"
	<dri-devel@lists.freedesktop.org>, "iommu@lists.linux.dev"
	<iommu@lists.linux.dev>, "linaro-mm-sig@lists.linaro.org"
	<linaro-mm-sig@lists.linaro.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-media@vger.kernel.org"
	<linux-media@vger.kernel.org>, "linux-mm@kvack.org" <linux-mm@kvack.org>,
	"kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>, "patches@lists.linux.dev"
	<patches@lists.linux.dev>
Subject: RE: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Thread-Topic: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Thread-Index: AQHdjSAG90KZJYtJAEOjSWU/vXDvf7dfQXKAgAAVEYCAAS/LAIAAy48AgAW8lgCAAJQnAIAA+TgQ
Date: Tue, 22 Dec 2026 06:15:03 +0000
Message-ID: <IA0PR11MB83027546D22CB22D699D4710E758A@IA0PR11MB8302.namprd11.prod.outlook.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
 <bb45d726-52d9-47c9-ac91-9083bd88bdfe@amd.com>
 <20261221151744.GD130723@nvidia.com>
In-Reply-To: <20261221151744.GD130723@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA0PR11MB8302:EE_|SN4PR11MB9967:EE_
x-ms-office365-filtering-correlation-id: 06d79f5f-772d-443b-8650-08df5ff2eafd
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|38070700021|10067099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|261022075727099003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: qTVBOPlAoHRF/Bztv6SxwAWFyrhNMH+HB+iCJjdLYLFEkMaHl1iN2NoDkWVfCYTMwzaaC3dz7P8e+Pyrwcq6ZzQvtgd2a5XowWyfteZsg6M95jbb1uYkcZZyXhXSqnsV7ujtwyGw/clNL8fZaCiZCopt6M1s6x7HvjXHGcrWdC2979CS/BmyG+2DrWI20kSeTEcz8yY2uGft5Q6OGpT7clOxr9IHyGI/iHn+OzFoOHMVP77QrpeOxrSTSK1vbvFmmKJ+FdG56RGWBZnBqjis19RX1wDLKCC9kR4E+bvO36vfz+16f+E2JN5SFpxwzb8lNoeC+VCuvrECyILj/CYqdZfoRQDryoTetKpJL0F/K93H9m2dfr9Wo3yww/c2iWHy/GwaN5BauL/P8kmSkgpMYp6LS8rzIRrdjbpiv0st3ViwNSiowFwt52hGzpkgME79rKSrfyqrmkdJsj+7eHHiqQ4g0Tirqc4WFXKs6blkmR9vGpjg9j7HaNq7Oe9VKC5QHtskTBlp0u9EZZdaS0E0q+9WUBh77znQ5QCDOIZpAYD4JsAUZgcyJ1ofz5QNy7TFLxYP2MatmodVi31x7dpbus2byB+SNIlqf6t1NgodzG272Vij8DWc1ff4K9nh4s+IGJWihyRhYZiari0OI2Ym7XjTe0fPT/msltL22EtxyCLU5Sed3JkZiMdf79gPcMCAMGerXa9f/SWaJY8mA/OFYqol8IGP5QrZdhe00XDq6js=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8302.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(261022075727099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eGlnNmp1RFdFajVKN2ZUMkVEclZxR1NUZmdidVBxRkxmVEJ6MEljaCt1b2dj?=
 =?utf-8?B?R2FrNVBnRlZEeFlwZzB4RGV4Z1Z6N3VsNnJNMlo4ZTQxZ0p4c3FEQmxzRTRV?=
 =?utf-8?B?dHo4b2Q1aFArMU5kdFVXZTFwTVhyb0I4NjBqMGlwZXBhU1VWRUtnRjVzMlE5?=
 =?utf-8?B?U1VFWXZoc0lmdGRXOTBQMEhDcFI4K3NqMGZlQ3ZDamZ1R0F4RGJPMzdhT2JH?=
 =?utf-8?B?YkJhOGN6eEVMTlpjWmFucU93ZjI5UmpHa2J6VFhyblRicSsxKzVLanBiVXhL?=
 =?utf-8?B?bFRBUGEyL1hWcXc0dVNMUU44cnVSYndkQUR3b3c1TE1HNzNCc1c1YS9tN0hE?=
 =?utf-8?B?eHNsMjd2VDJ6bHV3eURKeHlDLzJBcFhzcGxaQldjeE1ZU1dMTFdiSTJWNW5W?=
 =?utf-8?B?aWdHYnlmN05pWW9QajFRZ1piY3VFelNIdFpxR1hId21oQVRYSENnczZoZWp0?=
 =?utf-8?B?U24zNllxUThxVW9EdW9HMXNiRFRYa3l2WEEzbjJRUys1L1ExcitoV09VVWp6?=
 =?utf-8?B?TzUvcDg5VjN2OHNHZHg0Vlp2T24vQTdqbXU0bjdFY1JvalZsYThxRHU4aXFm?=
 =?utf-8?B?QmVWcy8vWEJlbEs4SVJsM1AxbzNGS1l3dHZ1S2Yyalg1OC9KZktmNjJoSy9q?=
 =?utf-8?B?RGV2aHdaQWJBbUVuT05WSVJOMnVMVk9vUUpuSEluamRZdjIvOGd1dXdqNTdS?=
 =?utf-8?B?RVdYdm9TenZvYmhNOHBubDQ5RytuUk94NHdpUHl4ZllMU2JzZTZmL2lLV1Ar?=
 =?utf-8?B?eUtLcnlPaFQxZjZpUG5oZTdRdkN2S1J6UHYrc3kxOHdIRFRDTDVIRjJZVGNu?=
 =?utf-8?B?SEdkK0tzMlJPSzVvalZodTN3MEs5QS9sQVZtUldEejZJU3I1TURtc1hTT0pM?=
 =?utf-8?B?alptUHhNdENKRGRHZGZudDRiNmJxYVZPRHJJaHZGQmQ1RzRGdGRnU1VYQUgz?=
 =?utf-8?B?cFFiUFRiMW4rMEdod25JV213RFJsOW5Tang2cmg5Q0VpeEhWRmV5dzBYTmls?=
 =?utf-8?B?U0sreHZjRnpIVXFhbVdIUEJkSHdINVdiRFFRQXVzNElldTBGYkd0RWtEeHVN?=
 =?utf-8?B?TWw4U0NIaTZsbjFHbmVBcUdpUCtWM1BGNlJFUkFwS0g1MExzVWV6UjlDY1BI?=
 =?utf-8?B?ZzNkb1hxRC9VZUVxWW51dzJFemdaZE4yakh3cmlTa2g5UXpqY01qTkJNQmI0?=
 =?utf-8?B?MU9LQ0VhMlNSNk94RVkyU2tXVk1aWmRrbXkvQkpWM0MvRU5nWHJBVkNzanIy?=
 =?utf-8?B?U21aNEFlaXZiOUw4cUFDa0pDTXU0cGxMSmdSVkt3QkRkUVo0ZW1yMDUrNEtt?=
 =?utf-8?B?ODdmUmFJdlc4RjVEd1FUanhHSE9qd25XWEF6bkJacVUrOWw0TmFqT2wvdnNZ?=
 =?utf-8?B?OStVM3BMQ01Jd2JjL01pSVFYK3hvKzNYU3hOK3RFcWRwMVl1M1QvV3ZkYXE1?=
 =?utf-8?B?V1FCRnVCL3JHYVh4aVNVSUludy93eWhDTFRKeFR4V3pvTjZkZ3V1b09XYngv?=
 =?utf-8?B?bjRlOGNlekRzNW5FWEdYNitSekRmazdmZFppNXdxRWx2WW54SU1nb3NiMlpa?=
 =?utf-8?B?VFVBTnIyM1N6eGp6QTZia2ZlVU82THVpSmdyc0swUmFBY3NxUnV0MHkwa0ZX?=
 =?utf-8?B?cThtZ082WHY2NTZkakw2eE9Ddy9uRXB4bVlqa3pQOGw5dmhUUnl6SXZsQnpQ?=
 =?utf-8?B?TU96UHRJcThjcCtycTNMazV1WXRDS2ozMTNIWGdxQnVOcXBCWFNRSDRNQzFY?=
 =?utf-8?B?Q0VvVXdYa0Z0RkthaHE0N3VLcVF4TXFkbUNCZzR6QXJqSzdlTFNodjNQYlgr?=
 =?utf-8?B?Skl1bnJjZXVvSmMzTk1FbG1vOG9HcDVBa0tlcG5IUGpUZDc1cTdOWnpVeXY3?=
 =?utf-8?B?TTNvSGhkZ2FlZExIVFllV2h1aExWT01xUUppalpHck1IelE2bHdBOHVTS3l1?=
 =?utf-8?B?anorbHRqMXpUcGlCMmEyM0lqWXBwbEZCMSs4L3I2ZktWYkJCVGk2TThaYS9P?=
 =?utf-8?B?TUFWTlVqbEo0cWNEbVBjUGwwb3ZEbW5hbkJQaUpXNktYeGwrTzFrbDJuMlBB?=
 =?utf-8?B?cmhlZ08zVVQ5Um5TaXJ2ck91Q3VYak1lWDlVYVZFMjRjSmxTOHNIQy94M09k?=
 =?utf-8?B?VmpaM1pnaDRPQ09aVXd5WGdCcVM1UHBwanFxMVZ4Tno4b3k4TklwdVIyM0Mz?=
 =?utf-8?B?YlVzUkhJU3cxL3NBazdGNFBscG9XMjg5UEx2QjJxbElkbnIrK3ZPQXNsUEhZ?=
 =?utf-8?B?bEpyamdwcThkT2xBc2hmUFRrdU9MdnBWMnpTRitvZEFmcjB4YnhwNXoxaEhM?=
 =?utf-8?B?cHFCUjRFVjNjM0lab0doL0N2dStrVWgzK05zTTBES0NPUXE3MDlQMVozWmxS?=
 =?utf-8?Q?iA+PeKU64NjoFHnbNZ8SiAIg2VmmMUYQhPMarvl68xaO5?=
x-ms-exchange-antispam-messagedata-1: wkbFGEngv88IDw==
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
X-Exchange-RoutingPolicyChecked: WCerIVwEPtrj8GhOJhIuWelDgYWo51PBlzvkrZ+7YwAlx4nEUTXNPGC2mAPCnBZ3UafYEvyBf0KrYg4Vvhz7fX9eQ/cr5F7lT8ZDrsfTcwIRMzpWNZMGDKYiuOIPdOBWy+msCnEQwRM70+2VyORPNLCnr4vQhpIoCbNdQrG97wbzPRA9gbeYXlaWxvn8e59dGfSLUWe8o64QljmtNfs2mN5LDq5GCebxzBpYVuikHbWlEGzI97GQzJLybd9OcpF+fJpV15uhNbeP6oqgfYUvKRaPrOQ4u79PvKPmAAXD/hfPncQSaCHwbKv8H321Qd7SDTiSGUfA+drBFu5Q6UfrDA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8302.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 06d79f5f-772d-443b-8650-08df5ff2eafd
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 06:15:03.8886
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SuH5b5QYkWqJ/sE1uu+OykPvk7FiTjulT+7d2HqLHn9+/qjXJhpa8Kdrlvy/NJJncYFclytwSMKMuHT2/+7oEoeHyon9lV2EC2x5u884soI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR11MB9967
X-OriginatorOrg: intel.com

IA0KPiBPbiBNb24sIERlYyAyMSwgMjAyNiBhdCAwNToyNzoyOFBNICsxMTAwLCBBbGV4ZXkgS2Fy
ZGFzaGV2c2tpeSB3cm90ZToNCj4gPiBJJ2QgYWRkIHRoYXQgdGhlcmUgYXJlIHR3byBkaXN0aW5j
dCBjYXNlcyBmb3IgemVyb2luZyAxKSBoaWRpbmcNCj4gPiBzZWNyZXRzIG9yIDIpIGdldHRpbmcg
Z3VhcmFudGVlZCB6ZXJvZWQgbWVtb3J5LiBBbmQgMikgZGlkIG5vdA0KPiA+IHJlYWxseSB3b3Jr
IGJ1dCBldmVyeW9uZSBrbm93cyB0byBub3QgdHJ1c3QgX19HRlBfWkVSTyBzbyB3ZSBoYXZlDQo+
ID4gbWVtc2V0KDApIHJpZ2h0IGFmdGVyIGNvbnZlcnNpb25zIGFsbCBvdmVyIHRoZSBwbGFjZS4N
Cj4gDQo+IFdoYXQ/IFRoYXQncyBub3QgdHJ1ZSBhdCBhbGwuIEdGUF9aRVJPIHdvcmtzIGluIHRo
ZSBrZXJuZWwuDQo+IA0KPiBXaGVuIHdlIGhhdmUgYW4gcHJvcGVyIGFsbG9jYXRvciBBUEkgRm9y
IHNoYXJlZCBtZW1vcnkgcGxhY2VzIHdpbGwgdXNlDQo+IGl0IHdpdGggR0ZQX1pFUk8gYW5kIGl0
IGJldHRlciByZXR1cm4gMCdkIG1lbW9yeSBiYWNrLiBXZSBjYW4gaGlkZSBhbnkNCj4gYXJjaCBv
cHRpbWl6YXRpb25zIGhlcmUgYWJvdXQgaG93IG1hbnkgemVyb2luZ3MgYXJlIHJlcXVpcmVkIGlu
c2lkZQ0KPiB0aGUgYWxsb2NhdGlvbi4gRm9yIG5vdyB3ZSBzaG91bGQgemVybyBkdXJpbmcgYWxs
b2NhdGlvbiBhbmQgemVybw0KPiBhZnRlciBzZXRfbWVtb3J5X2RlY3J5cHRlZCBpbiBjb21tb24g
Y29kZS4gRG9lcyBURFggcmVxdWlyZSB6ZXJvaW5nDQo+IGFmdGVyIHNldF9tZW1vcnlfZW5jcnlw
dGVkIHRvbz8gT3IgaXMgaXQgc2FmZSB0byByZWFkIGZyb20gdGhhdCBraW5kDQo+IG9mIG1lbW9y
eT8NCg0KT24gY29udmVyc2lvbnMgZnJvbSBzaGFyZWQgdG8gcHJpdmF0ZSwgVERYIE1vZHVsZSB3
aWxsIHplcm8gdGhlIG1lbW9yeQ0KZHVyaW5nIFRESC5NRU0uUEFHRS5BVUcgc28gdGhhdCBndWVz
dCBhbHdheXMgZ2V0cyBhIHplcm8gcGFnZSB3aGVuDQppdCBhY2NlcHRzIGl0LiBTbyB6ZXJveWlu
ZyBpdCBub3QgbmVlZGVkIGluIHRoaXMgY2FzZS4gDQoNCkJlc3QgUmVnYXJkcywNCkVsZW5hLg0K
DQo=
