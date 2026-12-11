Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796959854;
	b=F62x+JNbExr/W9PF+mD20Fh/fg84jw74bIipdVINduclscs9wcyR6N4dCMex3TQ3V5Re
	 zMSgz8rEdmiEdQyJPFwgAzr5MXictcg4Omod3Uu/w/exFaGQNF1kXeLsYiQmkXvHGBW4j
	 F7Dapj6C39Fjn5142fAs+p//qVvyJJ4DlHg8trMHmPMYwO1Amda71jkrz6kNz+r044OR0
	 Qwhz8HpNTmJ3BX22NJho5e0mDK2abW/YeW39wjcQIrLMP8iph+XeYpjqgx4/6hs6tfu10
	 p1cB/r4v8zN8uj64jEDpCg4Iqdm+mBvVSwHjORFhzERLlM+6HMWuTPvaH2oDjkZhtPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959854;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=9cHMtvKMwUp+AT6JmA5ZPBj+qXI9+d26ICIcz6P55e8=;
	b=EFxtsgC/xyhlmodU2fdSyHrNV3MFnceBta99nvQ2+WPCIgvqT5Yr3HtfpY2ARx/oin7Y
	 hKLhYWvjx0iXGuXZM/X5UKouw8uatU3vXUZat8NjZGAeeXyInrWDYE5yvFfq9nLBszhA/
	 NeP3Frp+ixxVmuLzSrdgjVcZ3zFJhdv8acVCv5yxabp1DTdkIkaGDisK6q+UTAoALf4iE
	 9CvqJc+I9rC2IwT+8tbaD/wD7VcESnn/1BQjFsxKoFvWJXMpha4u89nox+1mKtUhGizCL
	 WLbdXgHfnB6IBeDybiy1MiCA2s7gBC9LEWIClXTKur8eK5+NK9Wnbcd2PUmx4TNLcSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="n1w/f6SZ";
	arc=fail smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4049606A329
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 03:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4049606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n1w/f6SZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796959854; x=1828495854;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=9cHMtvKMwUp+AT6JmA5ZPBj+qXI9+d26ICIcz6P55e8=;
  b=n1w/f6SZaY04eXJoHEn4Pp+oInt7P/ksZ+Oe3LFygUlndOuUWhEyZIeo
   5xSki3a2MOEbxy432Fsz+UJL4Cwx1wO+I3iWa7n/8ZJCR0QyVCh5sbgwH
   b+LRyLChLCj4jsSjKqupICExCMs4kesyCqEU5ZMj2UKQohG+Bznrw2HZQ
   g+uucJPpCtSVUP3qGbX/pEfZKiOyosywyNbHCv8ZvK1aoCzGuUxSbOvpI
   KY+dht2KEgt4Vv7WPdm7u3ulPTruqsUeEDoYrWcoICp1/gVcjNkIz3y88
   n8Ip0mG1c6+wVaV+h+uBOeLzBiqldRfadkQkIQTlpOwlZTCCuem6DDQWO
   g==;
X-CSE-ConnectionGUID: lTdlSGeVSU2W46Ua0TuFPg==
X-CSE-MsgGUID: KsDnAer1Rr2QM1NONqBohg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5976364"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5976364"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:30:53 -0800
X-CSE-ConnectionGUID: seqY8SqHRkKRT3mMg1K7Fw==
X-CSE-MsgGUID: e2NgE2mAQ/e2mbQr+gsxiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15529685"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:30:53 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:30:52 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 19:30:52 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.67) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:30:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=joW7sIuiUGCTBbAgxWN/C4BVicZOgSAh2pOh47Be3KQKu/XWBffHD96Eb7zmsot2Ka/Sd7K+FvOibzHoZUHX/+zgWHkJqsVaygW9+iab1O8RHCWfs8SE5HkC/LsSGUrfjJW0ixZPoAmGG7QRdhfNt64LVPbiQEagQcLr4ot94WhNGcyudkd8crXKSqKcksbewnsQhDJ2hri/xbGdWEj+0eyPbZKrDSJkzA3W7m1SUJyBeUXGcP7qWK87P3w5jpOyJfBPBnX+B3wE1oGA+v3HrDSlqnNj+e1ABFF+yvOSYK7YVtqcAo4G7lCUlGGwF3Azfxi9bdcgCHnWsGADoAujqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tyDYEgk73uLRRfjjPLUHpJu6rvFf10u5yUqSGd22WFc=;
 b=ktJ4Nzz5AV2mTySUAGpdykt4qQLXy8wtvDO7ao37tLiAI11197op9JEkNOSYLlk7EjlBWMJFCTugiAcCVwtsMlwY+ajMCkf/9FU0DCPV1Ep/fKKPX5Oq7hAPgv7NeWkkI7OS9kHcpif5/NhB53p494gu8RvaHpoCavKqnzKRvRrYyBgHRKDrJlS9/4TBhq9fKSJVEESlnp4EtyfGUYmF/H0uPiKKToLcEE2I6Sw7gsIIK7R+5vXTU0wItYVe95zRbyM03E8DS4aIgqKoVSyFPQoXSCSA3wB8Wy98Jo6lzgYNsJR16gYAlJdL8ziXfWvyo68I3d1W0XGkCkjUgl5vKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH0PR11MB7472.namprd11.prod.outlook.com (2603:10b6:510:28c::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 03:30:46 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 03:30:46 +0000
Date: Thu, 10 Dec 2026 22:30:42 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Randy Dunlap <rdunlap@infradead.org>
CC: <patches@lists.linux.dev>, Anshuman Gupta <anshuman.gupta@intel.com>,
	Badal Nilawar <badal.nilawar@intel.com>, Uma Shankar <uma.shankar@intel.com>,
	Matthew Brost <matthew.brost@intel.com>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
	<thomas.hellstrom@linux.intel.com>, <intel-gfx@lists.freedesktop.org>,
	<intel-xe@lists.freedesktop.org>, Jonathan Corbet <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, <linux-doc@vger.kernel.org>
Subject: Re: [PATCH] Docs/ABI: drm/xe/i2c: repair amc_alert_reason list
Message-ID: <axtuYoGfWc8pETr_@intel.com>
References: <20261204200709.1834690-1-rdunlap@infradead.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204200709.1834690-1-rdunlap@infradead.org>
X-ClientProxiedBy: BY5PR17CA0057.namprd17.prod.outlook.com
 (2603:10b6:a03:1b8::38) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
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
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH0PR11MB7472:EE_
X-MS-Office365-Filtering-Correlation-Id: 556d38e1-4e8c-4eab-fa47-08df573724d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|11063799006|261009223027099003|6133799003|18002099003|22082099003|56012099006|261026140227099003|10067099003|261102123227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261022113327099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: 11Rf6+Nly5t4QFmUmU9uRBJBoQHHlyIo6HoIWyJKqCSISFSYHnUtQrH7pnMSwqn8IzoadeNqxkRJZAxgLx4PxDP1JoHPB/aInybrt3kQH1sFPmMmzC3z2c3d5SEv4WjCHWV1m4ZYOCQOOfkeNhocdVKy1rvgEQglG5mHVtY5BH4TS5e7Qx1MGl9AqybiCsLN8TRn7a7R2DpEEMfe9rIyncADW6Nt0pwWO/Zs6xjfNNK2womg+RTRs9ossuBW+j8Q15VWMNkEwj1K3tE7cIVYVaB5zqRU6xGI+ciOjTLG9NMsbpA54njxFpMFilpTOypv2E4eKI9vVKBkfKSRgznNy0EQjO2q8E9taDv39/pYNqwGUi24l+j0L+KF+f5bX4JyeAd8Ospfe7KEqbFSqmIepY5429O9QOZYFXfSwD1OEdpfRAhe8afUW+GdOBQsDtuR2SHqnNesaKgeCQUod2nGInAQoxLz00ShnWY4LVX5iWL64JoHKvZzDjxNC05TUW1F5caMj+tGFUjZnum93yO1K9Qoyz1xkDV0fFDrEUtE6pv+QtE9fxSKb7VDp6PGqiwR0TCPpzgVAaTO55SUGCU8zTsmECbcjZwKhd8Fbd2vKFl0g++6GGpbDZDu2Sk75ySx
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR11MB5990.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(56012099006)(261026140227099003)(10067099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261022113327099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?5H4fvOTrDELOPYPoPjnoxjpZtTOlvL0RzwTBzyW6N8/VGghM2aYsnAEhvj?=
 =?iso-8859-1?Q?PHymxOZzvjaF73XVB2ZdZbAxFzUBK9427p+BGPYxbb9KxkEznHf6Ar22Zm?=
 =?iso-8859-1?Q?aLHy1w0wxsi2htfH2g/2zwjN4UxeRGS0n1ya7yS19ENXRa3k+ukvZGtGvY?=
 =?iso-8859-1?Q?gvfiUXz6RHaEo1biJDSKNOFE5LdS6TpQKlQF1kdsETS/WyztcnRoTIkbgF?=
 =?iso-8859-1?Q?u4rJaferPQDMK+21iApPMKgoGMqWpRzgIqd/iJ9CU9mvb4tFt9ZVTX33Vc?=
 =?iso-8859-1?Q?ejgFCkCNgYizR8AnkeCjUCpgaBooVMbZhMwbhUpdLn6gMjmeeYaeLALcNG?=
 =?iso-8859-1?Q?jVOLIwiu0Nc4KACMTIgbngqTp4qoj56f1DW+NwVJjZuuiivaXZW3mnPnWx?=
 =?iso-8859-1?Q?Ks3dVAXwNgBUCX3+sdK85gfk9FEbRb+A5VmslJZZyhzeUrSQxYChMz7Li5?=
 =?iso-8859-1?Q?MI6Y9Wokfu/XFYIKKEQmgO4vpSNUKs2VZHhlV1ZPMbRiqN+krQTNmPy/3x?=
 =?iso-8859-1?Q?a0CStYLXiZvmaxlz8Mf0YnY2mSTXfwSCERCtJQzL2KAAKPHP571l2fe0WU?=
 =?iso-8859-1?Q?AbvwMd4700gqnXrrM+UMpQzZvPY4s+ABmyidI19CIDgYQtEzxjYAopeu+H?=
 =?iso-8859-1?Q?7XHlTkqudTcrLfVgBDqXCpBRaW8C/ZK8F5Z3edIR04E93BO0fo6ezRmZ/c?=
 =?iso-8859-1?Q?b/N/d7HRIu1F5JsahArpNczQ0yUinfilioJw07FY7jhyTQ6Nqh5i7FI4we?=
 =?iso-8859-1?Q?Pwc3Pv7cPhCnl35BdEtcnQd0+m1CO3AZUosYoP+UIeTBsnOat0xpd4D6dD?=
 =?iso-8859-1?Q?cIQdNlRIsGeeDTi2JFAduDrk4VTlWq+muVkzl9W+GFBSIkg57IuZfw+pIx?=
 =?iso-8859-1?Q?Dd2zfZ4vZlkdNWOrLHH7/P08WsD85IkJ8VehVVhLE3llBvuUQzI53hnwX+?=
 =?iso-8859-1?Q?7EhwhM6gOadpIvcmXyk3tpo0aSXwCF171VnrV+9rbN0vqLigAKwDHZy9fl?=
 =?iso-8859-1?Q?0Q+Zobp5fHFHuL73MG/F3D0FypVnahxw2qaWjJD9VOjpai1TfUk2wH50lh?=
 =?iso-8859-1?Q?Jxdfu7twEI9Dz5dGvNHR98j5E6otZLBL40eCIx1kLgYTNK2BeAN344QYbo?=
 =?iso-8859-1?Q?hqQmHPEG9Bw8m6YFlqa581RkSVCD4bhPVvBvCBu9l1+bRtDrfBBuHdC2yl?=
 =?iso-8859-1?Q?9G4HyLqTonjYnj7V4JxIHVjpL+032lJxtB+zWbegw0EDoKtjSObzdRrL54?=
 =?iso-8859-1?Q?KKg1Bi1pW89KOp9/GwtmNXxPVo/hSyZIPZt8+sdf+3JaZy6s9LDDkS1epc?=
 =?iso-8859-1?Q?elN/CrT8hxIxRRlQ7FktKUUuthFH7gTiGY/zLs5Lftqq6XaYTkigCbPe84?=
 =?iso-8859-1?Q?PCEVacM68DMyKIAhozFdPpT4e93FgwPIW7UaXrRsJx1BWnTY4C7jvnQiR+?=
 =?iso-8859-1?Q?hLhUWyuVO6Wu9HIxXaVjSS4Zi8S/Hdt8z7r8PoWjIFe7/0tsZQXH1/GOQv?=
 =?iso-8859-1?Q?ofGP0YIzM79bRXoS62ofIT7EK/rDZ+CFSneXKCPqxeJA+UvTROiT3ayoqs?=
 =?iso-8859-1?Q?XcqX2HZE1wAmr4/bBCYEE4ccra3iHrgk/J7rKjImxcMD+SdfmJNoM9o5hU?=
 =?iso-8859-1?Q?jWAo/NdkS6uumvPM+K/U7WHPzzxOUeToc5ZFQq+tQJHYC0a1cVDzlBGEmp?=
 =?iso-8859-1?Q?3D6FoTUAiqDWlnQzcsBr01mjZwTTiJrpvSzsimrhpsg7rCCjNuKlDiFn0v?=
 =?iso-8859-1?Q?1yMe8djq0ARhgoX1TSjm4iXKuXaf+GKh7Mu9ZjqYxKDXXl6vQwQd4J4X41?=
 =?iso-8859-1?Q?VnHZ8jXUWg=3D=3D?=
X-Exchange-RoutingPolicyChecked: oeQYNjF4h98T5fmXMy7/T2VNwI3FOZecGXnAaiJkxoC69ElUrRu8/2UxvChCt6LzmYV9JeeMP0mDKfwxEcd2lo7sJR1zhu+g7aeJzJfe959jg/Kmjy07zE3xqeVwpFBPvEW0n4wkm8pTF9teyJJx5DfCmm6br5TkcVQlGmjSR+keQ6sl5R498fKPPC+su73vjWYeipr/BvPWlZETHIMVY6vycVySz2gVtLq1Assl5WNXIKikx0RHjYsa7Irjf2KLBhD6pFlQp4CKjYnB4Fx8ct6AqLp4eriLZlH56yryq6VWSwv3cZaqjmkdtlf509xGni5aIW3tK6GCHv91hfx5UQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 556d38e1-4e8c-4eab-fa47-08df573724d3
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 03:30:46.6343
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MoEOA0Vxbb0xQfK3COaXLNPV1HJjN84MW6e2DhzM7j6k1UHKqopEFJGR0au/XHGdXmBOcH8vbxEVa6l+xYoGcA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7472
X-OriginatorOrg: intel.com

On Fri, Dec 04, 2026 at 12:07:08PM -0800, Randy Dunlap wrote:
> Make a proper list of the alert reasons so that they are presented
> correctly instead of being merged into one line (for "Firmware
> Download" thru the end of the list).
> 
> Fixes: a7203f33910e ("drm/xe/i2c: Expose AMC alert reason through sysfs")
> Signed-off-by: Randy Dunlap <rdunlap@infradead.org>

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261203160326.de2YUA8C-lkp@intel.com/

and pushed to drm-xe-next.

Thank you

> ---
> Cc: Anshuman Gupta <anshuman.gupta@intel.com>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: Badal Nilawar <badal.nilawar@intel.com>
> Cc: Uma Shankar <uma.shankar@intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: intel-gfx@lists.freedesktop.org
> Cc: intel-xe@lists.freedesktop.org
> Cc: Jonathan Corbet <corbet@lwn.net>
> Cc: Shuah Khan <skhan@linuxfoundation.org>
> Cc: linux-doc@vger.kernel.org
> 
>  Documentation/ABI/testing/sysfs-driver-intel-xe-amc |   14 +++++-----
>  1 file changed, 7 insertions(+), 7 deletions(-)
> 
> --- linux-next-20261204.orig/Documentation/ABI/testing/sysfs-driver-intel-xe-amc
> +++ linux-next-20261204/Documentation/ABI/testing/sysfs-driver-intel-xe-amc
> @@ -13,12 +13,12 @@ Description:
>  		Read returns a single line containing one of the following
>  		alert reasons:
>  
> -			"none"
> +			- "none"
>  				No AMC alert has been received
> -			"unknown"
> +			- "unknown"
>  				AMC alert received but with unknown reason
> -			"Firmware Download"
> -			"Thermal Trip"
> -			"OOB Request"
> -			"OOB Reset"
> -			"Catastrophic"
> +			- "Firmware Download"
> +			- "Thermal Trip"
> +			- "OOB Request"
> +			- "OOB Reset"
> +			- "Catastrophic"
