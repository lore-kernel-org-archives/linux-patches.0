Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796277880;
	b=05OrRk300il6YHWbfOnE1nju/vlgIDOZAtmc4PUHfxbsPfbsaF2TtBUEvGyCZBrAvz3v
	 gS8JtjTDAYGxmtnCbs/JVxmR7/BRwVygEk046aFUxpQyvNmMGs20QWjMUnQ1rvSJ3scCB
	 9zGAWGr5lE3dWkj7PGoFwSZneOmO4Ej0aHYNQOT34MCBvrwgSM78Zwc8bdV08fc/s2Kf3
	 PVahJ/TpyuvldNR5nKMPKwXlFlSxWpH5sfNMLQcPcZ4SKiF/Vq030awPb9YpJMMUJ1an/
	 GUiUY2j9e1Jcx6d8TsDBR85jEJErs/qz17RHVmAnrfy2TUoa82sGHicrQdOoo2FZ35g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277880;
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
	bh=lVYvbqCbNfPBgBSvVP9SWvEcs5fR+tLH4hpKG/Btj+Q=;
	b=jWU4pnqE6RReAYALY8BGbBQOFhGPE1ioELQOn1cS0f3EPE6I9kZ/jJw7Kj7JKWaiP8PQ
	 bJl0gem8OjL+dN5q8wOga54f6PyMnhWSNFJsYHIjGv9ljo/BOPveF6MIaA/GxY2taDx/P
	 R7kzdEAiipawbMh+FMI63YgpcwVD1CIgAyp8+dsk0lBc93ma7JeJhgp7ii0Yj+UZGuURs
	 t6ktxWzka7/t0/G47Q7nYQCDY3jr2TTJLLNpHDiN3qdVMkHjLbG3cXHB9sx+DIyu/Fjps
	 8ie3qnSVKuIpK6rxOzwx83ektd+fOHMvAQFaxp1hzTkGVkzlURyW9k/za5NHck0LVSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=idbJw+Bt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ACE5606A32D;
	Thu,  3 Dec 2026 06:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ACE5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=idbJw+Bt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796277879; x=1827813879;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=lVYvbqCbNfPBgBSvVP9SWvEcs5fR+tLH4hpKG/Btj+Q=;
  b=idbJw+Bt+HrKb2thCIOQl5F65em01vKeFAczuWSPttBD52yfKxQueD8Y
   3jwPTOOWDbsR9bNFcCQmn3tr8tNamjayfrEHgEC8lP0PCWbzZ3kSuGGjQ
   bcHBPxiT93U70wqSYEuyv2QzRWzeAzj7QQb3SUcRN7Kshig5tG/lnBvEe
   NpKVYfraZKjaDbFFXUZxiKBzBVpJ8okeSJcQ+ZMVNpcM5XN9FMVuQngjA
   005zjwlxrfroee/0MjBeRBrIhwwcZ2IR9JyGDVa6tzJGqg+oniN5RM1Bg
   VYZ27LXQ5guzqZy+H7yS8A1o8p5yhNWr9NExW+d+t7OnTwfQqhtyxb1bw
   Q==;
X-CSE-ConnectionGUID: DsuHUHAaTs6HrQIo0yincQ==
X-CSE-MsgGUID: iF7xkMiLQFCuEla1jkWD5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5268320"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5268320"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:04:39 -0800
X-CSE-ConnectionGUID: nj6dANisR5iOzKdl+QY9mg==
X-CSE-MsgGUID: X1KNV1sgROqerkQnT7ZXzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13813479"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:04:38 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:04:38 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 22:04:38 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.46) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:04:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=enGi8k+56THzJ5uwSZRi5jrbiIM9X0nRSW9qFSR8kapJJjqYbjwXj0ujy26cy+Ib8blw6CmBRMRe+L9aNMT7VocQzO0RfhdgW3nQ9JvYU9IMmb/SEsqZzMYBwU/jWfZMMbj/UeEidj2M/yq1umJ1Ki9X6iWUX3kZtzc4UlHlStbOuDfuw0B/LE+L8jnWqqLijT2ay1epptHoV+h+4AaycMgIaSCQftCzhK8KRsKTQq67gpkJCrfaEFWvch75j3QQUzDRn0BYLargYLCRa/ul3rALUOlvQPc3n3dxu5Gh0i/8/3+8KclhRjFGyLa2vHbK6AQEV1wd2CtSGPs3ZSxdtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lVYvbqCbNfPBgBSvVP9SWvEcs5fR+tLH4hpKG/Btj+Q=;
 b=drpq0iW982RuG7ehPyiidrCyEcAGid96doYR33qgOJTGkE1CNcxzoLRnXE6xYB28jRoUHLkxwz+VXiqKl18G8vUHy3nxpUqbqyQfvtpqJGFOsqxyuKxZTxelTmtkg5LKFGYfaNZHsrV0Fmo0C04yjH5u1o2AR4+b18KGoY1jZKQsgCnSwMI1oXLrN7sA6NxFiTSYJaocpXy9TChR2nzqpbhl5mf/ljmZnmFL4+DFX+yEhkXevwV3eHQ3eZoH60l68SPNQOo5ny3dP1skGcesuKfyJ9OQPJOwXhxY9FVwMuE4zMnBOqY3KYJNbmpPXlNGgeusJ7x2uCwKzRfww/A9iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA2PR11MB4844.namprd11.prod.outlook.com (2603:10b6:806:f9::6)
 by PH7PR11MB8527.namprd11.prod.outlook.com (2603:10b6:510:2ff::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 06:04:27 +0000
Received: from SA2PR11MB4844.namprd11.prod.outlook.com
 ([fe80::61e5:7b38:b8a4:1abb]) by SA2PR11MB4844.namprd11.prod.outlook.com
 ([fe80::61e5:7b38:b8a4:1abb%7]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 06:04:27 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>
CC: Alex Williamson <alex@shazbot.org>, Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>, Catalin Marinas
	<catalin.marinas@arm.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, Jonathan Cameron
	<jic23@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, Krishna Reddy
	<vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>, Nicolin Chen
	<nicolinc@nvidia.com>, Robin Murphy <robin.murphy@arm.com>, Samuel Ortiz
	<sameo@rivosinc.com>, Shameer Kolothum
	<shameerali.kolothum.thodi@huawei.com>, Steven Price <steven.price@arm.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>, Suzuki K Poulose
	<suzuki.poulose@arm.com>, Thierry Reding <thierry.reding@kernel.org>, "Vasant
 Hegde" <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>, Xu Yilun
	<yilun.xu@linux.intel.com>, Ashish Kalra <ashish.kalra@amd.com>, Herbert Xu
	<herbert@gondor.apana.org.au>, Jonathan Cameron
	<jonathan.cameron@huawei.com>, Tom Lendacky <thomas.lendacky@amd.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, "iommu@lists.linux.dev"
	<iommu@lists.linux.dev>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "linux-tegra@vger.kernel.org"
	<linux-tegra@vger.kernel.org>, "patches@lists.linux.dev"
	<patches@lists.linux.dev>, Lu Baolu <baolu.lu@linux.intel.com>, "Jason
 Gunthorpe" <jgg@nvidia.com>
Subject: RE: [PATCH v10 09/18] PCI/TSM: Remove the legacy guest request
 interface
Thread-Topic: [PATCH v10 09/18] PCI/TSM: Remove the legacy guest request
 interface
Thread-Index: AQHdfLTlYMhE9mnnI0WKkt16X0xf17dK3jPw
Date: Thu, 3 Dec 2026 06:04:27 +0000
Message-ID: <SA2PR11MB4844593AA0FBB3F61577767F8C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-10-aneesh.kumar@kernel.org>
In-Reply-To: <20261125081121.379481-10-aneesh.kumar@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR11MB4844:EE_|PH7PR11MB8527:EE_
x-ms-office365-filtering-correlation-id: c7c50802-728a-4db8-0220-08df510349a3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|22082099003|38070700021|10067099003|56012099006|11063799006|18002099003|4143699003;
x-microsoft-antispam-message-info: ZgA/PIwBkP81Jbl6IND9hvP5jXXTAQjuK99YP25C93H2lry5qbMzZ3tKxK3kssVl59rvg8YX1kus6Zx5J3SWTGiGdBK1uyq5TWvQLHjtH5rSy7GAV/zxXsk5nvtcBuljCVGTy9l8pqnlYsyPaikbjW8x9NcaUbSiqATbm1B1ge12/tZdeIp8WoVzykX68+8US7+B+YHJnHM0DJtIbqZJRGii9Z/G5NWueqjLvxpqiHPyzB8okFVQz+sG2u1CWqAPAvKL58jXbs3VeSZ2V3z+/TFqWY15lDdk1agyjYPGbuYINxbVBPdaLS+zy4wi72Eq7BBeujoWDyi9PFLLuOinpjd5EZ2OfzvZkO7a1k64A3iSxx4WnZQe2yXxENI04TTJTLzormAfFq2Js20fAc7UdA0BHp60LODDXeRPewjUadhvyjKXL7fCfYFTbt90Q+bgcdip7WPqWXZSLfqEPgOG/9Ymt//gOfaUipv7zDmrbVaP4oUIR0v4LYIwoFYOfgklo4MGzU4OCjlj9xYsNkZCsYMKlSnFrmWCcWYocu0riPxzlAVz17mqNBtPunBijvgs0FDMAzk/WckWmvlpneqkZGT4uxj3MZtN9wCJRDpmezWwXbkDVYweUYSl4ZafpOutetVSek1JMeJlAAWhzt4N6qyWld/i9ZwOyl4OVtomDwh7Vg/TE1Sm0oAujqWdrqTDTGXQ7KBtMJ4XjMHUanGBH0e6SAExipfOvXGzhiM+I1k=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA2PR11MB4844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(22082099003)(38070700021)(10067099003)(56012099006)(11063799006)(18002099003)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Uzkhqo0lbzc0dOY8c58xMuxGTFWniHiABj2vOzx7NhEM5U+is8LbaUwiQPCA?=
 =?us-ascii?Q?1ZGZ8B+NwLDLKOwxzelSuW4fgiqtOgBhbhiRHHlUT8QUJMM3JoxTPalHGoD2?=
 =?us-ascii?Q?KAF58CwB0k8SmOVm8n/+V0uEZnJRJqnUsNMMepgdDPHE2GqBYp6LZVazzD//?=
 =?us-ascii?Q?1PzESNHt2R4tUYA9/ZG2atpLl8Q+EaWf5yps9JohVC07NenN0JnNuGFk1SRq?=
 =?us-ascii?Q?GNWCxcknR3XoQxsNQ0387Y1q43HAP84szsq5zH7TDmylu278O2yplT9uAGP9?=
 =?us-ascii?Q?c7ATa8yEP99S22iH0K+/a7OLrYNDwQz5YH8UIhhgfAFgmfPLFbOOxMVHr6it?=
 =?us-ascii?Q?yrJe1elamvi0UlOU0NBezjjKvI6teQrarmDnwHNuR3v6QaMEmr8QObqvqYyS?=
 =?us-ascii?Q?LK5Lr3DQpVk4tahgpbM4Gu9KQMwXK5GNSrzpnlQgj67S2WxwR9fadTjPuaLf?=
 =?us-ascii?Q?yDeI6Yi7+H8ZK5BcgxHGfXurlgkYP48UJ9evIPGH5FqkxDbup3FR39wB/5qB?=
 =?us-ascii?Q?aL8PrzMsIrQYHTqRSUnqBS2IEuAOmFEoEfIWbrHgKn5LMDZyFzgyAmjMUVyL?=
 =?us-ascii?Q?KoIZ0Ao2R4SEW48CmghXNDfIIunJZFP8hFJU+253TF71/p+TTXyDfwyAqIj1?=
 =?us-ascii?Q?BU4vYf0FVDKFWbzOy0gOi2rPrdY8nnGS2muY9iya+kQjxBMKCh3l4GVDWimL?=
 =?us-ascii?Q?8gPbm+UGSnyXErGnI/ctQdKX0p340AylgAOR0FyUCXV6nE6ceifioUB90+8I?=
 =?us-ascii?Q?awp0xuTugWP05/CfVVzSUDr4jbHajl+CNAp2kkBy6dJ3G/jkI9QUbuQUcVwg?=
 =?us-ascii?Q?coTwlKCZVY+IsRc/nzyLaGhvpIOnz5kpTKolGhOy4uKT1NVkz7BxkcsOeRc2?=
 =?us-ascii?Q?gwIAvq2t7ILtsyvVVrR2SFrsKWifI4rD07j2JHPvgooEEHi6LU8yZw1HcfVS?=
 =?us-ascii?Q?u+HfDI2E23cMA5WBEkaPHe1k3682pAOgkZxeKI3tXmCNmCWOtzVKulCQTemQ?=
 =?us-ascii?Q?NjgcCQNmiFfWFPgl8kBZ9xieBGOWkzu5S2/oe9kaItyoPbxVh50r+i1UcRWY?=
 =?us-ascii?Q?OYOUFb+upGyQY+aQbwPmI2mstRbNYy6PmY+7svlwBLIGRoA8vmUAup5c1+1z?=
 =?us-ascii?Q?9ijjEuqIKsLMWYoEoNT17FWRH+NgRdC/r2D9HfEtqJBASfa0UzMkgEaCymEV?=
 =?us-ascii?Q?wB0atX7q+90dCc1jO6l8b7kkJajLAr/hGvG4VZu5nTCttdrj2tf3Jp5tpJLV?=
 =?us-ascii?Q?BTr1AzvABcSSWTeRQJWMRQBzNrBzki3UnkdjQW0TxXAEFhis+YBYJo6mQmBn?=
 =?us-ascii?Q?thXxAzk2EJGzZdJskvujCPq8HGkcIAVY9EaVPe9Pt1GhqMEZDjA44u8nEEUI?=
 =?us-ascii?Q?kjPDiNXGmUktdcCae7ccNXApAeJmEMfyrehH3Y2FRoc2slE64K2EAcXavFU+?=
 =?us-ascii?Q?1muvyCOUnBh6NTCJ4q+xxPN4DL7oZ7Tf/7fj5D37QZd6eEdh7VzAiQDmfx0z?=
 =?us-ascii?Q?La/O6299ZSp+CyiN/f4LO/fNb4Og6UOrke4ByG0Pd/mpgLmcI7OwYD4rhBxT?=
 =?us-ascii?Q?QgL6n+F5o9MLNo/a0s7DHoRj3WV+Idc0T75qJXiNVkKC1qhV1DQWPB19WYRI?=
 =?us-ascii?Q?nWtHeJsPblmYnwgSyMFFeit+oq+RPi1X3dt05zaMD+tqbmZl+/MH4VtTpeja?=
 =?us-ascii?Q?LDkR+UE/NrdSMDzZBOS9A4nWy8T8xCA5MPcmb5LxURGACAe3?=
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
X-Exchange-RoutingPolicyChecked: YBYxA3elRP/R07w2AFVcWZX629kpNhIXcFunO/Kj+51q9Hmx4w2d6w4tfD920wXftyqi5QrSl5v874N9A+pkAwJf/X9SYROuyLTQGXvk3KNDs+aYQI4mFSSJzT0ygFsCnoJgLH+suCcVLxXCyLYa7KqmLuB3k4L8KzD65jNWCSAWU3Nlr9dTZtNz90cUHQWP/KdbD6JUA+au2wbRYstX/f+jiGjMubMqDxXdPFHulNeYjVN7nLQhw7FCmjFJVdr0u8jRD0oQVlK82sO0/YcT1CL46B86w1AvhpEAUWRd5AiYpE+SDVhYLOLG0tFgxuWRkTXxgyKEpNPgZaMbS/ABRw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR11MB4844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7c50802-728a-4db8-0220-08df510349a3
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:04:27.1068
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: RcWqVizzV8zcIOJ533Lbyz5DG9WkXnCL+4IW3fz46f011o36YUG4Xm/agTcYsOy7JyqDG/RGmf9r59yhW8sh6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB8527
X-OriginatorOrg: intel.com

> From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> Sent: Wednesday, November 25, 2026 4:11 PM
>=20
> Guest TSM requests can now be dispatched through the IOMMUFD
> IOMMU_VDEVICE_OP ioctl. Remove the PCI-device-based guest request entry
> point, its scope enum and the corresponding PCI/TSM driver callback.
>=20
>=20

IMHO since the legacy interfaces (this and bind/unbind) has no user we shou=
ld
simply remove them immediately from upstream kernel.
