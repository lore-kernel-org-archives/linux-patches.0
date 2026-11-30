Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031739;
	b=pRkPCarfj0wsnwX8uS7TBK7V0VAtACnokVz5pMn7SmGTtfmXWZBG6KXrCM5HVUlx8p7P
	 vK6wxNk0XmS8enFUNMr9RhivNl8GDsxo1pc0wwFnkzb8sIw0TH/elxegTSaARg5gwCRkY
	 XpumiqX/czNxA/lw7OgyNueAJPZEhiNSTKwGHXvgjaZNqCQkaiu00Z73pGGQq12A75GTd
	 It9DHuu2dZbvkXXYjHHpgSGcAZUnDbrqK/0eW9uLfe9f+mtVSkEpEKPdoCeHxJ1QLz6DT
	 mDxm0L643f2A9kRCAHng//7uAKovohfqKhhw7+RdpZEGwbrmqYTONpsyZFn5flGHT6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031739;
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
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=5WVwwnd2PTQwaQ5d6yfLFoHIgDZtHlGqRYdhpkbla1M=;
	b=1+hwKZlnYDYo9nqqeg02kjOfkHcNvNZM8IOcRmOdj6GdZ212PWFzEFjijcUFs6jHbN9i
	 cc5olWDvfLndd1+tShCbh9l8MDmUkrlmwLKzZ86f2/mb1PleaF3YTdhj363VpiUkBiVVw
	 9v5n8ufjJP8TkMxtmvoDiiFWJxIGjREmPWa/CL6NE+owILqWktIeQhSqTMel9T062gYf8
	 j2GcI5xxQOVcRcydy9SSERfl1uOG+zhqLy0B0qgZvJTu0v5IyEC78mRT9/f3BXKrF4413
	 tpEtstA8tL7mDtOl50gkzNwXal6ZPre0PlE6tJ+D8v0RgY5PyQIal8MXhRpW3s/5F4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PBBW3UJp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD51606A320;
	Mon, 30 Nov 2026 09:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AD51606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PBBW3UJp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796031738; x=1827567738;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=5WVwwnd2PTQwaQ5d6yfLFoHIgDZtHlGqRYdhpkbla1M=;
  b=PBBW3UJpHUJv6UsLthxbGDKXMSx9IzDdrzx5l5rBIVr1CaEFM9xl8Dhy
   5tX8AZtkDEltw3cKM7o1FEuNrKTCZrhOGSKLq0Nw4xlazq5wDy9Qt1Pi6
   fcwwe7s+6A1p3UKUgIhnSTVrrspa+97YvPWnrRCQPlf7JqjtjIrFQHrL0
   Mqb+Wj0t1/H6Q3lnzdfnaHYQZjoDSDNbg0GSs8J2anT7FyKym0IysSX1f
   ovjLTbzuRr8qlXz2WDZYIbZ3HJpazi534s+yp2odArj2wLTPe00ZajmuZ
   Ac58czT33aBR1XVyRkBPrttAGWQDBOCC9+9ARm5WdCmzRN6v2JrNKFAkS
   Q==;
X-CSE-ConnectionGUID: O4i+SCyPQ1eErloKa4a/Tw==
X-CSE-MsgGUID: LtO84aiXTVOInn1qP3e49A==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4697353"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4697353"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 01:42:10 -0800
X-CSE-ConnectionGUID: 4JxDV3a+TZmyyLPMb6aGqg==
X-CSE-MsgGUID: mQl/sILnSiS1MblvPwi1vg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13496416"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 01:42:11 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:42:10 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:42:10 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.44) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:42:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cYk0Xemv28ikLcWuXZvN0LEzQRbLhP+/qiP+XWcQ4JWiI+49Z0N/pYkrUY6UZjs7XHWzUlZRVLLmK/C97U98AVCuPIOWOmxnSFhu82eBngHLrQo6wiefoA1LTWOTHK9wAw+m9Sh5xPH+AHFGa218z4Q0bkDeOSWs2092nzbAEHmz6v7R9qaoehjcRE1tJKQYkYUuS36Hts3zA1lfLts30Rn39BTnoZTVyCapD8indXBZuS2jjg19EAGzfNH1ApNpUHcc5agKKb6FwnzWkEd0jUtav1i9wdua5kmnx7osPCITPHN1Qau0psQY1pu6VqQ9kd3ql518V/VQOKBQ6Wpsmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5WVwwnd2PTQwaQ5d6yfLFoHIgDZtHlGqRYdhpkbla1M=;
 b=IOHxEwN+v+obZwhPD1xJED2wouA+5LsfYCZPjeqmaQFZwj23ao6mJOnCTsnA32crALnE0n6QFi5nbycGbx9LMhK1lgeY9HYC9BHjtTS35yXHSCZuZx21Zh8jVf6kNBD32ey84E4uj06jpXpQFC6NSiJ6gkw6klUTm8iB4a48ITYJFJrNA4ZiykOtXVf+iGm4lB3cfU2qJk4Cq1hju+wxA8NDs+izU8EKZAlvY6LrQ9boKpzmqTFJBj5GxnrhlE9Luag6Aw94fsk7lk1/QLwAvIwe2/wUSMxQMBGm82L4JhO36Qn1OGfYrtfBQyaAj8IoDl3e6B+IdqBXIN5Z8p/OhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SJ0PR11MB5134.namprd11.prod.outlook.com (2603:10b6:a03:2de::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:42:07 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 09:42:07 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Aneesh Kumar K.V <aneesh.kumar@kernel.org>
CC: Alexey Kardashevskiy <aik@amd.com>, "linux-coco@lists.linux.dev"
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
Subject: RE: [PATCH v1 04/10] PCI/TSM: Defer TSM vDEVICE allocation until
 device setup completes
Thread-Topic: [PATCH v1 04/10] PCI/TSM: Defer TSM vDEVICE allocation until
 device setup completes
Thread-Index: AQHdeyV1OI633kpfKEi1Qtnyshbunbc8WnOAgAIfn4CAAF+vgIABGNeAgACI3QCABevwcA==
Date: Mon, 30 Nov 2026 09:42:06 +0000
Message-ID: <CO1PR11MB483588431AE988C5E744B97E8C4E2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-5-aneesh.kumar@kernel.org>
 <5e04323f-dfdc-4956-acee-bcc09926726d@amd.com> <yq5aqzg99uio.fsf@kernel.org>
 <20261125141947.GD246011@ziepe.ca> <yq5ald6gul7q.fsf@kernel.org>
 <20261126151448.GO246011@ziepe.ca>
In-Reply-To: <20261126151448.GO246011@ziepe.ca>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SJ0PR11MB5134:EE_
x-ms-office365-filtering-correlation-id: 626cfead-ae95-4a27-6041-08df4ec632c7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|4143699003|18002099003|22082099003|10067099003|11063799006|5023799004|56012099006|261028144727099003|261102130727099003|261102123227099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: x1D54a7sLDpmIev/JdbX24xmR++UQ2CwlEwMXqU92IOl0yiOlYQ/Q+NNvKSzUTnTunPpESljEqYQf5Cf+HUz5CP1T2GGXYpjt2A8IxV4JAOawY7eb8HoVZoVztLPS32324kswtItHM7NZsWzNh6MC+Bua8kHg2sWY+FhFbgpQZhzAFAdUTNw/DUDDwc8c6HhnBjjmBSiZNCGfIIqitibdJq8YlG9TjWp3e5xPMKhchuUvrVrgQiiSRkTDJBsqg17YevZHrmZWighFkWb0KGf73Jm5vqtO5pWWvxZFqXSsBMkKg0kkCzGEpVYc8ln13Ancx2csdXPjj0056X1W3HdJMwhRMwcaa1qsHPewZjR2Y+kHq4zcBGnDMYnZ+vJJnoOKi6T8JUWSTalP10ata3EvJpl/L7HA9UEACYmvPIr2Lr5O4sstYqz6rfWTuf7zRlGJcKRXqv3h1VkUV77OyntFYLZ+5b8swCLbR/xqVp994GiMajv25eH3zXC2EmeCjoOI0A+XPoUtZE8C9EdwhQja4ZTsWR4FyTu5jh6VJMlm1PJL3lHzE0TlfpWBrGt6pIqy1r5pYYYaqiJGzcspa2BFzCLNZ0HJPAOm05pCkQn195YvKBll7NwSZalSQYgtkFYmUg+kB99VgNUuuGktilkzovPjt9WN25MiPnMEaQyCAGBANBHwTCv9e6a72vCJ4xjIq+ulsTM2pHnKA/8hrRapg==
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(4143699003)(18002099003)(22082099003)(10067099003)(11063799006)(5023799004)(56012099006)(261028144727099003)(261102130727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?cPI2Rq5KTA55XOQ/HAoCEh30qQaJhaAW+Q/DuBYwkJMI6eTph7KsA1mwXpSX?=
 =?us-ascii?Q?5aC5GfcmsqnobpRA8PEpTwM6Ab3oJpWBUyuy8Oq2+1s3NGJKcikS5dzHfZ/1?=
 =?us-ascii?Q?p1saxS7fQ1i8eqEPGN0uxDLFEUo/d/hM9xGWzsIKHbf+3Z0tRxVw4dyNHI7a?=
 =?us-ascii?Q?noEfu8bOXzHr/JK1QYput38PgLlbh3sn+xFQfl6yuPg1hkZSfkoLupb9ulKv?=
 =?us-ascii?Q?GnBzlqMWJLe11A6Cvi/FIetw6r2G1qf4NpomwdBGOYNbAdkIeH+SrXr5J7wd?=
 =?us-ascii?Q?+kzsdyAA5mL9lfFOG7Q4gstcI88xa/vr0jdBVwjU4NY63ya7zgGskWZsC0Vo?=
 =?us-ascii?Q?QeGlhfzaS/dTFX13wDfJoyZ2RqMXlij+ZAWDLIYn4HDSEbGHv036X0hdhIVQ?=
 =?us-ascii?Q?tYVzkGg8XXW/N01XM6IZ6kQES7ik/6G5xJzUAbwTedtJ0ra0DuswOpbNLAUI?=
 =?us-ascii?Q?gYbSDHookz0oDD0YUufwv0/WkOL3RFprcQkNGQ2dzUv27QeqymloWtZsTRQO?=
 =?us-ascii?Q?moov/g1jvn5HcztmPtBpCt5r7Cjf8juNpd0R89hLsIYE4TUEhWWzj+qz2XLC?=
 =?us-ascii?Q?HxICVgNYQu4Lf6T2sywRwwuH1ADTNcElkojzH5v1C5eLnz9yEQviwF5M7YJs?=
 =?us-ascii?Q?l9SIlGWJSDB8lx/QGSg3pF4vUcfoYpYgZtyt1NDe87PRyXQT1GVkwrbfzE61?=
 =?us-ascii?Q?oMFDWg0YenAS7dTmIdS9FAxev7LPWSLq2XKIukJ0I1RLxCJJmWG6742E4roF?=
 =?us-ascii?Q?BESr1Orukjm618HkCVtsAHN0heuMC2GKX27r8MY8aBp3bp12klr3hsGmREYU?=
 =?us-ascii?Q?qsIW3Kum/0q5cS9ElIGnD2ar7FwFS5ntnnLtZoTbFi14v/nAMPuCQ+/e0HdK?=
 =?us-ascii?Q?iJHuB3HcFzHPY0c4ey5geK+Z8IWcoNg9TkRsg9vbnFFZRd/7YHJ7ZjepFHYa?=
 =?us-ascii?Q?dq0F82FNVH3A1CQJ3xlfoUs3LnJLiflz4EwSiAtWJCnIfd+M++zOmoyARtVF?=
 =?us-ascii?Q?p6Y5D0hseam/DbG6u472m/vsp4Q8kU5dhJXvC2+qYzCCQVQKlsowSckX4nJJ?=
 =?us-ascii?Q?PU5RMqbgYpkJSpdyV2yagSSERNjvu2m9qOCUFGb73MurwozinAJU1NSaQjy2?=
 =?us-ascii?Q?JTFw6U/k28RjS+B2vdbCe7xwkl4LpER2FUJ+K6kKJiMS23vCrbDrDDGnp9YA?=
 =?us-ascii?Q?05VEFc+leHYodHV+0+vuYV6zXH7NclTnGKfoZHYUwtNMHSyM9LbDQXichM54?=
 =?us-ascii?Q?8mn5c+RkSsDvbie4GOXlReM6bGgi7jnkSn+b6jgYfN4AZgRV8+cUZulIHzQi?=
 =?us-ascii?Q?gt6Kn/yYIiaZhRH6MjPlXUAM691TLbSsqWDQS0jE49Fg8X3DKyB9DkuocFUE?=
 =?us-ascii?Q?OuCpTW60yoWNM3NJGjBkwCfrEDz2iELD/CzAwH5qMKdcqpeut6AS9ewhO5aK?=
 =?us-ascii?Q?Cwy2SSmQj9DmHXYJbW+pJdrKp4oey57lfEmenDUVsf90NkJRhg1IwIaSgEfG?=
 =?us-ascii?Q?bcJRWTcq/FInwpbDWY5I+6o/KVIU2HfszrY3bRLDIqUmMZZNnRGFyJyDB2y7?=
 =?us-ascii?Q?LxMQYYfWIaVFtX434j7/MalyBubxfXlYjjIeA0XGPZpy1vXoh867JSAKOJWN?=
 =?us-ascii?Q?uo1SLtCt/ZXF8AVjwzEvDQFSGgI5nyZKI4yboDoT2Cndx0ZrGZtDBulCPbuA?=
 =?us-ascii?Q?dIV/uDkTdOGvQuJlsxGN6EpAXqrQyhel0EY6Kpr15IK3mKIEur3ijXWNjC2N?=
 =?us-ascii?Q?r7Vgi3dXLQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: VLyLQpC7uO/xTjSsHy8aHNJl1HfURLNFS16smoCz57G59jJv5zsTA3JT9k3lcnRDhHbV5FeNpIyL9DAEguUTlV+Dq+HIbFiKvBJpTiEEysW+herOC+vYqYAKBpCzy8XlyTwRa+UNJJyT2F0SHl8TypMFh7JYhnNAgv9UyIUJwkhzsGttygO5HFFtz8l9TdcMkqTgAnFz0oIw7aoCZk14UEmBJproncOV05jlk2nHssGTpHx5xC32lxGX5G47yYAzmsgYQQpZObYnMI0crTDn3QlQ5lGzrWu3J3TveSDpJaGVHchBAqKUqAX3JTGcH3N0j+08AowNmDgUtginixHVOg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 626cfead-ae95-4a27-6041-08df4ec632c7
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 09:42:07.2084
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: A37k7ByVN5ykFdvG9UIMrMQbmUyga/kmPPoom+y7sK5vD5iud7pMuCOn54HJTutz6K4S6OTNPQHVGIIzkMfjOQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5134
X-OriginatorOrg: intel.com

> From: Jason Gunthorpe <jgg@ziepe.ca>
> Sent: Thursday, November 26, 2026 11:15 PM
>=20
> On Thu, Nov 26, 2026 at 12:34:57PM +0530, Aneesh Kumar K.V wrote:
> > Jason Gunthorpe <jgg@ziepe.ca> writes:
> >
> > > On Wed, Nov 25, 2026 at 02:07:19PM +0530, Aneesh Kumar K.V wrote:
> > >
> > >> That is what this patch does. If IDE setup is not complete but the
> > >> device already has tsm0 attached and connected, pci_tsm_context_get(=
)
> > >> returns an error from cca_vdevice_init(), preventing the device from
> > >> being assigned to the VM.
> > >
> > > If the device has not been fully accepted on the SPDM side then you
> > > should not be able to create an iommufd vdevice for it, nothing else.
> >
> > That is what this patch does.
>=20
> Well, it doesn't exactly. It adds some code without any users and
> doesn't explain why we need to export a lock or add more core code for
> this activity.
>=20
> Nor does any of the naming imply it is only to be used for iommufd
> vdevices.
>=20
> It is problematic to be hacking the core code without any drivers, I
> know we are kind of stuck with this, but lets try to limit changes to
> supporting stuff that is potentially about to be merged. viommu is
> fairly down the road still due to all the dependencies.
>=20

btw this is a host-side change. It shouldn't be included in a guest series.=
..
