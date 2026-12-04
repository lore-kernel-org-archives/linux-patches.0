Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796418484;
	b=w6CYc/4AytZjcvXyWarENVVkwyRhWnJW5D+hEytSqr1s6hNkMoViYPXs9zh8Xr2j9olX
	 7NT66QH1RJFSVpu4XR5NDeQQ4JEzpclKtcOY0S2xR0/+p/+U94if3KA1gjGxe4EB+/RzR
	 d4yijVcsR05zXcLQkphp9WauKDtsmx/Jo4xyOS6qPAlC1xHG6m02CYASGJHdJixYBg3pm
	 k5/s944qlsEi4bWv+7yDtSlyYTICwuhfVY//JOzmZvhnhNP9ka+oaS6fmSv+DgeF1FlaP
	 KJsr6Vff5bHTskYHwBv7yaMra1fXMjWS2kG8oFO7H2B8J6JRcNl4wFoTdFrGxaDCQ2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418484;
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
	bh=m5jjBfa3g5Wqn2k5sFO0KYMdRv9jZqQnN8U39DbxCg4=;
	b=dqq0jgZrpqc7jc92vQZsQhAQ9gav65jFpdt6+gpvzIwZUeydqK2IiGbKq2g0i337/VW2
	 07F7HMI2QWK+zyvJjvqGonWllFyBV2Ci4fWQmMouulX06h5L6dMS1XWdhXS949K7oatA6
	 CfBNluq3ZPAszHjrKnd6ht2cSuChvmsR3PPhjFuuBk+omxtb8j7y4SuS5dyNTDTYcAjEp
	 Og9Chx6X9t/soMZHHv7swvV9sGQdTX2wz5CrMJ49RpSs4fkgA4ap/rQRcY5lc7fL1i8Gt
	 U9rFjGokxjwyteppchN4RE5KAaHNiE2nxKg5aMxOdZeva3rk4tEjXWxbbOWIGAQyyXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RaAjZiiN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BF0606A33C
	for <patches@lists.linux.dev>; Fri,  4 Dec 2026 21:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71BF0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RaAjZiiN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796418484; x=1827954484;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=m5jjBfa3g5Wqn2k5sFO0KYMdRv9jZqQnN8U39DbxCg4=;
  b=RaAjZiiNAUiIoqQsKYf0RkP2oxQoE3WALjg0nm4eub5bifpfs4tOr8Kk
   vUavdnNgusgsf0YlFkY4PnphNljwgavXD1Ix2MXuG4eZksZaTSGUn3pXQ
   ut1vYUPKL5jDcM8d4tsustVKJ3PDfG2wrFwzTanpf88ucoxSu3IbPKFeW
   7UiDoyEmhovLha5+6qlpse9cPo85jML17qeMOeli3Ixquhyd7KbfsVD8d
   JQNO4Kif9itbE8/PHpCuNey9lzFkr+Lb0HO1Qx2+QamqzNa+rb+pwIHXC
   oTt51q9tSZkd4HiVCj9u3MlkN3cFlCZCdUakV5lw/n4xdcH8iBNyXJpis
   A==;
X-CSE-ConnectionGUID: Nqu3g3rFRPi3NDMITnx8ag==
X-CSE-MsgGUID: KpgcMJgbQuqVlKejEHk0Fw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5312692"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5312692"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 13:08:03 -0800
X-CSE-ConnectionGUID: nDJwYHgOQlqGKpDS3UIFpw==
X-CSE-MsgGUID: AZBQEVSRQYGtdzHxELVwCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14734633"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 13:08:02 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 13:08:01 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 13:08:01 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.62) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 13:08:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oL8gCGGsfpYgdxPv08XyoAp3oyq3nj+qMFlZ39eG16nJjvc+2Po8KCbn8fQ3elFwgmKh5j6XXnnD9FdM3+/wuhypgDp8kek2C1roNg7fEZvXmLJ5p1UKPKyVu1aKUB280zrvRYDlEnSHg32np/qgUoL75dsGoSM/DHCix8Yf4ickyPlWsFr1HhiH0V5AExlsmk2/bKBSFb9A9u2ZyFt1WxEoUtKx1kn8BMD/NKjcyH+mLytYFag5j2FmcnSBtEYDi3gOZ7i163oNIFkTKQqWZ2mCmfIfbGzYeYmhj+uRXMQMcRLcv7+OX+ViGqXD3JEliDVWYIsjXGgi5ECAgnnz4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m5jjBfa3g5Wqn2k5sFO0KYMdRv9jZqQnN8U39DbxCg4=;
 b=SWHPmVLIQznlngGyaSC63eybwQBiAWt8W9Ra0dSEXAhqv8BIfF+DZBwAXm4LPVavsfBRohEM12fMKVlGY1taGM2A2m7l7CYuIQkz5jRCv1G5gSo3R+w3EEJtwS6KBrHu5giJq0YOuA4M4Vg+CZO/NsYCIKLC23b3NmXVXBhJCJn7ucqf0PFdxMZx9UugBcH65jABEfW3zKXBzSYIfzAuKErk63CMESDdzhAc+sqPsr1GqsKen609qehM67yXTQe6m/KkSPLKvRpG9ylw/xCj8fAe2UqfJ5CY9Gmvo3Bd6WSqemr8BrxxTKUDRI7N2ParvJBWVQf4P7RpJ/ycwbqNdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 (2603:10b6:610:32f::10) by SJ2PR11MB8403.namprd11.prod.outlook.com
 (2603:10b6:a03:53c::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 21:07:57 +0000
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de]) by CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 21:07:57 +0000
Date: Fri, 4 Dec 2026 13:07:53 -0800
From: "Luck, Tony" <tony.luck@intel.com>
To: Reinette Chatre <reinette.chatre@intel.com>
CC: <kees@kernel.org>, <mingo@redhat.com>, <peterz@infradead.org>,
	<juri.lelli@redhat.com>, <vincent.guittot@linaro.org>,
	<dietmar.eggemann@arm.com>, <rostedt@goodmis.org>, <bsegall@google.com>,
	<mgorman@suse.de>, <vschneid@redhat.com>, <kprateek.nayak@amd.com>,
	<david@kernel.org>, <ljs@kernel.org>, <liam@infradead.org>,
	<vbabka@kernel.org>, <rppt@kernel.org>, <surenb@google.com>,
	<mhocko@suse.com>, <ben.horgan@arm.com>, <bp@alien8.de>,
	<tglx@linutronix.de>, <dave.hansen@linux.intel.com>, <Dave.Martin@arm.com>,
	<james.morse@arm.com>, <babu.moger@amd.com>, <fustini@kernel.org>,
	<jedrzej.wasiukiewicz@intel.com>, <fenghuay@nvidia.com>,
	<peternewman@google.com>, <yu.c.chen@intel.com>, <x86@kernel.org>,
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
	<patches@lists.linux.dev>
Subject: Re: [PATCH v2 0/4] fork,arm,x86,fs/resctrl: Fix stale resource group
 assignment on fork
Message-ID: <axMrqfLmLZBfIUuN@agluck-desk3>
References: <cover.1796411500.git.reinette.chatre@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796411500.git.reinette.chatre@intel.com>
X-ClientProxiedBy: BY5PR16CA0023.namprd16.prod.outlook.com
 (2603:10b6:a03:1a0::31) To CH8PR11MB403433.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH8PR11MB403433:EE_|SJ2PR11MB8403:EE_
X-MS-Office365-Filtering-Correlation-Id: 4eef9a21-cda5-4e39-28af-08df524aab98
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|22082099003|18002099003|6133799003|261009223027099003|11063799006|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|10067099003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info: jM181pFo1nZ9g+cEnVmWgoDhSCv/j4Kil0y3nObiW0t6ikKFPWn1aK5zeltHxUOiE0CmdP0LP9c4EyTz7bWVWNaisSmR0AOqZd2EZVpp/cTqwtU+g5kl/pI+ujiJ1T2yhQmS2utZ2lKWufwB8KflSYWNmRND6cdSts6cs69sSzkk3MC5o2OzDcUgAX6JEUFHtIJpOaX8TtE2rImN8kz7D3+65/bQzwE6bDHko+BHcuoz219PMadTVLfAgksBEjNDB796Wo3qKGbHM9QD7NzhaBVLNj4yK8I63dYUNH3Kg3uI4Jgl5gT3rd9Yj37ptt1ACkQKk9iDn4l7B3CpMX3nuld5LA8WzsImLmU6XtPMOl/6H/cpfUDzHD6EOKTYgrHkPsDdEHQr2VK8tMgHkCueoHyZ/v5RQUwz5r8O7A2hhFAC9RAuLHeqQ8AniJTg6unjl1qMvfcaQf4aELZO2NDwCx7hYWWN2GvORCrwcHOW7S1dWdeheEDsiIdy4L91P+QUb4aA10ipNNy6NKGx3bQ3Du8WEqSnGbnzHeOHxIgSSeL7+8hdV3RV8Yt0/MYX+S/E7EFN8Wwz7AKID0/emXppJk3qJFeX29L2D5C1cqVf8/KGSUhqoQW2uz8pVjwmLKUh+Le3JlIMsQAurDohcRvyu3bMGAScDHLwlIUvqdsEjtE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR11MB403433.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(22082099003)(18002099003)(6133799003)(261009223027099003)(11063799006)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(10067099003)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?jST67G4aRGs97sjeUpwd982nLwf9+C9JYHsrQtrvkx2i54TXEenRiJnYkiSx?=
 =?us-ascii?Q?YH+jxfNg9XIofgl38xyDs6t88EsX9Rkp7BJkA+cRWqZLRpUcnxomlIrO8H5Y?=
 =?us-ascii?Q?Or/OD1dQBzPo1C6ITswmnIWgYT/0FUNvuQRhZEil4izB2d4N9jWkXyG+CaUb?=
 =?us-ascii?Q?R/rRqzr0KXhU7kB3Trb4wwDPMqiXabvyoh7srGcjHiQALjfHzDWpgQZX4UYz?=
 =?us-ascii?Q?XqVgCzFs2EMEUv9mpa2z6OznufsvRtg9NT+IdnVxcYXbBj/nTAsn0YYrXFNi?=
 =?us-ascii?Q?JzGEH83Uup7vEPgcyLv/K2ZjPk+J+OXPPyTencznmvhTvrrAQrn+Gg5U0EHZ?=
 =?us-ascii?Q?OpLrZroIFOTZK+7LaDr8A6lO76SHdjPhQjIesKTuDs5imKcMrdOZ3M3TxLbt?=
 =?us-ascii?Q?nb46ODWG5ihMoEt70XWN0fv2XdADRaSHP3VPCM8w7Ggj/Ysi1wOqEQE9tywa?=
 =?us-ascii?Q?ieihoog8Ctg18S54KHhPBBcF/J57SidYmbu7C2WXgfmsObnc1Vz1JGjfKABU?=
 =?us-ascii?Q?OxNAsZMFrB95Eh5dDBHkKdrBEna+J92LvHJbdJyEYTkDGUjBkswQA225e1pO?=
 =?us-ascii?Q?tfLanalYOB+h9CCmJmdBA5GCVsfoyKftLEpdQD1x0pKas3KApnskO5heMSz5?=
 =?us-ascii?Q?TfcDUP8XH1aqSzdJsSUMZdHjyg9gUcPpmsCVnhCXHxARygJZscukqWxxohtW?=
 =?us-ascii?Q?/8SThDwseOYJnjvBdcXDIOZaci/KnxvK7YsOWlc4/qc8HxugmZVoAv7Liger?=
 =?us-ascii?Q?jqc1zZqnleC9aurBZUTKjJOXjL0D5XPnbA+qPi5QpkWmXEuUPc8k+yIXG58a?=
 =?us-ascii?Q?YWSK3bEFMLz8rUhd5EtO6+OBw+jb1hHwnehqc2NA87HQInmH7in54VCNLpK8?=
 =?us-ascii?Q?veGs0P/N5qcMwk6dF0TAw71ycdc0xCoxaMpcIamb9oOPhUSxoX5e2D11aeQ5?=
 =?us-ascii?Q?ThWWqfdponPPimtBceBnfgsJw3yUp+VgAYDkS30QiRXpjNe7MBPJb/hQrw3C?=
 =?us-ascii?Q?cmyuBPosQUCM6SmKZ6RxxBhdrrCz+E1qCiW91Y1is0dSQPz5PlwAsjgvj5c9?=
 =?us-ascii?Q?Ip5t6oBKljuDhve2cX1i59XxAUT3KVbXk9c4vzBNmfxp8P+ASiiy5BJ9sDbz?=
 =?us-ascii?Q?uh9bbHjtD3qPo+SHdHFa7IMxm0kmGcrng2vRPPR/P1+oBwIiMpu/H7ciIkKH?=
 =?us-ascii?Q?gq5/462gyefu1ovelUIVEBJ2EDotE4AaGHtvmFaw6FqZWYa8BnrkK/8DEK5U?=
 =?us-ascii?Q?sQrgGlK79quhpYg6KXzSq+4x0TFPCWJYCvVpskmg+uEzI9BafOwZ2UKC9vy2?=
 =?us-ascii?Q?s49UZJv89qLw0IPKWtOD53o8AfbAA1Q8LIXgjQH6Qyft6U4H8wzWLmPRbw0v?=
 =?us-ascii?Q?PJ/TaV0LVPjVrgZGkoNvYhcV6Gj+0YOzbehV/WyJQ0IoGtB3BiQacRvInzyN?=
 =?us-ascii?Q?T+cAGYDm7aoFXQi3+/gWy3R26bwLSNZL1H7tSR/u0+V0dQ77ccQdzwxoyuVc?=
 =?us-ascii?Q?WNqTB5UF4dfdautXSs3oDERBn1fhp0R1Y7alnsk4BQEHrdKOc/IM/H2hXyRr?=
 =?us-ascii?Q?aHd1T/G7CAbMXkm8k4OKAWkSpW8qkotldPGxika74eqgDeAxzkqe6Kov2YJf?=
 =?us-ascii?Q?DgfLT4TOJc2Sd62pR8Ns6pIqKvCAp76yLe5g/84C7aJeDs8g7Z5WhvYpm532?=
 =?us-ascii?Q?63/C7RFeap+ZVGVffHRm9ghdt5Spdtbyo6YXmwG/O+ccrVOm5zcw1tfrvKME?=
 =?us-ascii?Q?/Ou0ox+5Zg=3D=3D?=
X-Exchange-RoutingPolicyChecked: PgA4d04cQHQha7Veh7hgB5dizdP4E7ope0Znx5vIROpLRF7h/H3NJ4C+Z2Wn4nfaoAvbrz2xd+SFGPFXdPR5khQ2+3V+96/OmDDtmEHV3ttngq5R7SSPPALOoOE8V8Rzmzis4FbQX5/DVAM+YiVINAfhR9vNd6tA3UhNBTG57nUzfNRvklqywPOMqrVixWg+Z6Pk7QJZwBZI1lwWSgcsc8egqwZsSD/RCm6I+/mco4nOYBVkRdB7QYEN+OH+SHnj25Z8W7srex9ID3Rv956ZWhoVwlecsAuq+bZu9Tf7KUaOUTVuRU4HCGW/z54BCWA3IgtvYu+V3ULhQ0rU8/A5Vw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4eef9a21-cda5-4e39-28af-08df524aab98
X-MS-Exchange-CrossTenant-AuthSource: CH8PR11MB403433.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 21:07:57.3718
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sm7fqFZqoLq5jKAGnXcmBKv5P9y6Y+nwVIsnB1uEayNL2pJMaTiZgqhZI8aEtsehHpxLH7KVuznXdLEjeBZsWw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8403
X-OriginatorOrg: intel.com

On Fri, Dec 04, 2026 at 11:15:12AM -0800, Reinette Chatre wrote:
> What remains?
> =============
> On x86 the CLOSID and RMID are separate values in struct task_struct and
> __resctrl_sched_in() reads them without a lock, so a task can still be
> labelled with a mismatched pair for the duration of a move. Unlike the
> fork case, which is permanent and invisible to every later walk of the
> task list, that window is transient and the pair is corrected at the next
> context switch. MPAM stores the two as a single value.

I think the patch below covers this (only atomic on 64-bit CPUs).

Builds and passes tools/testing/selftests/resctrl/resctrl_tests.

-Tony

---
diff --git a/include/linux/sched.h b/include/linux/sched.h
index e4f6323d7855..c79ac345136d 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -1364,8 +1364,13 @@ struct task_struct {
 #endif	/* CONFIG_PREEMPT_RT */
 #endif	/* CONFIG_CGROUPS */
 #ifdef CONFIG_X86_CPU_RESCTRL
-	u32				closid;
-	u32				rmid;
+	union x86_pqosid {
+		u64			pqosid;
+		struct {
+			u32		closid;
+			u32		rmid;
+		};
+	};
 #endif
 
 	struct futex_sched_data		futex;
diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
index 48bf22fb6b47..1b842c55d92f 100644
--- a/arch/x86/include/asm/resctrl.h
+++ b/arch/x86/include/asm/resctrl.h
@@ -104,23 +104,23 @@ static inline void __resctrl_sched_in(struct task_struct *tsk)
 	struct resctrl_pqr_state *state = this_cpu_ptr(&pqr_state);
 	u32 closid = READ_ONCE(state->default_closid);
 	u32 rmid = READ_ONCE(state->default_rmid);
+	union x86_pqosid tmp;
 	struct msr val;
-	u32 tmp;
+
+	tmp.pqosid = READ_ONCE(tsk->pqosid);
 
 	/*
 	 * If this task has a closid/rmid assigned, use it.
 	 * Else use the closid/rmid assigned to this cpu.
 	 */
 	if (static_branch_likely(&rdt_alloc_enable_key)) {
-		tmp = READ_ONCE(tsk->closid);
-		if (tmp)
-			closid = tmp;
+		if (tmp.closid)
+			closid = tmp.closid;
 	}
 
 	if (static_branch_likely(&rdt_mon_enable_key)) {
-		tmp = READ_ONCE(tsk->rmid);
-		if (tmp)
-			rmid = tmp;
+		if (tmp.rmid)
+			rmid = tmp.rmid;
 	}
 
 	if (closid != state->cur_closid || rmid != state->cur_rmid) {
@@ -160,8 +160,7 @@ static inline void resctrl_arch_set_closid_rmid(struct task_struct *tsk,
 static inline void resctrl_arch_copy_closid_rmid(struct task_struct *dst,
 						 struct task_struct *src)
 {
-	WRITE_ONCE(dst->closid, READ_ONCE(src->closid));
-	WRITE_ONCE(dst->rmid, READ_ONCE(src->rmid));
+	WRITE_ONCE(dst->pqosid, READ_ONCE(src->pqosid));
 }
 
 static inline bool resctrl_arch_match_closid(struct task_struct *tsk, u32 closid)
