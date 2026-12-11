Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009348;
	b=WxkAFMUxP1bSsDs7fFSFs1mjSqX69Yxw3mTDtTuCVm9wndRp06gv3VLdEBuA9QQaJPxj
	 yq1DHMNTttXSERNF4SFo4faNMA7pxM8uSG1ObPWXWY/kaCI3Z+EBjvVT0sjrxtrCNDmAu
	 zmiqOvG2gXw33cBoDInwLq0otuSzKRhlWCZCyQyjHgQmgnZNjRSR5812mqTkVt969kB5v
	 v80+dRf2dObDcV0yWJ9F/CD/hOf+4TN2XTvaAzkMZlL1Y2f9SJG9uUZVgrOM8fEY7+m42
	 K14qElPqbQ15VLWtdpqSWQPWNm98+5E0xmjFNAA39GyPsffQku7iO0lkAgwo7OcTLEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009348;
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
	bh=HiIQUVxABlAwEkHrz3SVUQZgwgRJbqMffbN9Q6IjcrM=;
	b=ijdfgoKYxIm1lI2vf8PyTvafv/fNl/NgskoUxZgEnDc7u8c3oCUI07xjIU3Xl0dnUmvx
	 P4EVFsjxTXYOoOES6bNNRyALUu7v21C9mCfwyGYdLeVXIwRUPdd6zwAbCFPFBUZVNn8wB
	 5dnZI+GxAGdA98QtJl91o2G843lo/WXAlk0u4WpiXREmhnTtTc9Upg5AuYf+2kwNT8mRv
	 bSNhj8/FxqGV/3ZVbczUBz0cN8j8xck7aWSM3ZPTxCrby19qy0X4W8IsjaAxS/70elLIa
	 Fxhush+WdC6+rXw18LXX0ssZa2bRPyWUx0L59atxbJJJFccq+U+2z8uGKFQFaV+qcrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FM6KNoJa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0284606A680
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 17:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0284606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FM6KNoJa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797009348; x=1828545348;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=HiIQUVxABlAwEkHrz3SVUQZgwgRJbqMffbN9Q6IjcrM=;
  b=FM6KNoJavEo+Zv494ABVWHN+kFourPHqSwy3yih1MDlss2tGwecqJXAI
   rW5He+tW+5ERkwsavJ1Z3TFwxQyvf2YNTZWlpN3cxP3ynVzj2BANqScCV
   lohrkGB8fNSlBG9HkWk6kAd/AGxRk2sTp6jZ3A64iIdA0kkPCjRKmP/Ke
   mQejqOfr3jSYljqut48QDGOrHTU6pg+C+MprLM6TrQcIKqo0xb45PeX67
   C+3r0m/mKKj+JyoT7OE4lgfHfjNB+W6NleO+MQol5HFV1F++mdgTlwBfE
   3Kp6Rdp+kH8HT6oyDPOEvEY5p2MCFbYHskXVOZYT4yuNW1dXN/zsxn9Ie
   Q==;
X-CSE-ConnectionGUID: D3QU4OWyTeC5A5zNeYn1Uw==
X-CSE-MsgGUID: oIJ83L0JQx+w0ZfMU65p9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5911656"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5911656"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:15:47 -0800
X-CSE-ConnectionGUID: FMOLLxm3Tvude5qks+fEsg==
X-CSE-MsgGUID: O3oK1jEMT5Cu9jv3vOmw/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16088566"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:15:47 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 09:15:46 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 09:15:46 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.55) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 09:15:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lk/Rtr6hXLvydnDZMSO2eCZf34te3ys09pJQZJ8OItv/7Y3bQcWSILz7gSK4Aj/IO8ZRNF2secutk9vU9hq2Ki5BV7iKIQ1SK8tOuXaLY/y9/7HS1oM46Ky39/qH5sJbsEo+6uemtFrGYqPjhYLHefjyklMRfVx7mC28FRLfpCJJWP7YUC1ZZeHYBBxH0aUKgtYmY+/eacbzHfH/LwxirO4SpNAtJz6MfukrPVACZX+izjfdQEtbAesbeFx1YxXvKawy9emTchYjvMJJnrqgfEp32aNGvJQfjVP06kJpuONDasXkssCE9LutWznCRUDOJBRKuR/DizBciW5t5xKNAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HiIQUVxABlAwEkHrz3SVUQZgwgRJbqMffbN9Q6IjcrM=;
 b=mPix5Hyb/sKQnl2yFDNX/8vF94O9s30+0GHnEmFFb2SMrI21cOJrQgxvMhP1w0kb8hvuhBRpJa+xUrNSRJh1QMFIzhHeCHKtj/IHIVrWEGrxHQZnfPDG/57c7xjYsEt5lUilQbE5yE3tdZdRiZaeAaRwLaPggFprIbvS02gsidmWYARJ4zN2uMlFvcWfuPpoe+9V/p++qBqTXY8pytEx3mBJKVVtpcGKHFuKyZzaD6KIu1u/CdyTfWE/IPkiIJI5gRj5IjJqFZtECbmFNWOdATLAEL1lnmwg9oQaqKHSsmw86+DaYdywcSgUx6oDXOdxof1mYWm/f9XPjO0vAZjjvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by SJ0PR11MB5920.namprd11.prod.outlook.com (2603:10b6:a03:42e::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Fri, 11 Dec
 2026 17:15:40 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 17:15:40 +0000
Message-ID: <a8d3b62d-bc7e-449e-9b42-455ef1865d51@intel.com>
Date: Fri, 11 Dec 2026 09:15:37 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 05/24] x86/resctrl: Delete resctrl_cpu_detect()
To: Tony Luck <tony.luck@intel.com>, Fenghua Yu <fenghuay@nvidia.com>, "Maciej
 Wieczor-Retman" <maciej.wieczor-retman@intel.com>, Peter Newman
	<peternewman@google.com>, James Morse <james.morse@arm.com>, Babu Moger
	<babu.moger@amd.com>, Drew Fustini <dfustini@baylibre.com>, Dave Martin
	<Dave.Martin@arm.com>, Chen Yu <yu.c.chen@intel.com>, David E Box
	<david.e.box@intel.com>, <x86@kernel.org>
CC: Christoph Hellwig <hch@infradead.org>, <linux-kernel@vger.kernel.org>,
	<patches@lists.linux.dev>, "Borislav Petkov (AMD)" <bp@alien8.de>
References: <20261019205031.16977-1-tony.luck@intel.com>
 <20261019205031.16977-6-tony.luck@intel.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <20261019205031.16977-6-tony.luck@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0064.namprd04.prod.outlook.com
 (2603:10b6:303:6b::9) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: f4124374-1f51-42b3-6cfb-08df57aa6167
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|56012099006|4143699003|5023799004|3023799007|921020|18002099003|22082099003|260925022911599003|10067099003|260925021311599003|261026121527099003|261021123027099003|261022105027099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: Zec+fVhaLvqBMeYB3ILRBLHT3dPZo8Izp07OCkNNj73rTwsaz92ExlUlDMv1u31yExUQyPstTRH5n1ombbpmGtgfTJR5OVT7U33fKzaTvNIEZTVho+HMJlnhSTwcyD0V9iVFQc6HzMclsubMB0TC+FPpA74HTzQa4UsrpYhNjKMDzZvipB1C5UcnQTT0dbVh3QPZ5zPudEXmbguIDm1u4GBtVm7a3Bp5XvFGxKYHGtqxL1t1uVEzL/p2EZI3Zl54x/AYAjtdFeXuYd8wVrG/WyyyNCfPnKTZXjeYJP+BolUKfwGZelLp21IMA2u8SdV9VdVlkTp6Jq/5ZWVIAs+0eBPxkhXNMM2GI5GOOeYzxjT8bqs96n77d7zDc8xyQvpY3JNz7j4qkrRm5sweoUqzgwmHnyUXTGT8GuitV6Tns58Q8TNu4ws8CHM1vmyUPyzSfbexQtIMXrZW8O69A+Rv8Rml+1kow+GNvXJIGaekkn3G1/SXBCOr0whr0vl4Kzg9nWdSvBgvE06FPuzXeP7lrxn+Fs1tgaRcFtTZMdItLJFem5LmXOaI9zVJHjZFdnlf32ElbmJPfzxBDo0WLns8gILf87qJ8oZ+abCykWJ9fHrDTm9hmleMBRFJaK1c8GqAuIH0UTLeUm9dA4uWuOeoiXOfgAOci6DPjJZ3K0qWCDs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(56012099006)(4143699003)(5023799004)(3023799007)(921020)(18002099003)(22082099003)(260925022911599003)(10067099003)(260925021311599003)(261026121527099003)(261021123027099003)(261022105027099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RHduaFVqblhvWEdmVDgvZFlmRVhOSGhqSmVWZ3Q4bjJwUXN0TUltaklNQVhW?=
 =?utf-8?B?dGh6RUtiZG1tYnAwSVJORFpLY3Z0eTNyWk9zQk1KNmNlaG8zUW9iN2drY213?=
 =?utf-8?B?c3FDWUV0RjBabStCTWU5QzB6WE02a3c5cVI0VnRvVXJPU291NEsvN0xJWjVS?=
 =?utf-8?B?MzdJMVlkV2cxTEwzR2FhMnNkMDdkT0lxbWxMY3dxcldQNVpRSENGS1VHQUsz?=
 =?utf-8?B?cFFuTjNudlQvOFdXSFV6WjM0ZWdzM0ZDYVZNMU9KU2tUUVpqNWR2bUI3SjlL?=
 =?utf-8?B?Y3JtY1VTdnJVVEhpR1BGNWtIU2NjMFZ4NDV1TnQ2SnJUV0E0eWJsYmo1RWlU?=
 =?utf-8?B?MFlTZnFSV1owWG5RQTNxTVRaa0ZTdzhUT3lpMVJIQ1ZkYytrUEpLNkJsRFRr?=
 =?utf-8?B?RkFpU2s5TW5aYklFY3kvZVBDVWhaaG1XWXQ3VlgwSUpRT01NVlNoa3ZpQ280?=
 =?utf-8?B?VitESzBwZHpmNFNkeXBlY1FqeDI0U25EZk43K1c0b3JoVlVuL2xqbDFkZGJL?=
 =?utf-8?B?QlVWWUNtcWIvT2NubGY3WTB4UU43UmFHdlFuNHhiRS9ucCtyOUMwNzJzaGpi?=
 =?utf-8?B?MmJQZW5pQ05SclcxK201TGkrMUFQazd5SXREM0s0RDdMZEJrNGx3dkhmdmRv?=
 =?utf-8?B?SVVPQmROdlZwWUpTRDdOYUdLNUJySjV5UzlCaXlucVdLU29SejNiN2N3MWcz?=
 =?utf-8?B?Qk9BSHY5cUxtcHcxVG5wdFMzdndtV1RSY1I2RHJoSTIvV1orTmcvWVF1YVBh?=
 =?utf-8?B?V21GYXhkNDVvek5EbytKNWR5dnk4ekdINXg2dXhsVHZMSWtGWGtyNmxrQklT?=
 =?utf-8?B?S3pWcmp4b25vOWQ4N3hsTVA0R1hBZmhORHg5YTBlUEpNYnErQmh1RUc5RzVv?=
 =?utf-8?B?Z3h2WG83c3VhdW8vWVRIQVJiNlNTRS8yK0dwMXROK3l5czJPbHZRQVZLUHdz?=
 =?utf-8?B?SzNtakZIQS9hK1ZzSE9tR2VuYzl6Q1NQVFhVb09aY242SHJNbTkyYnZJRGtL?=
 =?utf-8?B?U251NzZ3aTg0MTlrbFc0YmoxN0M0ZHJWWmZvcEltUC94Wm1xdjZ1aWs1dS9l?=
 =?utf-8?B?eU1IcFlmUEEyTjhIdkpBWEZJbUxEVFJyZ0NXOUdSMW5zTVBvVUFsenhIK00y?=
 =?utf-8?B?UFlEQkdiekpQK202QnJjZkVSZnpQaHJ0TmQ1WWJjNTdINzZqd0RIQmJhUSty?=
 =?utf-8?B?ZDhBWXlkRndTTFYybWpnSWZtYzRJWStnTmRLaFhBb1l4UndPVUhaVkE2YlZw?=
 =?utf-8?B?aURsY3RjYk55U0p0d3RYRWIwb1c2ZkxoSUcrbkVJRG1CSi9Ea05adzZsOWcv?=
 =?utf-8?B?ZVNtNUpRUW52SnZHc3kzWGNYVkVFT0VNaTdLMkFucmZaZWhnOG1ZWHZhb2NG?=
 =?utf-8?B?YXg3V1M4NjBmQVMrR0cvVkJnL3dtMTBVMXpWSFdhZmpXeGNmcXpEb0NnanJp?=
 =?utf-8?B?RWNlSi91cHJneFVsQVBxSkszRnZFVWgyY3IwaW43RnRvWlVtaC9QSk9seEpp?=
 =?utf-8?B?MWt3czNJYWt6cVZ6cW5oOElZZ1JaRkRSMjJmUDRqdTBwVFZ0WUhOVkJTdzda?=
 =?utf-8?B?VUNlNjBFTHRDb3pCQzdISHRjb1hnb1B3c05SL1V0ZkV1TVBhbW8vVzRwbWN2?=
 =?utf-8?B?bEI3UnVaRVRmbmhRam83TDB3ek1OTE1pQjZhc25tVVBjcVdCOXo1Uk5VWThw?=
 =?utf-8?B?aXVpQlRyR21EOXBYRVpKOUFmd0ZSK0Z2c2Y0V0dxZ1k2MUppNlNPUmU5Wk0r?=
 =?utf-8?B?V01nYlNkSzN2Sk8vdnZVTnBpNWNwdkdMZzdqUWV0Y21LRGQvVmpLWFRwL0Mv?=
 =?utf-8?B?Rm1wblF0Vm5ESm9TcnlmRzllcE80Y3lGWUlyamlyTkd4K3Z6QVVzRW1odFpX?=
 =?utf-8?B?M2Y0bzFUaGxpbFE4Z1dwWnFiZXJ0ZjZHejNwcXlkTUgyVFFkc0xKUlR0aDVR?=
 =?utf-8?B?L2ttRk9yZTRJeHFoc0JSdGtEVjFFYWczSzJiSy9vdXJWVlZUdktybzBpM2o2?=
 =?utf-8?B?ZUhPV0JJOUg5ZTU0R0Q2bExEOXFjTkluQm9JVmlMemJyNjI3VHh3dHRZTUps?=
 =?utf-8?B?dEhxQ1dOSnh0eGwwdE50MnZnVHhLRk14eHZDaGZSY0w5UGQ3cVkzaGVqMlNn?=
 =?utf-8?B?dS83dUFxQnBHS0M0ZkZDM0s2VCtraXFmci80bHJqN3g3ejBpeGthZjlrbUda?=
 =?utf-8?B?ZGpvcjhpeldWa0tKUzdqcW9CKzkzcmwwMDZsYURaQXIxUms2NEsrcy9TdXBP?=
 =?utf-8?B?dEhDZGZhbTNPdFFuNlpDM2RMNHp0d1VaUmZxR2hkcnFXZ0tDZXcvaHV2WHMy?=
 =?utf-8?B?VmNmSDROa3M5b1d6bjd3Y056NlZFNnRWeXVMRjlSdzNOUEdNT3dwVjBmRmlP?=
 =?utf-8?Q?Y0Q8XV+t8VdicLpQ=3D?=
X-Exchange-RoutingPolicyChecked: FKxXHHttylU/MvXb0dZGY956hjeS9+nN2AWTm9KGH4bn6Pi2LcvMntixJpK/FxhI6R/uDRh9deONyNMppWGzkPGPYB35KUgoLXLRrrMxqtjk1Cb8en8qZWjFZG7c0bo16qJKYnXDDdPRc8GQPtzIsSStRHcT48IknDaUsovfTZ9gyJeZNXEJ7NVgWXXI1AAUX+ry89ZOVj5/gbh6+l2dHoZaW4s15HqYMy1BLC86Bsy/jqkLQ16xGhH0jJQZ2Pg07w+UCHP9wDezOVB2OKfNLFp8k2QVKzrF7Dt2zeX1TM9ZKNpgVdhRGgl5inHnRK7JtQf7+wrRl6/TEh83goSq4g==
X-MS-Exchange-CrossTenant-Network-Message-Id: f4124374-1f51-42b3-6cfb-08df57aa6167
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:15:40.2017
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V9wYUdi9mZanpsXs4PwkH0hO845HeMN+gMr/xMVMT4c0VkSsRXqHvaiZNa4xLIr5FRQEsj8NbOw2p9Pwn4Qqh8kUmzsPUZKxQD6nv4NXYVQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5920
X-OriginatorOrg: intel.com

Hi Tony,

On 10/19/26 1:50 PM, Tony Luck wrote:
> resctrl now enumerates its monitoring properties itself, leaving the resctrl
> fields in cpuinfo_x86 without any consumers. These resctrl specific fields
> are populated from the vendor CPU identification paths.
> 
> This unnecessarily placing resctrl details in generic x86 CPU setup.

This sentence has no verb. Perhaps "This unnecessarily places ..."? Or
fold it back into the previous sentence: "... populated from the vendor
CPU identification paths, unnecessarily placing resctrl details in
generic x86 CPU setup." as I suggested in v12
https://lore.kernel.org/lkml/df261239-7197-4abf-b203-1a81b345e7ab@intel.com/
 
> Delete the unused fields together with the code that populates them, removing
> resctrl from early CPU identification.
> 
> Signed-off-by: Tony Luck <tony.luck@intel.com>
> Acked-by: Borislav Petkov (AMD) <bp@alien8.de>
> ---
| Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>

Reinette
