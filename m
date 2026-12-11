Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980139;
	b=y11W8Kv/IE8hF/Rsa3s6vbK2Scp2xAeNUVNI6mM4uscZ2ZWcfgqpwg0cTFXNeMiarDeI
	 6OBPS1uQ79b0IZc4rKSvI4HA9nJfJVAjQ4NckuLBuIbR3Z06tYOAY942M0lP7IrCZa8Hd
	 SV9PDUTKlQ5ljl3Snz9S+STWtzbYro0qeWdalu9nOw2XqR/dAcYZ6XBYdXlWssoXdCyGG
	 sk8mp8dtlojcvTIoug31/UcnVLQq691jprvrsG+A0+A2HG4RjE5laTdDyUHBCwwALGa8w
	 GhfDd/L3HpO6Z6H5zZ6ScXximS2NLnzltkDwdd5sUcPiJQkXC8Avn5CBddu6J0545iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980139;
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
	bh=mw9mcco9VPqccNe+aKemsy/efT9xuwIjGCeAjmvQmRo=;
	b=A0r2vqkqjfvyK8tyAjNgJzzsMtgCVKVdXQwKMhzFY+WdgzT2SwSSH+N8+UOyZeEIN3pW
	 Ugp1pMJq1VABlC74Cw3TLlkpMprEtG83u943Zb72OkqsG1MZ9uJ/iLoZDG/cr8nL3odVY
	 G4Qbwf/sHivdFCLNwDFkfduY6JpAwcNfMhyD/wZAL7huRGw7M4SPf4e3Fldu9A2uB238H
	 +hBHLF5qHEoCJKpvT5LVLTwWbivt5U6ly/2OTR/jIILLvqi6XHHperAjNhxGLEAf+W4Bq
	 +JLbOJ13UHZFnSkvQJ/61GG1H5yPZ6Csj4s3pYH3E0/0csGQo8gLcd2A+2nXA+JRzRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C44AQz7h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D92F606A31A;
	Fri, 11 Dec 2026 09:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D92F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C44AQz7h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796980138; x=1828516138;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=mw9mcco9VPqccNe+aKemsy/efT9xuwIjGCeAjmvQmRo=;
  b=C44AQz7hXqOfwS7Ws2e3bU1EU3F4p6/Fyj3jgBd0dGiTkapgYj935SN5
   p0f4EAqzmAmkVCqqW9J2YTudo1yFH3wrQktLsmcq220GqXLNxSdZG1Pzg
   EhMzfmrIHPfRAgQB6Z1EsvUIRpDyDs1BJaN/pNdIJZ4qIQ5THOezitEm9
   CPz2/Cs9wsATd1aAY3hk+D8KDRo9NRNAaYSFUy0tZFCSwbTmmjR6KvfEd
   Prz/eIKY8O11n0ZpGjgw8zFjo0BnAU5LSwLJ8WBWgcd0dbpO4Waf7xR5D
   dg/OSsbkGzt9UlDnkgDptNby8stVm7eQ3oYqst6NcUmU2mBrSlnKU2DUh
   g==;
X-CSE-ConnectionGUID: FDYJl7g8SBGPrEZR+Hh2eg==
X-CSE-MsgGUID: 4rHMhefJRouY3l3jb8R+Iw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5976861"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5976861"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 01:08:56 -0800
X-CSE-ConnectionGUID: Z0NKt5FsRMOAv4SVuyIgQg==
X-CSE-MsgGUID: PEHSTdOvTN++scGkaWjoOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15729745"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 01:08:57 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 01:08:56 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 01:08:56 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.10) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 01:08:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LUNz9sXy34UqOvBTDtxRawfjRKwQKrVwcT4zuCOoLkGkCxgWSvwu2AygLGVauRMgtDpfRje+QDrOyTm6EZvcYL4WAjfxUqHFtEu3HohTeLMjPyn/g3zKjGnr7GuGdY+DLctIXP7cBcBn91Im0y/nXStglyZ60K1j7AsRO10romMWCWvmox/GCM9AD4xU6Ey8Xef6robKtIaUcxLyWH77VSz0dh4rM6tXRsC1K3NU9ybG9LQ4x91Qk4kDnZLvLwCBlL2yZTWE0LxxD0igTDBbAVCIGIrRX8kt+nXS88AFQVvW0nn2yniGXgQj+C1gNaXhanSOiDUUc6d2BKgBDh6JaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mw9mcco9VPqccNe+aKemsy/efT9xuwIjGCeAjmvQmRo=;
 b=v322w/30psZeQuqYLInj27/bMgjfMb05PwncQh/9Ovy+jIg4Olaz5dkW8/5bteuMMi8TSnQynG0rMn9kF72gXn7vusUThpsw22cvA23iShEWfua00F4VXPF/91NEFClxijIACVF50dKTTjMtPPH9HUBR3OcyTfL0St7Rjd+aZiKonMfTcYb0DHF8zRDZk6h+zJtEK96cW+TnQbTdh/PANzZ9KWOWcEuTJS+CmMcI52j7snlv0FMDfcWnblPzZXnYloG2MnzT0aJ4bGg3y6WRRuXoh+5MqPRAEz0qOKBDq2Q+zqnzm6uz7ysHGdnY/O64eDzIOjo1iUWmwJaONFqZpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA0PR11MB8302.namprd11.prod.outlook.com (2603:10b6:208:482::10)
 by DS4PPF990BCE628.namprd11.prod.outlook.com (2603:10b6:f:fc02::3d) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 09:08:47 +0000
Received: from IA0PR11MB8302.namprd11.prod.outlook.com
 ([fe80::26a4:25ce:2ec1:26fd]) by IA0PR11MB8302.namprd11.prod.outlook.com
 ([fe80::26a4:25ce:2ec1:26fd%3]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 09:08:46 +0000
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
Thread-Index: AQHdeyWEKwKtRMdZckWugrSpaSDHNLc7yAwAgAK5UgCACFKIEIABZrSAgAjcpgCAAJZFAIABTu/wgABAqoCAAAGJQIAAB6cAgAAPbqCAAAjJAIABP6vwgAArIQCAAYPkAIAADyEAgAE54pA=
Date: Fri, 11 Dec 2026 09:08:45 +0000
Message-ID: <IA0PR11MB83028A44F209594563F49BA0E7532@IA0PR11MB8302.namprd11.prod.outlook.com>
References: <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
 <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208154010.GY1074888@ziepe.ca>
 <IA0PR11MB83029DC1FE5F3035779FFB83E7552@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261209131840.GC1074888@ziepe.ca>
 <IA0PR11MB8302B25FD73F82E74E7971C4E7542@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261210132108.GB1855835@ziepe.ca>
In-Reply-To: <20261210132108.GB1855835@ziepe.ca>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA0PR11MB8302:EE_|DS4PPF990BCE628:EE_
x-ms-office365-filtering-correlation-id: e7e156d0-e60a-4dc5-b0aa-08df57665c87
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|10070799003|1800799024|366016|7416014|23010399003|11063799006|5023799004|4143699003|6133799003|22082099003|18002099003|261026140227099003|10067099003|261021123027099003|261022105027099003|261026121527099003|56012099006|261102123227099003|261022075727099003|261028144727099003|38070700021|261021121427099003;
x-microsoft-antispam-message-info: tzcXe5qtqo617YxPbkQUb3xB22l11ZTBkdGgmtX4s0JOoEt9wvjk3GJDi41YM4u1HocvDx4AtkgVyVosOsgzCqQG6AbT8nckGOIGswrFbgm1r8h24/jlm9LasEBKuIdm8OqJ1MnTcK/kp+axmlhij6MP3zcwIVTkUS5FbRabG6BfpjBPt+z2JHsiEUwM2nCysm0jtTMDhZLrR/YbX4XSpcFVIvnx45JAdUnloNBdFBdXhcdWxh7i9TTF0dd6jPEBb+9B3rp4FlVJPn92t65CpdI2LoB3pJJ0x1l4zLliKq+zomkBIoOEZHGbOrvt5DFEZpi7xxApZd3KiuQhHsevTn/YtQYFyAGAVeuY4W8Y/LIzhANMIgojZNhCQIXh9fWJ8m1YQrWpqjLX9taaa2q9+kAWj7RDqmnuP+L+gWL4/QwYm8zAB5UkEnHWn1SdBNBbUqkxqixxMhhJs1nuotjDm286sxCKg1QylIbaOuMkJwqEEb/ECdBGOH+4bc6un/7ZrvCAxYMLcBAytabW8HSUE91IhGY8KM56G50bdqFEAIaX7DvQvJFyQrpbLamrfrooRyQOTEc1D6ZnGdYTI+2FkqBJ4QPkg30KaR2a3a1765ZV3U9AHcRHn8Ev2SBH9oo+m9RUYAFOQbU8PzmohasSzi/KiRht8ipKX+u8pBPX//3SIGijEuBWcfo2izw+f44r8gxncNqHGgEE6fip/pSOqeBdqXeX9yerPj2C3AbQtvA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8302.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(1800799024)(366016)(7416014)(23010399003)(11063799006)(5023799004)(4143699003)(6133799003)(22082099003)(18002099003)(261026140227099003)(10067099003)(261021123027099003)(261022105027099003)(261026121527099003)(56012099006)(261102123227099003)(261022075727099003)(261028144727099003)(38070700021)(261021121427099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?aHRwdVBab1g1MlNrYzF3My9QUGFzS1VDeFFsa3hEcmIvYkkzLy96eDQ3Mkl2?=
 =?utf-8?B?bVNodTRVazhiM2pNZFpzcmg0YnZzZGV4Vy9zdHA0RkQ2R0RLT3dDckJZdm90?=
 =?utf-8?B?NENVVGR3YTAxU1VremJvRHVtOS9NOEhXWDZTdEs1RVBSOS9FUjlHZ09iUG80?=
 =?utf-8?B?R3dCSFBoQm9SUVBQMXE4bk1Kd0U4R0ZGVG1NNUZVQzA3WHhsREdOdDg4Tkgw?=
 =?utf-8?B?N05aU3M2Z3A2dXZMdTVERnZqbUNvMU1Gem5KTUovYncwTnZvVUpsNVNKQ3FJ?=
 =?utf-8?B?aEFZclNvWVcvRjVraERyYnQ0TTdLbjlJOWlsbUF5a2Z0NkZNMmtwUldNMWV0?=
 =?utf-8?B?TmlqQmpsU2lNdHptM2NvM0o1bFU5WWJhM1JORU9NMkdvNERmYmhNbU9rdzJ3?=
 =?utf-8?B?bm5VS29HNTBwVFJOMFYyZmJnNjA5eWM2OWVyVlo5b0hYM0Rpd2R3dVlCWWFh?=
 =?utf-8?B?aEpXaFhIKzdNMllqR0VpbmlZeG5jcnJFV0d6L3hUeWkzQXJZQ1JaUEJkNlEw?=
 =?utf-8?B?Unk5b0QzaithQjdWekZJTlRFQkxaQlBZaUpsclJnNjNOSTlQQ0ZnQXdQQitq?=
 =?utf-8?B?NGcvdjdWTXdtYTRFRlVaTThvUEFBdXB5dmhTVDJWWFo3bjQ3a1NOWVp6bVJI?=
 =?utf-8?B?QWRpUG8rd21obkJ3VGlwMmJ6cysyL3NwNHJRbllaV0s2UDlkUldzUmtFUDJP?=
 =?utf-8?B?elhjOTRTcFo0VGI3c1JVbkFYRlU5bmoxOEpxV3RkaHlQd1J2bkFBMDZBTTJ4?=
 =?utf-8?B?WXYxamhtY2U0bU9nOGpJMk05bnBZY3cvN1A4T21LdEoxQXlSNWZvamk5NXMz?=
 =?utf-8?B?Q0JPZ3Z0bU5BYm5GYWtYMVdpb0Fra0VraEZyNjh0MWtFSkdDbkk3NENCaU9K?=
 =?utf-8?B?QXlwczhDa0ZmR3ZzdmR0cWFHNkRtblNLUWJvdWdJTjVLVURiU0JvRmhBNXVw?=
 =?utf-8?B?eXdFaW1nbHVSeDNId1RIK2RQaE9ZWEVyVVc3WGY2bVk1am03NVZmdnp0cTBa?=
 =?utf-8?B?MG0xZEQ1ZVdjVDJCclYrNzdXUWJJMmJ3d2ZPc1p4b1A4VFFHMk82emhFTTBs?=
 =?utf-8?B?dWs3TEJEWTBhUDdBT3o5MkZIdlhKWXlMb2pmVzE4b0tRaWJVMlcwSjJMMnJq?=
 =?utf-8?B?ZndON2FGZm5IOUF4bmxjRUZSc3JHNDkzMjRQaGNUckZRSFRnV3owREtOUnVl?=
 =?utf-8?B?TW5JeUZKZWM0NEpLcHVtOVVISmJXRkdqMTVtUmQzeDlsblNick54ZVVrTUNR?=
 =?utf-8?B?SXVQK1dtWFpJYU5LV084cGFtR1pMRGVGcE1uZnAveXVHSVd3MzZyZUc5d1gx?=
 =?utf-8?B?dk9ya3h3WFMxR0ZhTXNaT2IyWXM4cmRuZGxhT1d4WXFZNWwzTUVWN0JPNmo2?=
 =?utf-8?B?bFcwVit2dWw5cXZkWGxMZWhNWTZVYXVoYjluUzdHZUp5L2JLaHAzQkFSdW9m?=
 =?utf-8?B?c00zbTY0VGhLWVczTzk4QkZFZGx6cEdhOWU3a3Evc1lvM3BaQkx1dFZDMU5w?=
 =?utf-8?B?a3NERGh5MDl1K1FOdENxdzhXV291S2dZNWczVWpsN1ZIYW5BOGpnb1IzS1RQ?=
 =?utf-8?B?UFZWclZDOGhBR3JFcERpSVNtMUxjVkJVeTMyRUpyMmp4Vm84TlFZQVhnaEh1?=
 =?utf-8?B?dndmK1J0d3JaZ0dhV1ZWVnFXckkvc3Qwa2tmRHN6VzZFRml0OXB1MDhIRGNy?=
 =?utf-8?B?N1RyZDFXNW9VMnhLb0NQSUVPYkJTaHFvVHltckwyMllOTm1DNDJTd2Z0YmxM?=
 =?utf-8?B?QjZLdTN3a2lNcDJhRG9yN3RBdUZmeXVXVlNSeGRmTHdyMmVEYTFaeGs3TVY2?=
 =?utf-8?B?VGRCVlYyb0pMblhZd3h4RXpXOURMZXV3NExzWWZ6SGNWNHU4dUtBZ2F0bE1M?=
 =?utf-8?B?UWwwei80YmRZUDBIQjcwNlNwN1B4UU9RaVJCd0RDMDY4amhML0Z5WXhKZmR4?=
 =?utf-8?B?dTIvQk1QSHhuaVVNakUwcmVkZzF0KysvY1FGbkRFR2NSV2FoWGVXK1RyR0Rj?=
 =?utf-8?B?dHBrUjNqRlNZbCs3aEdSN3hSbzZIY2pkMWtuWjJBM1V2NnIvTS8zTlhOdXR0?=
 =?utf-8?B?aVUrMzY5L0FSTmZqSWp0V3ljaGZFQitNTExTbjVXRnFJUGY1WDBzR3VrbmJv?=
 =?utf-8?B?c24rN0VsbW9aWjdvN3YreFd3MDBoek1pdHI5M3JBNmQ1KzZzcTBxcG5VemVq?=
 =?utf-8?B?dm8yVzl4aDlrTnRXNSsrRDhLejRxbDN4cjFvbXlHN0J2NXJFYlBlZFhoa1ZO?=
 =?utf-8?B?RzRyZzFXZTZ0VUFjUVkyYWN5VmdlQ21xMzRBOG9DOGFBbC9FU2IyWXlid1NY?=
 =?utf-8?B?RDV5VGJRaVlHR0NHVXJBQzArRk9NRmlwaDE1VmY3TDk2K0FGSDNyd3lSb0Ri?=
 =?utf-8?Q?hlIf4P0qC0f2thN7p+c9w6YzEsMCSkQH4vjiK0Y50hFLp?=
x-ms-exchange-antispam-messagedata-1: SY0gU+sl4/OpDA==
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
X-Exchange-RoutingPolicyChecked: n3mtDEYePaX5knCU6rC+8xmWveJS17BTFvkYsvrnKTC2zOwygzbApLWLYWQlcUgKU/klcK/rbtLtq048dBDrmw7O0nT9ejcvv8xQu1FLdTqBNBSiEQVoSRQFlobDebItaQF1RVS3tEXUXUAVcQPVFtojmwxvtsvwwPNFwkcI7t8RPTcd07MxjEMDSzjsxLyZjMrB2qlPBeV0s1Y1ERpTE8C45MQkb3XOsrpyowL/d/R8QaGnUiruzCgymfTdvsAcfaRmRi0IRfoD3NSEkCtA3AlJJVmd/gVxAFJpT42EG0D1Q4EuJJWUe/im40QK5JjPIQw6NTYByQ1N/tbOz1hosg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8302.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7e156d0-e60a-4dc5-b0aa-08df57665c87
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 09:08:46.0270
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wNmUSsJpQBD8QdrKGLwsO9x/R6ANNNNBySOL9AVYYqqX89SKtXgCaz+EuqhL5LSYAoMWqskzDWXqX/iRNz484jkWfwNNqKJ18gU1NjWyUyY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF990BCE628
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogSmFzb24gR3VudGhvcnBl
IDxqZ2dAemllcGUuY2E+DQo+IFNlbnQ6IFRodXJzZGF5LCBEZWNlbWJlciAxMCwgMjAyNiAzOjIx
IFBNDQo+IFRvOiBSZXNoZXRvdmEsIEVsZW5hIDxlbGVuYS5yZXNoZXRvdmFAaW50ZWwuY29tPg0K
PiBDYzogQWxleGV5IEthcmRhc2hldnNraXkgPGFpa0BhbWQuY29tPjsgQW5lZXNoIEt1bWFyIEsu
Vg0KPiA8YW5lZXNoLmt1bWFyQGtlcm5lbC5vcmc+OyBsaW51eC1jb2NvQGxpc3RzLmxpbnV4LmRl
djsgRGFuIFdpbGxpYW1zDQo+IDxkamJ3QGtlcm5lbC5vcmc+OyBMZW9uIFJvbWFub3Zza3kgPGxl
b25Aa2VybmVsLm9yZz47IEJqb3JuIEhlbGdhYXMNCj4gPGJoZWxnYWFzQGdvb2dsZS5jb20+OyBK
b25hdGhhbiBDYW1lcm9uDQo+IDxqb25hdGhhbi5jYW1lcm9uQGh1YXdlaS5jb20+OyBYdSBZaWx1
biA8eWlsdW4ueHVAbGludXguaW50ZWwuY29tPjsgR3JlZw0KPiBLcm9haC1IYXJ0bWFuIDxncmVn
a2hAbGludXhmb3VuZGF0aW9uLm9yZz47IFJhZmFlbCBKIC4gV3lzb2NraQ0KPiA8cmFmYWVsQGtl
cm5lbC5vcmc+OyBTdGV2ZW4gUHJpY2UgPHN0ZXZlbi5wcmljZUBhcm0uY29tPjsgU3V6dWtpIEsg
UG91bG9zZQ0KPiA8c3V6dWtpLnBvdWxvc2VAYXJtLmNvbT47IEx1a2FzIFd1bm5lciA8bHVrYXNA
d3VubmVyLmRlPjsgQXNoaXNoIEthbHJhDQo+IDxhc2hpc2gua2FscmFAYW1kLmNvbT47IFRvbSBM
ZW5kYWNreSA8dGhvbWFzLmxlbmRhY2t5QGFtZC5jb20+Ow0KPiBIZXJiZXJ0IFh1IDxoZXJiZXJ0
QGdvbmRvci5hcGFuYS5vcmcuYXU+OyBkcml2ZXItY29yZUBsaXN0cy5saW51eC5kZXY7IGxpbnV4
LQ0KPiBwY2lAdmdlci5rZXJuZWwub3JnOyBrdm1Admdlci5rZXJuZWwub3JnOyBwYXRjaGVzQGxp
c3RzLmxpbnV4LmRldg0KPiBTdWJqZWN0OiBSZTogW1BBVENIIHYxIDA4LzEwXSBQQ0kvVFNNOiBB
ZGQgc3lzZnMgbG9jayBhbmQgdW5sb2NrIGZvciBndWVzdC0NCj4gYXNzaWduZWQgZGV2aWNlcw0K
PiANCj4gT24gVGh1LCBEZWMgMTAsIDIwMjYgYXQgMTI6NDk6MjZQTSArMDAwMCwgUmVzaGV0b3Zh
LCBFbGVuYSB3cm90ZToNCj4gPiBOZXh0LCB3aGVuIGhvc3QgaW52b2tlcyBURFggbW9kdWxlIHRv
IGRvIG1lYXN1cmVtZW50IGZldGNoDQo+ID4gb24gYmVoYWxmIG9mIGd1ZXN0IChhbmQgcGFzc2Vz
IHRoZSBndWVzdCBub25jZSBhbHNvKSwgVERYIE1vZHVsZQ0KPiA+IGJhc2VkIG9uIGVhcmxpZXIg
cmVjb3JkZWQgaW5mb3JtYXRpb24gY2FuIGRldGVybWluZSB3aG8gYXNrZWQNCj4gPiBmb3IgdGhp
cyBtZWFzdXJlbWVudCByZXF1ZXN0IChnaXZlbiB0aGF0IG5vbmNlIHNob3VsZCBiZSByYW5kb20N
Cj4gPiBhbmQgYml0IGVub3VnaCBjb2xsaXNpb25zIGFyZSBpbXByb2JhYmxlKSBhbmQgd291bGQg
a25vdyB0aGF0DQo+ID4gdGhpcyB0aGlzIGd1ZXN0IGFib3ZlIGFuZCB1cGRhdGUgZGlnZXN0IHJl
c3BlY3RpdmVseQ0KPiA+IG9uY2UgaXQgZ2V0cyBtZWFzdXJlbWVudHMuICBIYXZpbmcgaG9zdCBp
bmRpY2F0aW5nIGhpcyBvd24gbWVhc3VyZW1lbnQNCj4gPiB3aXRoIHNvbWUgaW5wdXQgYml0IGhl
bHBzIGhlcmUgYWxzbyBqdXN0IHRvIHNhdmUgdGltZSBmb3IgVERYDQo+ID4gbW9kdWxlIHNlYXJj
aCwgYnV0IGl0IGlzIG5vIGxvbmdlciByZXF1aXJlZC4NCj4gDQo+IFBsZWFzZSBkb24ndCByZWx5
IG9uIGNvbXBhcmluZyBub25jZXMsIG5vdGhpbmcgc2hvdWxkIHJlbHkgb24gbWF0Y2hpbmcNCj4g
cmFuZG9tIG51bWJlcnMgd2hlbiB3ZSBoYXZlIGRlZmluaXRpdmUga25vd2xlZGdlIGF2YWlsYWJs
ZS4gSnVzdCB1c2UgYQ0KPiBiaXQuDQoNCkJ1dCB3aGVyZSBpcyB0aGUgZGVmaW5pdGUga25vd2xl
ZGdlPyBIb3N0IGJpdCB3aWxsIG9ubHkgaW5kaWNhdGUgd2hlbmV2ZXINCnRoaXMgY29sbGVjdGlv
biBpcyBmb3IgdGhlIGhvc3QgaXRzZWxmIG9yIGZvciBvbmUgb2YgdGhlIGd1ZXN0cy4gDQpPciBh
cmUgeW91IHNheWluZyB0aGF0ICppbiBhZGRpdGlvbiogdG8gdGhpcyBiaXQsIHRoZSBob3N0IHJl
cXVlc3QgZm9yDQptZWFzdXJlbWVudCBjb2xsZWN0aW9uIHNob3VsZCBjb250YWluIFRESSBpZGVu
dGlmaWVyPyANCih5b3UgZG9udCBuZWVkIHRoZSBiaXQgaW4gdGhpcyBjYXNlIGFjdHVhbGx5LCB5
b3UgY2FuIGp1c3QgcHJvdmlkZQ0KTlVMTCBUREkgaWRlbnRpZmllciB3aGVuIGhvc3QgY29sbGVj
dHMgZm9yIGl0c2VsZiB3aGljaCBpcyBhbHdheXMNCmZyb20gaG9zdCBwb3Ygc2NvcGVkIHRvIGRl
dmljZSBTUERNIHNlc3Npb24pLg0KDQpJIGtub3cgQVJNJ3MgUk1JIGhvc3QgbWVhc3VyZW1lbnQg
cmVxdWVzdCBpcyBWREVWIHNjb3BlZCwgYnV0DQpmb3IgdXMgdGhpcyByZXF1ZXN0IGZyb20gdGhl
IGhvc3Qgc2lkZSBpcyBzY29wZWQgdG8gdGhlIGRldmljZSBzcGRtDQpjb25uZWN0aW9uIChhbmQg
c2luY2Ugb25seSBvbmUgU1BETSBzZXNzaW9uIGlzIGRvbmUgcGVyIGRldmljZSwgDQp0aGlzIGVx
dWFscyB0byBiZSBkZXZpY2Ugc2NvcGUpLiBJZiBJIHVuZGVyc3RhbmQgQU1EIHNwZWMgDQpjb3Jy
ZWN0bHkgKEFsZXhleSBwbGVhc2UgY29ycmVjdCBtZSksIEFNRCBpcyB0aGUgc2FtZSBhcyBJbnRl
bA0Kd2l0aCByZWdhcmRzIHRvIHRoZSBob3N0IGZhY2luZyBpbnRlcmZhY2UsIGkuZS4gZGV2aWNl
L2Nvbm5lY3Rpb24NCnNjb3BlZC4gDQoNClNvIHRoYXQncyB3aHkgSSBpbnZlc3RpZ2F0ZSB3aGVu
ZXZlciBvdGhlciBvcHRpb25zIGZvciBlc3RhYmxpc2hpbmcgDQptYXBwaW5nIGJldHdlZW4gVERJ
IGFuZCBtZWFzdXJlbWVudCBjb2xsZWN0aW9ucyBhcmUgcG9zc2libGUgb3INCndlIGFsbCBtdXN0
IHByb3ZpZGUgVERJIGlkZW50aWZpZXIgdmlhIHRoZSBob3N0LiANCg0KDQo+IA0KPiBJIHN0aWxs
IGRvbid0IHRoaW5rIHRoZXJlIGlzIHZhbHVlIGluIHRoaXMgY29tcGxleGl0eS4gVGhlIGh5cGVy
dmlzb3INCj4gY2FuIHN0aWxsIHRyaWdnZXIgYXN5bmMgY29sbGVjdGlvbnMgc2luY2UgaXQgc2Vl
cyB0aGUgcGxhaW50ZXh0IG5vbmNlDQo+IGFuZCB0aGF0IGlzIHRoZSBtYWluIGlzc3VlLi4NCj4g
DQo+ID4gWWVzLCBkaWdlc3Qgc3RvcmFnZSBwZXIgZnVuY3Rpb24gaXMgd2hhdCBJIG1lYW50IHdo
ZW4gc2F5aW5nIHdlIG5lZWQNCj4gPiB0byBzdG9yZSBkaWdlc3QgcGVyIFRESS4gT3VyIG1pbmlt
YWwgdW5pdCBvZiB0aGUgY29udHJvbCBpcyBUREkNCj4gPiBpbiBGVywgc28gdGhpcyB3aWxsIGhh
dmUgaXRzIFREU0lQIHJlcG9ydCBkaWdlc3QgYW5kIGl0cyBtZWFzdXJlbWVudCBkaWdlc3QuDQo+
ID4gVGhlIGZhY3QgdGhhdCBhbGwgbWVhc3VyZW1lbnQgcmVxdWVzdHMgYXJlIGhhbmRsZWQgaW4g
cHJhY3RpY2UNCj4gPiBieSBkZXZpY2UgUEYgaXMgc2VwYXJhdGUsIGJ1dCBndWVzdCByZXF1ZXN0
cyBtZWFzdXJlbWVudHMgaW4gdGhlDQo+ID4gY29udGV4dCBvZiBhIFRESSwgbm90IFBGL3BoeXNp
Y2FsIGRldmljZSAod2hpY2ggaXQgZG9lc27igJl0IGV2ZW4gc2VlKS4NCj4gDQo+IEl0IGlzIG5v
cm1hbCB0byBhc3NpZ24gYSBQRiB0byBhIGd1ZXN0LiBNYWtlIHN1cmUgeW91IHN1cHBvcnQgaXQg
OikNCg0KWWVzLCB3aGF0IEkgbWVhbiB0aGlzIGlzIGVhc2llciBjYXNlLCBidXQgaW4gdGhpcyBj
YXNlIHRoaXMgUEYgd2lsbCBiZQ0KdmlzaWJsZSB0byBhIGd1ZXN0IGFzIFRESS4gDQoNCj4gDQo+
ID4gPiBJdCBpcyBPSywgYnV0IGFnYWluIHNlZSBhYm92ZSBhYm91dCAidHNtIHByb3ZpZGVkIG5v
bmNlIi4gSWYgeW91DQo+ID4gPiBleHBlY3QgYSBjb2xsZWN0aW9uIHRvIGhhcHBlbiBiZWZvcmUg
dGhlIHZkZXZpY2UgaXMgY3JlYXRlZCB0aGVuIHlvdQ0KPiA+ID4gY2FuJ3Qgc3RvcmUgaXQgb24g
dGhlIHZkZXZpY2UuDQo+ID4NCj4gPiBZZXMsIGJ1dCB0aGlzIGNvbGxlY3Rpb24gd2lsbCBiZSBk
b25lIG9ubHkgYnkgdGhlIGhvc3QgcmlnaHQsIG5vdCBndWVzdD8NCj4gPiBGb3IgaG9zdCBjb2xs
ZWN0aW9ucyB3ZSB3aWxsIHN0b3JlIGl0IG9uIG91ciBhbmFsb2d5IG9mIHRoZSBwZGV2aWNlLg0K
PiANCj4gV2l0aCBUU00gcHJvdmlkZWQgbm9uY2UsIEkgdGhpbmsgdGhlIGlkZWEgaXMgdGhlIGhv
c3QgdHJpZ2dlcnMgYQ0KPiBjb2xsZWN0aW9uLCB0aGUgVFNNIHN0b3JlcyB0aGUgZGlnZXN0cywg
YSB2ZGV2aWNlIGlzIGNyZWF0ZWQsIFZNDQo+IHN0YXJ0ZWQsIGd1ZXN0IG9ic2VydmVzIHRoZSBk
aWdlc3RzIGZyb20gdGhlIG9yaWdpbmFsIGhvc3QgY29sbGVjdGlvbi4NCg0KWWVzLCBpbiB0aGlz
IGNhc2UgdGhlcmUgaXMgYW4gYWRkaXRpb25hbCByZXF1aXJlbWVudCBmb3IgdGhlIGd1ZXN0IHRv
DQpzZWN1cmVseSBhY2Nlc3MgdGhlIGRpZ2VzdHMgZnJvbSB0aGUgaG9zdCBpbml0aWFsIGNvbGxl
Y3Rpb25zLiBJIHNlZSB0aGlzIGFzDQpuZXh0IGxheWVyIG9uIHRvcCBvZiB0aGUgYmFzZSBURFNJ
UCBmbG93IHdlIGRpc2N1c3NlZC4gVGhlIHRyaWNreSBwYXJ0IGlzDQpub3Qga2VlcGluZyBzZXBh
cmF0ZSBkaWdlc3RzIGZvciB0aGVzZSBkaWZmZXJlbnQgY29sbGVjdGlvbnMsIGJ1dCB0aGF0IGd1
ZXN0IFNXDQpmbG93cyBuZWVkIHRvIHN1cHBvcnQgdW5kZXJzdGFuZGluZyB0aGF0IHRoZXJlIGlz
IHNvbWUgaW5pdGlhbCBjb2xsZWN0aW9uDQpkb25lIGJ5IHRoZSBob3N0IGFuZCB0aGVyZSBpcyBh
IHdheSB0byBhc2sgZm9yIGl0cyBkaWdlc3RzIGFuZCB0aGVyZSBpcyBhIA0KbmV3IGNvbGxlY3Rp
b24gZG9uZSBieSBndWVzdCBpdHNlbGYgYW5kIHRoZXJlIGlzIGEgd2F5IHRvIGFzayBmb3IgaXRz
IGRpZ2VzdHMNCmFuZCB0aGVuIHdob2xlIGV2aWRlbmNlIGJ1bmRsZSByZXR1cm5lZCB0byB0aGUg
dXNlcnNwYWNlIGZvciBldmFsdWF0aW9uDQpiZWNvbWVzIGNvbWJpbmF0aW9uIG9mIHRoZXNlIHR3
byB0aGluZ3MuIA0KDQpCdHcsIGlzIHRoaXMgbW9kZWwgc210aCBMaW51eCByZWFkeSB0byBzdXBw
b3J0IGluIGZvcmVzZWVhYmxlIGZ1dHVyZT8NCmkuZS4gZG8gd2Ugd2FudCB0byBkZXNpZ24gdGhl
IGZsb3dzIG5vdyB3aXRoIHRoaXMgdXNlY2FzZSBpbiBtaW5kIGluIHRoZQ0Kd2F5IHRoYXQgZXZl
biBpZiB3ZSBkb250IGVuYWJsZSBpdCBub3csIHRoZSBvdmVyYWxsIGZsb3dzL3N0cnVjdHMvZXRj
DQphcmUgcmVhZHkgZm9yIHBsdWdnaW5nIGl0IGluIGxhdGVyPyANCg0KQmVzdCBSZWdhcmRzLA0K
RWxlbmEuIA0KDQo+IA0KPiBJREsgZm9yIHN1cmUuDQo+IA0KPiBKYXNvbg0KDQo=
