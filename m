Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796742890;
	b=WccBFj75lTjBj0PiUYvfeskrSYeYP5u1eVGNkffjvaIe+8YlYJ2tSZ7/bUPSWRuEnmLw
	 39WcAG5gwxRAFLp11O/Gv5aWsB/jfCXz/VLkGTCOHi4wm99NSuBKVinz2N8UlLgrRwXyx
	 LTe1WRJzQhNqnDnOLPVJh793GJmplN77U4nt6LUMMtuhmCCg9pliS75GXFWeM3Oc7yUBK
	 iSL6DhhYT3YIY04mzWmPYyUDQf9RgZ4N+NwBv5XoExTGj02Yw7qaVFr1bASwP23G4opZq
	 /Nk/0Fh+ESwMIY0BsHW0wL82x1NTCLrAbb0qJjGGdoTkYHktiT3MdirJhb9pqAlwq+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742890;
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
	bh=VA+4LqMXyZVLk5jufDML3QvRO/FlyytV2VfdOPZZL/0=;
	b=h1TrdlYdpV+6kGCdKBH7gKE1cDL03KwbXVLyTPQZTtW/Ho6zC1hRaJfJGhhFvfUv/BhF
	 By5G/7N9xuhtmz1okKhnpjjy6PoI/TBi/+bSMTsnsIoD0T5hX8jLhmtSFA1d/V56KZ3FB
	 womiLnbX9omB2yKMUbsMd7Mn/vwK83dk7jeepse25q8pBk6umR3Jj/wO2c9Q0ygBdk7Mb
	 SPXveQ+6pb/NIpqXMOVZx8Z4vry4ZW/a/koUyvBNFCJaJ96zXkpRGGG0BiyG/kHfRMFI9
	 NJYwCzpDCi4xzQvzFsqzASczIzY1QvKj6BMjQ2LlcylCsit2b+HcrWr3ey9baEvc7fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nb90eeNr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A4A4606A31D;
	Tue,  8 Dec 2026 15:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A4A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nb90eeNr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796742889; x=1828278889;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=VA+4LqMXyZVLk5jufDML3QvRO/FlyytV2VfdOPZZL/0=;
  b=Nb90eeNrkOBfRy5Ys15ni2AiBpNXSUe8R7XlJXVkc347QSWb+RIzL6bl
   3gqA8C7/Q7y9T9YzKVURWi/MEPGNP2hoSEsvKIdbPqwypbEtWHj+mcuqI
   uAHxQUB94R228Fxo/2+fiJ9A6k+cnTF6Jb4KgR499NcjWhNxsXXu40QKX
   j5H7NbZix3Ic5VnHUWsSxjFLeb0iQ3dCPPebE2xY+TddMOn17kGo+FB86
   b0kvhVfn7z1z4KHfChCOrne5pgPVMifrVvkkbmFmzDjfivsAL9odlL86R
   jYSXtgWWwLopm5A3LUo3WHkKsMdq/LdMpasOCTlD5j2ziGTTL6GDaXLGW
   Q==;
X-CSE-ConnectionGUID: /MXqSZL/TV+cBfkfAwB69g==
X-CSE-MsgGUID: oE8zaWpuQK69h0KghEvD+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5603594"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5603594"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:14:48 -0800
X-CSE-ConnectionGUID: /4JsFOfsTmy4qEzw5pEk7g==
X-CSE-MsgGUID: F4VW4A07TBCdM/+rGHMH3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16740820"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:14:49 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 07:14:48 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 07:14:48 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.4) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 07:14:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=npdEbVzh8dqx9MV8Bd0goGOCO29m/6rOQ9ZCo8r76Hn2iwl/zrkszkCUAif5Izaq6UuOXLf+VughYP+g/IHEcDgQxa37tsaGg+uiEa5naqrf/5lzj1seo/iEWGsH2Rr8EQWNgoy4B5zgj9kcDyl634+NG5Rqk9R1BjVOfaut1Q85X85jS7bv8hVrdYR0/azjypP3LsR1U195MWLFa9jWRVt4dYQkDrY0+jG+GjsmbFEbfHZNa6VYbbZIxSLbgH9COtHZHT05eX3eO6ZTrH/HT4PkIApMGwhRNpr1WOWfgSWZqKbqLoLer3DFqu0cWbR6bRpygR0ry54J1kqjBpUpow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VA+4LqMXyZVLk5jufDML3QvRO/FlyytV2VfdOPZZL/0=;
 b=KWFP6EJ6bu8fsRiwBUzG5AR6SY8OkstUuZBG9008t6YVU4nUo9tkThQ9hK7uszwQdBHtwBEvIQh5tM9c/2zT7Ui1br0RwfUNhJfKxaXt9hyL9njBuOfzVVB9nWrzm/kU78EZ7rb7gfjBDXo6HFlh6SrIncgDI7W2O3bNSYx2JtPBoEMImGCEY8B4nmyOOuNh7TRrnw85v+YpQRcPPO3ZCN3mvF3P4t5DjbF4P8V7U0raTgcUCKqRMa1L64EeGUbgPhgX2a8Mr6DVSRTKOE4qEhA1bSQVtQ9hwdNqUBIkkCKrkypfDeaS1iqAQocAkjVKqBCL1lAcXjY56+I7fACNqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA0PR11MB8302.namprd11.prod.outlook.com (2603:10b6:208:482::10)
 by DM4PR11MB6192.namprd11.prod.outlook.com (2603:10b6:8:a9::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:14:43 +0000
Received: from IA0PR11MB8302.namprd11.prod.outlook.com
 ([fe80::26a4:25ce:2ec1:26fd]) by IA0PR11MB8302.namprd11.prod.outlook.com
 ([fe80::26a4:25ce:2ec1:26fd%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:14:43 +0000
From: "Reshetova, Elena" <elena.reshetova@intel.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
CC: Alexey Kardashevskiy <aik@amd.com>, Aneesh Kumar K.V
	<aneesh.kumar@kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, Dan Williams <djbw@kernel.org>, Leon Romanovsky
	<leon@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Jonathan Cameron
	<jonathan.cameron@huawei.com>, Xu Yilun <yilun.xu@linux.intel.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J . Wysocki"
	<rafael@kernel.org>, Steven Price <steven.price@arm.com>, Suzuki K Poulose
	<suzuki.poulose@arm.com>, Lukas Wunner <lukas@wunner.de>, Ashish Kalra
	<ashish.kalra@amd.com>, Tom Lendacky <thomas.lendacky@amd.com>, Herbert Xu
	<herbert@gondor.apana.org.au>, "driver-core@lists.linux.dev"
	<driver-core@lists.linux.dev>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: RE: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
Thread-Topic: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
Thread-Index: AQHdeyWEKwKtRMdZckWugrSpaSDHNLc7yAwAgAK5UgCACFKIEIABZrSAgAjcpgCAAJZFAIABTu/wgABAqoCAAAGJQIAAB6cAgAAPbqA=
Date: Tue, 8 Dec 2026 15:14:43 +0000
Message-ID: <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
References: <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca> <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
In-Reply-To: <20261208141330.GX1074888@ziepe.ca>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA0PR11MB8302:EE_|DM4PR11MB6192:EE_
x-ms-office365-filtering-correlation-id: dd206041-7392-4cdb-ea57-08df553dfcee
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|10070799003|7416014|1800799024|376014|38070700021|10067099003|261021130227099003|261021121427099003|261021123027099003|56012099006|261026130827099003|261022113327099003|261022115727099003|261026121527099003|261022075727099003|261022105027099003|261102123227099003|261021135927099003|261028144727099003|261026140227099003|22082099003|18002099003|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info: qdrVC/u0excMopTIfDLE4OuOhM5vxa8YzHAiqh1gBskpvbRmrS1Oe0xcm4zFn+JDa8zv340JgGxbkDt9HC0u9nvzPL2dXZgSdMB4hBJjOkRj6LkT5IKumw0SHLFkY7ILagohwXlnaU7zjJg8RPtS6T/JXCGlQG6HQeaWDBOpNxx9CgXPyEip3dSYzZprZnbtV/SBhyDZS4Grw7F6jVtAXPZlYmPcUyY5A/HF1GIFHZblki3qU/D71hEPVqg2ImXnWFyqyBY9JkF56rZ+w/IpSFpOnOzfGYTGaqLOzuSkFMgDgh+QtReuML1VNWewvBf9Cpe2mn1ryCTqXZSd5gM0eVjPTagUDVhdDfsT0tW9qnGIEM0RJ9NV9icM4tdTv9coaJIRpLPH33oIKSyRclcSPcC2/GXDWa8OIziFUNC9ix8esDkVaU5hoVw+VYz5s4nExKyiAe6k09jjmpOnw90ncnwAwfq16JZzuthT9RCaQL8LsTYO+UBqZI6PY+K6SAKinU4fYzMs1Ihl9bqNH5AtO+ZLvqOEwUE6oMmhXbfVcozJnAojCeJHZwy2x1Bt16peYDxkyu2SoBBbgv84GFPhlkezzPM99UhuzaVWYMJBN0Z4asrutPaQf5g+SgENWe17lN2rho067cUF4PuK0WsaU5BTujjEhye95fsTH3ucEDEb6K/7Nin7LR/4t6Ww+uPeZvnpf3tccBl8tmPz7Gdz67aVdP11YXTDHDanv3mJuDg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8302.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(10070799003)(7416014)(1800799024)(376014)(38070700021)(10067099003)(261021130227099003)(261021121427099003)(261021123027099003)(56012099006)(261026130827099003)(261022113327099003)(261022115727099003)(261026121527099003)(261022075727099003)(261022105027099003)(261102123227099003)(261021135927099003)(261028144727099003)(261026140227099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cWpFOVlBUzd2RDYzMWI1VGg1N0ZGd3poK2dGTnVYZmNkdWJHWVluN3JQWk5E?=
 =?utf-8?B?OS9FaXNsY0hiMzRua0pjZ2pZOUtrbUJxTXMxREJJZnF1WlhMMXRkTnIvcUZW?=
 =?utf-8?B?aFBTem91Q2w3eTRleUJabEpNMEM2aFVWN3RURC9zK0JaTlBGTlZaa0ZMTTZt?=
 =?utf-8?B?K3hSQkdGemdSQWw1aDMxNC81cndqNnFIcDAzb2RxTUlxWXlNcEhGM2ZqRHZN?=
 =?utf-8?B?SmhoTVJTdjJueXdFeGdpU2ZhYmoybm1wam1NNXpHUDFuT2tsd1BiYjd4NDdF?=
 =?utf-8?B?bWd3MEx5MkE4SFRuUU9FQVB5U3J6VjZLaVVaUE0rRkVrd1hJVVp5NXdtUllZ?=
 =?utf-8?B?VTQwUS9PMElISnJhaU4yWmxFcFRXaVVvRVhHcW9rdXdkUW1LbUNldHJzMXl5?=
 =?utf-8?B?a3ppcVZqbTlWV01WenlRdWw4ZVk3a2JyWUVVSmgrbmlMb3RFakszSXJMVXZW?=
 =?utf-8?B?dmNLMGJEQjU0SXZmaFZPR2Rmd3Z6U2dRUUNMaGRid0poSTR2cFZUNDl6aVVt?=
 =?utf-8?B?Qy9UR3RjUzhzbmR2WUdlQ2tBUnA1SE9LYzZta3N2QS9lL05kMmZ2QmkrNVZI?=
 =?utf-8?B?cnMraW9tTWxDRGM3TnBRQloxQUFSOTdRMGZWcXFZczVCUmM2MzFYai9mK2li?=
 =?utf-8?B?dUphN052MlFCWFVDcnBmZUlHZHozcC9QN2FqUFNHTjhDdnQvV2FCMWlPM0Qw?=
 =?utf-8?B?U2VzRThUaFVSQ3BLclJQNzErWjdJbjJNNTVHczRDaXBRYTFKeUJhYVdhbU5w?=
 =?utf-8?B?QkJPWHdoSms4R0MvTlcxM2Y0cDRKU05mNWtyeXN5eTNSWWtBV1hEZ0NQMEZT?=
 =?utf-8?B?cUg3YW10ZnBPRFZUNGptRG1RSXZpZnU2cFVvVmlRNER6Y1RuSlU5Nzh0eXNB?=
 =?utf-8?B?enJpSi9TditVZ3ZXdnR0bGxvMzg4VU5BTWZUVzFVUCtoZ1hrSzRDVVVtYks1?=
 =?utf-8?B?cjlmTTZBL2UrVTkyclExYXNmNkhsY3c0em5wbDErS0RoelNRMElLN3h1QW5k?=
 =?utf-8?B?SGtlR01oenBpWkF1VmVrK3VVaE56bkNiaWt6UGE4M3A2aW9HUWZGUStmZGZ1?=
 =?utf-8?B?aHFjenBkbkUwbkt1YTVpVVpuQlZIeDEvdzdvOUl5MkhUY3M3VmRHMWRyanNt?=
 =?utf-8?B?cDJRRmk1aTlVbjlia2RaL0ttY1NnS2toaXk3cnJQbXBRZ2Z0RzVHM2ppaDVN?=
 =?utf-8?B?Qkk1VXVqYmVjcWw4QzNqLzgwOFYzM0xpVTJKV0hCaDFtcFlsbWdNaFFwdCtC?=
 =?utf-8?B?LzJJNGNUQ0lRQ2hIRHc2YXNFdDVjSEF4QzFYRXViZkRtZFdSbjZlVGJSQjlv?=
 =?utf-8?B?Q0RJV0NrNmt0blhEWjVMVjBTMkJHU0ZNbGk3YkZ2MU5qSktpYU1laGJnTlgw?=
 =?utf-8?B?MnJjbGdKcjd2QWxqVVgyR1dLd1NVYlh1VU5FWmNBbXY3WTFYdVpueFZEb1Fy?=
 =?utf-8?B?VzRQNmxFV0QxeGpERmMrYUoxYmtIMnFKbzJWRHdMRS85V0ZyUjZjUXNmbmxs?=
 =?utf-8?B?TzQ2eVZDdDBPcG5ITGQ2R1p4amc1S1Ywd0JRUTFEQ3MwL093Uk5EMDRhRFJB?=
 =?utf-8?B?ajJuUHFkZ0FEcHBVQnlUekJLL2x5d2hwd1NCenpkbFd1Sy81UzN6SVMwWURn?=
 =?utf-8?B?UjNldE9YbjhzQW9ReDlrcFVxWkhweklVWG5OaW5FSXp2cTYvNmRXNWFtTDIw?=
 =?utf-8?B?ZkJWZEp1N01DMlpxUXNYSDZxa2JrblhCWkRZZnNBUDVlbTdvK3ZmUlh4Rklz?=
 =?utf-8?B?eU5sNlNJSVhNY0JPdEd5dlUzY3Fud0dBNEp5THpiWmQzeDdsbUlpY3Zwa1N5?=
 =?utf-8?B?dEcyZTQ3ZXIvajBqL3NXZmtNQ2VJQ3RIZ2NqRW1QVDRNVUYyZWU3V3Y2Sk94?=
 =?utf-8?B?dEo5a1NEV2F3MlRFZDc0anVPWnV4dXp2V1VIc1dzWVQrZzdQT2ZiZEhPZm1z?=
 =?utf-8?B?b3Z0YjRyUzFQamVpeFloVUZrdlFwdmZ5RTdCMVdHRTlFUWR1T0o3Q1BPcUFD?=
 =?utf-8?B?QWRpeC9iUGk2MkRSVTUyQjlSdUhPczg0c3owVXY0bStFSXhmM2VmYnkyY3Z2?=
 =?utf-8?B?TEZ3UkVSVU5qVjdKNEFjaXBudGMreDFsUVFaVWR4b1hyRkc4RloxOTY3c2xn?=
 =?utf-8?B?aHBFYWwwZVNsRW0yQVJKMS83Y3JWVVpHNjBQcEROTFVnSWhvL1JwNmptVnJS?=
 =?utf-8?B?REJzUFZHUVFtaTlXRmNjWUJHSWZoRDFuMHRkOUxGSEZkMjFOc3JWWEw2S0Na?=
 =?utf-8?B?NUVpUUw0WXo2SXU4VDk3YTZZemN2U1l6M2ZVTEZqTmgxSXQ3M3hQaTNzd1Zs?=
 =?utf-8?B?Q212MEpGY0tJUTRzbWN3YzJ3Z21QL094UnVLM1hrVjJBZ3dOZnZwNkdRbWtE?=
 =?utf-8?Q?O7iAVELA5jDYgae42RrbbCsdStFjO2MWYouNy/PsoJnaL?=
x-ms-exchange-antispam-messagedata-1: QGUxXuSVYsvceA==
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
X-Exchange-RoutingPolicyChecked: kGYlvsVe6eswnH4QfcCSJatcfBCiUw6cNzSpCb1FRBirjB9yhFgilkjetPByXgO/V03nZgxJ/JZ1mUwvrziCegZwJpWFvTPcZnOodXbjfW6jki1+SSGbcyCazFS3RYi21Tu4fHJKelXpW6x6CT/CIG1MeBzaDjroTMWPjwIDTSczwPSnFsMNVL7JY7NX+eyHMFaD3q4TQbt1Gclo4uBjpkxskpIcBUbOpr7FRBBgM2BFkIpQb/WGKYBefjUck4HK/ClmhKFkjON1P1mfURwAdLLbkBuAjiuz14qx11JJOEscWT7NtaRY+k/2y54We0wx5EoyOIkLgyy6eC95mSDrUQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8302.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd206041-7392-4cdb-ea57-08df553dfcee
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 15:14:43.4664
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zbcaZ39iYk7/7DQjahu4gj3wTziAm5uWa/9VlMaunj5B91/oVg6CUqquOChfSFbkrPIMfq/BK4tuySC/dMhryTP00MOIQDXXZ/gRHlRyJHw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6192
X-OriginatorOrg: intel.com

PiBPbiBUdWUsIERlYyAwOCwgMjAyNiBhdCAwMTo1NDozMVBNICswMDAwLCBSZXNoZXRvdmEsIEVs
ZW5hIHdyb3RlOg0KPiA+ID4gQnV0LCB0aGUgbWFpbiBpc3N1ZSBpcyB0aGUgYWJvdmUgQVBJIHNw
bGl0LiBFaXRoZXIgeW91IG1ha2UNCj4gPiA+IC9kZXYvYXR0ZXN0YXRpb25YIHByb3Blcmx5IGlu
ZGVwZW5kZW50IGZyb20gdGhlIFZNLCBvciB5b3UgZGlzYWJsZSBpdHMNCj4gPiA+IGZ1bmN0aW9u
cyB3aGVuIGEgVk0gc3RhcnRzIHRvIHByZXZlbnQgY29ycnVwdGlvbi4gWW91IGhhdmUgdG8gcGlj
ayBvbmUNCj4gPiA+IG9yIHRoZSBvdGhlci4NCj4gPiA+DQo+ID4gPiBHaXZlbiB0aGUgdHJpdmlh
bGl0eSwgSSB0aGluayBldmVyeW9uZSBzaG91bGQgZG8gdGhlIGZpcnN0IG9wdGlvbiBzbw0KPiA+
ID4gd2UgaGF2ZSBuaWNlIHNlbnNpYmxlIEFQSXMuDQo+ID4NCj4gPiBJIHRoaW5rIEkgd2lsbCBo
YXZlIHRvIGRvIG9wdGlvbiAyIGFueWhvdyBzaW5jZSBvbmNlIEkgbW92ZQ0KPiA+IG1lYXN1cmVt
ZW50DQo+IA0KPiBTbyB5b3Ugd2FudCB0byBibG9jayBob3N0IGF1ZGl0PyBUaGF0IHNlZW1zIGxp
a2UgdGhlIHdvcnN0IG9wdGlvbiBhbmQNCj4gVERYIHdpbGwgYmUgZGVmaWNpZW50IGNvbXBhcmVk
IHRvIG90aGVyIGFyY2hlcy4uDQoNCk5vLCBJIGRpZG50IG1lYW4gdGhpcy4gV2hhdCBJIG1lYW50
IGlzIHRoYXQgSSB3YW50IHRvIGVuYWJsZSBpbmRlcGVuZGVudA0KTWVhc3VyZW1lbnQgY29sbGVj
dGlvbiBib3RoIGZyb20gaG9zdCBhbmQgdGhlIGd1ZXN0IHdpdGhvdXQgYSBuZWVkDQpmb3IgY2hh
bmdlcyBpbiBob3N0LXZpc2libGUgVERYIE1vZHVsZSBBQkkuIA0KDQo+IA0KPiA+IGRpZ2VzdCB0
byBiZSBwcm92aWRlZCB0byBhIFZNIHBlciBUREkgd2l0aCBWTSBwcm92aWRlZCBub25jZSwgSSBo
YXZlIHRvDQo+ID4gYmluZCB0aGlzIG1hcHBpbmcgaW4gVERYIE1vZHVsZS4gQW5kIG9uY2UgSSBo
YXZlIHRoaXMgYmluZGluZywgaXQgZG9lcw0KPiA+IG5vdCBtYXR0ZXIgdGhhdCB0aGUgaW50ZXJm
YWNlIGhvc3QgdXNlcyB0byByZXF1ZXN0IG1lYXN1cmVtZW50cyBpcw0KPiA+IHRoZSBzYW1lLA0K
PiANCj4gVGhlIGJpbmRpbmcgc2hvdWxkIGJlIGVzdGFibGlzaGVkIGRpcmVjdGx5Og0KPiANCj4g
MSkgaG9zdCBjcmVhdGVzIGEgcGRldmljZSBvYmplY3QgcmVwcmVzZW50aW5nIHRoZSBQQ0kgZnVu
Y3Rpb24gYW5kIHRoZQ0KPiAgICBTUERNIHNlc3Npb24NCj4gDQo+IDIpIFZNTSBjcmVhdGVzIGEg
dmRldmljZSBvYmplY3RlZCBiYXNlZCBvbiB0aGUgcGRldmljZSBmcm9tICMxIGFuZA0KPiAgICBh
c3NvY2lhdGVkIGl0IHdpdGggYSBzcGVjaWZpYyBWTQ0KPiANCj4gMykgZ3Vlc3QgdGhyb3VnaCBW
TU0gcmVxdWVzdHMgYSBtZWFzdXJlbWVudC4gVk1NIHRyYW5zbGF0ZXMgdGhpcyB0byBhDQo+ICAg
IHZkZXZpY2UgYW5kIHRyaWdnZXJzIGEgbWVhc3VyZW1lbnQgdXBkYXRlIGZvciBhIHZkZXZpY2Uu
IFREWCBtb2R1bGUNCj4gICAga25vd3MgZXhhY3RseSB3aGF0IFZNLCB2ZGV2aWNlLCBhbmQgcGRl
dmljZSB0byB1c2UgZnJvbSAjMiBhbmQNCj4gICAgdXBkYXRlcyB0aGF0IHZkZXZpY2UncyBkaWdl
dHN0cy4NCj4gDQo+ICAgIFNpbmNlIGl0IGlzIGFsbCB0aWVkIHRvZ2V0aGVyIHdpdGggc2VjdXJl
IGluZm9ybWF0aW9uIGluIHRoZSBURFgNCj4gICAgbW9kdWxlIHRoZSBkaWdlc3QgYWx3YXlzIHJl
ZmxlY3QgYSBsZWdpdGltYXRlIGZldGNoIGZvciB0aGF0DQo+ICAgIHBkZXZpY2UsIGZvciB0aGF0
IHZkZXZpY2UuDQoNClllcywgdGhpcyBpcyB3aGF0IEkgbWVhbnQsIGJ1dCBJIGRvbnQgd2FudCB0
byByZWx5IG9uICpob3N0KiB0byBwcm92aWRlDQp0aGUgaW5mb3JtYXRpb24gd2hhdCBWTSBhbmQg
dmRldmljZSB0aGlzIG1lYXN1cmVtZW50IGlzIGFza2VkIGZvcg0KdG8gdGhlIFREWCBNb2R1bGUu
IA0KDQo+IA0KPiA0KSBndWVzdCByZXF1ZXN0cyBkaWdlc3RzIGZvciB0aGUgdmRldmljZSB0aHJv
dWdoIGEgc2VjdXJlIGNoYW5uZWwNCj4gICAgYW5kIHZlcmlmaWVzIHRoZXkgbWF0Y2ggd2hhdCB0
aGUgVk1NIHJldHVybmVkDQo+IA0KPiA1KSBob3N0IHJlcXVlc3RzIG1lYXN1cmVtZW50cyBvbiB0
aGUgKnBkZXZpY2UqIGFuZCBubyBkaWdlc3RzIGFyZSB1cGRhdGVkDQo+IA0KPiBJdCBpcyBsb2dp
Y2FsIGFuZCBkb2Vzbid0IGNvbWluZ2xlIHRoaW5ncyB0aGF0IGFyZSB1bnJlbGF0ZWQuDQoNClll
cyBmb3IgdGhlIHJlc3QuIA0KDQo+IA0KPiA+IGRpZ2VzdCBpcyBvbmx5IGdvaW5nIHRvIGJlIHVw
ZGF0ZWQgaWYgVk0gYXNrcyBmb3IgdGhpcyBtZWFzdXJlbWVudA0KPiA+IChwZXIgbWVhc3VyZW1l
bnQgcHJvdmlkZWQgbm9uY2UpLg0KPiANCj4gVGhlcmUgaXMgaG9zdCBwcm92aWRlZCBtZWFzdXJl
bWVudCBub25jZSB0b28uDQoNCk9mIGNvdXJzZSwgYnV0IGZvciB0aGUgaG9zdCBpbml0aWF0ZWQg
Y29sbGVjdGlvbi4gDQoNCj4gDQo+ID4gSSBhbHNvIGZpbmQgdGhpcyBvcHRpb24gc3Ryb25nZXIv
Y2xlYW5lciBzaW5jZSBpdCBkb2VzIG5vdCByZWx5IG9uDQo+ID4gaG9zdCBpbmRpY2F0aW5nIHRo
ZSBzb3VyY2Ugb2YgdGhlIHJlcXVlc3RvciAoaG9zdCB2cy4gVk0pIGJ1dCBvbiBUU00NCj4gPiBr
bm93aW5nIGZvciBzdXJlIHdobyByZXF1ZXN0ZWQgdGhpcyBhbmQgd2hhdCBhY3Rpb24gc2hvdWxk
IGJlIGRvbmUuDQo+IA0KPiBIb3cgZG9lcyB0aGUgVFNNIGtub3cgYW55dGhpbmcgd2l0aG91dCBi
ZWluZyB0b2xkIGJ5IHRoZSBob3N0Pw0KDQpHdWVzdCBjYW4gaW5kaWNhdGUgdG8gVFNNIGRpcmVj
dGx5IHdoZW4gaXQgcmVxdWVzdHMgYSBtZWFzdXJlbWVudA0KY29sbGVjdGlvbiwgaS5lLiBmb3Ig
ZXhhbXBsZSBieSBpbnB1dHRpbmcgYSBub25jZSBwZXIgVERJLCBha2EgVERHLlRESS5XUi4gDQoN
CkFnYWluLCBJIHRoaW5rIHdlIGFyZSBpbiBhZ3JlZW1lbnQgb24gd2hhdCBzaG91bGQgaGFwcGVu
IGFuZCB3aGF0DQpwcm9wZXJ0aWVzIGl0IHNob3VsZCBoYXZlLiBJIGp1c3QgZG9udCB3YW50IHRv
IHJlbHkgb24gaG9zdC9LVk0gdG8gb3JjaGVzdHJhdGUNCnRoaXMgYW5kIGNvbXBsaWNhdGUgdGhh
dCBwYXJ0IG9mIGNvZGUuIA0KDQpCZXN0IFJlZ2FyZHMsDQpFbGVuYQ0K
