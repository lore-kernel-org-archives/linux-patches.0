Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797466118;
	b=zXW5LOuU6CSL9rUBI4R3am+oEMXYk65F2gPKP7fvZt58UIdfR7rEppfc/WftvojYnUaA
	 iuPWTLiHPA6f35M75wh3/QijV+fhiUgb7Y6jK8X//KP879+s3KNSJa3Abkeowzgkfzue0
	 BkaYDKi41shpcQPGEjK4EekRmSREaqWaPEzJ+SOe7/pfk+EsGbewxe5sM8E6EdM0dn2zc
	 yFtXi07gftzIGZiWpFNdzrTPycxUJ/JRvSdROWHsjUH73B6CFpnODo46jcUPUE4e+/jxf
	 8U7O36TH/ta4QCRE9bTG0epZHGrGnhQavCQ9QBilUvNrtvcx8KW7mdx3FRvlVtfshtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466118;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=i/4igVDRmFGEnkccPWlGyEqbTFm3wOGp9iLhIemkJZg=;
	b=scoWlYsNwnqC5Yt+9YMyF2ysNCqEDZGa8AQM+DG5zxIfzLNliRwvJTGeBSoaGmALN5KN
	 tw+TNUBEJFSz4szUGT3oaTDfCfoD26blQWIAXjCYBaUKrtL0XRfOrlK0X0CPWtCvKWK3J
	 +Z+lGI8+MGhlR0p/AVjms8MXhIFpE5ORW0ePGowObqi2IiEO80PYL8013dhuc+YHd+8di
	 JXUdy4ZOIa5ij6uo8g9Mfz8PFcEUVET54eizHIJmLP2mqsSWwU4/rPTKeJKW/S9Thb1Tp
	 329BTF/8oj1K3qDqiTuTX7zeGC5RfLvXBO9Dj2GMe8aSN5sfcCiowFbhW3nb2Gr7hiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uQaujvZm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.26
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012026.outbound.protection.outlook.com [52.101.48.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A526606A32A
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 00:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A526606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uQaujvZm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZA6XRMUcujIIIqLWgh8/5NIVzEAs9PPcllKT0e+iwByaLCFVvETRXMX6XE2qawjtAlfX+2pGQBrv/05qLnRnlz9V+KUGl1EyW7D6OfB5mLjp7HGc2/bG/9Lodwydl9Q6XKmm7zkz1nKGEBXUAkf8cphYwI2J00ns3WMnzE9w+4RlbcMY/u0n96i9+4Kk5xuOxz/ro3fA4izTOgOrIlq7mIvLafH2/XEbOxGsIdQBVfZmZcFHxQW2Zavqo8HSKn7X5b5QZW4jKpFrMwqhrXeKXSalbMTEbEu35rFNWI0OKDxXdKig7xrw+v9zJbev5W8DvuQiZZLyDGyOUypxT4V92g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i/4igVDRmFGEnkccPWlGyEqbTFm3wOGp9iLhIemkJZg=;
 b=xcnwLIxjhnxLeELE7JmpCGp0Hognj5gc8eB+tCvgScuQIm1/ZdkM2Nhv1g9YFQftUmJqAkgM2GdEqGoVTJi4UITW/TCZgxdLKYwa/vFVtdO6sQyP4LkfQ94x/P629k2/MuaCnYtZl+olPjxVptYOq7hIAvoxf/WhCSxTapMi48giXlwwQJfW9zKNEnFzi2MsHJfMCDtaIUfHLJftzIAiVI1EBVAqT+ap7F2Ul1uUXx8XcqpRob+IRM9roGXLKEtJCmaY93SF56tNGXMceQ2IxLFQ5Mi225MN7FNYpxLd2oVFIBxNfpaht4cTsZ1L0M2J5it66he6FQFseFEf3vEqKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i/4igVDRmFGEnkccPWlGyEqbTFm3wOGp9iLhIemkJZg=;
 b=uQaujvZm0t1bfXITqYcVkGfF/4MeaxzHviXTtxiHqezeUqB+N8sitmLvaujDMbBfpNunJMMAZvtkmJz3JdKSV/NhbRyECZNJJK7/LdaVogCBUkgem8ITkqprUTbofhwKKN1XWja2eJFJAbhHALP50Y1l6fYZYMqxewu2wlAVbKPiWyOvikvnjc8ttULrNg1R6HzaPccR/HQdsaEr1EPcE7vWaw+pif6tNu3ATca9g85CtM2ysfbAsGU2kDsL0Acdtps/Kz1G9XHzDiVcF/EuPsAHmNYSBwk4oQCvxwu3gvO7J4pmdFTNukbw0kfMvLggdHVyi1x6gqTi4wMPbD7S6A==
Received: from DS7PR12MB6022.namprd12.prod.outlook.com (2603:10b6:8:86::7) by
 SJ0PR12MB8116.namprd12.prod.outlook.com (2603:10b6:a03:4ec::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 00:08:34 +0000
Received: from DS7PR12MB6022.namprd12.prod.outlook.com
 ([fe80::ed94:5edb:3834:5a3c]) by DS7PR12MB6022.namprd12.prod.outlook.com
 ([fe80::ed94:5edb:3834:5a3c%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 00:08:34 +0000
From: Thierry Reding <treding@nvidia.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
CC: "patches@lists.linux.dev" <patches@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"torvalds@linux-foundation.org" <torvalds@linux-foundation.org>,
	"akpm@linux-foundation.org" <akpm@linux-foundation.org>, "linux@roeck-us.net"
	<linux@roeck-us.net>, "shuah@kernel.org" <shuah@kernel.org>,
	"patches@kernelci.org" <patches@kernelci.org>, "lkft-triage@lists.linaro.org"
	<lkft-triage@lists.linaro.org>, "pavel@nabladev.com" <pavel@nabladev.com>,
	Jon Hunter <jonathanh@nvidia.com>, "f.fainelli@gmail.com"
	<f.fainelli@gmail.com>, "sudipm.mukherjee@gmail.com"
	<sudipm.mukherjee@gmail.com>, "rwarsow@gmx.de" <rwarsow@gmx.de>,
	"conor@kernel.org" <conor@kernel.org>, "hargar@microsoft.com"
	<hargar@microsoft.com>, "broonie@kernel.org" <broonie@kernel.org>,
	"achill@achill.org" <achill@achill.org>, "sr@sladewatkins.com"
	<sr@sladewatkins.com>, "linux-tegra@vger.kernel.org"
	<linux-tegra@vger.kernel.org>
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Thread-Topic: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Thread-Index: AQHdjbrB+JBAzp/+4EWDBZ4FEY00Tw==
Date: Thu, 17 Dec 2026 00:08:33 +0000
Message-ID: <radagast-event-10589746-3@nvidia.com>
References: <20261216145342.712504757@linuxfoundation.org>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
Accept-Language: en-IE, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB6022:EE_|SJ0PR12MB8116:EE_
x-ms-office365-filtering-correlation-id: fc379666-7b5b-4f57-2b44-08df5bd1e3e1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|56012099006|11063799006|261009223027099003|38070700021|22082099003|18002099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info:
 sAQqxLmFYEi+7C0C/5trd5EK/daOt2v13rSXUu4PMHGxxqpV14XkdjjQsJALkzRgaNKzYmf520lveyriYeZ/cRdpZNBJNc791NeTl8A9tmBt7jv1+o32iAoHEj+DDDfDlpquSijG+aasIJH9oMWqQhpX/9c0FfdeTHUqrBm128BAWgOYnUlYnYhV5Ia94VsYkvhWnzhRV4n+reuHM56VKPYJNN7gIZVRO90KKy+uM+Gc2+SGa3YuNYbAtMzAQzqquGWqYWlvqvSjqhuPAJkbQg7QOyeUAY/g6R5w3pPn34wuB9WRgm9Ehonfx5QVhTs0d8gc52V0vlhXfieb0flmWOeNLT+N7UbbKnudPMB0jZ4H7uYdLpv02BGu84iZEcPfJnjMztW3V0P1x7iT7NROJQ2ZulX91RP5CRDUvwiMGneN/BFtoN+7mAC1VPo9q5x1StIZu8tPBPUyG3P+yT97iqZKrLtVk2biIoNAiKIEZQlKlAR70EPDtnaxJV583+8JWIvveNa5+9CxzJIfYfWQBSDME98H6sErZq2JTFZE1O1u+dP7CHyIKl/Wk+KqX9JvmIO3VGxKOcFaAW4TR0lvmxxsldTp+B0SsfnmS2Ozf7Z4rethlOXuhTe8BJoFqH9ErSbM8JzGTHW6n01u9tdiVpWyhtQ1/HLLpvd3XVlF1Btg+AaJKPUrnsr0Xiaf3Kg1UCnkV/Ue9tSwoKKhy1lu3P9JlH/5rGCr2tb/8Js49/k=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB6022.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(38070700021)(22082099003)(18002099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?MXV2RGVtL09EcDhOYlpYRk1zUlhsMWJwOFJpZTVPaGErbExScDdBQXRYczF2?=
 =?utf-8?B?ZHUzUmRoNEcyeWJrNGJoS2x0cVRWR3JGeUp0Q2lYVHh4eC9OUTQwZFI0MkFa?=
 =?utf-8?B?UE8xS2orZWdrMzhWM1NXZG1sb1pwQ2RKRVZKbTI0V3VPQ2lRWU1VVVhNWFpX?=
 =?utf-8?B?NVZjVHQ5V1NVZURTajdvVnQzUG5haXBpT2NpOEVmOGQvSkthckFxSk5ybHpj?=
 =?utf-8?B?QmI3YTExcW8wVTFnRWpBZktDaEU4YXZiZEJGNFl6N3JUN2FvVTNYcUZ0MTcx?=
 =?utf-8?B?V3QzN0JiUVI2MFJFclA0K3drMWVLNjJnN1R4WDhoUDdTVnp0TjlGUWdDTXJJ?=
 =?utf-8?B?MFRaMUtBYm0weVNTbTg5S1hFd2VFMWZPakZvVXZyZ0VUb0l3dXlOd0JNN0tU?=
 =?utf-8?B?UkJCOU4vVnN6U1FsWHVESlorK0xEZm05VFdPMkFYRkthR0lCcThOd1JDT054?=
 =?utf-8?B?K0QvTk9MQTN6TXBpR01NbjBMM2dTK1RZRmJHa1Jjd2RVNTlaM2xXK05GWGtz?=
 =?utf-8?B?RnlldHN6NTdieFVxdnQ1RkdJZkhtUE5TWVViRW1DQnN6akpLNTFLMjQ5RXQx?=
 =?utf-8?B?RTl4MGVpblhwVFlpS3FmWllGcEt2eXJ2cW9qTE9MVG1OWndVY2xZWVQ5NVJX?=
 =?utf-8?B?VGdHQ2FBN0VPQ1pSNEhXTXpkUDBOaVpoUVZ2OXdwZDdXMFovZmlvN3pLRWpv?=
 =?utf-8?B?cks5RElZWmJObHRrRHNXTHFLRUlTVXlLV3ZwalFTejU2bzhhbHdEeVZoTXV0?=
 =?utf-8?B?YzBaNzFacW1DOUZmM29MaC9INHI5aC84Sy9SY3Fxb1lQVU8vd21pNWNaZkp2?=
 =?utf-8?B?Rk5SOUFXOFFFOUNjQzh3aU1rTmRHRXFkMFhLZVFxL0Y4QndSZElFU2FQMktE?=
 =?utf-8?B?Wks5M2xjcjRkbEhYWlp1ZFprUW5xNit5eVJWSWtVUE0yRE1BdWhSSFFlOElp?=
 =?utf-8?B?Tm1QOEo3Q09hclFIc1hUaEhMTFZXT0Fsb3R3SzVQOWhnb3JUbmt2ZFVoMTN6?=
 =?utf-8?B?aEF3bmtiUWtZNElxbk8wODhFWWR3TitIWXorQjFLa2F2L2FmaEhCakcxbDRT?=
 =?utf-8?B?VzQ2TG96NGNOcmJrRGJNQjhYblR6bzZHSnlmTmRvR09UdGpOWmpyd1VMVmVB?=
 =?utf-8?B?dDNSMU5NaFJ6V2wvdWZ3RVdhcVE5OUYxQm9lL09VdFQwZVJldXF1bFp4ZDNN?=
 =?utf-8?B?NW9Femlxb2FzS2gzL0gvMmhySXRSOVFWSWpqbk5iRjJRSkRWdGQxOHBDZXRK?=
 =?utf-8?B?RG13dWIwL3VHTHdEWVRsU1dvWFAxVmhLZlhTRER2Y0EyWDFkc3RDR2phbTM0?=
 =?utf-8?B?VElsejlyQzY3clk5MXh6dGQ4M1RzUVRRdjFZbEkyejJlL2hSTEdUbVcrdVlz?=
 =?utf-8?B?SU1KUUJRdWc1SkM3QUYrUGhPU3FCN2krOG9PemJvbGIwM084SFc5WFJPYmho?=
 =?utf-8?B?V1h5dkREWkRoQnQzZEVQaUZKZkY1d1RsNTY4MzlLUlRZVVdaUFFUN2IwcUhS?=
 =?utf-8?B?VitNR3RyN3loY1FXNDlKNEpyeEEwT1JLaEJwTE0yc0cxNS93bzZlUnNuWVJl?=
 =?utf-8?B?RG5HZmZhTmhGZDBNNjF4V1JENjRydU1XS1pKTUltNVd3eU1ZbUhoZHFkdXFo?=
 =?utf-8?B?SUU4VlhlYjd0aS9DdzlLV2l5anVOM2xhVnNsazJ4T1lNNHNmNnYzT2laNDlx?=
 =?utf-8?B?SlRKajRuS3BTK2dRM2JqWVg0dTAvc0RZaGt6cDBWTlArWUhpM2NjUjFNWkx2?=
 =?utf-8?B?VTd2bHVhUjdnSDJhZHZwRHFaKzR2dnlkaklHQjFYWVZ2dlM1Z3B1UXBtTmxl?=
 =?utf-8?B?ckFHZUloM2NTbDRQR2ZWamMybjhiTXZYMmR0aW9NNVZGNmtBZnRDeCtwWTlt?=
 =?utf-8?B?SEsyMUJ4TmZwRytEUXkyU2hjKzVBbjBEVXlwYTF5WU9QeVl4ZzlXUVh0WjFE?=
 =?utf-8?B?ZXRobWs2VVVoS0JBMTh1blpLbnhIaWwxT2Z1MVIxNVBLVEFWdm5NekFycCty?=
 =?utf-8?B?U0hqQTlMMHFUcjBOL0cyK1h0RXh2bUVvN3dpamZYY3J6cmZoR0VTd2h3NWFN?=
 =?utf-8?B?LzVjeVpmZkFMamU2R2s4a0VzM0Q1QlV2QmE0bW5PUFpmWEZ3NE56QzNIWFlL?=
 =?utf-8?B?UGlrK1V5OHF6ODI0aGYxN3l5SVdLR2dlZzVmSnJQazRGMGhVQ2wyUTQ3UjVr?=
 =?utf-8?B?UXgramV0REhpd2J1TkphQ3lCb09jcGVXR01PN3hCT2I3QjREUENFN3VhOE0r?=
 =?utf-8?B?Z2FXYzJlYm9LZTRvNWNsSE45bzBFSUV2K2pEUXorWDdjKy96Q1p3Q0xmS3FZ?=
 =?utf-8?Q?MRuNTAdzLr6nxODpWM?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B9A5813BE828024E9C3C6CE1F68EF6A1@namprd12.prod.outlook.com>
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
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB6022.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc379666-7b5b-4f57-2b44-08df5bd1e3e1
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 00:08:33.8268
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: joFHPmypbwdsmp2Vwmhsgl9O7OP+j06Ot52QwBqFKEddyaxtJTbadWyccwSuIOZ34yRelEgfyH4bQKk/EntUkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8116

T24gV2VkLCAxNiBEZWMgMjAyNiAxNTozNTo0MSArMDEwMCwgR3JlZyBLcm9haC1IYXJ0bWFuIHdy
b3RlOg0KPiBUaGlzIGlzIHRoZSBzdGFydCBvZiB0aGUgc3RhYmxlIHJldmlldyBjeWNsZSBmb3Ig
dGhlIDcuMy4xMCByZWxlYXNlLg0KPiBUaGVyZSBhcmUgMTEyNCBwYXRjaGVzIGluIHRoaXMgc2Vy
aWVzLCBhbGwgd2lsbCBiZSBwb3N0ZWQgYXMgYSByZXNwb25zZQ0KPiB0byB0aGlzIG9uZS4gIElm
IGFueW9uZSBoYXMgYW55IGlzc3VlcyB3aXRoIHRoZXNlIGJlaW5nIGFwcGxpZWQsIHBsZWFzZQ0K
PiBsZXQgbWUga25vdy4NCj4NCj4gUmVzcG9uc2VzIHNob3VsZCBiZSBtYWRlIGJ5IEZyaSwgMTgg
RGVjIDIwMjYgMTQ6NTE6NDEgKzAwMDAuDQo+IEFueXRoaW5nIHJlY2VpdmVkIGFmdGVyIHRoYXQg
dGltZSBtaWdodCBiZSB0b28gbGF0ZS4NCj4NCj4gVGhlIHdob2xlIHBhdGNoIHNlcmllcyBjYW4g
YmUgZm91bmQgaW4gb25lIHBhdGNoIGF0Og0KPiAJaHR0cHM6Ly93d3cua2VybmVsLm9yZy9wdWIv
bGludXgva2VybmVsL3Y3Lngvc3RhYmxlLXJldmlldy9wYXRjaC03LjMuMTAtcmMxLmd6DQo+IG9y
IGluIHRoZSBnaXQgdHJlZSBhbmQgYnJhbmNoIGF0Og0KPiAJZ2l0Oi8vZ2l0Lmtlcm5lbC5vcmcv
cHViL3NjbS9saW51eC9rZXJuZWwvZ2l0L3N0YWJsZS9saW51eC1zdGFibGUtcmMuZ2l0IGxpbnV4
LTcuMy55DQo+IGFuZCB0aGUgZGlmZnN0YXQgY2FuIGJlIGZvdW5kIGJlbG93Lg0KPg0KPiB0aGFu
a3MsDQo+DQo+IGdyZWcgay1oDQoNClRlc3QgcmVzdWx0cyBmb3IgbGludXgtNy4zLnkgKHN0YWJs
ZS1yYywgdjcuMy45LTExMjUtZzE2N2UzZTJhMDhkMTc3KQ0KICAgIDExIGJ1aWxkczogMTEgcGFz
c2VkLCAwIGZhaWxlZA0KICAgIDI4IGJvb3RzOiAyOCBwYXNzZWQsIDAgZmFpbGVkDQogICAgMTg4
IHRlc3RzOiAxODggcGFzc2VkLCAwIGZhaWxlZA0KDQpMaW51eCB2ZXJzaW9uOiA3LjMuMTAtcmMx
LWcxNjdlM2UyYTA4ZDENCkJvYXJkcyB0ZXN0ZWQ6IEpldHNvbiBUSzEsIENhcmRodSwgVmVudGFu
YSwgSmV0c29uIFRYMSwgSmV0c29uIE5hbm8sDQogICAgSmV0c29uIEFHWCBYYXZpZXIsIEpldHNv
biBUWDIsIEpldHNvbiBYYXZpZXIgTlgsIEpldHNvbiBUWDIgTlgsDQogICAgSmV0c29uIE9yaW4g
TmFubywgSmV0c29uIEFHWCBPcmluDQoNClRlc3RlZC1ieTogVGhpZXJyeSBSZWRpbmcgPHRyZWRp
bmdAbnZpZGlhLmNvbT4NCg==
