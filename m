Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024763;
	b=r+xrt4kfqNHbtOp+V2GOi6Y+HVGA5HGbuzj53ct77UaR+Y7NrSmNwrmGt/lbEuWYeZxq
	 jFt/PKbvaSKrFBBvgc25d2pRT6oXGbRtMz8Ub6RD5YdbUDEYv/Vr0AsJYYkXdXInJBB3Z
	 JgezFQaZoLVQ63bqkR3U1xMoeMCv2X9uCP/qEd0wJOytBLhy5rpQ9HsX+KyPIZAd/Ph9h
	 0SdpjqquTxzPAbnExvIdK2zX+txULH2m0eXHfp7YNsSI2AON9eF/Oiy5NN7tPpSz1i/kK
	 MZmiBlI7YLa8aNUN9MZSyWaKLYXKys4URnwGNkU72tgs/ZoJPXGAS4IovSXsJno6jIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024763;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=9Kz098fomjuwF0xtQNBbh8GJHqE2DxJZnLRUYNZg8zk=;
	b=0OEs8chUD/UBn2e7kwglEud9Edc2iXxI2IjHe98quarH+C80xKX06R7luj6XRXZcF7RB
	 hBQUPMIKplgNLgRzeNFrVyM8mnRy+alRNdWFrMBCncn2P2wZYO54lBwRmdTSh0adg2pD0
	 LJSSYqI1N+QCT9dbTqrR+7MOvRNlSRFYzi6HjqxVGXijA0ihCcvFRyt85WwWtwISk6Zmh
	 bfmgw0azVDwW2XUQRKvMPExJPTaO6WDPgOBIv616E3RFwA+7WISObStawNPe41Z62PHx8
	 xO0ScPVg6YELeAazF+B/3KuL8gzWOa5kAkm0M2y4DpwIq2R5xleRhFcNjUpBLcVQmqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DE3NochQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265B7606A31D
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 21:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 265B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DE3NochQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797024764; x=1828560764;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=gw3lhVL+vpab8t55GM9TejAdKMIQUtX2Mz8tZklZHK8=;
  b=DE3NochQt4fP7NWB7ax1/Yr/nMUZpf45TKU/ov/Apzm7/c6OfyH4Ck7z
   1C5sdfMWYEpZ53rM146IIfrbYZ1m52o3ahaQVPpiTdC/motssAXRyJF/U
   eboRpLUtBy9cnKFYRdIhaYRDVOLFpc4rqfxGVhv28q7lL5JE5OpnVP9re
   +n359DdO8dTBu0uQB0xQGXcbHf/XtepXbxcbL+n+44UKLx0jQ7BJsnPC6
   3fznLKT7FU0Hmpq8XxyX4CJhAPdz1244EB+ViXmDR3+gR39+GyUKZod69
   bb+IJ3zgxfJXZO80YrmAtZI8ak5rjlBloLC5lDvriME3tUMcgcGcDPqSj
   Q==;
X-CSE-ConnectionGUID: qr2b4XOYTGWmEhL+Ez8OIg==
X-CSE-MsgGUID: JSg3izHlQVCLZYAPV9wn7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="461375"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="461375"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:32:43 -0800
X-CSE-ConnectionGUID: IXhVNp+eT7O0uGTZkTl5yA==
X-CSE-MsgGUID: UxQP47inRKmN3dGBu6TKEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16033735"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:32:42 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:32:42 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 13:32:42 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.51) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:32:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uyLMwbwJY9mtjv6C8HtTqR4PV4EG68MhfIM3TaM7V9rfmxaUyPFCEOzaT/2yfxm7J2XnRuA6ChVkakt2vjd9fyRbPEjESkgKcrp4fJtlZsmHjyWE0pYtWL5/fx7s2V0Gt8vYn09B65r+E5xGx15KlYqY2FcI9flp9Hcd9hOWHv1EOK1cyRk/MRLS2GDNe/beT0xGaLoprfgiRvgoq3eNRQ98YOWzfBYG27+r10z9gbpC58/FW9Dygfo+uVGFidhZjSuD4a0baCJcSfZCyAiN2a6jQoB+QnKeQW7QyMNPM0wW32pIY5aq+FFwetwflPOx2kmfwOd+cMgxkXwRCDqi+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9Kz098fomjuwF0xtQNBbh8GJHqE2DxJZnLRUYNZg8zk=;
 b=pXK0SJL7Dd8qWsTZW3KsVJnjuVoOr0FagqUnrrtel1ICXIpYW+Pl6ZX/TFMCtuyLv9D5r1IMklD19as552FVEsuChpOudFWjWbOI0wqmSSGC3AndsYJhnoxooNFwfvb8RysJEuJi7ezxk5/AFVsvg/Vt+/zLPFf18nkGcS8CWwiYh2p6ZUDYxMR0zs2xtG64R6rIe/q3hId0Y2BNpdwy3ez/JyVg/lGJHTBh2hSdPWOkDB9yf2enmpcNbLpYH0fbKy7n3PNEw9s/Nfwvvx+IDWoAeLxqIZcfG7XNuGyCRGZHwZMh8z3w6WVSQzEnkEoxCyJO/t7XFYsHe+Z9aeSioA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by DM3PR11MB8682.namprd11.prod.outlook.com (2603:10b6:8:1ae::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 21:32:31 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 21:32:31 +0000
Message-ID: <5ad24bc7-9c7e-4e3e-b2f3-83565ef44f3b@intel.com>
Date: Fri, 11 Dec 2026 13:32:29 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 00/24] Allow AET to use PMT as loadable module
To: "Luck, Tony" <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>
CC: Fenghua Yu <fenghuay@nvidia.com>, Maciej Wieczor-Retman
	<maciej.wieczor-retman@intel.com>, Peter Newman <peternewman@google.com>,
	James Morse <james.morse@arm.com>, Babu Moger <babu.moger@amd.com>, "Drew
 Fustini" <dfustini@baylibre.com>, Dave Martin <Dave.Martin@arm.com>, Chen Yu
	<yu.c.chen@intel.com>, David E Box <david.e.box@intel.com>, <x86@kernel.org>,
	Christoph Hellwig <hch@infradead.org>, <linux-kernel@vger.kernel.org>,
	<patches@lists.linux.dev>
References: <20261019205031.16977-1-tony.luck@intel.com>
 <20261211022127.GHaxteJ3_4F0yF6jeW@fat_crate.local>
 <e04d4108-7d97-47b5-ad27-ca3758c6f178@intel.com>
 <20261211175139.GDaxw4Kyc8bf5z0sac@fat_crate.local>
 <axw_cRam-BZt4V--@agluck-desk3>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <axw_cRam-BZt4V--@agluck-desk3>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0005.namprd03.prod.outlook.com
 (2603:10b6:303:8f::10) To SJ2PR11MB8370.namprd11.prod.outlook.com
 (2603:10b6:a03:540::20)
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|DM3PR11MB8682:EE_
X-MS-Office365-Filtering-Correlation-Id: f2131c5c-a7e2-48a1-97f2-08df57ce4336
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|23010399003|1800799024|376014|366016|11063799006|4143699003|18002099003|22082099003|56012099006|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: XQM5ihu8cnQU7pdm23vlKeXu4PtPBTMljkHhtcohwIdTtd7HgvOT70DGxWBYGG3Dw1w7N0X4JMp0bg/gaTkPKur/STLfCDFEKD/huREEoNtD4q9jIFAdI4HgPOdBSF1mpsPq9/K72s7Brk06XY6YQJbvQ2uJdWytELrdC73TijlOX/HfE7M85vFJj6atxYcOanQSJZOKumdO8S9VA7Oo+tnb89S4tmxcqDOxBTtgAS97m/cmk6XfeoxKuIZ/9BnVDQ4XawNhQ0ri81h8oJWvztAQqPa6s5lcZCPozgaWq/JBYI11JM+H5fwm1gYYWk3ujZNzN/ocXx4lDBuYuZvlE4cLzCaOXiX/bacbjB9smnlqt3kCpOtFZy/N8OqAJrkeNyKlMsiOjOeHGm1oQpoyiw71rCBsWPhmZCiluTHjZQyU+tLA/bWFXmaI/Ncak/CBGAjfYXyojqGOFnDHxIAcQcfU5OtUyjTpeaXB7MSIVGiltutxTbdqcYCkvgg58R8GNgRYx2+XvZwpkb29AKghQtUsCLzUwgZ1LSTL4TLbm5KTF6QJv/t913uiX0/kvtx3GYq6sgMBHEdhs+p4XdoFcl7tOcoa1TQKT1Ty78lja9Jpldwb3sZG2GZUDnHd0sSdmhFU7K/FIRJ4WVA94LhCuYoJ+R90LXGlx75DnRQ2oxk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(1800799024)(376014)(366016)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WXlxYjNsZG1UeE04UVJSZGpUb1Bocm5LV1g3Y3pVK0R1bUpyRlhCSjhmck9T?=
 =?utf-8?B?WENOS2pPdkNReG1wbjZoUWMvYkxRQWpVbEQ4QTBsYmh6djhkY0lqMEhpb29C?=
 =?utf-8?B?b0l2RThzTmdNQlZJOFM3TGYxZy9YNUNLMTVsenNjR0hEWUYyWGd4MWVLSFRI?=
 =?utf-8?B?UTdpZUZmRDhPaGxhdFpPL2JxSm1uZ3c4RmRmS25EU3E4SmFIL0FuU0YraXBO?=
 =?utf-8?B?cFIxaDh0SHMzbnVWMHAzZ2p4OS85RG1KdWNHSithM1RvdENiZEx5aG1Hc0Zm?=
 =?utf-8?B?R0tVSmVkTnVTVUY3TjBTWVlrRDVuTi9iWUVLRFZ5d3N6QnZUTGxFTGNDMS9v?=
 =?utf-8?B?d1RjUDVtc2J1RGZYTGw5L2MvMkdKR3pxdkl5eDRaNXlwLy9teWJ2ZHFpWE9Y?=
 =?utf-8?B?cDVtTEVMZlZ2UzF2TGUrUDZzdi85aWwwN2I1azlYbVkvODR2YWtlaG1yL3dT?=
 =?utf-8?B?N2QrTE05TFNKTTFjT2RvN21LTVo4Q2pZWHlWK2hnM01lMGd5UDZUanJkYUZE?=
 =?utf-8?B?SXBtbVo1Qnp0c3crUzI2SGhiano5Q1ZuSGJSSVpqUVNrajdSNW1MT2pQV3dZ?=
 =?utf-8?B?K0xvbk5Ldis3R0lPam9tL2RMU0VDdjVWUGY3Q3N0YjhaUW54Tmd5bnFOcFFS?=
 =?utf-8?B?UGhjYml3cThZblRKRDFpQitudjNxRnFQQm9URGJQUVQ3Z0syd1hxWndlNkcv?=
 =?utf-8?B?aEZkRWZoN0FtYWk3ZE5ONTREdDkrT1U0d1lRMDl6ODVrUFcxL1pGNi9UdVRv?=
 =?utf-8?B?TStjQ3U4MzA0REsvUTUyNkp4Q0trR2xQZTNJdWx4enNmS0RtQ1JwMEgzck0z?=
 =?utf-8?B?cXFNRTd0a2drME5PVW45eXBoUTFTaWtkMFRkeURhSkRhTUtQZUpCbVBnek14?=
 =?utf-8?B?V1RkWTNSN2tTSmduMzIyY0E0dmFrcHJ6eTNSTG5CQVoyUXBJM1ZBQlRwcDJs?=
 =?utf-8?B?OFREQWpVUGJuOWpxVnNyOWJweWFvTTRncEJQVHBnbTZmZmthYWlNWS9oeEh3?=
 =?utf-8?B?QXFHOHVPUHRJb2JOV210a2FuU29qL1ErNXBJVmpma0Y0Q0lMK0JFYkR4LzlY?=
 =?utf-8?B?dWZITE44bTZadjM5L3ZHZGhtNHRMMFJYRndsK25TWlhDRkdQUXVFVnJVSktT?=
 =?utf-8?B?SlQ5QnNraGR2cGlQcVFFb3FEKzhIL01hOFlBeS94VG9XVnI1KzVTaU5DOW5Y?=
 =?utf-8?B?Q1h0MmJMWVF3cGgzOUt4TFJSRWpmVkk1NER4aTEwYS96NFE3UEpSWm1COG9W?=
 =?utf-8?B?UTd5b2pXYUFtVGV6ejRPOXFINUp3cis3SlVocUM2RFoyR0JDNG44UFFqVi9y?=
 =?utf-8?B?TFhhRTVpV0NSUnd2dXJ6NjhFeFdHN081bGlnUlJ3alB4RDlqbWlzMzF2a3Qw?=
 =?utf-8?B?cUoxREREM0JyemVKYXJFazMybHYvajMydUVuWlpQcjJjQ3RzK3BUenFpclRp?=
 =?utf-8?B?b3ZPMXJIYWhXd2d4QVFqYkgvQnhUcjkyUm9RN3FlbjRBaFFuY292Y2pWbDBy?=
 =?utf-8?B?RmJJL3JPMElUWDc2T3IrQUlqSUdMeFRQeUJpcm5KYXU3OTRod0VTTDkxa0Uw?=
 =?utf-8?B?RXlGUFVEOVFMay90eFFEUElZRjF4L0pqVGRSYXVNTXI1NzhKZGJRWmRTb2g1?=
 =?utf-8?B?b01EYjZtYlliY2xHTWhvSHZKVVNkdnVkM1c5U3Jud25oNVhZeW5rVDBNV3Fv?=
 =?utf-8?B?ZjdaaUlmbFpzYWMzbkMvL2l5ekN1ZmVoTVd3Q29ma0N6YjU2WmpsbHZKMzVs?=
 =?utf-8?B?YU43UW00cytkeFpTbENYZkJ5UHRkc1Z0eFpPMUVPa0JYZzlxaU9CemlHVW1k?=
 =?utf-8?B?QlR4UUZsc2VveDZ1UGNsZTR6dENVRDdVZkQ2RFVXZGN4RkJCd0FybmVDZlVh?=
 =?utf-8?B?bE4zNVYwa3h3cUFDbXcvSHIydTE5UExYWk1NZzNOcitoRm9PV3hRNkJUUDVm?=
 =?utf-8?B?L09YWEthblo4L2ZKYkVSQ2ZFcGJ6SzFQbWlVN2NqZW5kaFFvQWhEektQaHZ4?=
 =?utf-8?B?ZG5LdUdSdldLTDVBZEhDR3ZhWVNzMmhDOXpjRWE5dzVqOVJrOE92dHA0Smlp?=
 =?utf-8?B?QmVHbVNKSUpRcU1GdmdBOVNxdVA0ZHR0akI0bkxaVXRxZW1McjBvTHZVUFd5?=
 =?utf-8?B?U2FHcDVqM1BoVDB2eU1tU3BmOTFLeHphZUp4SlBtNmNnMTdDWEdjNGI0Q3Uv?=
 =?utf-8?B?R20wNDljSWxHMGI5bUNoUGFJemcybmpZakhRdHI0MWNJclFkSnJUZjV6NUZr?=
 =?utf-8?B?dE92NWJza2hQbmpGUzRIcXd0WjV0cHVHSmFUdDhDUFEzVEdxa1VIb3J1UE4x?=
 =?utf-8?B?VDQ0cUxYYmtqbUhKYVN0cjlFK2FBZlp3MUdNamZiMXl1RkhTbXJncmtBSjg4?=
 =?utf-8?Q?i5fELJmwC4CCUo+s=3D?=
X-Exchange-RoutingPolicyChecked: HKbyTybYoAH3oRUquZbLiR0u0yvPJIK7vWEyIrspPRvY+BOPw6bQ0VeCtW5Ea1ISTHdLu4Ef9kZpMWELbVuUtYdZcltRmr2KvwYXxZH9khMrK6IRNwLr7PnBaFgxueY30e4vzrBoCpLjsDgeMoMdCGIl3X789B5XRWmjimZUonkMoEV17dGT1cFDkE7qsevAqplT3Usxzk3xbJfJOxBrCgU1nI/lfm3deoWsdKvi6Izw62Xkw/VzVAsQBs9nwfBgE5N/62WOunIWMwfOj5lqv9rLw8O7f5hNhmMtBtYiNaomZcpjKTUK7rvxdE2Xvf++FUX7uHdJjJGD1nYdmDynyg==
X-MS-Exchange-CrossTenant-Network-Message-Id: f2131c5c-a7e2-48a1-97f2-08df57ce4336
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:32:31.5494
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W4Lf9Q7gij9EX+HPtW0ZmzEeaurVttgi/31LM4aHdjrG5UhJ4deJ9c367t8rbYWivWB0eCxZ16exBkl1gljBPTAjbgDaQV5cPHpO3lFa9DM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR11MB8682
X-OriginatorOrg: intel.com

Hi Tony,

On 12/11/26 10:22 AM, Luck, Tony wrote:
> On Fri, Dec 11, 2026 at 09:51:39AM -0800, Borislav Petkov wrote:
>> On Fri, Dec 11, 2026 at 09:20:07AM -0800, Reinette Chatre wrote:
>>> No. The functional changes look fine to me. I added some feedback on the
>>> non-functional parts with conditional tags.  
>>
>> Lemme work those in while applying.
>>
>>>> We are cleaning and restructuring the whole X86_FEATURE_ handling in tip and
>>>> those 5 do help with the cleanup so if you think they're ready, I'd like to
>>>> pick them up now for 7.5 so that I can cross off that area off my list.
>>> Thank you very much. Taking the first 5 for 7.5 is fine with me.
> 
> Boris,
> 
> Perhaps this one could tag along too as part of CPUID cleanup. It
> replaces the hard-coded 0xF and 0x10 with #define names for the leaves.

I doubt that this can be justified as cleanup since it also adds two
defines that are unused without the series it was picked from. Up to
Boris, of course.

Reinette
