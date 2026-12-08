Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796732805;
	b=Yfh1PGi0xxvJg1gD6AVn4ZTbuW0zjEHDLqQhX8NUTuJvzcQgZe4zZBny3/ECbh1615mp
	 Hq8mnhnkCNYTGo4i2wK+8BSsHgYphkWRDsL7JtaXqWVHIq295sfveRvTB4bGpTkdnhoDW
	 OkHgcXY+bDO5rXHam/9fyznM53YtZtFAvkuu/iX0857YcyX0VdGMI27GR3ei0bTgWuc0y
	 m3mJb5m1UdUX3uJe9SqT8P8j0srUiXWmByET6l+AMlf9H75YfZ7vHDU2UZmDVhy97WjBS
	 89xNoevt6K4Lp/vszRMn1J27Hq6APCDn/1BLEtS4VKJYaoQk9LXJpp8GrD9GRjogl2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732805;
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
	bh=KnkLy6SzVnfgoq/vQnkNYiR+4NiyCaLQzuN30xKIzkU=;
	b=NZq+Q+ibQWcXbtq5TKo7n7Hr5o+55IF+kX25HWqThvNeqssXMRqEKlYykIdqzsphJO7c
	 Thxm75/QynIhNhmCNGT+RXMOQ9FXa1T3dGpUc5AWShuFJkzKGRCJgvnDD9F/ZNRSrECeD
	 FrWay0DeQgENT6bgENN6AdcNffB24cPVYM1BVqETchP1VwBfii4BNVOAIpvc+TwGbvyuT
	 XwTL5Mh/G/SwyTfVHmzmxZo2onMu2aR0fvCsXkjbIwNE63Qn4VTcZTyQ1DhU9UUdm7gRb
	 mKQVldxf3L1NkrbGu8OjMus90l9HoU9NXEnT8JZWhu4WsDv0k5KBRjwvZvJvv36EYYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LkXVPo4G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF15606A32F;
	Tue,  8 Dec 2026 12:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF15606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LkXVPo4G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796732802; x=1828268802;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=KnkLy6SzVnfgoq/vQnkNYiR+4NiyCaLQzuN30xKIzkU=;
  b=LkXVPo4G3OI3sO2J+J772tL50CRD9pvjpmhXzKogPnFd+YjHaeeZhMOH
   xJMGhgwEDRRdeoWgjxELO1VBTOJHZm2P9raLNdk9cma2GBAyhnV1OU4d0
   K71/TvGFX0EHAMvhwh+JyljLaucWs/kwIJWEy0QwJ3MVM55XHsGhiQAsW
   5KoGpdJ5WhsUwffzimXejy5Z3QXhJ301/FEOBls/LKXbuNwpJaatM17GJ
   d16Rqn9Yobl0lVaMUpyWzovp+bcJZhAhfpnn6g2AEiSrOCe/URge/w1P7
   4E+c9GaecpJ0+sYa/1GceQ91B1tl2Uo69pKgZj+v/Gno/e8PE+9yVFj3Y
   A==;
X-CSE-ConnectionGUID: 0y7gx+NXRe2PbZK9FXP4eA==
X-CSE-MsgGUID: SFQsqRPJROKw3MODROTYFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5691465"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5691465"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 04:26:41 -0800
X-CSE-ConnectionGUID: ESfrbN4ATeuzQTrmMOTxXw==
X-CSE-MsgGUID: 6Lu33e+9Ri2w0pYrlC/T1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15445216"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 04:26:41 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:26:40 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 04:26:40 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.60) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:26:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qf3e/dJDeDp8QzfoLZY3DgEjbpVW2Mp3kMmmXvcMU3TO429GxFZ8eeCeOK1ygdajB2Eg3ZE8Imtx3q6jX6cQ8SPCllzVsUQ6MiWjbtA1F/8o8u/9pX0xK7qc5Worn3AX6SttKoQSgksv2dGGurOIfOym2KKOOGSllT8Uem68n1NYiK26xn3FjqhDT8uk8Xqgo3X++S4AQ28MCkEp8OsVnTF1NfvlevyZgaeQZ89XSGttmkHO2U6UO0ihV9r5i4/w4SXdA7yX6+oCRzfq10G1R0Kh7BXFtcQmQHJtz6iJ4MSQ7b0oC9VeEp57+PBwu7tzbl6j7emB/fpp5IH5QPiE4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KnkLy6SzVnfgoq/vQnkNYiR+4NiyCaLQzuN30xKIzkU=;
 b=JYlp10Dj2EsQTq9mmufUXElWAdyvPgpuCHiIN0uj4f57ClUqyDO0Mj8W5sIDXm9vhMWIlsu2Cq9gL5bR4Go/EbYKVUexw6GYizdzE2LqaXSlgjYd0odpn8xHDQY+xVm91/+UoIc+f9MwXVVcJpSkVn1qofUwmXYoeur/9tL8x3EVde1XbOORdu6Wz08AKl9TTxAGq+y/E9Nc6ghjDDtEXXovtrwofTnxwGlGcuWRtHaDsuSsQRoZI6Hrpn3GYvh6Yy123OguUxVyDQgu60lA4J5hTEB4i6rJ8O5lJbTezVrJfbRzxT5zXpVzBAAvbxoEe3vQNiS3PbTUYf4drR2JgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA0PR11MB8302.namprd11.prod.outlook.com (2603:10b6:208:482::10)
 by SA2PR11MB4874.namprd11.prod.outlook.com (2603:10b6:806:f9::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:26:35 +0000
Received: from IA0PR11MB8302.namprd11.prod.outlook.com
 ([fe80::26a4:25ce:2ec1:26fd]) by IA0PR11MB8302.namprd11.prod.outlook.com
 ([fe80::26a4:25ce:2ec1:26fd%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 12:26:35 +0000
From: "Reshetova, Elena" <elena.reshetova@intel.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Alexey Kardashevskiy <aik@amd.com>
CC: Aneesh Kumar K.V <aneesh.kumar@kernel.org>, "linux-coco@lists.linux.dev"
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
Thread-Index: AQHdeyWEKwKtRMdZckWugrSpaSDHNLc7yAwAgAK5UgCACFKIEIABZrSAgAjcpgCAAJZFAIABTu/w
Date: Tue, 8 Dec 2026 12:26:35 +0000
Message-ID: <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca> <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
In-Reply-To: <20261207135024.GN1074888@ziepe.ca>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA0PR11MB8302:EE_|SA2PR11MB4874:EE_
x-ms-office365-filtering-correlation-id: 710ef67e-b272-4dec-3d51-08df5526800a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|10070799003|7416014|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022115727099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|4143699003|11063799006;
x-microsoft-antispam-message-info: oCwD5pR8MPXMVtibEm0dJVpvZO/oMFeKY+Jurst7Max9UQXkeeQbb9zkieV+Ur+ug6NnlRvgvWb6yxGc/gqnmNvNb86JO/pnQ29Her0ie3pZezAMZoPqzzgnPY0jetIvV3IydxPxf+qqxTmPo4ti4SpR9LdFE8Yxa5Q2n/JR3iyzFR9isHY8Dty19P8+IqroWvF42I9MT83Wg/M3MvXtK9Y3eJs3tlpDBiXtU9fiihRP0h5RNWNZkg3UcdJwONay+g4Kzy8mShEUlKIq38kUoRagBEL3dPQZhXGneUyc8VC1FH/KAvE8u3tEBYYwV0/46CEXkYYPdo4S5d4VMlp5Ue5U71TWyW+wcO+6oBwDKtfFtfcBGpNYBsSpHlg3gRyB7Lrfz52ZYidyKXJxLYAsxB/+Ck9ZXLuYDkAmSBBfD6n9S7sAZTVwHkkmmb/9wXcq0HFTE2ZCUM8LU3OuP7grHkd6LIqvXRcCikmgIxQUTY7o79pjVlZ/4TgMdDr/diSgwNt9l6E9JcoE5Ze36jWlCR4h2DI4cN2zjEo3hAGH0+1SU93UGn0h7JihWsnrFqJHtsPlGBAo0APJLeBq001Ls/lsF7xJEWr+rxOX1ik7+K2BsF46hOAtZBNs0i9kekBXOIDdrypCPVFVXLMz3x8IqGPDVmmVjBSAzndM1xRHhw7LyxqAzKm86MGzjX9hQu7hkM4Ufoj+dqqanTHIc4Adgrte07Wy7CHuUuCAYAYg71g=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8302.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(10070799003)(7416014)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022115727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NXk2V1pOOEJpbGVIOTFHcUJDZUZHclhSKzR4aEp4MW9iZjlQQkloWFVsemUy?=
 =?utf-8?B?ZGMwQ21oV0piUDRPTVlFc2N1MVpWbWpvdlFuMWRhcWJiYWRmRk9ZUktEOUs0?=
 =?utf-8?B?WnJUYVNhcC9tVWlqTDBja0NIRWRacThwakpyUzNrRGtXRkw5c1BHRnY2T0s0?=
 =?utf-8?B?S3ZSRHgzZGR1dXNCVXBBMXFqSSt3a0tLQjBlWFJnWmF3ejAwUE9NZ0k5R1RD?=
 =?utf-8?B?UWJsa1lMbHlTTXdZbEdsbXZtbExuaUhPeHhQTXp1cVhwYm5aTXhUcXRkOFk5?=
 =?utf-8?B?UGExblBCaGxreUh3TVN6WU5ycGd6VGdnYllZalNOOC9PUXBURlFHbnlJUjlK?=
 =?utf-8?B?N2NydzMyZ2F4b2xWU2lFRDk4K1VDdGlmQjZjQ1AwRnFRa3dNQXJOdVJMSzRa?=
 =?utf-8?B?RjBib0YvNmtWU0xDcFlKRWNIODVNaHpxYnBMbm03ZGcvemdOemE1blVJTlEv?=
 =?utf-8?B?a1Z6V3BPVi9ROXNMU2JLaXF6bU1MQmg0MjE2MGhYeC9nNUZzYktNSkpGQWJt?=
 =?utf-8?B?OXdEYTZScU9ib25yekZKN0VxUkJvMWJraHdvc0NFdEJEMmkvazl4elhMWm83?=
 =?utf-8?B?cERqMTBER29aWWdnam5pMGdwWGdrbjJhb0VTR2VaQzFzTXdtcFZ0bjdubGJy?=
 =?utf-8?B?cm5iRWtaaHMwTXM0VmNXUUVRekJBdFhRN09SWThzc2kvSzh1aU9hd3U5NE9M?=
 =?utf-8?B?bUNSNjg2cm1oVUN1L0s0S1pyNm1WbzhPTkZrUWRuMlkwU21MOEYzTlArbkRs?=
 =?utf-8?B?S2RQNmxYODRXU1IyT2YyWWVOZnFkNmg3WnVWU3V3ZFBHRW56aDUvZyswODNX?=
 =?utf-8?B?aC8zVS9LTzVqYnA1VlRrVmtmemdJdkM0MnloKzFKUnBUcDJOZHZRQWRCOVVG?=
 =?utf-8?B?RXlpeWtPek1aS3ZJcmFLOGF2c1BvVUU3Q29zV2JqWlpRYW15Z0VOeWRCQ0Fj?=
 =?utf-8?B?NUlCVzE2LzlxMUtiaUZWWkxId1EzME9BTFFDUXJ0NEE0Z1Vid0tmeDYzcmdH?=
 =?utf-8?B?NkhnSUJsZE1VeDYwZVRUY3EwdDZBWG0yYTB3bDZvcjVqVW40dmVQNEo4Z1p4?=
 =?utf-8?B?OXpYME11My9LR2MzeHFvQlRtdWp5UXllRlBZTlRMK05zY2NxMS9RRUhtSzA0?=
 =?utf-8?B?MTk4aHVhWm9kclZoSkQ5Qmh5Y0liWWZaRWl3TjFtWi9lckRqN3hQNENkQkw2?=
 =?utf-8?B?NXFqWXp1MVRScHhNa3B6dEdOeEtlWUVaczJpb0dOd2xXMCtob3gwKzlLYVRo?=
 =?utf-8?B?dTkwNVFHbVRESk9KSllvRVFWTnUxUisvMFg5WVd2N0lNYTJlS1RXcHJ2eHJo?=
 =?utf-8?B?U1ZsMVBqWlVXQXUxWEY2U3p6aTFqaUVtUHhwVWdMa3JwQjZFcmtzSTArSXpC?=
 =?utf-8?B?K3JpLytUekJSRjVVNGxDQllBSHQ1MERYTmhmaFA2VCtrTjNxa0t0WFNQY283?=
 =?utf-8?B?YjJoR1JURS9ob1NNblppUzg4Y0kyN0IxN2phZFRQeUcybWpxRTFxNmhCQnNh?=
 =?utf-8?B?cjE0N2NrNGdQOGJ1aDI2RFIxZHh4czJZdFFGTnRHUUdocHNmdVRHQTRnbVU1?=
 =?utf-8?B?S2VKenBocmFXY0hqNW9DaS9YODE4OENLSFY2NUpmUVhCZDJXTzdzL2pwSnQx?=
 =?utf-8?B?aU0yTGdtNkpseitodE5DQ1YwUnJnWi9CcmEvV0RzQzJjWGgxZ001MUtDS1JY?=
 =?utf-8?B?MEZZcVkwekFhQnh5c2hYVitXRGF0QjJIUm1Yd1JYZkltZTdXTjRwZEVBcXQv?=
 =?utf-8?B?MHI1ZUNqSHFrOHZoZTNNdmxXV3EzZFExN082KzZiSHBGUGQ4d2J4T3d2bVM3?=
 =?utf-8?B?ZkgwcjZtZ3YxbzhZbm9DKzJNbTl2YVdHd3pML1VlNko0VjlyOENEQllqbWtP?=
 =?utf-8?B?clFzb001SlJMUEEwYWNWMFNwZ3IzamZNT3RkVU94dUVxM0psVDdxSWk1aXM5?=
 =?utf-8?B?OFBEU0ZBQ0d1KzI1OHlOcVVTcWZheUkwb010MHBseGw1RU5xY3F2Q1c2SCtz?=
 =?utf-8?B?NzVSU1NVUGFDdUlFbmdxTk5PejVUcDFGYTNVY3NGYjdFcndVWGFTMVJpZGRN?=
 =?utf-8?B?RUxlSkdVbk0xaDF4Z1R6NXNEZFhkM1RLcUVaM0lpM1BCT2VQVFVEZ2JpR212?=
 =?utf-8?B?c0dlSHVVK016bDhyYWM1enVJWGxBbm9qZGYvNGhHYVFBWXFqV1c4eVY2b29J?=
 =?utf-8?B?V2RBcVdTYWluNU03Mnk3UXlkRXNjdHhyZ1RnVTNLTjV2YXRyK3dRbmN6MHpK?=
 =?utf-8?B?YkNqcVFQck5uODNjZXFuM2FYcC85R3NTcHBrU2ZzeExKamVRaGgyTHdDRkht?=
 =?utf-8?B?T1lOdW5tY1QycHIvNEhoRzZQdUxqMHhLdDNNeXNHT1pnOUNQc28rQVMvb3ZC?=
 =?utf-8?Q?PN9bfNfJgUyhVoauUBtfMwvevPt46OTeBxoWFZG6Jew0Z?=
x-ms-exchange-antispam-messagedata-1: /k2Hbhe2ikmtdw==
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
X-Exchange-RoutingPolicyChecked: UaGVZPdAvVfsUGRn91VEVh9J/kU8zPYOFt6t2OZRb1Wl1R7FfXTxp6tH9E9zXje7qEo/w89NmHmg1b+DuuWu7RNr0j1pbfiSb/JQXcMvd9oeGvdTnD/oLuj886swFvV5U7oXlsZZ6DtTxUx+HHwKZP3rA2WaZ10kgOaxDlwXtayhPsV7UyK/31oUNpbyWPR5VcIk6Bb2rLIUYYEQmJO1qZ9Gt3kb9QWwplnCxvBWpNza92VF83wId0ZX28ICxyM7k20kFzY3oLusb+CvysLKz7Prs6JDkgG8qMpMryRwB5/khfcPDDqK8A2I/2DsbglUCHx68FCsOK3y3zEOwV+ByA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8302.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 710ef67e-b272-4dec-3d51-08df5526800a
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 12:26:35.4093
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SMUgPJBQMKRQT/n12qB0AVl75T+k8yV3oie6OoTc/C8kyYaiirtgF+BseNfmlSnObH0Qsbfsa619Zi3YatI44O0/yGOn1MvSlWMPq7K1k3o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4874
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogSmFzb24gR3VudGhvcnBl
IDxqZ2dAemllcGUuY2E+DQo+IFNlbnQ6IE1vbmRheSwgRGVjZW1iZXIgNywgMjAyNiAzOjUwIFBN
DQo+IFRvOiBBbGV4ZXkgS2FyZGFzaGV2c2tpeSA8YWlrQGFtZC5jb20+DQo+IENjOiBSZXNoZXRv
dmEsIEVsZW5hIDxlbGVuYS5yZXNoZXRvdmFAaW50ZWwuY29tPjsgQW5lZXNoIEt1bWFyIEsuVg0K
PiA8YW5lZXNoLmt1bWFyQGtlcm5lbC5vcmc+OyBsaW51eC1jb2NvQGxpc3RzLmxpbnV4LmRldjsg
RGFuIFdpbGxpYW1zDQo+IDxkamJ3QGtlcm5lbC5vcmc+OyBMZW9uIFJvbWFub3Zza3kgPGxlb25A
a2VybmVsLm9yZz47IEJqb3JuIEhlbGdhYXMNCj4gPGJoZWxnYWFzQGdvb2dsZS5jb20+OyBKb25h
dGhhbiBDYW1lcm9uDQo+IDxqb25hdGhhbi5jYW1lcm9uQGh1YXdlaS5jb20+OyBYdSBZaWx1biA8
eWlsdW4ueHVAbGludXguaW50ZWwuY29tPjsgR3JlZw0KPiBLcm9haC1IYXJ0bWFuIDxncmVna2hA
bGludXhmb3VuZGF0aW9uLm9yZz47IFJhZmFlbCBKIC4gV3lzb2NraQ0KPiA8cmFmYWVsQGtlcm5l
bC5vcmc+OyBTdGV2ZW4gUHJpY2UgPHN0ZXZlbi5wcmljZUBhcm0uY29tPjsgU3V6dWtpIEsgUG91
bG9zZQ0KPiA8c3V6dWtpLnBvdWxvc2VAYXJtLmNvbT47IEx1a2FzIFd1bm5lciA8bHVrYXNAd3Vu
bmVyLmRlPjsgQXNoaXNoIEthbHJhDQo+IDxhc2hpc2gua2FscmFAYW1kLmNvbT47IFRvbSBMZW5k
YWNreSA8dGhvbWFzLmxlbmRhY2t5QGFtZC5jb20+Ow0KPiBIZXJiZXJ0IFh1IDxoZXJiZXJ0QGdv
bmRvci5hcGFuYS5vcmcuYXU+OyBkcml2ZXItY29yZUBsaXN0cy5saW51eC5kZXY7IGxpbnV4LQ0K
PiBwY2lAdmdlci5rZXJuZWwub3JnOyBrdm1Admdlci5rZXJuZWwub3JnOyBwYXRjaGVzQGxpc3Rz
LmxpbnV4LmRldg0KPiBTdWJqZWN0OiBSZTogW1BBVENIIHYxIDA4LzEwXSBQQ0kvVFNNOiBBZGQg
c3lzZnMgbG9jayBhbmQgdW5sb2NrIGZvciBndWVzdC0NCj4gYXNzaWduZWQgZGV2aWNlcw0KPiAN
Cj4gT24gTW9uLCBEZWMgMDcsIDIwMjYgYXQgMDM6NTI6MzRQTSArMTEwMCwgQWxleGV5IEthcmRh
c2hldnNraXkgd3JvdGU6DQo+ID4gT24gMi8xMi8yNiAwMDozMiwgSmFzb24gR3VudGhvcnBlIHdy
b3RlOg0KPiA+ID4gT24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMDQ6MTg6MjhQTSArMDAwMCwgUmVz
aGV0b3ZhLCBFbGVuYSB3cm90ZToNCj4gPiA+DQo+ID4gPiA+IEkgaGF2ZSBhIHF1ZXN0aW9uIG9u
IHRoaXM6DQo+ID4gPiA+ICJJbmRlcGVuZGVudCBob3N0IGF1ZGl0IG11c3Qgbm90IGNoYW5nZSBn
dWVzdC12aXNpYmxlDQo+ID4gPiA+IGRhdGE7IGN1cnJlbnQgQ0NBIGhhcyBubyBzZXBhcmF0ZSBo
b3N0LWF1ZGl0IG1lYXN1cmVtZW50IG9wZXJhdGlvbi4iDQo+ID4gPiA+DQo+ID4gPiA+IFREWCBp
cyB0aGUgc2FtZSwgaS5lLiB0aGVyZSBpcyBhIHNpbmdsZSBjb21tYW5kIG9uIHRoZSBob3N0IHRv
IGNvbGxlY3QNCj4gPiA+ID4gbWVhc3VyZW1lbnRzIGZyb20gdGhlIGRldmljZSB3aXRoIGEgc3Vw
cGxpZWQgbm9uY2UNCj4gPiA+ID4gKFJNSV9WREVWX0dFVF9NRUFTVVJFTUVOVFMgaW4geW91ciBj
YXNlLCBUREguU1BETS5NTkcNCj4gPiA+ID4gKEdFVF9NRUFTVVJFTUVOVFMpIGluIG91ciBjYXNl
KS4NCj4gPiA+DQo+ID4gPiBURFggaXMgbm90IHF1aXRlIHRoZSBzYW1lLCBSTUlfVkRFVl9HRVRf
TUVBU1VSRU1FTlRTIHJlcXVpcmVzIGENCj4gcmVhbG0NCj4gPiA+IHRvIGV4aXN0IGJlZm9yZSB5
b3UgY2FuIGV2ZW4gY2FsbCBpdCwgc28gaXQgaXMgaW1wb3NzaWJsZSBmb3IgdGhlIGhvc3QNCj4g
PiA+IHRvIGdldCBtZWFzdXJlbWVudHMgYXQgYWxsLiBUaGlzIGlzIG9idmlvdXNseSBicm9rZW4g
YW5kIEFSTSB3aWxsIGZpeA0KPiA+ID4gaXQuDQo+ID4gPg0KPiA+ID4gVERYIGF0IGxlYXN0IGRv
ZXNuJ3Qgc2VlbSB0byBoYXZlIHRoYXQgbGltaXRhdGlvbiwgYnV0IGl0IGRvZXMgaGF2ZQ0KPiA+
ID4gdGhlIGlzc3VlIHRoYXQgdGhlIFRESC5TUERNLk1ORyBhbHdheXMgY2hhbmdlcyBndWVzdCB2
aXNpYmxlDQo+ID4gPiBpbmZvcm1hdGlvbi4NCj4gPiA+DQo+ID4gPiBTbyB0aGUgVFNNIGRyaXZl
ciBtdXN0IGJsb2NrIHRoZSBob3N0IGZyb20gY2FsbGluZyBUREguU1BETS5NTkcgb25jZQ0KPiA+
ID4gYW4gaW9tbXVmZCB2ZGV2aWNlIGV4aXN0cywgdG8gcHJldmVudCBndWVzdCBjb3JydXB0aW9u
LiBJbnRlbCBzaG91bGQNCj4gPiA+IGNvcnJlY3QgdGhpcyBzbyB0aGV5IGNhbiBoYXZlIGZ1bGwg
aG9zdCBhdWRpdCBhcyB3ZWxsLiBJIGltYWdpbmUgdGhpcw0KPiA+ID4gd2lsbCBqdXN0IGJlIHNv
bWUgc2ltcGxlIEVSUk5PIHJldHVybi4NCj4gPiA+DQo+ID4gPiBBTUQgc2VlbXMgdG8gYmUgc2lt
aWxhciB0byBJbnRlbC4NCj4gPg0KPiA+IFRoaXMgInNpbWlsYXIiIGNvbmZ1c2VzIG1lLiBPbiBB
TUQsIHRoZSBob3N0IGNhbGxzIHRoZSBQU1AgZm9yDQo+ID4gbWVhc3VyZW1lbnQgZm9yIGl0c2Vs
ZiBhbmQgZm9yIGEgZ3Vlc3QgKGFuZCB0aGVyZSBpcyBhbiBhZGRpdGlvbmFsDQo+ID4gZ3Vlc3Qg
cmVxdWVzdCBmb3IgdGhlIGRpZ2VzdCksIG5vbmNlIGlzIGdlbmVyYXRlZCBieSB3aG9ldmVyIHdh
bnRzDQo+ID4gdGhlIG1lYXN1cmVtZW50cywgSSB3aWxsIG5lZWQgdG8gdGFrZSBjYXJlIG9mIGEg
cmFjZSAoYmVjYXVzZSBpdCBpcw0KPiA+IDIgcmVxdWVzdHMgdG8gdGhlIFBTUCkgYnV0IG90aGVy
IHRoYXQgdGhhdCAtIGhvc3QgKyBndWVzdCBvciAyDQo+ID4gZ3Vlc3RzIC0gdGhlIG1lYXN1cmVt
ZW50cyBmZXRjaGluZyB3b3JrcyB0aGUgc2FtZSBzbyBleGlzdGFuY2Ugb2YNCj4gPiB2ZGV2aWNl
IGNhbm5vdCBiZSBhIGJsb2NrZXIuDQo+ID4NCj4gPiBTbywgYSBzaWxseSBxdWVzdGlvbjogd2hh
dCBpcyB0aGF0IGV4YWN0IGd1ZXN0IHZpc2libGUgaW5mb3JtYXRpb24NCj4gPiB3aGljaCBjb3Jy
dXB0cyB0aGUgZ3Vlc3QgaWYgdGhlIEhWIHJlYWRzIHRoZSBtZWFzdXJlbWVudHMgYW5kDQo+ID4g
Y2hhbmdlcyB0aGF0Pw0KPiANCj4gQU1EIGhhcyB0d28gbWVzc2FnZXMgdG8gdHJhbnNmZXIgdGhl
IGluZm9ybWF0aW9uLg0KPiANCj4gVGhlIGRlY3J5cHRlZCAnZ3Vlc3QgdG8gaG9zdCcgb3BlcmF0
aW9uIHRvIHJlYWQgdGhlIGludGVyZmFjZSByZXBvcnQNCj4gYnl0ZXMgaXRzZWxmLg0KPiANCj4g
VGhlIGVuY3J5cHRlZCBUSU9fTVNHX1RESV9JTkZPIHdoaWNoIGNhcnJpZXMgQ0VSVFNfRElHRVNU
LA0KPiBNRUFTX0RJR0VTVCwgSU5URVJGQUNFX1JFUE9SVF9ESUdFU1QNCj4gDQo+IFlvdSBjYW5u
b3QgYWxsb3cgYW55IGhvc3Qgb3BlcmF0aW9uIHVuZGVyIC9kZXYvYXR0ZXN0YXRpb25YIHRvIG1v
ZGlmeQ0KPiB0aGUgdGhyZWUgZGlnZXN0cyBpbiBUSU9fTVNHX1RESV9JTkZPLiBJdCBpcyB0aGUg
ZXhhY3Qgc2FtZSBpc3N1ZSBURFgNCj4gaGFzLg0KPiANCj4gR2l2ZW4gdGhlIGd1ZXN0IGNhbiBs
ZWdhbGx5IGlzc3VlIFRJT19NU0dfVERJX0lORk8gYXQgYW55IHRpbWUsIHRoZXJlDQo+IGlzIG5v
IGxvY2tpbmcgd2F5IHRvIGZpeCB0aGlzLg0KPiANCj4gU2luY2UgVElPX01TR19URElfSU5GTyBj
YW4gb25seSBiZSBpc3N1ZWQgYnkgYSBndWVzdCwgeW91IHdvdWxkIGVuYWJsZQ0KPiB0aGUgYmxv
Y2tpbmcgb2YgL2Rldi9hdHRlc3RhdGlvblggd2hlbiBhIHZkZXZpY2UgaXMgY3JlYXRlZCwgbWVh
bmluZyBhDQo+IGd1ZXN0IGlzIGdvaW5nIHRvIGJlIHVzaW5nIFRESV9JTkZPIGFuZCBub3cgdGhl
IGhvc3QgaXMgZGlzYWxsb3dlZCB0bw0KPiBkbyBhbnkgb3BlcmF0aW9ucyB0aGF0IG11dGF0ZSB0
aG9zZSBkaWdlc3RzLg0KPiANCj4gVGhlIEZXIGZpeCBpcyB0cml2aWFsLCBqdXN0IHByb3ZpZGUg
YSBiaXQgdG8gbm90IHVwZGF0ZSB0aGUgZGlnZXN0cw0KPiB0aGF0IHRoZSBob3N0IGNhbiB1c2Uu
DQoNCkkgYW0gbG9va2luZyBhdCB0aGlzIG5vdyBmb3IgVERYLCBidXQgd2hpbGUgc3VjaCBjaGFu
Z2UgaXMgaW5kZWVkIHRyaXZpYWwNCnRvIGFkZCwgSSBhbSB3b25kZXJpbmcgd2hhdCB2YWx1ZSBp
dCBwcm92aWRlcy4gDQpJdCBjZXJ0YWlubHkgZG9lcyBub3QgaGVscCBhZ2FpbnN0IG1pc2JlaGF2
aW5nIFZNTS4gDQpGb3Igd2VsbC1iZWhhdmluZyBWTU0sIHdlIGNhbiBqdXN0IGltcGxlbWVudCBz
aW1wbGUgcG9saWN5IHRoYXQNCmFueSBtZWFzdXJlbWVudCByZXRyaWV2YWwgcHJpb3IgdG8gdGhl
IGZpcnN0IGxvY2tlZCBUREkgaXMgbmV2ZXINCnJlZmxlY3RlZCBpbiBndWVzdCBtZWFzdXJlbWVu
dHMgZGlnZXN0cy4gT3IgZG8geW91IGhhdmUgYSB1c2VjYXNlDQp3aGVuIGhvc3QvVk1NIChub3Qg
Z3Vlc3QpIG5lZWRzIHRvIGNvbGxlY3QgZnJlc2ggbWVhc3VyZW1lbnRzIGFmdGVyIGhvc3QNCmFj
Y2VwdD8gQmVmb3JlIGhvc3QgYWNjZXB0IHRoZSB1c2UgY2FzZSBpcyBjbGVhciB0byBtZSwgaG9z
dCB3YW50cyANCnRvIHNlZSBkZXZpY2UgbWVhc3VyZW1lbnQgYmVmb3JlIGFjY2VwdGluZyBpdCB0
byB0aGUgaG9zdCBUQ0IuDQpCdXQgb25jZSB0aGlzIGlzIGRvbmUsIHJlc3QgaXMgZ292ZXJuZWQg
YnkgVERTSVAgYW5kIGRldmljZSBpbnRlcmFjdGlvbiwgbm8/IA0KDQpCZXN0IFJlZ2FyZHMsDQpF
bGVuYS4NCg==
