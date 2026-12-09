Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796813865;
	b=xhlyGqeUZyywYZcTyqNBlNOHs4XDLpoW+CkpwS6HtWaVjvZ8sBIP6MynKm7nyy1qTQAk
	 VsEWpOnpQObqmAJqeyvcTGG8sT0oEyTyN7UaKKJNvkU0ItaRBZT/puojW/Xotz11G8RPa
	 c+PgPoi5FomljrXgiF3Z+UsSzKGunFNH3QVOaodq4+stKiUn1/1uoJ+TcWG6gi9ziUpGo
	 Lp7QRV2YQt40cC3ZAknOnBwwcDwH8V02mzVrvvlS98x688aytpDnr0NnzVzAdb5OqNBiI
	 Wuz/0em7Y+ppR3jHnttFCuny8PJC2ym3o448iMXm1xZpMv4ok70ZqEvNrWh0lV7yNIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813865;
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
	bh=9eZMeNRbHKbe+VB4kSYxVQO/ojT2qUEBf53kaw7pdcY=;
	b=3MtIvthMjUqbaa3WK0Yox1DdKvvc83Qk4foJ1NMo+GDNMCwf0MzqgC6CrrTqtbvVxkuK
	 vnckO6qO0bLvABzSFGDgh+e6Ur62SVImOzvsGi/EChDtAUi/Zh/oP9AvDrou+w0bsvkVf
	 OPWI1No2dM/EO/SN6YNFxwrCQ7YK2kEPmpE/7jiv4iNarKLG9pkdyvnWWzYwr8jJ7ECMt
	 bRZnQIf/2Er1+tITRVYfGWZmp6wvPZUoq00iF8ze8t1JQAhYa5OacDQXmRBhy+2yjJfPG
	 EuMixCsRjxip9swI+5c6ouGib9wvc+seo8Iu68+/HWQUZPCUDb0cXMdpEXwnBGfn+0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WaiZZtbs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10AA606A32D;
	Wed,  9 Dec 2026 10:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F10AA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WaiZZtbs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796813865; x=1828349865;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=9eZMeNRbHKbe+VB4kSYxVQO/ojT2qUEBf53kaw7pdcY=;
  b=WaiZZtbsKRPfJUJ4tc62fIcRJ345iI/j16S/Ma+6sn+1UiEZhoB2hV7p
   XZSgf1BQmS0Vra4gh/biK19CAESfAJzE4LrjmdRM4wG5mXZu6NUUV0gyj
   Pg9l8p7Pa7ebHm7+M3Q18RFuavgpKyoFLadYHhc89l3/snhNeGl54Xq+d
   7387iIlxV3k7YdryirpnWBx+j0/P2AmX2CQno2CKcaswRmIfWILb4g8hD
   dMX+ndasVKHAtATFoUCnVITuZKCsMPP4ZQpLFFBEzcYjbtEQb90Kj6/AW
   OzcydUiy5XyHsKgC9U+NlZ/6Mrj1oswJBa6vXzHfTrVD9h2eSALCPyJPk
   g==;
X-CSE-ConnectionGUID: n4mt5rmhSuC7RH24YYtycg==
X-CSE-MsgGUID: yWesmjafQg+Y7viEyKBHvg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5682459"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5682459"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:57:41 -0800
X-CSE-ConnectionGUID: YNHtMzcMReWg73ZAs2uWwg==
X-CSE-MsgGUID: 5/0QbkA1RcSo3LZzT6hyNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15762625"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:57:41 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 02:57:40 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 02:57:40 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.23) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 02:57:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nqA3CDy6ZOYy4Y/aGd/3unTuepuMj4+qAVsXBa1/20chwbkmOVcIsnTRAnJBirJ0SjLMZJcpRH8OO/MO1fkg0UYBZJpg6MEVO7g5UJn7R52rsfY9vg6oWmE0Kk02HVPq2X2JP01U9FNp+YDYlJifbRH9gdIRydXej5arh62tdn62YVWhy++lXNkgm+Y4xKFVq98IMH8hDeUiJYs3QCz0V5TG6bcw3iPc+el6E6rReg5U0khBqa275xtJBPB2cD7BMfsfDqgQxPYD2euTyq/ToZiw7OMri8OB5OZK5V77tv3jBuGAI4RwcMo85Aw6Kxi8AMqFzSiFW6kCUwiNVwmJpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9eZMeNRbHKbe+VB4kSYxVQO/ojT2qUEBf53kaw7pdcY=;
 b=rVlRjDIO4UKRUf+Hdgvn9dmil4ThzNV6ImUxFzgg+OkTNCHVkDsotmHknZKU3yoCCzwHm/lfgcyrYH6G14zRMxF/ARYe12Ee1OCyoPnd6CiMqDSNCRNjBazU4vzldEzrVtFgZUADzos37Hd0ykNbvHIt5h65e2UNjolj2MPqOxTdO3qGG/R8h2afvB1LPEffTsgUWgQierVOeio0HMhE4zOu5bx1Hu+R0F7pNlQPi0qBkkGYcZq3DPrpGzu/UxWrZSJmXwfOKwEgadG0oZfVXSKpGRp8u8keaeECkoDqBQDPpWS1E6V/UhWXflf5jKv7GPaBI4Zg+hjGNeJH8yD1Gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA0PR11MB8302.namprd11.prod.outlook.com (2603:10b6:208:482::10)
 by DS0PR11MB8667.namprd11.prod.outlook.com (2603:10b6:8:1b3::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 10:57:36 +0000
Received: from IA0PR11MB8302.namprd11.prod.outlook.com
 ([fe80::26a4:25ce:2ec1:26fd]) by IA0PR11MB8302.namprd11.prod.outlook.com
 ([fe80::26a4:25ce:2ec1:26fd%3]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 10:57:36 +0000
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
Thread-Index: AQHdeyWEKwKtRMdZckWugrSpaSDHNLc7yAwAgAK5UgCACFKIEIABZrSAgAjcpgCAAJZFAIABTu/wgABAqoCAAAGJQIAAB6cAgAAPbqCAAAjJAIABP6vw
Date: Wed, 9 Dec 2026 10:57:36 +0000
Message-ID: <IA0PR11MB83029DC1FE5F3035779FFB83E7552@IA0PR11MB8302.namprd11.prod.outlook.com>
References: <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
 <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208154010.GY1074888@ziepe.ca>
In-Reply-To: <20261208154010.GY1074888@ziepe.ca>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA0PR11MB8302:EE_|DS0PR11MB8667:EE_
x-ms-office365-filtering-correlation-id: c84f4f7d-5c6c-4f96-a5a6-08df55e33bf0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|10070799003|376014|7416014|23010399003|366016|1800799024|11063799006|4143699003|6133799003|261021121427099003|3023799007|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003|38070700021|10067099003;
x-microsoft-antispam-message-info: 2YM76JdZjtm9mVa4zeLYXayT5sjV/5b7qHBOZzWeJhA+Ej+S8BppZ/bWC0bm0Q/TADnKN7pQf1gB7N2g4dizfcugLdhwUzSz8NG6iZMj5Dp+CWZSVHM+4vrbagiLfEnnbjXXPYN7soMJ1wHlXHZT7T2PCjrd3dRqmbSiG34q6E98V4YiQkLdNgR2Upd8eeBEGGGyJ5RXt+edtEk/3Z3yJI96A8R0D7h8fuix0CEfwT95C7pPuk8sxrvMCD98LjY5AOlSWcsTbVQMkILI0ZvOMqVZDiWEg4iVHORM0TiZaW3GZYqGI6wxs/s0xGGXhqyXpPLzOiPe6m1QKvA6xWTVV/dvCHOdyi8G6pb6cox0Wf2h9Sh0//Hx5/W6NKMDPEv7+KKDNJQcCnyO6/M4DnEY/rNC4PLXuR9ZJ/XkloDCeIzJCccs6J2dvbzMb1WYtcyrSsQoOJHwj0KxkFmsi2AgJ0CdyAj2pHrqzD2XzC6L/3zdtqByT8ANP9DhbiSRKo4i1PBdsDJCHBtQkEkntqVj6E2uR/qTQK/Sz9POfV5+KS/K0QJKJBkzuWD/z6fOFnQnBlg3+Gi+MOjcUpcWdKPRhGpDPx+l32bPhvmUcbQ6/60UXHGt6vELRmn9Z2Ya9ehxyY2iepsy1BCpIxNCXefuFoqP6VhiwfCy21a5lTDx966hV5OQZMLKBoAkTCEX1ii2ypbJ848di0cOGVHsG3ICSEnQkY1mbXdpyXZAhbox5nk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8302.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261021121427099003)(3023799007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(38070700021)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VjE4U0NHeVpMVUkzaFV2NWVXeXAvanQ1d1R0dnBWNWZXSlJZNC9QSFh6WVR3?=
 =?utf-8?B?dzJtQnp0b2JoVW0yNHRnUWhtYXB2WHR4Z1BTOXNSazE1bytwREdGZXdKcjR2?=
 =?utf-8?B?S2w4am0xdC9JOEttbWR2dlJBeDNKUzhKb0J4ZmJJSll1WEpSZGRKYmJNdlNG?=
 =?utf-8?B?cE4zSE1BM28yeTZTY05MNmE0bm1rWExIMExqcm90MnR6Y2V3WTFPYUxENEVo?=
 =?utf-8?B?TnpEejdoWTZoNjBwbHRPWVpiNnBSbWI2Q1A5Y3MwVWp5bk1MZ3pQUkZwMUht?=
 =?utf-8?B?NlVWUllwWlNpWjZqeUZpL0pLUXNNa0ZITGFsM3BDQVFvMnJ1dDhyRERjZm82?=
 =?utf-8?B?MlhSeEtqdmpUL28zMWpoVHNyalpxZXJKWE80UElzc0N2TmFDTVo3M0U2bzcr?=
 =?utf-8?B?OFJXMkV2WnIxeFZobGF4eFk2bFBWOUJjNGp4a3doSjRnK1pMQ080dHdtSVhV?=
 =?utf-8?B?eVNpc0ZPWGJMdTY0bEpqQkt0d0RFZUx0aWFXQjJEcTZSZk9aVDU4Ym9Mc3h0?=
 =?utf-8?B?UlJ1QXc0cTU3WUFxMzhzdFZxejNPMkRVdHNDcXY4NXY5QlRNYUdlVFoxQmxI?=
 =?utf-8?B?bkhCR3lyWVo5bHBsR1RpcG5RakQ5RGNDWldtL21xMFBseDA3aVlpanF3eTJK?=
 =?utf-8?B?Z3NKa0ZKUVFwcnRvWEg2cEh5bWc5MTFlTjJGbWlVbGRIZmNGOGl5UWxnNWhr?=
 =?utf-8?B?M3FMeEdsSmZjV0dWVm9Pb2tJWEtjZ1Fid0ZZQVo0dk1Ndm9ObjA2LzJvZXUv?=
 =?utf-8?B?ZEY0cTluT3N4Tms3L3Rldk50WlZWcTUxWjN3V0tMNmRwdkRWSzFqa2lKdkNF?=
 =?utf-8?B?RlgySEVVODlRcmU2OXMySC9KTWE5dm5zMXRQdUlVNzhWSTNLUnNHd1VJUVl5?=
 =?utf-8?B?NWFGeEc4U1NPenRBTk02TDVSQnVnanhEL2J1OG5ERkp4Y1FkOXRsd0VYYVd1?=
 =?utf-8?B?TUpoa2s3bXZjVzlaMldYUUVUQzlTTGsrK2loRXZpbnJHcmhUM053OGxwU2NN?=
 =?utf-8?B?MGxUQjYxUXEvdTZsZ2RsVHFaODdxQ1FNcHkwMHJsSDc0ZFY1d3d5STlFSGNR?=
 =?utf-8?B?NHV0bGgwTWMxcllPNjFLejZ3ZmpNSVlDd0lURkl5U1ppYVlPOVViSUxJYmtq?=
 =?utf-8?B?RTZ3R0VZMHlLdjlnNnJCdGdJNTNabTdQeFBqUGV2V2ZkUHRrV01mK09RNFF4?=
 =?utf-8?B?djlhS3ptakJJY1h6ekJMQXFwbVg3WVZ1NVdqK2QxQ0tmQVBIc2ZyU1REREdX?=
 =?utf-8?B?OFBoNm1ZNGkzQm5QSGpQZjlyM3BmWHIyc2lWaTRsWU1EU2oxNDYxQnQyMEp0?=
 =?utf-8?B?Y3E4U3hjWW5Xb1NPWVRFUmRvVUpXZzZqdG50ZEQxVWJhSEFlemxybjl6RXg4?=
 =?utf-8?B?WjRLUnJJYVZxWk5hUVVjUWt1SGZuQ3Z0TzNRTVF0ajJPbmRKVTROUUNBdGh5?=
 =?utf-8?B?ZzdEZWxjZzFYQktMZGJiOVlKUFFDMXNUam5BSkhtLzU5cEwxWHgwRUNQZ3No?=
 =?utf-8?B?ZDlVWGt5OTZuazg3QndhM3B5QUNDUU4wMkpxQ3J0TTE3aVcvSWNIc2xnTWVk?=
 =?utf-8?B?dzFnWmFiKzNWZEF1blN3S3YzT2NLQU9mRFI2U0ZGQTIyd1ZiVy8wV01jemhm?=
 =?utf-8?B?ZEp0d3k1YjBUUnAwMzlBb2dub2pvb3p6Z0tObm9TOFlqNVZLNFFsNFdSQi92?=
 =?utf-8?B?em5VRDd4VjJKTVltTjVUM20rbFpIdkJRV3NxWlNNNmV5Y0hveUtaTUVBVUZM?=
 =?utf-8?B?eHhwRW5VTFMrb0lJMWJhQ1g2TFl6OGw3UWNZQkxTb2Y5bW03ekVPQ0RHMGg3?=
 =?utf-8?B?Q1c3RHEvTFZRdmpVSzNJWVN4UzZ1TVFxZlJvUVN4VDVRWFNUczAvbFkrNnRR?=
 =?utf-8?B?NFhvcHZvR2orQ3o2NlQvL0Y2QTlSOVhGUGVDRFJybTRORnB6VDVwNW5mN29T?=
 =?utf-8?B?ZC9PT1p0QVdkOVJ6Y25kSFo2Uy9sZkEweWt6alJFNlR3cnhmS0xURER0OEYw?=
 =?utf-8?B?N0IrN201QmMraFRzUUtqRzAwNm1jYmVDMjBPdGRlbi94bVJvV2puYXlXcm1M?=
 =?utf-8?B?K1FrZUZVNDliQ2N4R3Ntd0lJcGlaemtKMVdXeDJkWC8vamw1aVFFUEc3dWk5?=
 =?utf-8?B?QnlMQmdSZzdWY21TY3V3NWkxTWxmWFd5MkxvNnBlaDJrVkZIRnBlRjVWRE5T?=
 =?utf-8?B?Kzh4TDVwZHlFMTVsdFFTRUk2emc4NTMyMHozTzhtN1FZL3JhbXdTOVVVOWJN?=
 =?utf-8?B?WDNJWW5hN0lzTElQUkp6MEJrS2dONWFBaktNRzdvZzkzazJ4R0JXZkplVWln?=
 =?utf-8?B?Q0VaMlpDY2lmVFhQRytjdnh6cW1tN1kwYkp0ZTZEcUNWc0RBMnp5bG16NmVI?=
 =?utf-8?Q?b8WB9neieJ1KMg9yZNlJiSxJOvLtAXY/y1o2eDFtUAmbl?=
x-ms-exchange-antispam-messagedata-1: mWDMzpzd27Q4Pg==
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
X-Exchange-RoutingPolicyChecked: WhbMpG2ezuHBuFNmbX8kLeFPXlTsuIQkTGuESubt/wLq4YuK+RLXQiYsvwTqc3Y/3CSl6LjtRe1c9lfoA/c806G3HqlYWYWzjegQrg2SWzvTcgtVUSG8JGXBqcxe8X0Qhz39TjGbVsFNosuLlCpNPe5snm5ppgzbMGu+xJH/mdhWjHfCtD7+eM4waBdKmplnK199yqfmsZTk5bOGa/jX///+CX7h3RXSMSHGieF0+rPwHNH2Mxf5XPe+/qD9k14LsNhcIkfB2zgYbxywhEP0AgAIIi1bqeceDcx1C0asJ6rCU2gycZbyRSMSUVc89iMz1Q3K75UPybKj35J8f33ANg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8302.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c84f4f7d-5c6c-4f96-a5a6-08df55e33bf0
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 10:57:36.0812
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7/aVklRrBjbxXXMhRG7UAkgViDANuTpMPOhWqR1LU7UeMMd+EF2qbv9j459fZyjAE+h5QVE0RLhLejlm/mUVWxuOt8c869Y+uKs+kTtKjAQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8667
X-OriginatorOrg: intel.com

DQo+IE9uIFR1ZSwgRGVjIDA4LCAyMDI2IGF0IDAzOjE0OjQzUE0gKzAwMDAsIFJlc2hldG92YSwg
RWxlbmEgd3JvdGU6DQo+IA0KPiA+IEd1ZXN0IGNhbiBpbmRpY2F0ZSB0byBUU00gZGlyZWN0bHkg
d2hlbiBpdCByZXF1ZXN0cyBhIG1lYXN1cmVtZW50DQo+ID4gY29sbGVjdGlvbiwgaS5lLiBmb3Ig
ZXhhbXBsZSBieSBpbnB1dHRpbmcgYSBub25jZSBwZXIgVERJLCBha2ENCj4gPiBUREcuVERJLldS
Lg0KPiA+DQo+ID4gQWdhaW4sIEkgdGhpbmsgd2UgYXJlIGluIGFncmVlbWVudCBvbiB3aGF0IHNo
b3VsZCBoYXBwZW4gYW5kIHdoYXQNCj4gPiBwcm9wZXJ0aWVzIGl0IHNob3VsZCBoYXZlLiBJIGp1
c3QgZG9udCB3YW50IHRvIHJlbHkgb24gaG9zdC9LVk0gdG8NCj4gPiBvcmNoZXN0cmF0ZSB0aGlz
IGFuZCBjb21wbGljYXRlIHRoYXQgcGFydCBvZiBjb2RlLg0KPiANCj4gSSdtIG5vdCByZWFsbHkg
dW5kZXJzdGFuZGluZyB0aGlzIGZsb3cuDQoNCkkgd2lsbCBzaGFyZSBjb21wbGV0ZSBmbG93cyBh
IGJpdCBsYXRlciB3aGVuIEkgZ290IHRoZW0gc2V0dGxlZCBpbnRlcm5hbGx5LiANCg0KPiANCj4g
QXQgdGhlIGVuZCBvZiB0aGUgZGF5IHRoZSBob3N0IG5lZWRzICp0d28qIGRpZmZlcmVudCB3YXlz
IHRvIHRyaWdnZXINCj4gY29sbGVjdGlvbi4NCg0KWWVzLCBob3N0IHdpbGwgaGF2ZSBhIHdheSB0
byB0cmlnZ2VyIGNvbGxlY3Rpb24gZm9yIGl0c2VsZiBhbmQgb24gYmVoYWxmIA0Kb2YgYSBndWVz
dC4gQW5kIHRoZXNlIHdpbGwgYmUgaW5kZXBlbmRlbnQgY29sbGVjdGlvbnMgbm90IGFmZmVjdGlu
Zw0Kc3RhdGUgb2YgZWFjaCBvdGhlci4gDQoNClRoZXJlIGFyZSB0d28gbWFpbiBvcHRpb25zIHRv
IGRvIHRoaXM6DQoNCjEuIFJlcXVpcmUgaG9zdCB0byBpbmRpY2F0ZSB0byBUU00gd2hhdCB0aGlz
IHBhcnRpY3VsYXIgY29sbGVjdGlvbiBpcyBmb3INCihob3N0IG9yIGd1ZXN0KSBhbmQgcG90ZW50
aWFsbHkgZm9yIHdoYXQgZ3Vlc3QgVk0uIA0KQmFzZWQgb24gdGhpcyBpbmZvLCBUU00ga25vd3Mg
d2hhdCBkaWdlc3QgdG8gcmVmcmVzaCwgZXRjLiANCg0KMi4gRG8gbm90IHJlcXVpcmUgaG9zdCB0
byBpbmRpY2F0ZSB0aGlzLiBBc3N1bWUgYW55IGNvbGxlY3Rpb24gaXMNCmZvciB0aGUgaG9zdCB1
bmxlc3MgdGhlcmUgaXMgYSBzZWN1cmUgaW5kaWNhdG9yIHRoYXQgaXQgaXMgZnJvbSBhDQpndWVz
dC4gR3Vlc3QgY2FuIHByb3ZpZGUgdGhpcyBpbmRpY2F0aW9uIHRvIFRTTSBzZWN1cmVseS4NCg0K
SSBhbSBzYXlpbmcgSSBhbSB0cnlpbmcgdG8gZG8gb3B0aW9uIDIgaGVyZS4gDQoNClRoZXJlIGlz
IGFsc28gaW50ZXJlc3RpbmcgYW5nbGUgaGVyZSB3cnQgdG8gZ3Vlc3QgY29sbGVjdGlvbiAoQWxl
eGV5IGFsc28gY2FwdHVyZWQgaXQNCmluIGhpcyBsYXN0IGVtYWlsKS4gR3Vlc3RzIGNhbiBhc2sg
Zm9yIG1lYXN1cmVtZW50cyBhbnkgdGltZQ0Kd2l0aCBndWVzdCBwcm92aWRlZCBub25jZXMgYW5k
IHNob3VsZCBnZXQgZnJvbSBUU00gYSBkaWdlc3QNCmNvdmVyaW5nIGl0LiBOb3cgVFNNIGhhcyB0
d28gb3B0aW9uczoNCg0KMS4gUHJvdmlkZSBtZWFzdXJlbWVudHMgcGVyIGRldmljZQ0KKHdoYXQg
QWxleGV5IGV4cGxhaW5lZCBoYXBwZW5zIGZvciBBTUQpDQpBIGRpZ2VzdCBpcyBrZXB0IHBlciBk
ZXZpY2UsIHNvIGFueSBzdWJzZXF1ZW50IG1lYXN1cmVtZW50IGNvbGxlY3Rpb24NCmZyb20gYW55
IGd1ZXN0IG9uIHRoaXMgZGV2aWNlIHdpbGwgdXBkYXRlIGEgZGlnZXN0Lg0KU28sIGRpZ2VzdCBy
ZWZsZWN0cyBsYXRlc3QgbWVhc3VyZW1lbnQgZG9uZSBvbiB0aGlzIGRldmljZSBieSBhbnkgZ3Vl
c3QuDQpUaGlzIG9wdGlvbiBpcyBzaW1wbGVyIHRvIGltcGxlbWVudCBvbiBGVywgYnV0IHdvdWxk
IHJlcXVpcmUgc29tZQ0Kb3JjaGVzdHJhdGlvbiB0byBlbnN1cmUgdGhhdCBndWVzdHMgZG9udCBE
b1MgZWFjaCBvdGhlciBvbiB0aGlzDQppbnRlbnRpb25hbGx5IG9yIHVuaW50ZW50aW9uYWxseS4g
DQoNCjIuIFByb3ZpZGUgbWVhc3VyZW1lbnRzIHBlciBUREkNCih0aGlzIGlzIHdoZXJlIEkgYW0g
Y3VycmVudGx5IGxvb2tpbmcvaW52ZXN0aWdhdGluZykNCkEgZGlnZXN0IGluIHRoaXMgY2FzZSB3
b3VsZCBiZSBrZXB0IHBlciBUREksIGFsbG93aW5nDQpkaWZmZXJlbnQgZ3Vlc3RzIHJlcXVlc3Qg
aW5kZXBlbmRlbnRseSBhbmQgY29uY3VycmVudGx5DQpkZXZpY2UgbWVhc3VyZW1lbnRzLiBEaWdl
c3QgaW4gdGhpcyBjYXNlIHJlZmxlY3RzIGxhdGVzdA0KbWVhc3VyZW1lbnRzIG9uIHRoaXMgZGV2
aWNlIHJlcXVlc3RlZCBmb3IgYSBwYXJ0aWN1bGFyIGd1ZXN0Lg0KVGhpcyBvcHRpb24gaXMgaGFy
ZGVyIHRvIGltcGxlbWVudCBvbiBGVywgYnV0IGl0IGZlZWxzIGl0DQpwdXRzIGxlc3MgcmVzdHJp
Y3Rpb24gb24gU1cgbGF5ZXIgYWJvdmUgc2luY2Ugd2UgZG9udCBoYXZlDQp0byB3b3JyeSBhYm91
dCBkaWZmZXJlbnQgZ3Vlc3RzIHJlcXVlc3RpbmcgbWVhc3VyZW1lbnRzIA0KYXQgdGhlIHNhbWUg
dGltZS4gDQoNCkFueSB0aG91Z2h0cz8gDQoNCkJlc3QgUmVnYXJkcywNCkVsZW5hLg0KDQoNCg==
