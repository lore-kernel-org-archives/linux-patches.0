Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009617;
	b=dnqlHAul6xY4kqd962vivl7sPxECsygYAyWa5QP+zawOtGoAleS0P/zkY7+Mv+ZaWEa5
	 zObnp2A3aLcL/3q8pgMCv4lpMXEkJfpWL7RPBvdBw2ptc1is1JWOFJdymG3Y4d1zVPoY4
	 Q6ORfgMcSHJSrpR5y8t8eKX7u6fHDX5i52NTDxg7Zvs2Dq90drI5+gc467LrlD9o/qVrF
	 9tflDaYIxcCZggnhrIDb1ex/FP8ttAchkxmY0HhBl6rUmS4EYoKLBxnNih31jnVk3VBPs
	 EHGM+NHy+Uo2uxysqyCw/ehqfnWeEKyFXKKGDhto1sbwHrEQ9QcuWNw9iLGQcdXmxcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009617;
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
	bh=0+guW+kuT1g+OAGeOrm9qg9CqgqYQoTkAYWzoSBMEsM=;
	b=mrXjgFQ3bCog1xY0rq39ICXEvW5TZ2nbumzaPbbaV82vRt3ViRdqJFIG7pCZZ9j/N8fe
	 XjMwKTzKCn9VX0dm4b+B8svTfXwwgTXipVUx3AHUoCsFGuXz6eiht8EabFCG+Kuh7TE3A
	 Q8+v+dTY1l6RY2G5XFmBFvcxqw6mQemp5ROkJXctPHXCwEcrZsGpQ/0eKbruqJYWeIRYv
	 WAqeOnvq+D6qAhRQHyMbYBwcLsrGcEDWFH9YdeDDF6R8JGSdGBiI6fpydIJaEVN/nU8SJ
	 93D7WQxWyotl9np+gEolcHDKkzCw9Qnq7XEVCRvmrr2CnOvZkkJ+Os8uaiHjmDUDZyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RGzYxctn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B414606A31D
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 17:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B414606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RGzYxctn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797009618; x=1828545618;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=0+guW+kuT1g+OAGeOrm9qg9CqgqYQoTkAYWzoSBMEsM=;
  b=RGzYxctn4ggyQpCPTY8AtwmL9FESlqT7Hq1Vp9dWhn5ntL346BpNFhtR
   bFPIUAxFECiGiW4sAA24+bNKPVcWjgE/AUmvpLQdPAAvqlBCx7nYkq8s5
   RgMKz++qIPvQhDUL+6kpEJpY2z3IP595RTqHNjloDCEIGSh6GmkVJgOk9
   ODG9+6WGyBjOMT0bKsp6i1KeNw8QiO696olLr+9keyn6MrmJ8HTbMz3FV
   vQCcKWtAdLnCsi9M6ZLJFlLc6/ZYIVL3NBgY7PQRCz8NnKasiNo82w9SM
   O3pev6kQ4bgwHJtWf2Oiv0vIngb5ot32hbM/ELHUf/WC/QLml9jL0u1R3
   w==;
X-CSE-ConnectionGUID: OhaaLz5LQ6CP5DPm7Of1Dw==
X-CSE-MsgGUID: td89ZDniSfOxlft4g+CJsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5944483"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5944483"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:20:16 -0800
X-CSE-ConnectionGUID: /vBephatRma+SdSm96G6FQ==
X-CSE-MsgGUID: k11pbPPaSeC8xQFvVRARhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15920117"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:20:15 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 09:20:14 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 09:20:14 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.43) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 09:20:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h4UvU/BN5YgU/gYCHPuByNghl+NrGgLCvTfoqfsw6ESPtuw920nABYtkFZb8QZLldjzgeMfypKAwoLbKcgyB3t2pba+3sPhspTJsl2VZhEhIkXAIIgHIUsgg1xE3FHJ26pLK0RtOx6CvFo9qgcMZ9JlnlhrWFUjCTshgHL06WfhJ3wVBaFZhr1sVmIaFRgFOEluWQ+v2liQVxAYXfknsbXqJUob6+0k2d0TIMkG0PBRYIAipTy5zGAsVjn+e46xr4CQOQI3n5BwDZf5TSAm2U7PzMNkmzO3cboOyBiouizSE+GltGxfqB6FpfKvwyguQ5lauO1VZA+RkozWenmpWrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0+guW+kuT1g+OAGeOrm9qg9CqgqYQoTkAYWzoSBMEsM=;
 b=PdpCdfG0bjMR2cLX1ELdeXoj2vLUd9YfTkUUmPB0+ouFMb2Ebce8RZaqbNtDYFY9IWmUPMRnh9ffaCNWFCig/RiTBa+zfZWN4IsxgTZldjYhnRnmiRfQkXpS3qQ5y8kuOtbCkzpd6bNG79hiFGqYMsLTA4yZs4v+W2sLira9MNnXlrNkyBhkr6EfRsk0x4sa4tWFkMunui+rHPa7DnOVn28INvr5cxBKiD/UlbrQabOEYLSwnZ+WsxHa1DDpnQoUrGonEMYbrQe2DJXPhoHjy5deVtQFQ7A+/j6hSfbET4A+TXiQzbRrmM5PNJYu5nGDbY7zPHgduEPn+kvy7TE41w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by SJ0PR11MB5920.namprd11.prod.outlook.com (2603:10b6:a03:42e::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Fri, 11 Dec
 2026 17:20:11 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 17:20:11 +0000
Message-ID: <e04d4108-7d97-47b5-ad27-ca3758c6f178@intel.com>
Date: Fri, 11 Dec 2026 09:20:07 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 00/24] Allow AET to use PMT as loadable module
To: Borislav Petkov <bp@alien8.de>
CC: Tony Luck <tony.luck@intel.com>, Fenghua Yu <fenghuay@nvidia.com>, "Maciej
 Wieczor-Retman" <maciej.wieczor-retman@intel.com>, Peter Newman
	<peternewman@google.com>, James Morse <james.morse@arm.com>, Babu Moger
	<babu.moger@amd.com>, Drew Fustini <dfustini@baylibre.com>, Dave Martin
	<Dave.Martin@arm.com>, Chen Yu <yu.c.chen@intel.com>, David E Box
	<david.e.box@intel.com>, <x86@kernel.org>, Christoph Hellwig
	<hch@infradead.org>, <linux-kernel@vger.kernel.org>,
	<patches@lists.linux.dev>
References: <20261019205031.16977-1-tony.luck@intel.com>
 <20261211022127.GHaxteJ3_4F0yF6jeW@fat_crate.local>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <20261211022127.GHaxteJ3_4F0yF6jeW@fat_crate.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0076.namprd04.prod.outlook.com
 (2603:10b6:303:6b::21) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|SJ0PR11MB5920:EE_
X-MS-Office365-Filtering-Correlation-Id: c566c3f1-66ba-4c87-8f57-08df57ab022c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|7416014|366016|23010399003|22082099003|18002099003|10067099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: Nw3yiuCK3b6GBTa3GgBShDZe0HQ8OyhscsBJgGQ8MGG83mORA6N+S1ISAj8yXA5k2Q432AgwCnhYd6mHUfxAXiBntH8+66DFGJ9tU8D9+6D5V37yx8xv6WaB0oEIV2Ne2/3HvnRHBHHNv3Ki2kCjOpqOOlMGWzBQs7MioelkpMTeXr6DRuS7YcOwCVrBUmi5o/2f1JjhwXPtpP1HVEwS9UCm1EE0YBRF6sw6tJYogcQMtcMYLgnQfiUzyH/FUPMcIi6BLpga9YFflo7Lax8Gy90XG0/iav4nf2788k/3Y299TpnjfmxHh6Ftgu/5FEVXpDvyndah5dVFwxBqzJgbdGTVPTaGaXiZuidOdKxPY5DG/4VEFsgrsOKxeynYFRiNmAt2Ga1971DmRr5ghhOY0GruZGCriaL+VLu9KcgaZnvmqiwYO/V1u56CXLUu8scXMJBWhv/DZkg9/JdYpj5zOmwK/Q3wmCrtFh/fO7uKXe7XeVIrJdrPF/zoyXWtxKQLKRJ9JnvutBi2AyC27kdiiGfxqniG3WjsHRe+Xg8IWNKddvfSMS6TT8HW8XH1odYHFovBjDjBfWz1Zt7ht5r399lpge4PvwfO2QEpCS+sJMeA1C0KsYjoNnJIjRSvc46Sa4ynNG71N6DgzXxGRE4TSU4Qw7qver5+NP2A2V211RI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y0t3NjMxQkRJM1BwaSs1dGdFYlVYQ29RS09WajlzNjFZcUtMNXJjZkppWEQ5?=
 =?utf-8?B?VStxeU1xNEVJR3VtU2tzTzlDOHFQbEwzK1VDQ1NCNGdnenZWQXRVNXpYNk1l?=
 =?utf-8?B?bEttOTEwUld0aVhRdjRCdllzWGNQR3pFaHF4elFrWXJqZk5UT3dMZ3NhVGpo?=
 =?utf-8?B?NDNyQ3VLZlJHbmpIampGRUF5bUxEMmpoQlpHNHdnZXQ0K3huMk1zUXJKQzF4?=
 =?utf-8?B?Um43ckoxem0wTGFsSUxjN3lFenFkQkJIblFRVjZYbi92L0YwaHE4S3M3Tkx5?=
 =?utf-8?B?MTJjQmc3amI4UEFmdGFLdmgvVmNCUnV0QkRlc25nNFdtKzQ5eEkvWHRIaWxR?=
 =?utf-8?B?STlKZDJ2dHp3cExpT0NpK0EvNFhkSG5QdURXNXlRaWhoTXgzeCtrNnZ4aUhK?=
 =?utf-8?B?TUF5K1FIWUIrQ1JHZGlXSFpaSkNORGRWTGFsL0pxcnhWNklBSEZkVjR5MGc0?=
 =?utf-8?B?RCtUY0R4SEFERUROTFoxcXlueDRDYkFpMDFqQU1EYlFxWndCejVqdUNHR1FG?=
 =?utf-8?B?ZiswRlhoUmRHMVQvV1g1WHZ4cWk5TC9NWi8xRG9JUHlGck5OdXk5WVlyeXR1?=
 =?utf-8?B?MTRsd2lnbVdERmxwNS9uZGUvelY1M2l4YkVJRk1CME9JV2tHMDhVVVJIOVVr?=
 =?utf-8?B?ekYzQ1Y3RnFQcjNqbm84VS9Yd3MrUmh0MU5hVm1ia3BwU3hGVGZOMmxIQ0s5?=
 =?utf-8?B?Q0pXeDRQNXVjbnk4SU1JS2hUYW94ck5xTTdwVVpyVm1kamJxd015WFk1YkpO?=
 =?utf-8?B?b3JNZ0UvQUsvQnovb283Sys1My9CWXdXbDVHWkc1UzNHWUJjQ0diTUJ1Tngx?=
 =?utf-8?B?R1E4cm1qWjhyQkZrL3AzWXFXRHU3aDRPMUFJOGM3YTRmenlYZWpDNzEzYjNq?=
 =?utf-8?B?KzVDcC84SGhzWmIxL1dZMy9zcmxCVlZUWE1TRWdPeUZGR1d1S0JhMFlYdzFD?=
 =?utf-8?B?UC92cVREQUt5b1F3dEFZc1IwK1pVby8wbHplQUREUGcwYnlpV3N3RjkyKytp?=
 =?utf-8?B?eWRQY09MS1pTUjRvNnBMLzhiTmlGMHNyQ1VXRk43OU9aWTlqT1dwU3ZDVC9m?=
 =?utf-8?B?MnpVajRKQnhYbXdrYXNzWDFaK3Y3bDhsK0toNGxaWkZ0ZmJ5S0VTV204ejlY?=
 =?utf-8?B?SUt4eExTcnd1aG1ha0g3OHhITStMd3U0RDRUNms5YVdFK2NDbVlKMnk5Wkl5?=
 =?utf-8?B?bmlOczNkTmJsSmV3a0J2d3Vpb0ovaVF1c3JnNzVDMjhqSmpsZUpKY0QrWkVt?=
 =?utf-8?B?K0p5MFlKZzE4V01FZmFDbWUyelU5clFkRUtNdjJSL052SC84OVlZOU9QWkYy?=
 =?utf-8?B?VjllQUZ1Y1JxcW9aT25JdVlDNGp1OVM5MVpxMmw5dmEvdU9QaVhRajFpU3ht?=
 =?utf-8?B?T1B3bDlQN2c3N29Qc1dTTE9mZEFNUno3OTVOZ2QzckU5NXVkYVpvYUxwOUFS?=
 =?utf-8?B?b2dVNGx0eThhZGNMeTlNTDFzL1hkT2l1OHUyaHhnU1Y1enZqQXU5a0g0WmZY?=
 =?utf-8?B?S0VnaFQzd1Z0V3FpL3dnT0VKY283MTJoTS9jSUtpWldPQVlCekxWUk1LK2Rq?=
 =?utf-8?B?eVk4M2N4dzZxYjFRU3JTQmJHUUMxeXZtdUVJOEpnTEdDZ3lac2F6aUpXTU1j?=
 =?utf-8?B?aUt0eWRQaWQ2R1FLQ3lNemVxd1F5N0ZVU3ljOWJSYjgvWnZxYys5UUpEOWhN?=
 =?utf-8?B?bHRhWWRkbVErRVVSekxtZ3FTNzE5clBqRk9Jd1l1MHhuOUU0cDEwUFpRQWEr?=
 =?utf-8?B?cVg0U1VMYkVDLzJXQWhxV09NdmQ1UkhQN2RyaG1aMkxwdERkRW5CN0xuc2NE?=
 =?utf-8?B?TGJjekFCWjQ0OGgycjA1UTVkeXF6SE81RzV5NnY5bStXeDdYY2lTZEJNZ2Iy?=
 =?utf-8?B?VTdqOFBqUkNyNE9DNHMxVUtRM3dKSmlKYStVN3ZoSm1XSVA2NTJzZmozZi90?=
 =?utf-8?B?WjRpN3ZFcSt1NDExNUpUL1AwcEFWc0IzdTZBZHlWV3dPUG1kQlhlNmlleEhZ?=
 =?utf-8?B?SHhpRjZuWERDd0gwSjEwSitOUkc4ZjlFakxKUkZ5ZDRJeTdVZEk5angzODlI?=
 =?utf-8?B?YzVRZ0E0Zng1dWwrRExKallkeUJEaXhyaHgwcjFqRG1sOUFiRUFaTVFRVWhy?=
 =?utf-8?B?ckZCVkRhWVB3elUweGFZU2EwaE0wdFZCRWZYT0haNTIxMHlRczdFQ1JqT2xR?=
 =?utf-8?B?bHRUQllzVEZOcFdGRTBUYVNwYVR0b3RYYjhLMmdRcmxvK1ZqU08wdWNLOGdY?=
 =?utf-8?B?SSs1VmxUNndobnRwc0crNFBIN01zWCs2c3EvbjBFYXVWdGpscGdzOWdPYWlx?=
 =?utf-8?B?U2c3U2hrUi9hZzRiWm8vUVlrY2RGNWRzRWpucG51SGRxazlWcy9lUmtVOFFD?=
 =?utf-8?Q?tD9cqSAo4ov9b9ic=3D?=
X-Exchange-RoutingPolicyChecked: fJFZ/PqtaF5CP2ufAVkKYptHwTrWWff08V73jguOG1KdHDWQnV7lr1BNwW0e5I1ebhi54kCFTEE3qOauXDTuBLVshfLbFQKuxrMh2X+hPwx62f2y6sCq1xUqAXaHkyF4QFkFV/E/84gsv4MS6aS3VOaJmTEZ318Nt9NRAk7Dv2opyd6F+0bVm0nJuCqjC9MHI/nGoEqjJMsZMNxOAUGaPJqCElB2GacdzsLysCmJ/xEdYk7uzTmAaES6Kf/EBGztgyRlFHB4+bR6DzZqPhCL2oTkm03k0wZMHlWIKNlQnYiQaa/BAbkDK9WVwjCrEK2Bx0kz9YPKrbLW25NJYWdeQQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: c566c3f1-66ba-4c87-8f57-08df57ab022c
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:20:10.9733
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D1CwJEDNRSoDUf8NRo+pmqKD7LPl5YTF/1qbJGJORu4rfj69KoRiYuihU7ZqptoafWH38pgj0IUxnJPtG014TLCcpYISnyk6rQb/F2ckSSw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5920
X-OriginatorOrg: intel.com

Hi Boris,

On 12/10/26 6:21 PM, Borislav Petkov wrote:
> anything against me taking the first 5 now?

No. The functional changes look fine to me. I added some feedback on the
non-functional parts with conditional tags.  

> We are cleaning and restructuring the whole X86_FEATURE_ handling in tip and
> those 5 do help with the cleanup so if you think they're ready, I'd like to
> pick them up now for 7.5 so that I can cross off that area off my list.
Thank you very much. Taking the first 5 for 7.5 is fine with me.

Reinette
