Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055528;
	b=C6UTJTJKBSx4Yaa2s51e6x6YBa1gKGloSjuq6gjNEogLVLu657/f2v/EW3imM6U/DmgT
	 e8HYVIeyvLcjw5SvR1kffKjrvHgGZTGwEym7q37rDNVqM8ckKAYxCY49EIVAj8WZ1CGsY
	 HnHAjljGILayR7Xep6LWhptnhyqU040Rtv6p3kbLL/QL/1F9LqJcJwPhYlBeOXfAQ5pGT
	 sTKX6TJMLgdTpjqv4Fh5K+VrtGabqsdF2CS26b0pqg5OLcq3GKAYN5IrIHQxOSKjLoqe/
	 3uNLpJftMj1rQcyJW5iMzmaiHFORoiyLydXvg9AADGwzHeRijublcLnsflj1OqHq9+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055528;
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
	bh=4WI2hnW/CleD3I2PXRmRp2O+9ijIEkhx6blRV77ZppU=;
	b=Qn3O2sE/O8y6Xb/ytNoRNrFEZc8PvVSE0CDx0geY5E+jrsiYZ16TZ6mEkAHkAzyx5Nlh
	 +/Bn1UyBshgTH1ULzLvNYnYXOhkUnM6q/+3AJm47AuvmoLtm7bJMJebAnVQ5M8J1SZwLc
	 m1lUKlD9EzZ6KpwxYLK9O79cVq7K3UaZFVWta8NHCgEt8hom97E5a+NrXvZPvyI8MB/3v
	 woZOw+BUkxv4zXGTEqS/UKhsvOepd2x8ZmaQumf1gccsyb1ygA6PlrYvfQaFd3Kclfijw
	 TdzMtFbviJ+viXsfKOHSYK0USSjFn9vSe5X35JpkwwHATGx+oYuz8EB1QewrqwyHBJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jTIuR6r8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20AF9606A320;
	Mon, 30 Nov 2026 16:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20AF9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jTIuR6r8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796055529; x=1827591529;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=4WI2hnW/CleD3I2PXRmRp2O+9ijIEkhx6blRV77ZppU=;
  b=jTIuR6r8Acm/WjPGb5Af89w3Wv3R5Mj/S0fPwnfIa/BtB70zbbJChKA1
   6qnrRKsemWUvkDvBDjEkeSAum9IosdGGgesFUc0y0XeXsI/tNZf97O6TB
   OBZ8p6tMxQ2riSM463KLzggiUCSaONbpSkAneKDBYFGFVM9q5yAUQOe+Y
   2xEw6gZ/lZkK4ct9/D7ZA7bIJVoaunVFPnRfQU6ClznuTZKCcZNr7024u
   LiQFTdiICVTAyRW1Mw+ucqJXBik6xXKpAnfHa5rghd+LEVGy4o6FaFuru
   ppIB9Wif6bqyECEW20bUkj8jr/FLFoe8XkcTHlX0QDmbpW1c+fIa+CxB6
   A==;
X-CSE-ConnectionGUID: 1TJoC1BIQUGnGjTBtArcKg==
X-CSE-MsgGUID: lyMxc6ocTWi+EcLPo8UwMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4891918"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4891918"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 08:18:34 -0800
X-CSE-ConnectionGUID: /f29uFTMRwmo48hE3NlNnA==
X-CSE-MsgGUID: 4jidAwn8R2OEbiRhz41vhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="12778184"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 08:18:34 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:18:32 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 08:18:32 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.71) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:18:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RfZQWis6lPDnjXFT81Xeh578UBPd2PXav4RTIIMDOy3lLa13RKIFXj03hSL5HxMqeNgQRSICUP75CmMIELL82n4V8SoD5mwrZQliNmtcF7vfni8OTDPDCHM+jGcamh2NSx607t6qbiqxLBuzy8a/QMov/NkBLkezeHQ+6FIzF7QlE8CxlQsK9aYYP083YYhwGhVRDynQ1CmVpvNVXAZE3iLFehD1hP0u1PAgmOW6ThsXaIEZnE5sOtj0mwYYiKpsxyH+yhAim9dVl3Y/rErd0nnkLRta3kl1E1yZfQnGftyslLsGXrHr57u9+oLkLpNNmxqxZiyWL84xp57kGcOtXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4WI2hnW/CleD3I2PXRmRp2O+9ijIEkhx6blRV77ZppU=;
 b=VvTa4+YTxVacHnC6R9dzHbhfCjzpmaAmlvMn+mRRRX2jZ8weY2d1hurUwMicGaYZ+PArLIRy+5sUqWWwlig5XBekR+AJCOqI3acLt8f8YwCpCohzV49KWCqSRdWMlauK18WxzavWpEGBjVIls9p8ruCA4v9VhMWMpIQuz2hoT80tvAbYJDVGV8KIo60B9Jw/wIWEjhGgAhaakY/hz9aqA5tcrIU6EJBuM0EwZ7N7Wp0/kQaiiCgSJIjt0SN7zv9XrxE6ueSWbD8uwbbtRul12I+1OZ4AbYkczbgwVv5jeRHXwJcl63+4sKY5y1Diok1FK7TrMOVbEdItklqJhMSJmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFA84FA90FC.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::43) by CYYPR11MB8359.namprd11.prod.outlook.com
 (2603:10b6:930:ca::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 16:18:29 +0000
Received: from DS4PPFA84FA90FC.namprd11.prod.outlook.com
 ([fe80::6aa4:1f69:47d6:56c7]) by DS4PPFA84FA90FC.namprd11.prod.outlook.com
 ([fe80::6aa4:1f69:47d6:56c7%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:18:28 +0000
From: "Reshetova, Elena" <elena.reshetova@intel.com>
To: Aneesh Kumar K.V <aneesh.kumar@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>
CC: "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>, Dan Williams
	<djbw@kernel.org>, Leon Romanovsky <leon@kernel.org>, Bjorn Helgaas
	<bhelgaas@google.com>, Jonathan Cameron <jonathan.cameron@huawei.com>, "Xu
 Yilun" <yilun.xu@linux.intel.com>, Alexey Kardashevskiy <aik@amd.com>, "Greg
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
Thread-Index: AQHdeyWEKwKtRMdZckWugrSpaSDHNLc7yAwAgAK5UgCACFKIEA==
Date: Mon, 30 Nov 2026 16:18:28 +0000
Message-ID: <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca> <yq5ao6bd9tb5.fsf@kernel.org>
In-Reply-To: <yq5ao6bd9tb5.fsf@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFA84FA90FC:EE_|CYYPR11MB8359:EE_
x-ms-office365-filtering-correlation-id: 671a7c6f-aa97-4d20-89cb-08df4efd91c6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|10070799003|4143699003|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|5023799004|11063799006|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261022113327099003|261022105027099003|261022075727099003|261021135927099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: tpgbPgY32RxuWpsFTIaKzUwmKZxapIVaToVWVoTltJG53l6CBv5iketlAr//F4ecgVFmuf6jdZfZdp9eWlIiLI3+S5iwtThRTvGrBLv9DRLPmVjPoCVn4D+Hr1/n/8NCQTavGAXe7bM4R4zf4LptzK1qJ2EQfmJkc6u1/KeFnc5QbcIIQf2esyJm/rcO3PufwZXANXsVUMPs64RddVm4fD0lM50LD8smAydSsdvS9S0ACH3zx8WHR24xRpIFguAOMPfyX74/K485kGmUnHjehk24bDnQLOi16ohtIBO6HfTajPpPqBK8V0UOMaZfvwkPuUs3+CuTB94R742HyoyMgbWgOMjrdtNZWdw4kig7GAVwUNPj3o8XJhDgEvKOHx3NcwYDqg0NJym8DBoGPs4fOFFNDZbdoNHbKpmk/h+Uxe4ETGwWkyoekU4WTR6SXzYZbsxdfjkO3Kv8bcfVvVgldpMVgnEHIcb6PIZGG+qlGHvD3jXDjbLWLczpJp40aeAimv1SUBfB5ghgGZwX7Uin6r0Uyzpny0Z0RefH6UCZf++dF9KwBcylwbD9wFJjDMtWEv4r4TrjzVCo4VAzlaOUMa1ef6Y1+2Z8fIAbR8tT90XIcLh5N/FdlzaOUiHkDS0IMohzQg+islYYxejKZTD3aaqkcRc1Fx+zEPbe1DJYjI0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPFA84FA90FC.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(10070799003)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(5023799004)(11063799006)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021135927099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TGIzQ2FmVHRqbVU1aDNNUkg2UVByeDlUVFhEeDZNVGxobS9IN2NTbWRNaDJD?=
 =?utf-8?B?MEQ0RGFDOGphM0hmY2dFOEd1czhNblMrdG54SHJ3OWRLMlVzZURXb0ovRWE5?=
 =?utf-8?B?bEhpdW41WUpZUHd1MGxTa2FkWkdSeFZIVVJxRnNLY0pQOXk3THFGeFF4algy?=
 =?utf-8?B?RUlGZ28yVWpVaE8zTC9CS0RJT1FTTmYrdysrQ0pLeTFNejdiaVFiUDRGL0JV?=
 =?utf-8?B?S2FLTzJyRUM2c0xvU2JWbnJUV3hYNWdnK09uL3ZLS1JiTzZLK1UzTTBYY1B2?=
 =?utf-8?B?emlOMkM1MU1kT2hzVThXazQycVB0aW9BNUlOVFZiOEEvYW8xaXNJeXc3TDVz?=
 =?utf-8?B?VytnRmcvOUZQOXFIazNtd0lmT2pOT3ZWdE01K21HSjFHSkdCM0JxK3k4azFM?=
 =?utf-8?B?MElMQ1FMQUdxTkNtYUhHVy9pSjBETkR2NWFpMVNmcjJjOEJWSFhkd1lWNy9Z?=
 =?utf-8?B?cmdIeVczOGpsaHJMeEhORjB5bCt2emFrdno5Y1JadHJlU29vYWRJblZ2ZnNs?=
 =?utf-8?B?UDFoOTNqTFU5eGpFYjg3YzkvaldrRVdiaHlOK3Vmc0xDYnVXRkV5TXpnQXBo?=
 =?utf-8?B?eTFLcGxNaitQWnk3dzVuN2VLWUxlc2JQZFJBUm9TazVIZTVaaFYrblpHc1Jy?=
 =?utf-8?B?MSs5Q3dYQzhhcUdKeE04cEtad0JUZ0tjS3ZUTk1PQ21NTGg5bjFEcElacDl1?=
 =?utf-8?B?RkI2UUJSOEdhQkV5SnN6R3VUaXN1TGFQNldhSCtjeTloanIzVVQ1NWRMK3lK?=
 =?utf-8?B?K3JIK2MxUVVWdmIveHdHY1JpN050d2hhUVVhbUlFaGxUODdwTTBnSjNadGJi?=
 =?utf-8?B?Y0k3ZXRxcXVKc2NMMjNxNWppajNzcVNQMWVtS1BRb1hlZlpiM0pDNWFDZDFI?=
 =?utf-8?B?MWxhQzlLc3RZNDdXWTUyMHZwK1VrZ2lCQnhDSHNveUpDdDZBVkI2QUJXMXlL?=
 =?utf-8?B?S2hrNjhsMVVIM0Z0WVlpR2g2WmZmVXBpK3B2b004TnR6M2tCZFUydjM5V3k2?=
 =?utf-8?B?bUs0QVo1dGRTZ2RpOUdWZDYvTGNVRFRXbFpvb0FIOVA0alJPZWROdERBUXUy?=
 =?utf-8?B?MkcwNzgxVVFIdDlyTFBubHFna1YrelZVblltTGgrSElFUFlLdFVZYU5RazFy?=
 =?utf-8?B?YWl0TFd1dlcweHFzY1ZOZmk0ZENDR1QvdDNiMHhBd1NvLzVNRkdtNStLN0VV?=
 =?utf-8?B?TWxQTnpYU1pLbENkbkc2K3VuVVBPMlNQTm9IdUlpZzFkYXEwUnpmOGV5aHp3?=
 =?utf-8?B?alNxM0luSUgwdzdXUXk5MnVPUVFlajBqQkkzR1NmMzFpMndCTUFQY0RBZDJG?=
 =?utf-8?B?aDlSMmZSNm51R2QwTGkxUnZTQ3EwWm9IMldZVHd2dGY1L2k1L21sQ0pDMC9T?=
 =?utf-8?B?dkh6a3dzSGZCa1J5U2NUenhwN3F2NTdhdzEzRzgyRnVIMnBhVXFJOVVnNnRW?=
 =?utf-8?B?R09VczZFZ1JqeWpZL0NSVTY3b3dUcmtoOHJOelRrbGNQaXR1U3FtWWxOT0d0?=
 =?utf-8?B?aGdBbHdKZWR6VDNIMnkrNThTMmMvaWxYYnBHSWJBMXhhQjIySGt3bXlNL0lW?=
 =?utf-8?B?eFg2QUVnZXpValVJMEtxelZ1aW84YkxXeitmRWxUMzRlTXJqZUVKTHh2dktm?=
 =?utf-8?B?UkxZRi94eGF2ZmVFWVlxRHd4ODU3czZIUk1VL0dEakliLzBIbkRwT1JGOXBU?=
 =?utf-8?B?Yk5LaVYvQzhET0tLWERZWUpVRWlxa1E2QnBHYkpyZVFYNnRVYTBJNEV1a29v?=
 =?utf-8?B?NXd0WWhodG1mVVFlOW00QkM2cHFjaDVPenloVzBKWVVCdGY4OGJBTnIvZ1hh?=
 =?utf-8?B?QklXS0dQbDJ0enQxMFBqU1ROT1VRb3VSTXhPcjR3U3BFc3pIV1E0c0c4bktI?=
 =?utf-8?B?R01mYnFMS0lCU2o5V1p2STEyY24vSDgvOEtJUitUNUNCWVdVdkg1Y01sT2g4?=
 =?utf-8?B?UTdsT2VTR1dVWkRIZW5MMTUvaVFQVmRPRTE4a1p2TTJqSFB2ZmZ3NzZMNCtZ?=
 =?utf-8?B?SHh5ZUY4VWVQUiswZ3BJV3VlamtRWkZMWXBhQVJQUTJ1NWR2T29qRlpZeVlQ?=
 =?utf-8?B?K1hOMWpvclpOWDR1bU43a05EQTRpQTUyL2VWa2s3dDF1NG9pNlVlazR2L2RP?=
 =?utf-8?B?V25VWVR2ek8wWWVZdHN1TjJSazZwaEcvN1hQVVhhc2FOdVA3YnlvdERXZ3hB?=
 =?utf-8?B?bU03TGNkeEkrOWdhREJtTFMxL0c2RVd1WENrd01hL2VJbkZncGMwRUI2Z0Fh?=
 =?utf-8?B?dHc3MWZqSDExZnhFYmdmRkpkUGNRNE5RWFQvcDRvajJONk00SU82eUJoZkRE?=
 =?utf-8?B?R0pmVUY2aEwraG9ya0QxK2lEOUJtSlk5SGYxbVNONW1QKy9uYjlSbFBpTXVD?=
 =?utf-8?Q?OI2Mu2rL1IgdVt0LJNx+3RxpkG3HqwIwKRECFHj1jEjuz?=
x-ms-exchange-antispam-messagedata-1: 64Muy6x5daBCNQ==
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
X-Exchange-RoutingPolicyChecked: hLksPoeeLQY5FQAJ+SKi+ZAWVMQae7SAbH+0R4p5vcA7i8vuMW1tmwCc2Bbg0yMAs4EewYWjJyyAXJ2naqTvhkA4a10V/xF5tr5qqaESC6ALuCdNQ/R7dDNybO25pcUDMMkiiQacneT+wiVV0KgMtjSD5loXQDJDjBtOKy9XY/qDKSKGKKrErWZNMTCjwO+INWbEAeNVUs97wA/Pdn2zLvCSi5+u5Aculn9kO9srF2aOYAdhwPrfpf4RM76yD3M62v01Uqpiw47vQUuX7xUqCkFy2HaJnVErPWpymMdCQn5ISFc968TaaWY7JZV4vUESWAGvlPXg16kLWgoOtSUn1g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFA84FA90FC.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 671a7c6f-aa97-4d20-89cb-08df4efd91c6
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 16:18:28.8690
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: W12NWzYiR5y84SMHjHVRhXElWAzCp1baN9eEO36mI+hXNj1o5xypVefIXan/9f1UvKPII992axgFnP9piwE3TB+A7H6JOarHM/zuFhV8Hys=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8359
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogQW5lZXNoIEt1bWFyIEsu
ViA8YW5lZXNoLmt1bWFyQGtlcm5lbC5vcmc+DQo+IFNlbnQ6IFdlZG5lc2RheSwgTm92ZW1iZXIg
MjUsIDIwMjYgMTE6MDMgQU0NCj4gVG86IEphc29uIEd1bnRob3JwZSA8amdnQHppZXBlLmNhPg0K
PiBDYzogbGludXgtY29jb0BsaXN0cy5saW51eC5kZXY7IERhbiBXaWxsaWFtcyA8ZGpid0BrZXJu
ZWwub3JnPjsgTGVvbg0KPiBSb21hbm92c2t5IDxsZW9uQGtlcm5lbC5vcmc+OyBCam9ybiBIZWxn
YWFzIDxiaGVsZ2Fhc0Bnb29nbGUuY29tPjsNCj4gSm9uYXRoYW4gQ2FtZXJvbiA8am9uYXRoYW4u
Y2FtZXJvbkBodWF3ZWkuY29tPjsgWHUgWWlsdW4NCj4gPHlpbHVuLnh1QGxpbnV4LmludGVsLmNv
bT47IEFsZXhleSBLYXJkYXNoZXZza2l5IDxhaWtAYW1kLmNvbT47IEdyZWcNCj4gS3JvYWgtSGFy
dG1hbiA8Z3JlZ2toQGxpbnV4Zm91bmRhdGlvbi5vcmc+OyBSYWZhZWwgSiAuIFd5c29ja2kNCj4g
PHJhZmFlbEBrZXJuZWwub3JnPjsgU3RldmVuIFByaWNlIDxzdGV2ZW4ucHJpY2VAYXJtLmNvbT47
IFN1enVraSBLIFBvdWxvc2UNCj4gPHN1enVraS5wb3Vsb3NlQGFybS5jb20+OyBMdWthcyBXdW5u
ZXIgPGx1a2FzQHd1bm5lci5kZT47IEFzaGlzaCBLYWxyYQ0KPiA8YXNoaXNoLmthbHJhQGFtZC5j
b20+OyBUb20gTGVuZGFja3kgPHRob21hcy5sZW5kYWNreUBhbWQuY29tPjsNCj4gSGVyYmVydCBY
dSA8aGVyYmVydEBnb25kb3IuYXBhbmEub3JnLmF1PjsgZHJpdmVyLWNvcmVAbGlzdHMubGludXgu
ZGV2OyBsaW51eC0NCj4gcGNpQHZnZXIua2VybmVsLm9yZzsga3ZtQHZnZXIua2VybmVsLm9yZzsg
cGF0Y2hlc0BsaXN0cy5saW51eC5kZXYNCj4gU3ViamVjdDogUmU6IFtQQVRDSCB2MSAwOC8xMF0g
UENJL1RTTTogQWRkIHN5c2ZzIGxvY2sgYW5kIHVubG9jayBmb3IgZ3Vlc3QtDQo+IGFzc2lnbmVk
IGRldmljZXMNCj4gDQo+IEphc29uIEd1bnRob3JwZSA8amdnQHppZXBlLmNhPiB3cml0ZXM6DQo+
IA0KPiA+IE9uIE1vbiwgTm92IDIzLCAyMDI2IGF0IDAyOjAzOjM1UE0gKzA1MzAsIEFuZWVzaCBL
dW1hciBLLlYgKEFybSkgd3JvdGU6DQo+ID4+IEEgY29uZmlkZW50aWFsIGd1ZXN0IG5lZWRzIHRv
IGxvY2sgYSBQQ0kgZGV2aWNlIGJlZm9yZSBjb2xsZWN0aW5nIGFuZA0KPiA+PiB2ZXJpZnlpbmcg
ZXZpZGVuY2UgYWJvdXQgaXQuIFVzZXJzcGFjZSBhbHNvIG5lZWRzIGEgd2F5IHRvIHVubG9jayB0
aGUNCj4gPj4gZGV2aWNlIGFmdGVyIHVzZSBvciB3aGVuIHZlcmlmaWNhdGlvbiBmYWlscy4NCj4g
Pj4NCj4gPj4gQWRkIHRzbS9sb2NrIGFuZCB0c20vdW5sb2NrIHN5c2ZzIGF0dHJpYnV0ZXMgZm9y
IFRTTSBkcml2ZXJzDQo+ID4+IGltcGxlbWVudGluZyBkZXZzZWNfb3BzLiBXcml0aW5nIGEgVFNN
IGRldmljZSBuYW1lIHRvIHRzbS9sb2NrIGNhbGxzIGl0cw0KPiA+PiBsb2NrIGNhbGxiYWNrLiBV
bmxvY2sgY2FsbHMgdGhlIG1hdGNoaW5nIGRyaXZlcidzIHVubG9jayBjYWxsYmFjaw0KPiA+DQo+
ID4gSSB0aG91Z2h0IHdlIGFncmVlZCBub3QgdG8gZG8gdGhpcyBpbiBzeXNmcyBhcyB3ZSB3b3Jr
ZWQgdGhyb3VnaCB0aGUNCj4gPiBTUERNIHN0dWZmPw0KPiA+DQo+ID4gTE9DS0VEIHNob3VsZCBi
ZSB0aGUgJ3N0YXJ0IFNQRE0nIGFjdGlvbiBpbiB0aGUgZ3Vlc3QNCj4gPiBSVU4gc2hvdWxkIGJl
IHRoZSAnYWNjZXB0IFNQRE0nIGFjdGlvbiBpbiB0aGUgZ3Vlc3QNCj4gPg0KPiA+IEFuZCB0aG91
Z2ggd2UgZGlkbid0IHRhbGsgYWJvdXQgaXQgdGhlcmUgaXMgbGlrZWx5IHNvbWUgJ2Rlc3Ryb3kg
U1BETScNCj4gPiBhY3Rpb24gdGhhdCBpcyBVTkxPQ0sgYW5kIFVOUlVOLg0KPiA+DQo+IA0KPiBJ
IG1heSBoYXZlIG1pc3VuZGVyc3Rvb2QuIEkgaW1wbGVtZW50ZWQgdGhhdCBmbG93IG9ubHkgb24g
dGhlIGhvc3QsIGJ1dCBkaWQNCj4gbm90IGFkZCBhICJzdGFydCBTUERNIiBhY3Rpb24gZm9yIHRo
ZSBndWVzdC4NCj4gDQo+IEN1cnJlbnRseSB3ZSBoYXZlIGl0IGFzDQo+IA0KPiAgICAgIyBIb3N0
IFNQRE0gYXV0aGVudGljYXRpb24gYW5kIHN0cmVhbSBhY2NlcHRhbmNlIGFyZSBjb21wbGV0ZS4N
Cj4gICAgICMgVk1NIGhhcyBjcmVhdGVkIHRoZSBndWVzdCdzIFZERVYuDQo+IA0KPiAgICAgZ3Vl
c3QgbG9jayAgICAgICAgICAgICAgICAgLT4gYXNzb2NpYXRlIGd1ZXN0IGF0dGVzdGF0aW9uIGVu
ZHBvaW50DQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAtPiBSSEk6IHJlcXVlc3Qg
VERJIENPTkZJR19MT0NLRUQNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIC0+IGhv
c3QvUk1NOiBWREVWX0xPQ0sgKyBWREVWX0NPTU1VTklDQVRFDQo+ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAtPiBSU0lfVkRFVl9HRVRfSU5GTzoNCj4gICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgdHJ1c3RlZCBzdGF0ZSwgbG9jayBzZXF1ZW5jZSBhbmQgZGlnZXN0cw0K
PiANCj4gICAgIHNwZG0tZ2V0ICAgICAgICAgICAgICAgICAgIC0+IGF2YWlsYWJsZSBvYmplY3Rz
LCBjZXJ0aWZpY2F0ZSBzbG90cywNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
Zm9ybWF0cyBhbmQgY3VycmVudCBzdGF0ZQ0KPiANCj4gICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgY3VycmVudCBmaXJtd2FyZToNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAqIGV4cG9zZSBvbmx5IHRoZSBleGlzdGluZyBzZWxlY3RlZCBpZGVudGl0eQ0KPiAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICogcmVwb3J0IGluZGVwZW5kZW50IHNp
Z25pbmctc2xvdCBzZWxlY3Rpb24NCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHVuYXZhaWxhYmxlDQo+IA0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB1
cGRhdGVkIGZpcm13YXJlOg0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICog
ZXhwb3NlIGFsbCBkaXNjb3ZlcmVkIGNhbmRpZGF0ZSBjaGFpbnMNCj4gICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAqIGV4cG9zZSBzbG90L2tleSBtZXRhZGF0YSB3aGVuIHN1cHBv
cnRlZA0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICogYmluZCB0aGUgY2F0
YWxvZyB0byB0aGlzIGFzc2lnbmVkIFZERVYNCj4gDQo+ICAgICBzcGRtLWdldChjZXJ0aWZpY2F0
ZSwNCj4gICAgICAgICAgICAgIHNsb3Q9MCkgICAgICAgICAgIC0+IHJldHJpZXZlIGNhcHR1cmVk
IHNsb3QgMCBjaGFpbiwgaWYgYXZhaWxhYmxlDQo+ICAgICBzcGRtLWdldChjZXJ0aWZpY2F0ZSwN
Cj4gICAgICAgICAgICAgIHNsb3Q9MSkgICAgICAgICAgIC0+IHJldHJpZXZlIGNhcHR1cmVkIHNs
b3QgMSBjaGFpbiwgaWYgYXZhaWxhYmxlDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAtPiBjaGVjayB0aGUgYXBwbGljYWJsZSB0cnVzdGVkIFJNTSBiaW5kaW5ncw0KPiANCj4gICAg
ICMgR3Vlc3QgaW5zcGVjdHMgdGhlIGF2YWlsYWJsZSBjaGFpbnMgYW5kIHNlbGVjdHMgYSBzaWdu
aW5nIGlkZW50aXR5Lg0KPiAgICAgIyBGb3IgMS4zIG11bHRpLWtleSwgaXRzIGtleSB1c2FnZSBt
dXN0IHBlcm1pdCBtZWFzdXJlbWVudCBzaWduaW5nLg0KPiANCj4gICAgIGV2aWRlbmNlLWdldCgN
Cj4gICAgICAgICBzbG90PTEsDQo+ICAgICAgICAgbm9uY2U9TiwNCj4gICAgICAgICBzZWxlY3Rl
ZC1rZXktaWRlbnRpdHkpIC0+IHNlbGVjdCB0aGUgZmlybXdhcmUncyBzdXBwb3J0ZWQgbWVhc3Vy
ZW1lbnQNCj4gZmxvdw0KPiANCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgY3Vy
cmVudCBmaXJtd2FyZToNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAqIHN1
cHBvcnQgdGhlIGV4aXN0aW5nIHNpZ25pbmcgaWRlbnRpdHkgb25seQ0KPiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICogcmVqZWN0IHVuc3VwcG9ydGVkIHNsb3Qva2V5IHNlbGVj
dGlvbg0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICogUk1JX1ZERVZfR0VU
X01FQVNVUkVNRU5UUyhub25jZSkNCj4gDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHVwZGF0ZWQgZmlybXdhcmU6DQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgKiBlbmhhbmNlZCBSSElfVkRFVl9HRVRfTUVBU1VSRU1FTlRTKA0KPiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNsb3QsIG5vbmNlLCBzZWxlY3RlZC1rZXktaWRl
bnRpdHkpDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgKiB2YWxpZGF0ZSB0
aGUgcmVxdWVzdGVkIHNsb3Qva2V5IGFzc29jaWF0aW9uDQo+ICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgKiBlbmhhbmNlZCBSTUlfVkRFVl9HRVRfTUVBU1VSRU1FTlRTKA0KPiAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNsb3QsIG5vbmNlLCBzZWxl
Y3RlZC1rZXktaWRlbnRpdHkpDQo+IA0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
LT4gVkRFVl9DT01NVU5JQ0FURQ0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgLT4g
ZGV2aWNlIEdFVF9NRUFTVVJFTUVOVFM6DQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHJlcXVlc3Qgc2lnbmF0dXJlIHVzaW5nIHRoZSBzZWxlY3RlZCBpZGVudGl0eQ0KPiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBhbmQgdGhlIGd1ZXN0LXByb3ZpZGVkIG5vbmNl
DQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAtPiBjb2xsZWN0IHRoZSBjb21wbGV0
ZSBndWVzdCBkZXZpY2UgYnVuZGxlOg0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAqIHNlbGVjdGVkIGNlcnRpZmljYXRlIGNoYWluDQo+ICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICogZnJlc2ggc2lnbmVkIG1lYXN1cmVtZW50IGV4Y2hhbmdlDQo+ICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICogbG9ja2VkIGludGVyZmFjZSByZXBvcnQNCj4gICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgKiBhdmFpbGFibGUgc3VwcG9ydGluZyB0cmFu
c2NyaXB0DQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICogdHJ1c3RlZCBkZXZp
Y2UvaWRlbnRpdHkgYW5kIHNlcXVlbmNlIGJpbmRpbmdzDQo+ICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICogZm9ybWF0cyBhbmQgZGVjbGFyZWQgY2FwdHVyZSBsaW1pdGF0aW9ucw0K
PiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgLT4gb2J0YWluIGZyZXNoIFJTSV9WREVW
X0dFVF9JTkZPDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAtPiBjaGVjayBldmlk
ZW5jZSBkaWdlc3RzIGFuZCBsb2NrL2RldmljZSBzdGF0ZQ0KPiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgLT4gcmV0YWluIG9uZSBjb25zaXN0ZW50IGNvbXBsZXRlIGJ1bmRsZQ0KPiAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgLT4gcmV0dXJuIGJ1bmRsZSwgZGV2aWNlIGdl
bmVyYXRpb24gYW5kIHJlY2VpcHQNCj4gDQo+IA0KPiAgICAgZ3Vlc3QgdmVyaWZpY2F0aW9uICAg
ICAgICAgLT4gdmVyaWZ5IGNlcnRpZmljYXRlIHBvbGljeSBhbmQgbWVhc3VyZW1lbnRzDQo+ICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAtPiB2ZXJpZnkgc2lnbmF0dXJlIHdpdGggdGhl
IHNlbGVjdGVkIGxlYWYga2V5DQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAtPiB2
ZXJpZnkgc2lnbmVkIGlucHV0cyBiaW5kIHRoZSBvcmlnaW5hbCBub25jZSBODQo+ICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAtPiB2ZXJpZnkgYXNzb2NpYXRpb24gd2l0aCB0aGUgYXNz
aWduZWQgZGV2aWNlDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAtPiBhcHByb3Zl
IHRoZSBpbnRlcmZhY2UgcmVwb3J0IGJlZm9yZSBhY2NlcHRhbmNlDQo+IA0KPiAgICAgZXZpZGVu
Y2UtYWNjZXB0ICAgICAgICAgICAgLT4gdmFsaWRhdGUgdGhpcyBndWVzdCBhdHRlbXB0J3MgZ2Vu
ZXJhdGlvbi9yZWNlaXB0DQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAtPiB2YWxp
ZGF0ZS9tYXAgYXBwcm92ZWQgaW50ZXJmYWNlIHJlc291cmNlcw0KPiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgLT4gUkhJOiByZXF1ZXN0IFRESSBSVU4NCj4gDQo+ICAgICB0cnVzdF9w
b2xpY3k9ZnVsbCAgICAgICAgICAtPiBhdXRob3JpemUgZHJpdmVyIGJpbmRpbmcNCj4gICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIC0+IGNvbmZpZ3VyZSBQQ0kgRE1BIGFuZCB0aGUgZGVm
YXVsdCBJT01NVSBkb21haW4NCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIC0+IFJT
SV9WREVWX0RNQV9FTkFCTEUgd2l0aCBhY2NlcHRlZCBzZXF1ZW5jZXMNCj4gICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIC0+IGRyaXZlciBwcm9iZQ0KPiANCj4gICAgIGRyaXZlciB1bmJp
bmQgICAgICAgICAgICAgIC0+IGRyaXZlciByZW1vdmFsDQo+ICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAtPiBSU0lfVkRFVl9ETUFfRElTQUJMRQ0KPiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgLT4gcmVsZWFzZSBkZWZhdWx0LWRvbWFpbiBvd25lcnNoaXANCj4gDQo+ICAg
ICBndWVzdCB1bmxvY2sgICAgICAgICAgICAgICAtPiByZXZva2UgZ3Vlc3QgYWNjZXNzIGFuZCBt
YXBwaW5ncw0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgLT4gcmV0dXJuIFRESSB0
byBDT05GSUdfVU5MT0NLRUQNCj4gDQo+IA0KPiBCb3RoIGhvc3QgYW5kIGd1ZXN0IGZsb3dzIGFy
ZSBkb2N1bWVudGVkDQo+IA0KPiBodHRwczovL2dpdC5naXRsYWIuYXJtLmNvbS9saW51eC1hcm0v
bGludXgtY2NhLy0vYmxvYi9jY2EvdG9waWNzLzcuNC9jY2EtZGEtDQo+IGludGVncmF0aW9uLXYy
L0RvY3VtZW50YXRpb24vdXNlcnNwYWNlLWFwaS9hdHRlc3RhdGlvbi0NCj4gc3BkbS5yc3Q/cmVm
X3R5cGU9aGVhZHMNCj4gDQoNCkkgaGF2ZSBhIHF1ZXN0aW9uIG9uIHRoaXM6DQoiSW5kZXBlbmRl
bnQgaG9zdCBhdWRpdCBtdXN0IG5vdCBjaGFuZ2UgZ3Vlc3QtdmlzaWJsZQ0KZGF0YTsgY3VycmVu
dCBDQ0EgaGFzIG5vIHNlcGFyYXRlIGhvc3QtYXVkaXQgbWVhc3VyZW1lbnQgb3BlcmF0aW9uLiIN
Cg0KVERYIGlzIHRoZSBzYW1lLCBpLmUuIHRoZXJlIGlzIGEgc2luZ2xlIGNvbW1hbmQgb24gdGhl
IGhvc3QgdG8gY29sbGVjdA0KbWVhc3VyZW1lbnRzIGZyb20gdGhlIGRldmljZSB3aXRoIGEgc3Vw
cGxpZWQgbm9uY2UNCihSTUlfVkRFVl9HRVRfTUVBU1VSRU1FTlRTIGluIHlvdXIgY2FzZSwgVERI
LlNQRE0uTU5HDQooR0VUX01FQVNVUkVNRU5UUykgaW4gb3VyIGNhc2UpLiANCg0KQnV0IGluIG15
IHVuZGVyc3RhbmRpbmcgSmFzb24gcHJldmlvdXNseSBzYWlkIHRoYXQgdGhlcmUgbXVzdCBiZQ0K
YSB3YXkgZm9yIGEgaG9zdCB0byBjb2xsZWN0IGRldmljZSBtZWFzdXJlbWVudHMgd2l0aG91dCBj
aGFuZ2luZw0KZ3Vlc3QtdmlzaWJsZSBkYXRhLiBEbyB5b3UgcGxhbiB0byBzdXBwb3J0IHRoaXMg
aW4gQVJNIG9yIGNhbiBwdXQgYQ0KcmVzdHJpY3Rpb24gaW4ga2VybmVsIHRoYXQgaW4gc3VjaCBj
YXNlcyAoRlcgaXMgbGltaXRlZCkgaG9zdCB1c2Vyc3BhY2UNCndvbnQgYmUgYWJsZSB0byByZXF1
ZXN0IGRldmljZSBtZWFzdXJlbWVudHM/IA0KVGhpcyB1c2Vyc3BhY2UgaW50ZXJmYWNlIGlzIGZ1
bGx5IG1pc3NpbmcgZnJvbSB0aGUgYWJvdmUgZmxvd3MgaW4gdGhlIGRvYy4gDQoNCkJlc3QgUmVn
YXJkcywNCkVsZW5hLg0KDQo=
