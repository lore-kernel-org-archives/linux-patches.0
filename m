Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796906975;
	b=z5XOpIBIIPKJfKmOEAJ7YT3ckZY1jeUqW6A7xkfmRqGNm6TZSdRf2eEtAVdlEIS5zbyg
	 IT6oP4bXd9eaDtWpQxI6pph+K/20hYksIBBFBZMWyDS0OzOiEjHO0jgh8KCuUCtRTGy9F
	 VbjuPiXb7NrLnn7rduaJxTBkmboVRHL/onyWcyDMxdrx6QjKZEiY81ERHvGNoRhkZRNNB
	 XDo9u4fYnoYBravxlBaHlXoM2ghxruG9IDzLaO3kFI6VuAu95xFBSEPFrR5cksqgMZ0Pe
	 piia6baZirPE/rKDQ4p0t18YaQVblNZehQI4FydTO468FzTEQ00jwdxrhqVsRnyCaVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906975;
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
	bh=lTKLRuKIK0vbbM0aj7bDXcj2ey/jVoKO2/Q14f9NdDQ=;
	b=x7HOSaaMleVcIb8pF2XLaZ3wWFvX9HWFwr7a0ODQ33uhjXW7a3VRDqBq5VCoTtwAne+t
	 Izd3u+PpCeU2HyMIuMdxzQtJhiJlPZY5Jc0Famp8WtJ42mZ4LLHXXtHJ/P1UKs7WHhGxE
	 sPbU+7xEFOF8vK3GWwjWI1Uk0yniqfojbLGHKKre4+TJEVtn4bFVlA9obKib2Jr/QD0fp
	 25o8+1GifSPDXZkNKgt0JoZ5uOqko9oQaYWSMiWPI+S+pNMWsRumeZmQS4AWdQvCTGEAU
	 zhg7EPoNlBZ3+VSYZ/B1ERY6ri2PY0V0EBKHHSXPoN3gwL1OPukOPXM6rXZoQNQrwqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TXmb6hll;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBC8606A682;
	Thu, 10 Dec 2026 12:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBBC8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TXmb6hll
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796906974; x=1828442974;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=lTKLRuKIK0vbbM0aj7bDXcj2ey/jVoKO2/Q14f9NdDQ=;
  b=TXmb6hll9yEmhfc4zE1UCRDNVGc36eVXOkpjyEAWpkLMLZ192GpF99vq
   UmAFWA/HM1FGHr1BCeX+tBeMsqbpvItgNS4iP/SpUAgafaruuAL6XwmVp
   ZTXvsD9Ya6/KNgO6K6KujqogK7xmoyP0t1oVX5l7gLwUyUrUrBcZmr112
   OMPfcWRVoulR/S5qTjVLBZRzcAirvqeCAPFHL/hu9hrLZ9V9bPciRqtUD
   +OSFU8eRxOuaTBFusj001/p780bUNK4hGsp1mH8SzhnO+e6oIx4wCKxbm
   N9uqGLJFNUjj9MWt4kthnXbAtSaFOIzpwhL/sdXK0zCtBXdDuA5OC4B02
   w==;
X-CSE-ConnectionGUID: snGMd8fhQqS+locwraUqzA==
X-CSE-MsgGUID: yBaC/EQoTqyapKXg7kDD9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5795628"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5795628"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:49:33 -0800
X-CSE-ConnectionGUID: YSYPoeFmQqKHA3fek/3pPw==
X-CSE-MsgGUID: PGHini01QF+OxOco2Hj5Bw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17530515"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:49:32 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 04:49:32 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:49:32 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.68) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 04:49:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SjkKMRw308mgP5mbuueFMarPd0W5EcFyXDZN9NS/WhZttlowe9cBYjeQdvqNROBlvlpCkfPhtj7RLs0WgCniQGk2LKXasSUlPUwYsiKZP5ZnUJWYdkIF1ygKxuDTaLB3J3BJFGTThC9jhZGATIECakjB3h9n63TI8DiNqhvzCCFez8W0H6z1JBI6x9LHIWmHKkH8Q0Czl/oA6zErCWtssxUXoT3xjUcscouiLhSCvJgm8RHSUytM+NL0zvCYvhbCxdpKEPxnv1d4LTATGkCK3zwvobYnBEBK7i865fZkUsl9doe/CQ44nfUxcotoTH2FamRekFCvZmL4jfVtLO+ZbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lTKLRuKIK0vbbM0aj7bDXcj2ey/jVoKO2/Q14f9NdDQ=;
 b=KvRXW6RcjHZ1uXzxhlCDesyyJMj7tylkmkNaq/g4ipc5tlXQQEDvAW1XkyWBcMDObNy0vevv8n5OdOX7JJ/Z4StIcHxCi18PXzqdrlR/oBG45EFepnZXoiq2/H2+H6EQRabPWGOGL+y1zUkdkKhsK/NOFjrzAh3ckj24qzYKSQGNIuWdpWSLvANJ4uPJbV2SFg59mVnTAo2ReYS10tpvD81vfTwZWCQu+gcN3y7HvwZdugk5tyiPyKh9Khii3MmOCsfULKAg+macT/RQveWS4DGeSQbQ8gTw2gGhW3xptLlIfG3KZNRPoAn1ze0ni0Xh2RtPs7DwtJkGiyOYMBo8Ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA0PR11MB8302.namprd11.prod.outlook.com (2603:10b6:208:482::10)
 by SJ5PPF8A8418B02.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::840) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 12:49:27 +0000
Received: from IA0PR11MB8302.namprd11.prod.outlook.com
 ([fe80::26a4:25ce:2ec1:26fd]) by IA0PR11MB8302.namprd11.prod.outlook.com
 ([fe80::26a4:25ce:2ec1:26fd%3]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 12:49:27 +0000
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
Thread-Index: AQHdeyWEKwKtRMdZckWugrSpaSDHNLc7yAwAgAK5UgCACFKIEIABZrSAgAjcpgCAAJZFAIABTu/wgABAqoCAAAGJQIAAB6cAgAAPbqCAAAjJAIABP6vwgAArIQCAAYPkAA==
Date: Thu, 10 Dec 2026 12:49:26 +0000
Message-ID: <IA0PR11MB8302B25FD73F82E74E7971C4E7542@IA0PR11MB8302.namprd11.prod.outlook.com>
References: <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
 <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208154010.GY1074888@ziepe.ca>
 <IA0PR11MB83029DC1FE5F3035779FFB83E7552@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261209131840.GC1074888@ziepe.ca>
In-Reply-To: <20261209131840.GC1074888@ziepe.ca>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA0PR11MB8302:EE_|SJ5PPF8A8418B02:EE_
x-ms-office365-filtering-correlation-id: 851d7ba6-97c0-42d3-4b4d-08df56bc0652
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|10070799003|366016|7416014|11063799006|4143699003|5023799004|6133799003|18002099003|22082099003|3023799007|10067099003|261022105027099003|261022075727099003|56012099006|261026140227099003|261028144727099003|261021121427099003|261026121527099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info: bRrqDa+njVM/laKRas3DWUTue7gSMtGZceSWGMVb3AZaZS29GuhPYURXyYdRRCSgWHaYbxJo31/ou76EKLf00UaRbJm26hY7VaNwuitYFywkxmfjHazl6DEv9i/Q87rDZAv/iudIfJqzdCtcKmHE1AUnIUS264tIK75bdNxNExAoUUEp1NfRyJou+VC/V498MIym58eaG/pT27kIRR/+xwq847JeeHtl+VaeI5eLdTP95zZdvjczE6MIoxnKV88Tdd7blOIKYo75Cp1cuIgugw0pcIxvi6KNCmrIRQ22Sg7w/cMZZv9pkIQUBx7dk/MeHdpt0/DHQCVSvP5aj+mlICJSxL+xKNyTHatv73+vMZz00XLjinFWU/zBBoO+sbM98bw6/TfP+7GCZThAeZGsV5bIRX6mRt5K6/pDA6KpX/JLrAtoOcHyVOL+sTh67bRYJztlqbHhRNYZz5FuvFetF+ZShv4YfOjLzQfolNljvKK3tEHTO7cre6SN31tsoLJ1rF61+TQ3PHV7RpzT9zu2Gp94ZVi1TlRx/XhWZOtNCx1HLcfaevv1el8WysB66fMD0jV6DoD1ozKDDb+faHcrm4xh0agJ54JVsAe35QJgC/NqEVsuddq1JLJnLQ5Uah3owQXdj5w+uGmy8viUmwyn/ncxozj1YWwiwhKMacfGtzK+I/h1BI3KG/r3ppaAA78KjJSbynsbxHEF9UbsHj41aBZXx+67D2ACBb7jA8rxJz8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8302.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(10070799003)(366016)(7416014)(11063799006)(4143699003)(5023799004)(6133799003)(18002099003)(22082099003)(3023799007)(10067099003)(261022105027099003)(261022075727099003)(56012099006)(261026140227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261102123227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QU1wK0dnOHdHeE0wYzZ3d25TTnF3blFhaTN0d002ckp0RVVjRzVIa1ZXUk56?=
 =?utf-8?B?ZXhqdjcrUm1BNFd4WlZzQXdQSEE4aWlndTRoMVMzZUFoUW8zWGpwdEhQTTh6?=
 =?utf-8?B?SytVWFBFUER4bDdBSUpTdytpU3ZPdVBiQUIvMVIrbnBZUkNDaTkzMTQ5cko5?=
 =?utf-8?B?K3VocHp4NnE0RFU5U0wyMVdzbjFYOER0YndFckliRzYycGlRaHlqTjFETEsr?=
 =?utf-8?B?SG9wUitRb2FMbnFJazhCQXRCTTdZem1PVXBoL3FvcmpLWEsrTUNmcmRTZlRK?=
 =?utf-8?B?MEU3Kzl3TXFHMmZSTHNGUkV5NDVXRkxQSUpveXNObzNkTC9NSEhDdGJDZ3RJ?=
 =?utf-8?B?cnFOdTZuUkFrdk5jTFIyaGFHTmY0MVpFa1FLV2RLdEFvSXJpTm44dktKVE8w?=
 =?utf-8?B?cTNKQ1h3UU9US0ErVkdSd2JrY0VIR1N2TS90REt5YkpodlozMW1ZYmdSRnp6?=
 =?utf-8?B?OHhIakhmdEMyS2Q5MGx3dW4yNTZTRjNUelZUd1VjZzhxTzFKcldwb1dLM2Y5?=
 =?utf-8?B?MG8rMk0raWNzYzBOUHdFNlRIUmUwajJuMTRPUVpoVjBLWjVEbDY5b3pCSEN2?=
 =?utf-8?B?R3pMK2k2NkZuTlRDaVBqYXpMRm90d2R4NXAwTXFtbktxeThYMXJTb1VVV0Fi?=
 =?utf-8?B?bVBRdFhPMmRsc2ZFMDBKRTZMVkk1KzV0NG9lL1VBSHFmZEg1clBtd0VJTTBR?=
 =?utf-8?B?ZlozUUVTeExJNk1ZNFU2S2YvN3ZhTGk3RlJTb3R3OHBWTjVjTnIzWFZBaTBM?=
 =?utf-8?B?cmpxYUtzSXZkYVVBejZuckpzZTNCSEpTOG5EZFd1SXJaWGRWcWdtcjQ5MVBQ?=
 =?utf-8?B?OUE5QmRNNkNDYlhNUlVrUXlyMTd0bStSU0RPMis5NU0wbStQSisxdTRFZXU2?=
 =?utf-8?B?bjVEek1BSUF3b3AzUWs4NHlYdEFWMnB2ZDlleUhCc0Ivc05UVWdEOTVCMmZO?=
 =?utf-8?B?SGw4bzhqMjJLZ2pjVExhNEZDZDFSYk1GdHQyaVpDaUVIQm0wT1hoY2Qxd3lq?=
 =?utf-8?B?TDBQdzZ1TVp2S2ZPeVd2TndSK3hTNDJnY014NUJZSEtWbTh5VzJjSjZQb3dy?=
 =?utf-8?B?NEo2U3VJZWtjcHRtU0hHdXRLQjRXZjI0djZnelNvTzBYT2s5WUdLeFRXRExj?=
 =?utf-8?B?bU9FOFhJM2VSNExjbWRZS1lFQWtqdjdqOXF6SGlzbUpyeit4NzRGVFY4dU9C?=
 =?utf-8?B?NkdIWjNUSC9kVTkxTzREQUFLa2ZzdWd3RlBMUE0yNEQvenJtRHlFK0RTaXZk?=
 =?utf-8?B?NVdlU0pBd1AxS29vZmJneGkybEliNTE3b09KbDVRUnRRUVg1Qzk4QUM5dkU0?=
 =?utf-8?B?MjJibzJmL1VJRThKQllNK2dJZTZmV2FHeE5jMitwZXBWSUJNM1RqcEVHcW1s?=
 =?utf-8?B?aEJQV2kxOFd3UXNoNXhqb2tUcGVWd05SNnZlWk9qWGhLM3lrWVdUVGN3Z0Rk?=
 =?utf-8?B?ZUY1ci9PSFhhZ3U0YUY5RHdVNDJYc09HNy85Tkg4ME9uLytvcXdOQ0xHSmts?=
 =?utf-8?B?YnFYMlFqbG96aUhlMU9zSTRDWUgvSzVEMDBkZEw4b2RUYWFBU2hNUllrVDR1?=
 =?utf-8?B?R1ljaktkY3F4QWliQVFzUk5VK05SU2RvODBTSW1qeVpZMzFFYlFDVFhTUW5L?=
 =?utf-8?B?N0xVajBPTUVKOFVINGdoZGoza0pReUVTUHR6ZzdKVXloM2V0OVZmanppOGsv?=
 =?utf-8?B?SnlHcS9NYnF4a3ZEWk5yUXp4ZmxEbUN2eHZuUU40ZitRT3BOaUpQYVpPdUZz?=
 =?utf-8?B?MkRjajRGeW1ua0Qzd1NSdWJnbjZnbXZwVGtDcmswYUE2UjFTakdQUWg2TE5P?=
 =?utf-8?B?bXBXR2NMa0VUK25JQU1qV2phV0U4bWROcjRPNmFEWEs2YTVqL3hrNnJ1R0Fl?=
 =?utf-8?B?SlRKZFQ1a2JTRHA4cG16VkVFaHpIaUpBMHptd2Zla0xLMW9RbGZNYXJ0YWZy?=
 =?utf-8?B?d2Y5a2lFcTNYTDViOW9wSWJJK3ZjSnZubWxGWHZiTVg5ajBOR01DUGtPSmQx?=
 =?utf-8?B?dzJWSWp2RVZlNGJudXViQVkxTEcxanRoaU4waVk3OS9lU3FJb0ZCZFBVNWh4?=
 =?utf-8?B?bTI5SDk2OUhNS0dYQzhVcXovWUo3S1lNL1dCTktGYks0ZFVmbHg3NlJ1NWUw?=
 =?utf-8?B?QnZHWFFLUS9WaDB3SDJZN1c3T2VTUFgwUUdpdVdLRmNPV0hUZ3ZXWTJMb2ZE?=
 =?utf-8?B?ZTloWjY2elZLV0FHdW5uV3BWckczbzdjelB2V0ZIMDEwSjl2UTk0OGhjYW04?=
 =?utf-8?B?M0RJMWJiRVFBSEozME05UHdhQ2swSHhiWkhtQVpMNDl4a1Q3NlpRNk5FT1RV?=
 =?utf-8?B?TDZXbitPeWlCUmhLS29UVFVzS0JTTGwvakFqTGpCa1ZXQzhKQWltNFduK1pS?=
 =?utf-8?Q?S7BTQHX8qRK3ADMOG/hEYIly0Sy0NgMJv3BbHfCkjvYqL?=
x-ms-exchange-antispam-messagedata-1: ixCa4jG+/lRYFQ==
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
X-Exchange-RoutingPolicyChecked: j3K7XXpcWTuy+1Mhs40d6SRCQxKhQTHvUNXOSxFiZTBfkqHJhE46rnRhBoVFY/xRkP9Qd40RHVBOIVdUNxHuYgm1dAz0M4Qe2PaGNeIRidv8SXlh3PMLF0Ur5XVZqha5Jzal4gPyOIV5WxznxZrgsbLogpQn3V7CGtQX0ax61bKNwElxzZ8F2YjWYJcuY0FhSgMddv6tyi8So+kSUv8f8DYP5QTjtxHTpxySgbiH8R9hxmRz0AJjPFdQdZxkBTcvX7mP1/lGtEzNr9RYekyzys2KKS5tJx1RpxrOp8ORpxXVA/bMlJ99voZZHPNtEPQOuZdTOz0XUMAKfHhEiowq0g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8302.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 851d7ba6-97c0-42d3-4b4d-08df56bc0652
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 12:49:26.9177
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wX7VADzRs3oAeDC9FXeTkbFyXho1PEe0ixazTwbK3r+Do3ViyahXh0TCqIFt6kYvfHFRkK3aUtLIEKjm9flJq9MGxT0yk2gJJVLILLJ1BeI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF8A8418B02
X-OriginatorOrg: intel.com

DQo+IA0KPiBPbiBXZWQsIERlYyAwOSwgMjAyNiBhdCAxMDo1NzozNkFNICswMDAwLCBSZXNoZXRv
dmEsIEVsZW5hIHdyb3RlOg0KPiA+DQo+ID4gPiBPbiBUdWUsIERlYyAwOCwgMjAyNiBhdCAwMzox
NDo0M1BNICswMDAwLCBSZXNoZXRvdmEsIEVsZW5hIHdyb3RlOg0KPiA+ID4NCj4gPiA+ID4gR3Vl
c3QgY2FuIGluZGljYXRlIHRvIFRTTSBkaXJlY3RseSB3aGVuIGl0IHJlcXVlc3RzIGEgbWVhc3Vy
ZW1lbnQNCj4gPiA+ID4gY29sbGVjdGlvbiwgaS5lLiBmb3IgZXhhbXBsZSBieSBpbnB1dHRpbmcg
YSBub25jZSBwZXIgVERJLCBha2ENCj4gPiA+ID4gVERHLlRESS5XUi4NCj4gPiA+ID4NCj4gPiA+
ID4gQWdhaW4sIEkgdGhpbmsgd2UgYXJlIGluIGFncmVlbWVudCBvbiB3aGF0IHNob3VsZCBoYXBw
ZW4gYW5kIHdoYXQNCj4gPiA+ID4gcHJvcGVydGllcyBpdCBzaG91bGQgaGF2ZS4gSSBqdXN0IGRv
bnQgd2FudCB0byByZWx5IG9uIGhvc3QvS1ZNIHRvDQo+ID4gPiA+IG9yY2hlc3RyYXRlIHRoaXMg
YW5kIGNvbXBsaWNhdGUgdGhhdCBwYXJ0IG9mIGNvZGUuDQo+ID4gPg0KPiA+ID4gSSdtIG5vdCBy
ZWFsbHkgdW5kZXJzdGFuZGluZyB0aGlzIGZsb3cuDQo+ID4NCj4gPiBJIHdpbGwgc2hhcmUgY29t
cGxldGUgZmxvd3MgYSBiaXQgbGF0ZXIgd2hlbiBJIGdvdCB0aGVtIHNldHRsZWQgaW50ZXJuYWxs
eS4NCj4gPg0KPiA+ID4NCj4gPiA+IEF0IHRoZSBlbmQgb2YgdGhlIGRheSB0aGUgaG9zdCBuZWVk
cyAqdHdvKiBkaWZmZXJlbnQgd2F5cyB0byB0cmlnZ2VyDQo+ID4gPiBjb2xsZWN0aW9uLg0KPiA+
DQo+ID4gWWVzLCBob3N0IHdpbGwgaGF2ZSBhIHdheSB0byB0cmlnZ2VyIGNvbGxlY3Rpb24gZm9y
IGl0c2VsZiBhbmQgb24gYmVoYWxmDQo+ID4gb2YgYSBndWVzdC4gQW5kIHRoZXNlIHdpbGwgYmUg
aW5kZXBlbmRlbnQgY29sbGVjdGlvbnMgbm90IGFmZmVjdGluZw0KPiA+IHN0YXRlIG9mIGVhY2gg
b3RoZXIuDQo+ID4NCj4gPiBUaGVyZSBhcmUgdHdvIG1haW4gb3B0aW9ucyB0byBkbyB0aGlzOg0K
PiA+DQo+ID4gMS4gUmVxdWlyZSBob3N0IHRvIGluZGljYXRlIHRvIFRTTSB3aGF0IHRoaXMgcGFy
dGljdWxhciBjb2xsZWN0aW9uIGlzIGZvcg0KPiA+IChob3N0IG9yIGd1ZXN0KSBhbmQgcG90ZW50
aWFsbHkgZm9yIHdoYXQgZ3Vlc3QgVk0uDQo+ID4gQmFzZWQgb24gdGhpcyBpbmZvLCBUU00ga25v
d3Mgd2hhdCBkaWdlc3QgdG8gcmVmcmVzaCwgZXRjLg0KPiA+DQo+ID4gMi4gRG8gbm90IHJlcXVp
cmUgaG9zdCB0byBpbmRpY2F0ZSB0aGlzLiBBc3N1bWUgYW55IGNvbGxlY3Rpb24gaXMNCj4gPiBm
b3IgdGhlIGhvc3QgdW5sZXNzIHRoZXJlIGlzIGEgc2VjdXJlIGluZGljYXRvciB0aGF0IGl0IGlz
IGZyb20gYQ0KPiA+IGd1ZXN0LiBHdWVzdCBjYW4gcHJvdmlkZSB0aGlzIGluZGljYXRpb24gdG8g
VFNNIHNlY3VyZWx5Lg0KPiA+DQo+ID4gSSBhbSBzYXlpbmcgSSBhbSB0cnlpbmcgdG8gZG8gb3B0
aW9uIDIgaGVyZS4NCj4gDQo+IEkgZG9uJ3Qga25vdyBob3cgeW91IGNhbiBidWlsZCBhICJTZWN1
cmUgaW5kaWNhdG9yIi4gOigNCg0KVGhlcmUgYXJlIGRpZmZlcmVudCB3YXlzIHRvIGRvIGl0LiBU
RCBndWVzdHMgaGF2ZSBkaXJlY3QgaW5mYWNlIHRvDQpURFggTW9kdWxlIHZpYSBUREcuKiBjYWxs
cy4gQmVmb3JlIGEgZ3Vlc3QgYXNrcyBmb3IgbWVhc3VyZW1lbnQNCmZldGNoIGZyb20gYSBob3N0
ICh2aWEgR0hDSSBpbiBvdXIgY2FzZSksIGl0IGNhbiBpbnZva2UgVEJEDQpUREcuKiBjYWxsIHRv
IG5vdGlmeSBURFggTW9kdWxlIHRoYXQgaXQgaXMgYXNraW5nIGZvciBhIG1lYXN1cmVtZW50DQpy
ZXF1ZXN0IGZvciB0aGlzIFRESSB3aXRoIGEgZ2l2ZW4gbm9uY2UuIFRoaXMgaW5mb3JtYXRpb24g
Z2V0cw0KcmVjb3JkZWQgaW4gdGhlIFREWCBNb2R1bGUuIA0KDQpOZXh0LCB3aGVuIGhvc3QgaW52
b2tlcyBURFggbW9kdWxlIHRvIGRvIG1lYXN1cmVtZW50IGZldGNoDQpvbiBiZWhhbGYgb2YgZ3Vl
c3QgKGFuZCBwYXNzZXMgdGhlIGd1ZXN0IG5vbmNlIGFsc28pLCBURFggTW9kdWxlDQpiYXNlZCBv
biBlYXJsaWVyIHJlY29yZGVkIGluZm9ybWF0aW9uIGNhbiBkZXRlcm1pbmUgd2hvIGFza2VkDQpm
b3IgdGhpcyBtZWFzdXJlbWVudCByZXF1ZXN0IChnaXZlbiB0aGF0IG5vbmNlIHNob3VsZCBiZSBy
YW5kb20NCmFuZCBiaXQgZW5vdWdoIGNvbGxpc2lvbnMgYXJlIGltcHJvYmFibGUpIGFuZCB3b3Vs
ZCBrbm93IHRoYXQNCnRoaXMgdGhpcyBndWVzdCBhYm92ZSBhbmQgdXBkYXRlIGRpZ2VzdCByZXNw
ZWN0aXZlbHkgDQpvbmNlIGl0IGdldHMgbWVhc3VyZW1lbnRzLiAgSGF2aW5nIGhvc3QgaW5kaWNh
dGluZyBoaXMgb3duIG1lYXN1cmVtZW50DQp3aXRoIHNvbWUgaW5wdXQgYml0IGhlbHBzIGhlcmUg
YWxzbyBqdXN0IHRvIHNhdmUgdGltZSBmb3IgVERYDQptb2R1bGUgc2VhcmNoLCBidXQgaXQgaXMg
bm8gbG9uZ2VyIHJlcXVpcmVkLiANCg0KPiANCj4gPiBUaGVyZSBpcyBhbHNvIGludGVyZXN0aW5n
IGFuZ2xlIGhlcmUgd3J0IHRvIGd1ZXN0IGNvbGxlY3Rpb24gKEFsZXhleQ0KPiA+IGFsc28gY2Fw
dHVyZWQgaXQgaW4gaGlzIGxhc3QgZW1haWwpLiBHdWVzdHMgY2FuIGFzayBmb3IgbWVhc3VyZW1l
bnRzDQo+ID4gYW55IHRpbWUgd2l0aCBndWVzdCBwcm92aWRlZCBub25jZXMgYW5kIHNob3VsZCBn
ZXQgZnJvbSBUU00gYSBkaWdlc3QNCj4gPiBjb3ZlcmluZyBpdC4gTm93IFRTTSBoYXMgdHdvIG9w
dGlvbnM6DQo+ID4NCj4gPiAxLiBQcm92aWRlIG1lYXN1cmVtZW50cyBwZXIgZGV2aWNlDQo+ID4g
KHdoYXQgQWxleGV5IGV4cGxhaW5lZCBoYXBwZW5zIGZvciBBTUQpDQo+ID4gQSBkaWdlc3QgaXMg
a2VwdCBwZXIgZGV2aWNlLCBzbyBhbnkgc3Vic2VxdWVudCBtZWFzdXJlbWVudCBjb2xsZWN0aW9u
DQo+ID4gZnJvbSBhbnkgZ3Vlc3Qgb24gdGhpcyBkZXZpY2Ugd2lsbCB1cGRhdGUgYSBkaWdlc3Qu
DQo+ID4gU28sIGRpZ2VzdCByZWZsZWN0cyBsYXRlc3QgbWVhc3VyZW1lbnQgZG9uZSBvbiB0aGlz
IGRldmljZSBieSBhbnkgZ3Vlc3QuDQo+ID4gVGhpcyBvcHRpb24gaXMgc2ltcGxlciB0byBpbXBs
ZW1lbnQgb24gRlcsIGJ1dCB3b3VsZCByZXF1aXJlIHNvbWUNCj4gPiBvcmNoZXN0cmF0aW9uIHRv
IGVuc3VyZSB0aGF0IGd1ZXN0cyBkb250IERvUyBlYWNoIG90aGVyIG9uIHRoaXMNCj4gPiBpbnRl
bnRpb25hbGx5IG9yIHVuaW50ZW50aW9uYWxseS4NCj4gDQo+ID8/DQo+IA0KPiBUaGUgc3RvcmFn
ZSBvZiB0aGUgZ3Vlc3QgZGlnZXN0IG11c3QgYmUgMToxIHdpdGggYSBndWVzdCB2ZGV2aWNlLiBU
aGF0DQo+IGlzIG5vdCBvcHRpb25hbC4gSnVzdCBsaWtlIHdlIGNhbid0IGhhdmUgaG9zdHMgY29y
cnVwdCBkaWdlc3RzIGZvcg0KPiBndWVzdHMsIHlvdSBjYW4ndCBoYXZlIGd1ZXN0cyBjb3JydXB0
IGRpZ2VzdHMgZm9yIG90aGVyIGd1ZXN0cy4NCg0KQWdyZWUsIGkgd2FzIGxpc3RpbmcgaXQgZm9y
IGNvbXBsZXRlbmVzcyBoZXJlIHNpbmNlIEkgZ290IGlkZWEgdGhhdA0Kc29tZSB2ZW5kb3JzIG1p
Z2h0IGhhdmUgaW1wbGVtZW50ZWQgdGhpcyBhcHByb2FjaC4gQnV0IG1heWJlDQpJIG1pc3VuZGVy
c3Rvb2QuIA0KDQo+IA0KPiBJIHdvdWxkIGV4cGVjdCB0aGF0IGV2ZXJ5IGd1ZXN0IHZkZXZpY2Ug
aXMgMToxIHdpdGggYSBob3N0IHBkZXZpY2UsDQo+IHdoeSB3b3VsZG4ndCB0aGF0IGJlIHRydWU/
DQo+IA0KPiBJZiB5b3UgYXJlIHRoaW5raW5nIFNSSU9WLCANCg0KWWVzLCBJIGFtIHRoaW5raW5n
IGFib3V0IHRoaXMgY2FzZSBhbHNvLCBpdCBtdXN0IHdvcmsgYWxzbyBpbiB0aGlzIGNhc2UuIA0K
DQp0aGVuIGV2ZW4gdGhlIFRESVNQIGludGVyZmFjZSByZXBvcnQgaXMNCj4gdW5pcXVlIHBlci1W
RiBhbmQgY2Fubm90IGJlIGRpZ2VzdGVkIGludG8gYSBzaW5nbGUgUEYgcGRldmljZS4gTGV0DQo+
IGFsb25lIHRoZSBwZXItVkYgU1BETSBvcHRpb24uDQo+IA0KPiBJIHRoaW5rIHlvdSBicm9hZGx5
IGhhdmUgdHdvIGNob2ljZXMsIHlvdSBjcmVhdGUgYSB1bmlxdWUgcGRldmljZSBmb3INCj4gZXZl
cnkgZnVuY3Rpb24sIGluY2x1ZGluZyBWRlMsIHRoZW4gdGhlc2UgYXJlIDE6MSB0byB0aGUNCj4g
dmRldmljZS4gV2hlcmUgdGhlIGRpZ2VzdCBpcyBzdG9yZWQgZG9lc24ndCBtYXR0ZXINCj4gDQo+
IE9yIHlvdSBjcmVhdGUgcGRldmljZXMgb25seSBmb3IgU1BETSByZXNwb25kZXJzLCBpZSBQRnMg
YW5kIFZGcw0KPiBpbXBsZW1lbnRpbmcgRE9FLCBhbmQgdGhlbiB2ZGV2aWNlcyBhcmUgTjoxIHNv
bWV0aW1lcy4gSW4gdGhpcyBjYXNlDQo+IHlvdSBtdXN0IHN0b3JlIGl0IG9uIHRoZSB2ZGV2aWNl
LiBIb3dldmVyLCBOOjEgc2VlbXMgcHJvYmxlbWF0aWMgZm9yDQo+IHRoZSAidHNtIHByb3ZpZGVk
IG5vbmNlIiBvcHRpb24sIHlvdSBwcmV0dHkgbXVjaCBuZWVkIGRpZ2VzdCBzdG9yYWdlDQo+IHBl
ciBmdW5jdGlvbiB0byBpbXBsZW1lbnQgdGhhdC4NCg0KWWVzLCBkaWdlc3Qgc3RvcmFnZSBwZXIg
ZnVuY3Rpb24gaXMgd2hhdCBJIG1lYW50IHdoZW4gc2F5aW5nIHdlIG5lZWQNCnRvIHN0b3JlIGRp
Z2VzdCBwZXIgVERJLiBPdXIgbWluaW1hbCB1bml0IG9mIHRoZSBjb250cm9sIGlzIFRESQ0KaW4g
RlcsIHNvIHRoaXMgd2lsbCBoYXZlIGl0cyBURFNJUCByZXBvcnQgZGlnZXN0IGFuZCBpdHMgbWVh
c3VyZW1lbnQgZGlnZXN0LiANClRoZSBmYWN0IHRoYXQgYWxsIG1lYXN1cmVtZW50IHJlcXVlc3Rz
IGFyZSBoYW5kbGVkIGluIHByYWN0aWNlDQpieSBkZXZpY2UgUEYgaXMgc2VwYXJhdGUsIGJ1dCBn
dWVzdCByZXF1ZXN0cyBtZWFzdXJlbWVudHMgaW4gdGhlDQpjb250ZXh0IG9mIGEgVERJLCBub3Qg
UEYvcGh5c2ljYWwgZGV2aWNlICh3aGljaCBpdCBkb2VzbuKAmXQgZXZlbiBzZWUpLiANCg0KDQo+
IA0KPiA+IDIuIFByb3ZpZGUgbWVhc3VyZW1lbnRzIHBlciBUREkNCj4gPiAodGhpcyBpcyB3aGVy
ZSBJIGFtIGN1cnJlbnRseSBsb29raW5nL2ludmVzdGlnYXRpbmcpDQo+ID4gQSBkaWdlc3QgaW4g
dGhpcyBjYXNlIHdvdWxkIGJlIGtlcHQgcGVyIFRESSwgYWxsb3dpbmcNCj4gPiBkaWZmZXJlbnQg
Z3Vlc3RzIHJlcXVlc3QgaW5kZXBlbmRlbnRseSBhbmQgY29uY3VycmVudGx5DQo+ID4gZGV2aWNl
IG1lYXN1cmVtZW50cy4gRGlnZXN0IGluIHRoaXMgY2FzZSByZWZsZWN0cyBsYXRlc3QNCj4gPiBt
ZWFzdXJlbWVudHMgb24gdGhpcyBkZXZpY2UgcmVxdWVzdGVkIGZvciBhIHBhcnRpY3VsYXIgZ3Vl
c3QuDQo+ID4gVGhpcyBvcHRpb24gaXMgaGFyZGVyIHRvIGltcGxlbWVudCBvbiBGVywgYnV0IGl0
IGZlZWxzIGl0DQo+ID4gcHV0cyBsZXNzIHJlc3RyaWN0aW9uIG9uIFNXIGxheWVyIGFib3ZlIHNp
bmNlIHdlIGRvbnQgaGF2ZQ0KPiA+IHRvIHdvcnJ5IGFib3V0IGRpZmZlcmVudCBndWVzdHMgcmVx
dWVzdGluZyBtZWFzdXJlbWVudHMNCj4gPiBhdCB0aGUgc2FtZSB0aW1lLg0KPiANCj4gSXQgaXMg
T0ssIGJ1dCBhZ2FpbiBzZWUgYWJvdmUgYWJvdXQgInRzbSBwcm92aWRlZCBub25jZSIuIElmIHlv
dQ0KPiBleHBlY3QgYSBjb2xsZWN0aW9uIHRvIGhhcHBlbiBiZWZvcmUgdGhlIHZkZXZpY2UgaXMg
Y3JlYXRlZCB0aGVuIHlvdQ0KPiBjYW4ndCBzdG9yZSBpdCBvbiB0aGUgdmRldmljZS4NCg0KWWVz
LCBidXQgdGhpcyBjb2xsZWN0aW9uIHdpbGwgYmUgZG9uZSBvbmx5IGJ5IHRoZSBob3N0IHJpZ2h0
LCBub3QgZ3Vlc3Q/IA0KRm9yIGhvc3QgY29sbGVjdGlvbnMgd2Ugd2lsbCBzdG9yZSBpdCBvbiBv
dXIgYW5hbG9neSBvZiB0aGUgcGRldmljZS4gDQoNCg0KPiANCj4gSSBzdGlsbCBoYXZlbid0IGdv
dCBhIGNvbXBsZXRlIGV4cGxhbmF0aW9uIGZvciB3aGF0IHRoYXQgY3VzdG9tZXINCj4gd2FudHMg
b3V0IG9mICJ0c20gcHJvdmlkZWQgbm9uY2UiIHNvIElESy4NCg0KTWUgbmVpdGhlciwgd29yayBp
biBwcm9ncmVzcy4gDQoNCkJlc3QgUmVnYXJkcywNCkVsZW5hLg0KDQo+IA0KPiBKYXNvbg0KDQo=
