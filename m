Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796147102;
	b=St/XwFZjbrQrCf2WlLVaqE/S6wbQ6GKjkWPBZqOefcyJ00qlpZdfQwz2KpmurtHbVGie
	 F3oxe+rWpWDVM+Y6sZEMUIEbnCmnw3Hxbz9BkhrHT+Pq5rfwsxR1qQDSGaufUoPRqVC2S
	 lQgJVuxIOOUGRTeior3sDYzmIdzsB6R4JlK3tmjJXifLOjz/dhlX76WqD6y3W03Vg4UvX
	 NXxDVujAyzL2mx/5frpyYLWGA3DrV76HnjJqtqdhfGhBkvxn8PpR0XzGCbR2VB0+R21I5
	 /ntXikyst5QhUpJzrDBtGe9XDoVP2KIt2hSz8swUYikdC3RUWHk6sxQ8PfLJB43xpxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147102;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:user-agent:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=TqAyIqxQ+J9nu73MeA81VJeVVgekKs0+8ciRFzQB9TA=;
	b=K+vKjT6cq0qSm35m75Dnlr+q5UtaD+/f7GL+ESwA0gsklT/9LZn4AATFGdVLu4vHQkIO
	 yMovuVNmlvmZb8kEURBZn8tvPKiC8+tlwPkEAOYI7oc5SEQMWgvsQlwJ9hHGftp5BLgiW
	 hUb2i4PjnWiykkamkckYEJ6SyR/dtbgQSNGN7hQG6QG0H2jxghxdf7Tda9DCHCSAqXCPF
	 W6EN298LEc3iOzt0HtxfrwqoxrnzxiA/T+sKVRciL+VBu9VivZB/b+pz/IwAVHFjCbFyy
	 rn1Cn0P8G8GAi8tKx59lX0Kb1JBJ47ZdlcUDJzOpdzOEjWY8gl5DxPnQyul0iFm3qhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NMoWOTry;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEC760A5BC7;
	Tue,  1 Dec 2026 17:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AEC760A5BC7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NMoWOTry
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796147102; x=1827683102;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=TqAyIqxQ+J9nu73MeA81VJeVVgekKs0+8ciRFzQB9TA=;
  b=NMoWOTryVRlSvUX2Na6o8lSXaNnqvFcyay0MV++bH+nw9xqm8MT/tOp3
   HStzGVzFkPyDhu+h8kbMR/Uu4ZpKAB2fwklG7eD127ueXc/B8g2/Zbw9N
   XfD5J6JkIt96Vusu8CysmlJ4DURivyywyQzjmEzoTK98DpdYFFy+Z3RH3
   4oBh7XXQLIp5JsVfoEqTTZVLkpqd0af9ar3ZGRQVLAOdbDDYWuHBsvxjP
   GB9JwF1UfIvKb3Bkz4TVXd8hvThxXtQBnVtISKQfDnlbHQVS+6jdz7KiX
   vtV4Edk0b9u7lpi5jDFRC9c2o9nZmisPY3UB87Q/otZRI1j/t9TJ5/mQW
   A==;
X-CSE-ConnectionGUID: XKkfWPtJRAu8Jq6uyX6QvQ==
X-CSE-MsgGUID: I6FyQBbMTYO3r4dHV3csPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4945855"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4945855"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 09:45:01 -0800
X-CSE-ConnectionGUID: DdLAFKZnTZyxKCF5N+zEDw==
X-CSE-MsgGUID: dR4g/dReTzi83IAZUdsgLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13543190"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 09:45:01 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 09:44:59 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 09:44:59 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.36)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 09:44:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xD6qoYKiDLrkC/8sHl2DrBiCF3JYtYelSXAj9ZHWSarHhM6m5a6WfsN+nr4mHsOiBqeUJB46PBEFmePP8OOhyQvjQ0CvcVHEr20tiEurfF72+TamU+22wtCujk/AyF2Ig5Gl9MruA9NyKzTMdPOuKRk/RipEDV8cu5Gxy/LnMTvTe4AcR5F0Ne7Z0OJQRuDs0LvaM9XTWbSXzetkob+6Ygd3yVj5GF1E1+tpkX5ttbMHuIoUv7oagTKrfOvc+ebgDGNyVYJrPThsBcx44hERRp3vc1IMo295vlIDyh6kd7o4G13jB8Qbll8ZA0GdglSua2uN7a88EoTzyYQjSaB6ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TqAyIqxQ+J9nu73MeA81VJeVVgekKs0+8ciRFzQB9TA=;
 b=HnCqLsCgn4V11zGXMj+jxyhfHWOJ136SHVOcJqXPm0aory6cG97wveDTeBvDtn/IBFtllHhCE0bpTDhuLPmtKsYPCEH/M7Olhbx+QKduC7GPcCGhOcAXiOTQouLdzaSAxH1dt2+0DzqYiIK7VSVP+55mBb/G7DvWMKj8y8ttLrieTaI2Xh2L8qXx5/ktEjP6JjeCURm7gBGqSNJZB4Fs6pRxUAwapaIRJ+Y4iGgmYcRhdI8OwPsZFix63Iv6QgRpKS97ZE8LhFVMEtR7W5XfZ0m/bm1Lwn+3Rel8gVXBKvVuZ14/PhFiIp6tWjugSypOmM1w9DaTY4XtCnTHpgulWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by SA0PR11MB4750.namprd11.prod.outlook.com
 (2603:10b6:806:9d::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:44:57 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:44:57 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "corbet@lwn.net" <corbet@lwn.net>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"shuah@kernel.org" <shuah@kernel.org>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "kas@kernel.org" <kas@kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>, "rdunlap@infradead.org"
	<rdunlap@infradead.org>, "Jiang, Dave" <dave.jiang@intel.com>,
	"jgg@nvidia.com" <jgg@nvidia.com>, "aneesh.kumar@kernel.org"
	<aneesh.kumar@kernel.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "hpa@zytor.com" <hpa@zytor.com>,
	"lukas@wunner.de" <lukas@wunner.de>, "tglx@kernel.org" <tglx@kernel.org>,
	"bp@alien8.de" <bp@alien8.de>, "skhan@linuxfoundation.org"
	<skhan@linuxfoundation.org>, "aik@amd.com" <aik@amd.com>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>,
	"x86@kernel.org" <x86@kernel.org>
CC: "patches@lists.linux.dev" <patches@lists.linux.dev>, "jiri@resnulli.us"
	<jiri@resnulli.us>, "yeoreum.yun@arm.com" <yeoreum.yun@arm.com>
Subject: Re: [PATCH tsm 3/4] attestation: Move Intel TDX Guest tsm_report and
 mr driver
Thread-Topic: [PATCH tsm 3/4] attestation: Move Intel TDX Guest tsm_report and
 mr driver
Thread-Index: AQHdgS5KVebH2PvXykCC9TE3NbGR4bdIXTOAgAAXywA=
Date: Tue, 1 Dec 2026 17:44:57 +0000
Message-ID: <3d72a83e7b53ede757c5ac38a6c0a1316f734b51.camel@intel.com>
References: <3-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
	 <7187409e-becb-4a94-a669-29c39ecd7343@intel.com>
In-Reply-To: <7187409e-becb-4a94-a669-29c39ecd7343@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|SA0PR11MB4750:EE_
x-ms-office365-filtering-correlation-id: d508ba37-0e59-4b0f-3099-08df4fd2d0cc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|366016|921020|38070700021|10067099003|11063799006|56012099006|261021121427099003|261009223027099003|261102123227099003|261022075727099003|261026121527099003|4143699003|22082099003|18002099003|6133799003;
x-microsoft-antispam-message-info: vjhGCRFZ9BSvVnclqP2u47wV2UhEX3APIOzfN7fvq7IwFMRCpG6xyC0w8OAd1b1Sr4uzlfFnFsZnWkKrblcTOcaJSxuy8AYR1q2Be948JFpysMLhO6dHkFVbUkbuDe3gNTTW01w661whQZxeyfz+J51Dn1czVGvF88GdbTY4VcJ7UOMmNb3+47GyOzznHaE6YshNKeTRwFMP9vpRq26C4Cz160aTU8sBzk0wlOR8DFJNl22MQGC6zI1hc4KlXhQzRr2VTtykC1CI2TU1VPc/sC0HXDqyR/4n6x7x9ELCL8cnv2iT/EqkeDUrUVRbHOPP1SyY5fQpPBGUaX4E/u2BTa6DwwMR4CtUFd7lP4173odAqWEaK0FHyanu65Po2uwB2UCpMKAH1D06H9skgB4SuNySV0dB7zc9yAKYhzK1qRd4zO14aj507vqF7nYy/Gs7Yspy8NJZXOKz9dTyYxy7gY/aKE0jTRwXE2RtSLRRt0MwgLlazCpgS+pzTAy66+iYG7pixUpoWnQb9vMb9EUTA5e+Bgu80vlF7sOqy6IbdrjDFU/6GqCa4GPbMg5MEvOZjVddE76hpEhNgrKF9uYkAyNYShZZ2iLLxVpTkq0jSAoDXaeeSktlRq3mGe4rAK4RCNZ1EE0bBfsd3e77MrZuoAN/GprfobTvPkhgwdHOjkHky9eB1bUlT02gsHBbeVY5dDduVx+U5zj1s73pGrtA4/VOjbMdhHD9UBc0h9tk3IWvg5V+a+YLuExJ4R117cIJ
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(366016)(921020)(38070700021)(10067099003)(11063799006)(56012099006)(261021121427099003)(261009223027099003)(261102123227099003)(261022075727099003)(261026121527099003)(4143699003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dTlQMCtkenhac0NQVDRJbDV3OXFTZ1JtTGQ1L3R0eWJMSFhwTlZNcWowL2Yv?=
 =?utf-8?B?NjFBeitocnViaUVwU1lPa2pPeUxUYU5uMzVJS04zZ001ZVlpZWRGUUZwbk9o?=
 =?utf-8?B?enlFN1JxemlhcWx6dnRrL3d1N0NoV0M0Y0JtSDMwSEg2eC9NQ2lkbklQZGFx?=
 =?utf-8?B?K0FtZXR4TGIvQTgzVzhRRFl5VWNuVGR6bi9Nb2sxcTFiY1VwTmJuUFVvSHh3?=
 =?utf-8?B?Q3Y0TGpCYndHK25EbnJ4K0w0cWIweitTTnF2dlZXWE4xUGJLL3NmMy81bEhh?=
 =?utf-8?B?b09VSE91bzl0MWRWY0R1YzdHaFpzUzRUV0JiMlZMamZUcUM1WHAzSFJJbW1W?=
 =?utf-8?B?bWRHZk44QXNuRWdRUVIxTXREaktiR3Z5SDZOUGlOTEU3djlsejVqWVRuYWx1?=
 =?utf-8?B?eDFBUWRWUk01bjRXWm8rc1BNVUlUL3FBYVBOcjJ4S1BVcGwzdktlQ0dVUGJG?=
 =?utf-8?B?Zm93T01OcHY2Mndza3NSbHkxVkhkcDJpNkRKak9vdytSZGV0Q1J0U0x3RmNa?=
 =?utf-8?B?TzRtMElPcm4vcExWZjZISkk0WmJFVWJiem1RMnUwZUtYb0kxYXlFSG1pNnFZ?=
 =?utf-8?B?Nm9va1l6WVJGdmxFdHJBeU1HdjNNVnJiRlZlWXBQbFBlaG90VVNtbm43OGdB?=
 =?utf-8?B?UnllUkltYThWa1pIUnhiMXd5aTRHcFV0WVpNeWxTak1XcDFvZXdBZ0FzNnV4?=
 =?utf-8?B?Q0lwSU5GcmQwSFpkYXQwVTRBcUtvMEZTNkhWR1R5MVNmdjBLbkM2RGdjWVNz?=
 =?utf-8?B?am9JM2NzOUFKdXVGUkN5cHNwc0s3VHRERWhibGVLWWI5dC9pTk9wQ2tWSFhx?=
 =?utf-8?B?ZEM5a3h3bDMxaHh1UE9CRi8zZ3F4c3BZVGpxdUVZc1JuY2JUOS9ocXM5R0E4?=
 =?utf-8?B?a3M0aCtFdmdvL3pSeUlFNVRyMlNIeUZvODcyYlFlNWRnaWJqWnVYelViaVly?=
 =?utf-8?B?Wkc4VFlpdkpsVDJqYTNHZzgzYjNZQmt6alpmYjZmcE1uZjNFbHBPZXZRVm9n?=
 =?utf-8?B?bXRyVFBmUURKV2RNbmJ0M2orOFAvQUV5ZVNOMzBqdGNpeXFjTGE1cWdkcU1U?=
 =?utf-8?B?TFAxdGdNcG9ZaXIzQTZEZGpwVm1icEpoUVozN0FCSUxhcnJnNGdlbnJFQTFo?=
 =?utf-8?B?djQvQWtwNG5TNnJuNHBTUGRYeWc3TGcwRlFlS0xSRktoLzZPYWcxZ0tKSk9U?=
 =?utf-8?B?eit0Z0xhbjZtU0t4eGVyVloxWklGUFFQcVZ3MWNJdTFHUm1nanorS1hnUDQ2?=
 =?utf-8?B?MzRkOXpBdFJaRjRtQXZ6bzBPNFdrVGl5Snk0RFQzWnFQOHNiN0tpS3A5ZHRS?=
 =?utf-8?B?K0RkRVpybjZnb0xCVWZlOXVBYXdxTWlENWh4N1Z4dm1nYnVOZzJNWHZIMWZh?=
 =?utf-8?B?ZXh0MVpKSmNKc0k2OVlabHlvUG5SMXZTMnJMWG9xTzZYWDNJQ1lIejN3WGRC?=
 =?utf-8?B?enQyRWdJNkpFSVBYWG1yeGt1NndNUnhoNEV3elhVVmNRYWJjYS9xd0Yrcmwv?=
 =?utf-8?B?VVgxNUVENE9XNHp1NjNlUG1zMnlkOE44UDJrZXp3N0Q1K0tCZ3FSU1VYU1kx?=
 =?utf-8?B?VUJicDRMM3hOZGNINjd6Qk9iREJkRUtUZHdjQ2NVU1FmZXE2NHBGVklHNGRD?=
 =?utf-8?B?K1dqemp4YmNGQ21WNTBLWUxoVHFtdXppWHVPZk8rRytDYzFnTk1DZ3E4V2Zj?=
 =?utf-8?B?U3h1a2poQmxBODd6V3FxTzVTYktxT05MYm9iOFFqMjdZa2sveS9FNjNxa1U5?=
 =?utf-8?B?SDJ0NnY5ZnlrcUZMMG5jNzlkamVBRmpQU0pGdFEvdjYyK25zTGpDVXBMdkJr?=
 =?utf-8?B?K080RVYyT2ZLNklUV2gxRG5GOVNQa05tSDRoWXM5YnZUL0MrbTJQeVZVZWdK?=
 =?utf-8?B?U2paVXNsT0o3dGxmdE0xd25FRGN6MVRndzV5S3VEVW5tU1BGaWVRbDk0VHo2?=
 =?utf-8?B?WEpoMU4xTXdNOU52Tzh6WGNOT1ZhRTZMbndEUk1SWHlPam5oNEw3WGtYL0U3?=
 =?utf-8?B?RVhzamNrblNwN1k3VFNUVHNFcUZETzNUYjlMVkNYeUN2dTBUSWlwaGdaNWcw?=
 =?utf-8?B?Mm92TVI2KzRRTEJacDhmYyt5K013NVZ2SVNka3U5cHd1eW9ySld0QkhOeEZm?=
 =?utf-8?B?c1hNaVkrTzZCM2V1Zm9qRllPTnNNSmw1b3VCdDVwNmpRbDF5QW1taVkxSWdX?=
 =?utf-8?B?OGl3V2ozYlI3c2pOWGZ1REVXcnJtYW1ZSHUrOUNOelhsOHFNaS9zdmN4eE9x?=
 =?utf-8?B?c3pwdmQybW5TUzUvSUM5Sk9nYlM4bnpzK21OYm5zVVpRZFRNNlBUN25hWjdP?=
 =?utf-8?B?dDAwWVA5bTdkaHlzQWlabDNmZldCNGFzSUdOUzcrYWxOK0lodUFzM2ZDVHBW?=
 =?utf-8?Q?od7VIR6ArR50DzFY=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A77C8406CD27EB41BC860FBC4195DB73@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: fM8ZQexuZYTdgqgXotGLXcXi0vB1Vlam6KSMSg/urtuzOG2vwZ/qj9RyoreKfKpzIqjGsUfcW65MzFLR1NsJdWZKXlpbhnRKTSeyPoLJr/sJaoLQu6YHxuyN3ph6hitxjfz2vd+1bf3m/eKA4zCTJ/789VHG+IGTI1zxADoUn30jMR3/pw7uJ01f1ueH0DXqOrtyCslXqYOFpZPqamx3NPND2EnNLCF0xlFZXPUWzfcBM98yiHktf0C2qvsMf5TnoBws+OlkRxrPmChgwFHghJddN69/9QcPnDXvvzb+/8cIXW5yIT+XaJS75NnPxwEDDXxyi7UJEQycY+4qopM8RQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d508ba37-0e59-4b0f-3099-08df4fd2d0cc
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 17:44:57.3843
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nOSkcHCGcJhLpC74VLQAtNVvP4YpVo1s4M+uJoPOjwz81TKfPeooK1Ggh72KmI3IPFpussuFTpKluJSEOgPXm4fh1P+hxXxXxCaW8tWWxH0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4750
X-OriginatorOrg: intel.com

T24gVHVlLCAyMDI2LTEyLTAxIGF0IDA5OjE5IC0wNzAwLCBEYXZlIEppYW5nIHdyb3RlOg0KPiA+
ICtjb25maWcgQVRURVNUQVRJT05fSU5URUxfVERYX0dVRVNUDQo+ID4gKwl0cmlzdGF0ZSAiSW50
ZWwgVERYIEd1ZXN0IEF0dGVzdGF0aW9uIERyaXZlciINCj4gPiArCWRlcGVuZHMgb24gSU5URUxf
VERYX0dVRVNUDQo+ID4gKwloZWxwDQo+ID4gKwnCoCBEcml2ZXIgZm9yIHRoZSBURFggZ3Vlc3Qg
c2lnbmVkIHF1b3RlIGZyb20gdGhlIFJvb3Qgb2YgVHJ1c3QNCj4gPiBpbnNpZGUNCj4gPiArCcKg
IHRoZSBURFggbW9kdWxlIGZvciBjb25maWRlbnRpYWwgVk1zLiBUaGUgcXVvdGUgaW5jbHVkZXMg
NA0KPiA+IG1lYXN1cmVtZW50DQo+ID4gKwnCoCByZWdpc3RlcnMuDQo+IA0KPiBVbmxpa2UgdGhl
IFJNTSBhbmQgdGhlIFBTUCwgdGhlIFREWCBtb2R1bGUgZG9lc24ndCBzaWduIGFueXRoaW5nLiBJ
dCBwcm9kdWNlcw0KPiB0aGUgVEQgcmVwb3J0LCBhbmQgdGhlIFREIFF1b3RpbmcgRW5jbGF2ZSAo
UUUpIG9uIHRoZSBob3N0IHNpZ25zIGl0IGludG8gYQ0KPiBxdW90ZSwgd2hpY2ggdGhlIGd1ZXN0
IGdldHMgdGhyb3VnaCB0aGUgR2V0UXVvdGUgaHlwZXJjYWxsLiBTZWUgdGhlDQo+IEF0dGVzdGF0
aW9uIHNlY3Rpb24gb2YgRG9jdW1lbnRhdGlvbi9hcmNoL3g4Ni90ZHgucnN0Lg0KDQpUaGlzIGlz
IGNoYW5naW5nIHdpdGggRElDRSBiYXNlZCBhdHRlc3RhdGlvbiB0aG91Z2guIFRoZSBURFggbW9k
dWxlIHdpbGwgZG8gdGhlDQpzaWduaW5nLg0KDQo+IA0KPiBBbHNvIGxvb2tpbmcgYXQgdHNtX21y
c1tdLCBpdCBsb29rcyB0byBleHBvc2UgOCBtZWFzdXJlbWVudCByZWdpc3RlcnMuDQo+IA0KPiBI
b3cgYWJvdXQgc29tZXRoaW5nIGxpa2UgdGhpcz8NCj4gDQo+IAnCoCBEcml2ZXIgZm9yIFREWCBn
dWVzdCBhdHRlc3RhdGlvbi4gVGhlIFREWCBtb2R1bGUgcHJvZHVjZXMgYSBURA0KPiAJwqAgcmVw
b3J0LCBhbmQgdGhlIGhvc3QncyBURCBRdW90aW5nIEVuY2xhdmUgc2lnbnMgaXQgaW50byBhIHF1
b3RlDQo+IAnCoCB0aHJvdWdoIHRoZSBHZXRRdW90ZSBoeXBlcmNhbGwuIFRoZSByZXBvcnQgY2Fy
cmllcyBNUlRELA0KPiAJwqAgUlRNUjAtUlRNUjMsIE1SQ09ORklHSUQsIE1ST1dORVIgYW5kIE1S
T1dORVJDT05GSUcuDQoNCkxldCdzIG1ha2UgaXQgbW9yZSBnZW5lcmljLiBFc3BlY2lhbGx5IHNp
bmNlIGZyb20gdGhlIGd1ZXN0IHBlcnNwZWN0aXZlLCBpdA0KZG9lc24ndCBrbm93IHdoYXQgaXMg
ZG9pbmcgdGhlIHNpZ25pbmcuIEl0IGlzIGp1c3QgbWFrZXMgYSBoeXBlcmNhbGwgdG8gdGhlIGhv
c3QNCndoaWNoIGNhbiBkaXJlY3QgdGhlIHNpZ25pbmcgdG8gdGhlIGxvY2F0aW9uIG9mIGl0J3Mg
Y2hvb3NpbmcuIEhvdyBhYm91dA0KDQoJICBEcml2ZXIgZm9yIHRoZSBURFggZ3Vlc3Qgc2lnbmVk
IHF1b3RlIGZyb20gdGhlIFJvb3Qgb2YgVHJ1c3Qgb2YgdGhlDQoJICBURFggcGxhdGZvcm0gZm9y
IGNvbmZpZGVudGlhbCBWTXMuIFRoZSBxdW90ZSBpbmNsdWRlcyA0IG1lYXN1cmVtZW50DQoJICBy
ZWdpc3RlcnMuDQo=
