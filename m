Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013373;
	b=I+wwD9FX11922oEYinm+T3gUHuhzWMoUmfL3U3ZTnl7tIuBxqlR+pXPHm98KGvnqPVfm
	 Xtzr0RH6iU8/RoQyuCoq0ShkN6vKiUrEa/XrzbEEtR6EN0O8CrR7vsRWKCBarC8zA+Jxd
	 HfXMMg10ra0cGENEO329HaCbnT1kXAkLf8SVq69RgHtzTR+CSQmOJq9oOgcGurq2NLXjQ
	 /i8yneHr5lvlZaYBdZvt82GCp7vyMlbARuUaaUTQXgZ5JOGd1AofB0upEQaSuxwagzf2S
	 6nXExOGN7H8dGtryC4vOyoJ5W3HqIE3BcVNvCEN/xRrOFtqldU5QF53KNPfcaNjjPZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013373;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=noWeK2vKysG6fVOf/VL4AtYI2ZMNwckyCyM+7JhI1Bg=;
	b=fONDW9budfymc3JTmSRrg1LNWG3jFoa0QZh/clteGooj+fMktcsq7pSGoY2kSwPQOlHL
	 81by2W+SDdnG+G7cBazDC4Vrfjr43tnbjoFo3OKXJpp889XiK/KoIlHRg3D9om/EPXt0r
	 76jzLWIn4d0CIeJygar4FQGrB5rDFBsA9aeC6e03vCN6fivFc2gOu5zcQUicA/fIj0v+j
	 RewKoWxngRd0AmDFUMkegtOQWpXCAiH0ouESemis4ebyuJhQ9f/u2iCmzAcYVU7fEpyMZ
	 mFwDokD5Fett8nH2oMl69xYoDJFk3V1WcM4r81jl7WgQgVy+GX3OBJHaRX9zCuouxKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="iS/ll9hT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42EAD60A6F66
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 18:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42EAD60A6F66
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iS/ll9hT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797013372; x=1828549372;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=WsE7AJtXvwv8nLehXDXl6tiTiBvGTT13QicMVxTwYBs=;
  b=iS/ll9hTMqrQkTiyOJj1iK8KRiYH3KmiTN76BdnTyq0pP83EKazY0ce+
   WHKaU4Q+k2xpBMVKKa7SAyD4cioY3ePq4acrGEevgs40a2Mm3HfLfARb3
   AMV4HjQPi6V/X11XymGK2LeRpmfNiBZFBqEI1PYsIBvLlrpYXTSgkJj33
   DFFb4e5UubWAjDd8DUvztbPA0H+ikJUgQtZp5xoLO7B+sljyEvD5DvryC
   KcHnYJbKkkpu7REdcUhdKpMEsV1hamYTaGtY+W10Tjyjm7+KrOporfcD0
   l9skUiIKnHheSiionYyZqjKNQV/JaXACIBpY8pMpGSkfl+65oMpMtWLE/
   g==;
X-CSE-ConnectionGUID: XC1Urq+rTtqBufrSWQK8Tg==
X-CSE-MsgGUID: fRbosk6OR2uf4iaqButo+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="798759"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="798759"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 10:22:50 -0800
X-CSE-ConnectionGUID: npOYwPa5RZmc4zB4lNC45A==
X-CSE-MsgGUID: dfRa1K64QW6kIVVWmbmGtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15892581"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 10:22:49 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 10:22:49 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 10:22:49 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.7) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 10:22:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qjweh9sM+pXnPvY+AKld2YNRIlVLACuroe2YERxHrt0gqi0aFuwDg2KUjc/h0xK81buy9WV8U72Zk8E1XtEtSFSa4xAPMyozJq6eZDWb/6WjmdMlFNWTV9XDygoYcoBLIeW95RlmxY2jevaO20E3iCLgJiE9pIHjtNDUq7ArkdkOmXEB3N3iSkfbjqFfEui8WO4UQBtB7UZoSzd92GaN4HfMRIreovuHqZm93vmQ3maRfqTzNtiTm+Z7ZP/HK6MAOsKGg06MY+Dd+51E0gftCMG4wbutv+gJpa9KNEcqUde9yviSvCO9o4pcuwsrc8f3IMIRn8uIv220CPiafE8IwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=noWeK2vKysG6fVOf/VL4AtYI2ZMNwckyCyM+7JhI1Bg=;
 b=XEpSha35XG0p/tkJRh67TmBE8xa2gIftWfP6ymfO8JgUsB1gESxc6uqo8Ir6CBg7gjAxe3BmfXwFoQGXMjdPpd7zXZ7SrokuZCcwO8Z7WBc7iF2hq+XXZr2OfYOFliCvqiS58pqmVCLjBRJHPW8ZHWDZMjOkHNxPoZknGFlZ/znf9ZC0F/ceAf0jL4OoKo2J3OBmfthgQ/Pj6C8hESKiH1sxzeEiZQgrVwSije+z+0Q9zfA9ImcbAnCUEYWsDn1E01PL1L8Z4nGwZWFpkYa3nF24geV8Q2uU+fVxa/PWqsdZ245KHDYZTL4nniJ31zYTF4kgPNIPmDeANXksHuiGrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 (2603:10b6:610:32f::10) by DS0PR11MB8052.namprd11.prod.outlook.com
 (2603:10b6:8:122::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 18:22:44 +0000
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de]) by CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 18:22:44 +0000
Date: Fri, 11 Dec 2026 10:22:41 -0800
From: "Luck, Tony" <tony.luck@intel.com>
To: Borislav Petkov <bp@alien8.de>
CC: Reinette Chatre <reinette.chatre@intel.com>, Fenghua Yu
	<fenghuay@nvidia.com>, Maciej Wieczor-Retman
	<maciej.wieczor-retman@intel.com>, Peter Newman <peternewman@google.com>,
	James Morse <james.morse@arm.com>, Babu Moger <babu.moger@amd.com>, "Drew
 Fustini" <dfustini@baylibre.com>, Dave Martin <Dave.Martin@arm.com>, Chen Yu
	<yu.c.chen@intel.com>, David E Box <david.e.box@intel.com>, <x86@kernel.org>,
	Christoph Hellwig <hch@infradead.org>, <linux-kernel@vger.kernel.org>,
	<patches@lists.linux.dev>
Subject: Re: [PATCH v14 00/24] Allow AET to use PMT as loadable module
Message-ID: <axw_cRam-BZt4V--@agluck-desk3>
References: <20261019205031.16977-1-tony.luck@intel.com>
 <20261211022127.GHaxteJ3_4F0yF6jeW@fat_crate.local>
 <e04d4108-7d97-47b5-ad27-ca3758c6f178@intel.com>
 <20261211175139.GDaxw4Kyc8bf5z0sac@fat_crate.local>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211175139.GDaxw4Kyc8bf5z0sac@fat_crate.local>
X-ClientProxiedBy: SJ0PR05CA0054.namprd05.prod.outlook.com
 (2603:10b6:a03:33f::29) To CH8PR11MB403433.namprd11.prod.outlook.com
 (2603:10b6:610:32f::10)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR11MB403433:EE_|DS0PR11MB8052:EE_
X-MS-Office365-Filtering-Correlation-Id: f9b937ce-40b9-476c-bb7b-08df57b3bfd2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|4143699003|11063799006|261021121427099003|261009223027099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: vwwu8sJwRXzE+GJ2z0QiXCgtetxOzf5clsTpouUIxLdstm8fMLe5Qi5IkYu4DKd0DgU+i8Cd3Oa9IMCbIOaCnrPl7v5nCS8EGoImE/OyYYA0V/Xd/6eJ2sMT3rg4pD4uvRChku+zdeF/QtUH3GSY9w8LBDmifZNbgkd3SBliCmTxM8wa7TfAWe7+mzrCZsFkcTW/KPjVzWLyycUTyZTnhZ0VGH1EEdGu04cOXHUPemWasaz2R9G9gwr3t+7Kdd7oLM8sZaiEyv6rFpPFPNWZ13PzzaRXxlFcRaTmzRXdPhg25vuUQ8dAlLQnOhcjPyyHn78ctUZQ08FPPp7wVAnl51f++37cC1K7vsC0Fp6/PvUzP//GiVTit8Cjg+svvpJO+0NTLNQuMpfaQIheBJE1Kj89fuMNVV2Mg3S3Usm3j1D20oyPv/k1x86GJwIdws64y6+j28bxBe165uYeqdOnzgTdO/t6KToCBahk7c5ETTmtT6dUVuTVm8ftpLOR/g2XOK2zSjtVaxmLmu/lnX0weWfCft0NV2fPTeF5JXD8HJKodri3ZAfEFDtINcjlFFjA22HOVviNxo44ypZ93JiqHwhZBLG1HVswawsdc1Ib+1vGezDhdXY25UVqLeBs2JcF
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR11MB403433.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(261021121427099003)(261009223027099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BTALV+aICTtO5Id1ma7nDLtyTsjMrxaX7T2/WJARyG3dC0PkBT0nyug2CyU3?=
 =?us-ascii?Q?7W+2KCgRzniZMp6B2m0gLk/5GrRxJHuelMgsGfLS1wFjYL4L6wKRB2VvmJfF?=
 =?us-ascii?Q?xC37gBhmrsIlzqC/zY9lw3ULgpDY3Gnoezkc40JU52gf0t043r62ywr3fafn?=
 =?us-ascii?Q?Xmj1HicWmvRCFWnoyaur9R6SR1PnAFqddh/1MW+G8CoJAs0Kls4dknd3WFU8?=
 =?us-ascii?Q?+fWGwy+vCBZrFeqEaxk15mmeoONJOt8g6cLUlBY0W2jXIJ0v5/dUKITyTLzS?=
 =?us-ascii?Q?mGf+96RhVZd3Wz7YGKYYV+LdSCcHSYDoLzmpzPPj6XHyzpqwdgQLQvix0ha/?=
 =?us-ascii?Q?VAlQjcW4dWY2qRMDiH7czEMGOOIb4giW+9bAD5f7hCGb9708ctRHbP0DOUFQ?=
 =?us-ascii?Q?5vUyPys2AmIscW7FooUdpOqFc8QynICNXS5M36kK0dfXfqAaeVciscBxoQqX?=
 =?us-ascii?Q?uAvswOeI5ut2Cvr8UXG3CAvf6Tdwn5fnF8uEwLdYJCUwmSufkx/pyvlSox0o?=
 =?us-ascii?Q?r02myTD217FmfXFV3NFiVJ4reGSPbjcZpkaanHPG9O71utbztep50E1ixL2c?=
 =?us-ascii?Q?8W6FJqtyHW87+oAk+7NhzSsdg1VcKAUq4cjH8E9A7musczc0VPemnyhKe/2Y?=
 =?us-ascii?Q?NzTEcUZa02ixR01Js4XAU5oK4Erc6Lx1kEmw6Fi26tgHEZCuqzRxb1HU8z1K?=
 =?us-ascii?Q?OBts65o0tWv6haPDUwiJ4PeqqBFd4XmnaYYUkKovT1z1mHUu35qlyXOHa2G6?=
 =?us-ascii?Q?fGdbQBLSBNEjSHjsadcNxUQrZvVlfN1Uu+hg3UP8p7p7uPzUyxV/gUJSZ3Uf?=
 =?us-ascii?Q?SbPHztre7zrVp/fC8PETCdLN0l8edE9Nfp22+aoBS2iHtxrF1lFA0b7LlFY+?=
 =?us-ascii?Q?mozpVz+YM1s7jaXdydyoTUp94SCCsrh7YsNR6YRvoGshgO9ziMoRi0Se54Pn?=
 =?us-ascii?Q?nVRBpaa/H+V/6WZV+Jt7W/iRp8c4c11nCQNUu9uQ0hVPLSPPcfQfNDGtaGQV?=
 =?us-ascii?Q?6L2BuGOHBNQ2845B+CyAjToorsDaGgGC+UdAaMLCVJKbVLP9hpISaeq+HaA9?=
 =?us-ascii?Q?I2xo2kH9bsdHqpkFZxd5g5+HQK02BcUwHpeRrJjJU9J0viWUj4CjoHUzMtRu?=
 =?us-ascii?Q?wq8bV87HKcUZ+X+Fb2Bid76yKjH0Y6Y481Bj0UF+vXV4NNzAqWAFFhtSDu3c?=
 =?us-ascii?Q?kUglxO5DR3NtAcUj22QwCQ1/wbM9a4LKDop3pK6YjMIxfkNZbPTEAEZsCkQz?=
 =?us-ascii?Q?1ylP3GkCa+rSDxvzJR1s1OjkQh70KEQui0OTPo0wB6uJm3nuNKdboful3FaW?=
 =?us-ascii?Q?8JLJ7ErFt6MnxaRmFM4DI3TkgS8ihJDv40tKx45/jMFTSY1XC2Ad/hGnj1/j?=
 =?us-ascii?Q?Aq6ht5Lg2ZEAan1x0f7tb/g3QNE7eUnTPqmAzeYZPMZwySudDZpL82loHfua?=
 =?us-ascii?Q?+RFe8UjIyeQ8+twjJfJzWrxqiX6do9njnHb0zVwpcGWh8nnpNFZ20hHa5Zjz?=
 =?us-ascii?Q?K9z+3Y+AQqjw0CFgxtOiG9pbxBDG+HXPmwfB6F3YVyq/CUU3JzLSCzsMcYzf?=
 =?us-ascii?Q?fS9R7jqMd935HUem/Oi1otvthSITDpoFKdQ2a+D2pvoXtmNYBOrP5+x1jrGo?=
 =?us-ascii?Q?RQeGmlufLIr3u/MD4voV8qd1V2yKJxzjJdNbIXG7uoV/uqpG93XjmlFWGvk8?=
 =?us-ascii?Q?/JCw/6WU/QDeOntRjgI/U5zSvY28ZKcliMuZWJqsqoqi9T8C6z+qUk4auKSi?=
 =?us-ascii?Q?KtNQw1QgJQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: OJLijqM8x34f5kBI/nqa+d54Cd2uh7YE1jyRyt8gsnG5FL36ll92uKlh9An36LhZ4jpx1eP+YC+3eRuLfjV01Zu45341jyHFj25AfbInp0jUus8+EfHtcx910ROHYncedE+0YDfTCfOehYxk4MO4tvLiSwwM/9Azda6p0vBtRwN9ZGql4EsqwpotiJQ6vJOjQU+hrMWXs5XyjZtKcT7DFmN6GJx/zESarszIT/aZ52CSOO9Szt55UwikahH+ADJQ0I/2ozSRdUeitsC2HpPCqJbBYRdoXo2dPcrNV57hheQdtwt14P6C7My4MP2FpIVEWr3hdjYR8Q6y+pdJlXK9Sg==
X-MS-Exchange-CrossTenant-Network-Message-Id: f9b937ce-40b9-476c-bb7b-08df57b3bfd2
X-MS-Exchange-CrossTenant-AuthSource: CH8PR11MB403433.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:22:44.0490
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PMMSEXHGsHuhu+gMuje4pDJYLNoDTVNDaCSjrWRk/rmdCPOAHPL2R+qs1ZJa89gIUs18v0T+FgV34AvqQPG9nQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8052
X-OriginatorOrg: intel.com

On Fri, Dec 11, 2026 at 09:51:39AM -0800, Borislav Petkov wrote:
> On Fri, Dec 11, 2026 at 09:20:07AM -0800, Reinette Chatre wrote:
> > No. The functional changes look fine to me. I added some feedback on the
> > non-functional parts with conditional tags.  
> 
> Lemme work those in while applying.
> 
> > > We are cleaning and restructuring the whole X86_FEATURE_ handling in tip and
> > > those 5 do help with the cleanup so if you think they're ready, I'd like to
> > > pick them up now for 7.5 so that I can cross off that area off my list.
> > Thank you very much. Taking the first 5 for 7.5 is fine with me.

Boris,

Perhaps this one could tag along too as part of CPUID cleanup. It
replaces the hard-coded 0xF and 0x10 with #define names for the leaves.

Previously posted as part of an RFC to support asymmetric L2 systems:

https://lore.kernel.org/all/20261103212254.18314-4-tony.luck@intel.com/

I rebased it on top of tip x86/cache plus the five patches that you are
planning to take.

-Tony


From bf1d19563b5ecda7ed26c0f0ba60491795afb861 Mon Sep 17 00:00:00 2001
From: Tony Luck <tony.luck@intel.com>
Date: Tue, 3 Nov 2026 13:22:46 -0800
Subject: [PATCH] x86/cpuid: Define Intel RDT enumeration leaves

Intel RDT monitoring and allocation use separate symmetric and asymmetric
CPUID leaves. The symmetric leaf numbers are also hard-coded in resctrl.

Define constants for all four leaves and use the symmetric monitoring and
allocation constants instead of numeric leaf values.

Signed-off-by: Tony Luck <tony.luck@intel.com>
---
 arch/x86/include/asm/cpuid/types.h    | 4 ++++
 arch/x86/kernel/cpu/resctrl/core.c    | 4 ++--
 arch/x86/kernel/cpu/resctrl/monitor.c | 2 +-
 3 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/x86/include/asm/cpuid/types.h b/arch/x86/include/asm/cpuid/types.h
index 3d0e611c97ba..9594965a54e7 100644
--- a/arch/x86/include/asm/cpuid/types.h
+++ b/arch/x86/include/asm/cpuid/types.h
@@ -28,9 +28,13 @@ enum cpuid_regs_idx {
 #define CPUID_LEAF_MWAIT	0x05
 #define CPUID_LEAF_DCA		0x09
 #define CPUID_LEAF_XSTATE	0x0d
+#define CPUID_LEAF_RDT_M	0x0f
+#define CPUID_LEAF_RDT_A	0x10
 #define CPUID_LEAF_TSC		0x15
 #define CPUID_LEAF_FREQ		0x16
 #define CPUID_LEAF_TILE		0x1d
+#define CPUID_LEAF_RDT_M_ASYM	0x27
+#define CPUID_LEAF_RDT_A_ASYM	0x28
 
 #define CPUID_RANGE(idx)	((idx) & 0xffff0000)
 #define CPUID_RANGE_MAX(idx)	(CPUID_RANGE(idx) + 0xffff)
diff --git a/arch/x86/kernel/cpu/resctrl/core.c b/arch/x86/kernel/cpu/resctrl/core.c
index bd6c870290b2..21b200cd819e 100644
--- a/arch/x86/kernel/cpu/resctrl/core.c
+++ b/arch/x86/kernel/cpu/resctrl/core.c
@@ -188,7 +188,7 @@ static __init bool __get_mem_config_intel(struct rdt_resource *r)
 	union cpuid_0x10_x_edx edx;
 	u32 ebx, ecx, max_delay;
 
-	cpuid_count(0x00000010, 3, &eax.full, &ebx, &ecx, &edx.full);
+	cpuid_count(CPUID_LEAF_RDT_A, 3, &eax.full, &ebx, &ecx, &edx.full);
 	hw_res->num_closid = edx.split.cos_max + 1;
 	max_delay = eax.split.max_delay + 1;
 
@@ -256,7 +256,7 @@ static void rdt_get_cache_alloc_cfg(int idx, struct rdt_resource *r)
 	union cpuid_0x10_x_edx edx;
 	u32 ebx, default_ctrl;
 
-	cpuid_count(0x00000010, idx, &eax.full, &ebx, &ecx.full, &edx.full);
+	cpuid_count(CPUID_LEAF_RDT_A, idx, &eax.full, &ebx, &ecx.full, &edx.full);
 	hw_res->num_closid = edx.split.cos_max + 1;
 	r->cache.cbm_len = eax.split.cbm_len + 1;
 	default_ctrl = BIT_MASK(eax.split.cbm_len + 1) - 1;
diff --git a/arch/x86/kernel/cpu/resctrl/monitor.c b/arch/x86/kernel/cpu/resctrl/monitor.c
index 086f44e0f590..0459372a390a 100644
--- a/arch/x86/kernel/cpu/resctrl/monitor.c
+++ b/arch/x86/kernel/cpu/resctrl/monitor.c
@@ -446,7 +446,7 @@ int __init rdt_get_l3_mon_config(struct rdt_resource *r)
 	u32 num_rmid;
 
 	/* Resource monitoring leaf is 0xf. L3 monitoring details in subleaf 1 */
-	cpuid_count(0xf, 1, &eax, &ebx, &ecx, &edx);
+	cpuid_count(CPUID_LEAF_RDT_M, 1, &eax, &ebx, &ecx, &edx);
 	mbm_offset = eax & GENMASK(7, 0);
 	rdt_l3_mon_scale = ebx;
 	num_rmid = ecx + 1;
-- 
2.56.1

