Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738089;
	b=0tGlo8lvdziUQSZbXYuOxi1WHu+Q6T5JZqgpnblR6dqnOxzECKyFQM0mGO6Oqas49uWJ
	 hpV0bR7zRfsmw7bJ/Pl1zt7vwoYAH3H7FpH5GQds8Mzc6tBtn0VxavN7RFVlj426SaZMa
	 5wJaBaLrCShm2FPVNFXG5gp3jSNj5djVYWP23a38LdFeo0lHikRxSuqM/t5PB6ZCx96ZZ
	 T9bBbVpAz6aIttFuJ1d6CTsXTag15NQKFiXg/P2XZplv4UAszIujRyj3Ck8sPAYyGYzF+
	 hNO25D5wb1Qm8edtsXpNP5wjq65JpkM3lurtTBs/Tzq0Oh4mjISFP4N3U/7Rgm/Ubzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738089;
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
	bh=0fNJ+1vUIph/Jf6Ri83d/QxV01/F3TrB6VpAZ6/QiO8=;
	b=BedFW5x2UppqN/AxG4ZAI7PMX8lj80PFIABIAluKE2qyyWasjGo+IulxZ9nZiLY+OUtS
	 PB4ECEq+6+K7SIJlNwhstAUpE6914vQiKDrEzoWkNGAStvVYexgXhEXLtttAGh0EqQJDm
	 /Dbi6M0b2psilwXPCZdQnTohMR9h2EoDz+RHsxE9i8JSbS6bk5YxKe8+cBxXamzhQqdFT
	 MoXQv+HhcvAUz9jE+dBW1fbjG9lJLOBKRgToFZbnHaI2pLh2LAdFKI0cCKJyBTvuZtNnr
	 NrYjAUI6K4olSRjp81EM6lAdJd28quJP1HpK9a+kc1hxxJHUu/neN4RjiV9UJiRVI1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nvhQcXX6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 423F0606A32D;
	Tue,  8 Dec 2026 13:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 423F0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nvhQcXX6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796738090; x=1828274090;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=0fNJ+1vUIph/Jf6Ri83d/QxV01/F3TrB6VpAZ6/QiO8=;
  b=nvhQcXX6wF8LYo1yCXbsSExt7PqSedUAhSUovbnG+EL9lzclaUr2bbcX
   cSwtlTfAzJ4Y7Lt4RuDFXCPzeLoB1qx5t3SGgUE6CpCBLB5ub0KD8paaZ
   fwT6gSWzHD+DFH+xUPnAX770ClemwnLBd1EC92y5e5Dnl/DcETDtK6J+H
   lYV0VH2JhIfujnl8nto93CmVXbmiy3iFXPGuSVrdVDWamFhavZujFeU47
   eyddcS38x4mmRGuIpl+uIbUrW36A0yHOwRZEUm6iEWaI5lPm2HVwua0bw
   /MfNooU8XZArRWhQbDn4odVPGxGSppSvRLZMU4fp069uQ6WnRfov+U7fC
   A==;
X-CSE-ConnectionGUID: /hLvgddzQDS7rDgRJ2SC9w==
X-CSE-MsgGUID: ecZ0ETDYS5OdMvKayT3XLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5593974"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5593974"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 05:54:37 -0800
X-CSE-ConnectionGUID: bRIt2nb2R4Wje6m4cp+KrQ==
X-CSE-MsgGUID: RaN1NYcETKay6aTBt+0dRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16720742"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 05:54:36 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:54:35 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 05:54:35 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.55) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:54:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d4tFVH5ZmLMQkqbQaZpLgki7ZKbBLkfPNgxiIrYJKSNmMC+u0hARSEMqXYQ+I1Oui2UBuUF9kvCGxjfzNGMHoPKzx5W4FAU3Cq5wDWOAxhqmsUkrhhE3hCC7Ax5iBa0N6NORvcxg8kmq3h4i650Eb4siAIT2mjOsHTqMECCLu/dB9vcy2TblbJFMZvoGIw6CJdEhQ6qVtRvQBTXi0WVb9qdaZwDdmncqKQnJTcj++e2KEXDEs5yOCBbOf6kY9cTz1FmdrRFjHQWHndPwJ9JiiVZp1H7jm/juujpV/GYwUfWnHkdXDeeAmbxnQ0Z616eIC45Pol6MqcGGfAPdOoBrTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0fNJ+1vUIph/Jf6Ri83d/QxV01/F3TrB6VpAZ6/QiO8=;
 b=fwCzBgubfuaWcW251z5eqkeiZXOzMSCtqPSLvwVlKme01KKbZymr2pLf+j/8FxrwQq2JXgogXntjH7Kv/dz6tr7qeO9D7jZX/VzrIFxHNaoDhNQCxjEn3B3p04SXtGlKgKY77rrg2oAUWr6lyY8omKO2hhgejceysTwvq5kUM6n5mSmeJ0FhTauViBqkU9K1OOOKWHGpobUoFzpwldwe5KD5Ks0ASdoLjB5Au+Fb52Eaakp5RCf63TtFXh7jFXCiQ+1h8GM3G3zNG0eMPsrNgyg/i47rkb3+Z3eRYSkgRcu1iGW3j4EcoVBJj5x/p6gWpcP5ByYqarpVGqE6HPRhEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA0PR11MB8302.namprd11.prod.outlook.com (2603:10b6:208:482::10)
 by DM4PR11MB5328.namprd11.prod.outlook.com (2603:10b6:5:393::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:54:32 +0000
Received: from IA0PR11MB8302.namprd11.prod.outlook.com
 ([fe80::26a4:25ce:2ec1:26fd]) by IA0PR11MB8302.namprd11.prod.outlook.com
 ([fe80::26a4:25ce:2ec1:26fd%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:54:32 +0000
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
Thread-Index: AQHdeyWEKwKtRMdZckWugrSpaSDHNLc7yAwAgAK5UgCACFKIEIABZrSAgAjcpgCAAJZFAIABTu/wgABAqoCAAAGJQA==
Date: Tue, 8 Dec 2026 13:54:31 +0000
Message-ID: <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca> <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208134037.GW1074888@ziepe.ca>
In-Reply-To: <20261208134037.GW1074888@ziepe.ca>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA0PR11MB8302:EE_|DM4PR11MB5328:EE_
x-ms-office365-filtering-correlation-id: 7341d813-8796-49fc-de0c-08df5532c90b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|10070799003|366016|376014|7416014|22082099003|18002099003|38070700021|261022113327099003|10067099003|261028144727099003|56012099006|261026121527099003|261022115727099003|261102123227099003|261026130827099003|261021135927099003|261021123027099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261021130227099003|4143699003|5023799004|11063799006|6133799003;
x-microsoft-antispam-message-info: JA4muYUXeVEeXc3dz7lnR9piG33cChM/H9yDEvYDtFuhA224xmuEIFjgi/B7lwD/rjCqefaaAz4bEu/IitNFQMMbwSRpV0x9ZfeDdEok/Eu5oFN4F1a/uQu1JGLh8dsSUjF2qhxE3MTaPqrXa17gBB+GEQyxE8YhG4A6f5MKBHRQdW0EVMjFUAEFNtMxYTTa91eEw8UJBpDlZrrAtYurWGO2CI07sRsmdP1d8BbHcGIrl0ZOdjtkVgFJ53EqKVXudqk05iUVK7WakX5PtlS2omFp20/Drmdn9Y0JCK21LHqTrzTAp2ql8DP45cesogEt5BEBv9J8x+HgYCR+LSaspDmP1Hw2JWoteS9ayh5shnW4ds1Uk6HIGwypzJyAgrlNZfnSEgnTXT3rFCfXBgM3RGy4hGuvSaWtzEDjzOQUUV1AR6lARIar11OY3XhG9eh0ArfFxOO1N4AAasESPQgUTxSCA/dGIlaKDMd4x4bIfoh1JOBy66sa6MRYRbFcCA6feKykS2elxnmmoVm4gZi0JJzS81TSyhGEV9xrcPOlcU4QZy9bK9SD8ybVWRgTpBMCbaAZyufJN+1gnM5iXBp658w9RrvXkdfulRrHTUPXL7aFLrzach2ZJjpGe4J/2cqTOVvBDcAQ71Yrr5GQVHXS8ugoGoG/qxkUGcnzMkZ4lQobb4e0Zr/or7GqE5IhUHe44jLC43d8pYcDpdVJVLhPNHxHRP8UwwL8WUHqUrggmEw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8302.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(10070799003)(366016)(376014)(7416014)(22082099003)(18002099003)(38070700021)(261022113327099003)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261022115727099003)(261102123227099003)(261026130827099003)(261021135927099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021130227099003)(4143699003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VW11aWZUTS9KMG9pYSs2MHBVV2I3clM5K0JnY0oydHkrWW90S3UzSk1nUEJD?=
 =?utf-8?B?anRjWHpwWXFPUWIzV1B5VTVTeWpJaG02UlpBWVMxUHRyTk9rOUhHMml0c2po?=
 =?utf-8?B?NEFHVTFZMWpsb1pibStMY0FWNkVSNUdpdUhPSUVBV1FrU1RRSWN3eFo3N2FU?=
 =?utf-8?B?VVNmMVpRU0JXVEhEN1lMSGIzbGJ6RFFzbXlGeXdrdis5L1dzS01lWHQ4NnFT?=
 =?utf-8?B?M0lTcFp3d0wzblBHcG1ibVdIem5QOWxpQmZPbG5QR1AwRy8vYXJTQ25sNVBD?=
 =?utf-8?B?N2JWcUhlV1NOUzAwNVY4RFRleHJkSk1MekhsRXNDa01nbnlqWUFaZU1nblls?=
 =?utf-8?B?akRwb0N1ZHJqbVZBNEVpQjU5RDdhWEdSNzQ0cmJ5VVQ0ek1zTFI0OXM4RjJa?=
 =?utf-8?B?RFkrN3l1Y0hKSk9HM3RGNHBmdkNleE9YbTFzb1l1TFVoOTJWRjJpYndEam44?=
 =?utf-8?B?VGZRM2pRVDRPd2lablpkaFVXUkhBRkVjMUp4bE1lY29RSDdQZlNXc21Ec21V?=
 =?utf-8?B?TUdsRDhDTWZRMWhXN1RHTU4vc0FGMVFmTGZPSngvTU9tT1EvMDVJSG9seXB0?=
 =?utf-8?B?czI4WFNrcmh4RHp3dEg0bGlnVDBrKzhIY1Y0dnZaUUI1RmcrUWJJbitpekhL?=
 =?utf-8?B?c3ZPS1Q1dEhDM0tnYS9ZV0RRakk1Q2RZVlFicHh0U2lwWGdMWWFwS21TbzBJ?=
 =?utf-8?B?UmdSbzQxem9SZHhYTjNieFR4dmhKK0tONVBzRnpGNmtmRUdPRm5iU3c4YUYw?=
 =?utf-8?B?UC9PV1QzMGdOdGhDTWEwR1lLUGlMeEVFSzRxZWtjdVQxVHdMczl5QXVNeFZN?=
 =?utf-8?B?Y3JIYnRiN2I4d2UrN2hvK2xMSlczNVlmRWJBMlVkN0JMa2o3Y21lOHZWOFV1?=
 =?utf-8?B?OXE5SHlYV2tCY0Z3SHdkbkk2cmUzTGxWckloUlNHMnZEM081ODBhQlowQ3da?=
 =?utf-8?B?QVNESkU5bEdBRnFOaXdjVkl6dDhPZEVVMGN1MXhncVFlUUJibm1uNENpMlMw?=
 =?utf-8?B?d1R5SjFLa1dWa3RaekFtUTRoUTNvcHlwTG5oSzc0a09UUU1BNU1QQVpBcXpy?=
 =?utf-8?B?TzNaNGZjV0V1ZHQ4UnhzTWhORmtFcURnQ0JyZU5yNlA0citzUENEcmpxeXBZ?=
 =?utf-8?B?b09wSEJpNjBrMnJGb2ZRRmFFSlRPSks5UUhwMy96TCtwQk9UZ1hIR1hCSzIz?=
 =?utf-8?B?eW9VNGZCM1JMZnFMb0t0cERoaDh4bE5WM21sTStWUTU2VmRxZTZCUVFiVm44?=
 =?utf-8?B?cDBJWjNjUWlpc0VacTUxM0hOZGgvZVBoZGZKMWFwaGc4NnF2bU8wYkV6eWxI?=
 =?utf-8?B?NklRUTY2Z0h5emZLcmpaNTJWLzVSSExoZThWTzVOVTR1NUxOL3huakZ1Kytu?=
 =?utf-8?B?dEo3RUptWEFpVkVQOWZMVHF3c3l1NkFtdVJQSUk4SXFtTEVhNkpIMlNxZUhS?=
 =?utf-8?B?VCtZdnRXSm1majh1c2Q0cFRYT2Z5bkpWMmpoWk9PVTlKMjNQcFZMa1VRZVVI?=
 =?utf-8?B?MlB3OUMzeGlkYnZqaHNDQVdWL1dPS1FOR0hKMXpCY0UvSUJZMlcvYWRxNHJM?=
 =?utf-8?B?bDhldWFVUi9NWVVleUJSUkxHTGtwNjZpLzVpUXNYOCs2ZUhRSlJmWHI4cmdw?=
 =?utf-8?B?T1NIQ0xwd25ST1lKSEQ5U1BxanpSN2NNdzI0TU4reWNlRXNiS3Radks3MGk3?=
 =?utf-8?B?eGZBWElUVXBaL0tHM1RrL1JxSkJIZWlab3hsZldTQ1dwRVAwSUpEYnRER3Iv?=
 =?utf-8?B?eDJIZUhYS1FuME5zWTI0TXhaUDY0cWpHSGhUVmlad1BCUStpa1hUbDE3LzJa?=
 =?utf-8?B?K1RlNDMzOGdzS0tmRDYxc2s1VlY0MzllRDJkdW42OGVwMUVtdk9uVG8xRURN?=
 =?utf-8?B?blU4MWVITmgvdFUzMEF2ZXNaQkpZc01QQ2dRbndDK2RaUWNVNnRJR2NjbkVV?=
 =?utf-8?B?N1RFbmZFWDIwWlFHQ1kvVDFpV0lCOVBPQVU1OEErbHVUUlBzbU9iU3ZPSDZU?=
 =?utf-8?B?Q01UcndpSm1Uai9TTkFZZFd6TzVORUhuYWxDV3FUWmtoRnQ0UnQ3dnQ0TnRV?=
 =?utf-8?B?WVJxYkxGaGpsdXFOSk1RSmJuVkFZektpYzFtQll4QkQ0aFFmMThWSGVRU2NY?=
 =?utf-8?B?VC9YNkhZWHpzeEpGYmttanMzQ09hWVdKTnBPcU8zelJuUDhsNkVpamlsT09u?=
 =?utf-8?B?aWVacUFVc2hZaHhjK1N3bGY4Sm9oUHVmRXE5SjNFTWV0Um85R2lHbCt4UDNK?=
 =?utf-8?B?cDNBS1Nwa1BLci84LzlOZHduSlBma0lIQ3JrekpqRHZ1VlNZN2tIaFYvVjR6?=
 =?utf-8?B?Zm1MQlM5SkNtT1poZ3ptYjNwRFZ6QTBUMmtIVVdqT2Zjdm1PRVdHUExFeHpi?=
 =?utf-8?Q?o6Zq9H/gWBBHrv0DYJ12fctDLMrwVQxR0fwSQ+irrQU6c?=
x-ms-exchange-antispam-messagedata-1: fgqKsBit322mmw==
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
X-Exchange-RoutingPolicyChecked: PBTrdCCWpxSdYDjotigpazXmJN+gYa8ni1GtcVSmLJXgmzl3wXRpSCKxZPd4S/4PZzvKRGvqLQH4ABwOuJQD02KSksQUSaVVZWGtp+ZxxWalHmMlP/CTLCRNrIos0oVfPLTW16Htg1Zw3Dfv7gVKYjFlNY/E8iHrPQf8OPLI+qfr9XrYFSjAcu0G38gh30/1njKzQ9VB7uvVAii49uOxT3RfjWAZ5Ov9AO3Vw6aEG51rjm1zqTXk22sZFHVMy1Oc563f0d7VLSdl8YgHB7WKUULb5uZdUqE6UBssOIOxHbMbwOZBZkVdAri0JFnb8UikDjQqO/vMpFz0NTNoJ5w2Dg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8302.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7341d813-8796-49fc-de0c-08df5532c90b
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 13:54:31.9523
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: o4Beb4uDDMfRMOYCcvKkiYTKnLKiaw7MncUW1qeQTr4CIqooJJBdRUsxp36IDw0/yEORJ9JY2KPz8v6lptYfuXJ6ntOiNP3gPTWQ5OGZqgg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB5328
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogSmFzb24gR3VudGhvcnBl
IDxqZ2dAemllcGUuY2E+DQo+IFNlbnQ6IFR1ZXNkYXksIERlY2VtYmVyIDgsIDIwMjYgMzo0MSBQ
TQ0KPiBUbzogUmVzaGV0b3ZhLCBFbGVuYSA8ZWxlbmEucmVzaGV0b3ZhQGludGVsLmNvbT4NCj4g
Q2M6IEFsZXhleSBLYXJkYXNoZXZza2l5IDxhaWtAYW1kLmNvbT47IEFuZWVzaCBLdW1hciBLLlYN
Cj4gPGFuZWVzaC5rdW1hckBrZXJuZWwub3JnPjsgbGludXgtY29jb0BsaXN0cy5saW51eC5kZXY7
IERhbiBXaWxsaWFtcw0KPiA8ZGpid0BrZXJuZWwub3JnPjsgTGVvbiBSb21hbm92c2t5IDxsZW9u
QGtlcm5lbC5vcmc+OyBCam9ybiBIZWxnYWFzDQo+IDxiaGVsZ2Fhc0Bnb29nbGUuY29tPjsgSm9u
YXRoYW4gQ2FtZXJvbg0KPiA8am9uYXRoYW4uY2FtZXJvbkBodWF3ZWkuY29tPjsgWHUgWWlsdW4g
PHlpbHVuLnh1QGxpbnV4LmludGVsLmNvbT47IEdyZWcNCj4gS3JvYWgtSGFydG1hbiA8Z3JlZ2to
QGxpbnV4Zm91bmRhdGlvbi5vcmc+OyBSYWZhZWwgSiAuIFd5c29ja2kNCj4gPHJhZmFlbEBrZXJu
ZWwub3JnPjsgU3RldmVuIFByaWNlIDxzdGV2ZW4ucHJpY2VAYXJtLmNvbT47IFN1enVraSBLIFBv
dWxvc2UNCj4gPHN1enVraS5wb3Vsb3NlQGFybS5jb20+OyBMdWthcyBXdW5uZXIgPGx1a2FzQHd1
bm5lci5kZT47IEFzaGlzaCBLYWxyYQ0KPiA8YXNoaXNoLmthbHJhQGFtZC5jb20+OyBUb20gTGVu
ZGFja3kgPHRob21hcy5sZW5kYWNreUBhbWQuY29tPjsNCj4gSGVyYmVydCBYdSA8aGVyYmVydEBn
b25kb3IuYXBhbmEub3JnLmF1PjsgZHJpdmVyLWNvcmVAbGlzdHMubGludXguZGV2OyBsaW51eC0N
Cj4gcGNpQHZnZXIua2VybmVsLm9yZzsga3ZtQHZnZXIua2VybmVsLm9yZzsgcGF0Y2hlc0BsaXN0
cy5saW51eC5kZXYNCj4gU3ViamVjdDogUmU6IFtQQVRDSCB2MSAwOC8xMF0gUENJL1RTTTogQWRk
IHN5c2ZzIGxvY2sgYW5kIHVubG9jayBmb3IgZ3Vlc3QtDQo+IGFzc2lnbmVkIGRldmljZXMNCj4g
DQo+IE9uIFR1ZSwgRGVjIDA4LCAyMDI2IGF0IDEyOjI2OjM1UE0gKzAwMDAsIFJlc2hldG92YSwg
RWxlbmEgd3JvdGU6DQo+ID4gPiBUaGUgRlcgZml4IGlzIHRyaXZpYWwsIGp1c3QgcHJvdmlkZSBh
IGJpdCB0byBub3QgdXBkYXRlIHRoZSBkaWdlc3RzDQo+ID4gPiB0aGF0IHRoZSBob3N0IGNhbiB1
c2UuDQo+ID4NCj4gPiBJIGFtIGxvb2tpbmcgYXQgdGhpcyBub3cgZm9yIFREWCwgYnV0IHdoaWxl
IHN1Y2ggY2hhbmdlIGlzIGluZGVlZCB0cml2aWFsDQo+ID4gdG8gYWRkLCBJIGFtIHdvbmRlcmlu
ZyB3aGF0IHZhbHVlIGl0IHByb3ZpZGVzLg0KPiANCj4gSXQgaXMgdG8gYWxsb3cgdGhlIGh5cGVy
dmlzb3IgdG8gYXVkaXQgdGhlIGRldmljZSBzdGF0ZQ0KPiANCj4gPiBJdCBjZXJ0YWlubHkgZG9l
cyBub3QgaGVscCBhZ2FpbnN0IG1pc2JlaGF2aW5nIFZNTS4NCj4gDQo+IFJpZ2h0LCBpdCBpc24n
dCB0aGUgcG9pbnQuDQo+IA0KPiA+IEZvciB3ZWxsLWJlaGF2aW5nIFZNTSwgd2UgY2FuIGp1c3Qg
aW1wbGVtZW50IHNpbXBsZSBwb2xpY3kgdGhhdA0KPiA+IGFueSBtZWFzdXJlbWVudCByZXRyaWV2
YWwgcHJpb3IgdG8gdGhlIGZpcnN0IGxvY2tlZCBUREkgaXMgbmV2ZXINCj4gPiByZWZsZWN0ZWQg
aW4gZ3Vlc3QgbWVhc3VyZW1lbnRzIGRpZ2VzdHMuDQo+IA0KPiBJdCByZWFsbHkgaGFzIG5vdGhp
bmcgdG8gZG8gd2l0aCB0aGUgVk1NLg0KPiANCj4gTGludXggd2lsbCBvZmZlciB0d28gaW50ZXJm
YWNlcyBvbiB0aGUgaHlwZXJ2aXNvcjoNCj4gICAvZGV2L2F0dGVzdGF0aW9uWCAoZm9yIGhvc3Qp
DQo+ICAgL2Rldi9pb21tdWZkIC0+IFRTTSAtPiBhdHRlc3RhdGlvbiBGRCAoZm9yIFZNTSkNCj4g
DQo+IFRoZSBmaXJzdCBvbmUgbXVzdCBORVZFUiBjaGFuZ2UgYSBydW5uaW5nIFZNIHN0YXRlLiBF
dmVyLiBJdCBpcyBub3QNCj4gdXNlZCBieSB0aGUgVk1NLCBpdCBpcyBub3QgbGlua2VkIHRvIGEg
dmRldmljZS4NCj4gDQo+IFRoZSBzZWNvbmQgb25lIGlzIG5vdCBhbGxvd2VkIHRvIGNoYW5nZSB0
aGUgaG9zdCBzdGF0ZSwgaXQgaXMgb25seSBmb3INCj4gdGhlIFZNTSB0byB1c2UgdG8gcmVsYXkg
R0VUX01FQVNVUkVNRU5UUyBhbmQgSU5URVJGQUNFX1JFUE9SVCB0byB0aGUNCj4gZ3Vlc3QuDQo+
IA0KPiBUaGUgYXR0ZXN0YXRpb24gZHJpdmVyIGhhcyB0byBpbXBsZW1lbnQgdGhlc2UgdHdvIHJl
c3RyaWN0ZWQNCj4gYmVoYXZpb3JzLg0KPiANCj4gPiBPciBkbyB5b3UgaGF2ZSBhIHVzZWNhc2Ug
d2hlbiBob3N0L1ZNTSAobm90IGd1ZXN0KSBuZWVkcyB0byBjb2xsZWN0DQo+ID4gZnJlc2ggbWVh
c3VyZW1lbnRzIGFmdGVyIGhvc3QgYWNjZXB0PyBCZWZvcmUgaG9zdCBhY2NlcHQgdGhlIHVzZQ0K
PiA+IGNhc2UgaXMgY2xlYXIgdG8gbWUsIGhvc3Qgd2FudHMgdG8gc2VlIGRldmljZSBtZWFzdXJl
bWVudCBiZWZvcmUNCj4gPiBhY2NlcHRpbmcgaXQgdG8gdGhlIGhvc3QgVENCLiAgQnV0IG9uY2Ug
dGhpcyBpcyBkb25lLCByZXN0IGlzDQo+ID4gZ292ZXJuZWQgYnkgVERTSVAgYW5kIGRldmljZSBp
bnRlcmFjdGlvbiwgbm8/DQo+IA0KPiBJIGRvbid0IGhhdmUgYSBjb25jcmV0ZSBvbmUsIGJ1dCBJ
J3ZlIGhlYXJkIGVub3VnaCBwZW9wbGUgdGFsa2luZyB0aGF0DQo+IHRoZXkgd2FudCB0byBjb250
aW51b3VzbHkgYXVkaXQgdGhlIHN5c3RlbSBzdGF0ZSBJIHdvdWxkIG5vdCBiZQ0KPiBzdXJwcmlz
ZWQgdGhhdCBzb21lb25lIHdpc2hlcyB0byBwb2xsIG9uIC9kZXYvYXR0ZXN0YXRpb25YIGZyb20g
dGltZQ0KPiB0byB0aW1lIGp1c3QgdG8gYXVkaXQgdGhpbmdzLg0KDQpPaywgbWFrZXMgc2Vuc2Ug
YWxzby4gVGhpcyBpcyB0aGUgcGFydCBJIHdhcyB3b25kZXJpbmcvbWlzc2luZy4gDQoNCj4gDQo+
IEJ1dCwgdGhlIG1haW4gaXNzdWUgaXMgdGhlIGFib3ZlIEFQSSBzcGxpdC4gRWl0aGVyIHlvdSBt
YWtlDQo+IC9kZXYvYXR0ZXN0YXRpb25YIHByb3Blcmx5IGluZGVwZW5kZW50IGZyb20gdGhlIFZN
LCBvciB5b3UgZGlzYWJsZSBpdHMNCj4gZnVuY3Rpb25zIHdoZW4gYSBWTSBzdGFydHMgdG8gcHJl
dmVudCBjb3JydXB0aW9uLiBZb3UgaGF2ZSB0byBwaWNrIG9uZQ0KPiBvciB0aGUgb3RoZXIuDQo+
IA0KPiBHaXZlbiB0aGUgdHJpdmlhbGl0eSwgSSB0aGluayBldmVyeW9uZSBzaG91bGQgZG8gdGhl
IGZpcnN0IG9wdGlvbiBzbw0KPiB3ZSBoYXZlIG5pY2Ugc2Vuc2libGUgQVBJcy4NCg0KSSB0aGlu
ayBJIHdpbGwgaGF2ZSB0byBkbyBvcHRpb24gMiBhbnlob3cgc2luY2Ugb25jZSBJIG1vdmUgbWVh
c3VyZW1lbnQNCmRpZ2VzdCB0byBiZSBwcm92aWRlZCB0byBhIFZNIHBlciBUREkgd2l0aCBWTSBw
cm92aWRlZCBub25jZSwgSSBoYXZlIHRvDQpiaW5kIHRoaXMgbWFwcGluZyBpbiBURFggTW9kdWxl
LiBBbmQgb25jZSBJIGhhdmUgdGhpcyBiaW5kaW5nLCBpdCBkb2VzIA0Kbm90IG1hdHRlciB0aGF0
IHRoZSBpbnRlcmZhY2UgaG9zdCB1c2VzIHRvIHJlcXVlc3QgbWVhc3VyZW1lbnRzIGlzIHRoZSBz
YW1lLA0KZGlnZXN0IGlzIG9ubHkgZ29pbmcgdG8gYmUgdXBkYXRlZCBpZiBWTSBhc2tzIGZvciB0
aGlzIG1lYXN1cmVtZW50DQoocGVyIG1lYXN1cmVtZW50IHByb3ZpZGVkIG5vbmNlKS4NCg0KSSBh
bHNvIGZpbmQgdGhpcyBvcHRpb24gc3Ryb25nZXIvY2xlYW5lciBzaW5jZSBpdCBkb2VzIG5vdCBy
ZWx5IG9uIGhvc3QgaW5kaWNhdGluZw0KdGhlIHNvdXJjZSBvZiB0aGUgcmVxdWVzdG9yIChob3N0
IHZzLiBWTSkgYnV0IG9uIFRTTSBrbm93aW5nIGZvciBzdXJlDQp3aG8gcmVxdWVzdGVkIHRoaXMg
YW5kIHdoYXQgYWN0aW9uIHNob3VsZCBiZSBkb25lLiANCg0KQmVzdCBSZWdhcmRzLA0KRWxlbmEu
IA0K
