Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795893508;
	b=AHZ29/kShtIqDPuDh+JCzAA7cavLKYU4hkaUqOyQxw8HMZY6rnQengLbXd4bRCMSmcZz
	 l+bE2B+50JOOWntjhNxmNL2baSsKADQeYvIKva1qtJQ75zBylClIx5unGyr/+fIB15j5L
	 DGpTm+IO21kwprQ0rnCUXZH0xzvLh6A3p667h0Z4OvnvnOGSDeAZ68aCu3S5sw+h1yItE
	 ZzBDAZA76FgVVPJqGQtD7DsycHgMvDcDP0ynbKEnx96d/4uf/S3QFASWtMtjXa+Nj4ifD
	 FNwj/CxezZDCso4lgfjMzDw5qbw+fhHZR1okqdyHQ18sb5tAD/cezYkjcJiIGnoRYtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893508;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis;
	bh=VnAklO3Jh7SCkeZbQTnu3M2BMquFz2YSYru4xIHrfNw=;
	b=wPVsweHm/CshbhzWRuSCvjneePgp/gEgHzl89jxqIwo7QN/3kX05M+IWazMgc/T9Q2k9
	 1ElUR/DUAwiaGb6lpTSS9+mhRruLMTufn6vi3URDYsSeUPpvA+QGiv7nyiXQ43fJzWLtj
	 68/VHTSYj2hI3BhFJU9jTrXEPSR+QzV1iBeCqj/krqkDO7ZLokZItp9fB2LdUZ9nbIszw
	 XwwJXPLRxWiNsE9lSjXs7sd0hoRNGD/+q3ocND6VcInc0Mee0yJCkmdHYl/WeD2zLHaV4
	 NuFF8QmwxIVXj/T0ysgWs9q7l7nJHHsWlqsg0Kld6W511xUApWpw1QKt4vWH/+F4cHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=SD8mFRgQ;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=kOF6y9pv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4286606A31C
	for <patches@lists.linux.dev>; Sat, 28 Nov 2026 19:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4286606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=SD8mFRgQ;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=kOF6y9pv
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASJ8MwF4091249;
	Sat, 28 Nov 2026 19:18:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=VnAklO3Jh7SCkeZbQTnu3M2BMquFz2YSYru4xIHrfNw=; b=
	SD8mFRgQ4ZmrGF2LPZ+Y+i+RCKG0JOIETtZK1R8k0lmjE49mHfd+aDjwLnZ9FYT4
	equIDtHTRMIQTPeKZz2XjDtJE3Ysv75YBo9KHP5K3ZlHCC0M9fqxxo5avSEJ91JP
	eKlAZf5N4C4SoQNKbZPQ6raqhjpnCDZ5LFl3+7WHTQ3RAaoa3F7w9Q6F0Wab4pF1
	HLNRtFB7sKcs74Kf7DLQgD9LTTniGXd+cup1mwraUnXeoDSfPnGytjSDWhHWmYSi
	bO3eM4IWrvNZio1LPvnLhTaaeTzFObwjyktpKaWp6vzFfQzXrmXFz5nvVHixIS8A
	e7sTRgMaeZ1AjDkoxUvmRA==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7nv8rcfk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 28 Nov 2026 19:18:20 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASJAQ5a2374707;
	Sat, 28 Nov 2026 19:18:19 GMT
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010048.outbound.protection.outlook.com [52.101.85.48])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4j7x85ekyb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 28 Nov 2026 19:18:19 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SZUOD+/VRzhWr+osIVAgZwmDAXzSCEt+JVGfTytWo120rcC6EHj+bgQUgTgipO4JrYVUqnu1CwxqL2i9rLHz8HIFUZ9mzJhm9OjlIlqK1XnXkuXy7dWuV+RrwiC1o9ArhU5ISvdZKF8ckJS2oR7PrN2bpK7eVdtYVGHEvfAQ+MBAznXZFV/R9irG6N1ubuMNHRwLeM8ZxzIVoER0fJ751n94G24SH5Ai6cA+YXl6T/JGgILZHxnXtcpBMXjVLqWy1htNCLCekK49dCIGH385/YsVaqifBNzdFTRstdOjT05F5kdyefuJRfPVyV8Aitl5Ia19dLjlGGCd5whZzntHeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VnAklO3Jh7SCkeZbQTnu3M2BMquFz2YSYru4xIHrfNw=;
 b=aqEruFyNyEAlz7V8EMa9BEZOjMzxYUwwyrhPalY1roSCyKP6pivmyXYCUaHYXEbtyu7yQk6i6HW5D28sOb1vop6t/pFdapmJhFlL03aESD3cCuX+AhybmjAo1+xzjcEDvYrZ5gzLSkjcA7V7eMeJnSy7OY7L4PEiT8EELIfvud91T2c66x980K7r53cZrYPa1mrYW4r0hKm6JcMWOuXgj8hEYWto2gEFC41rOUTwUaBe7k7dfqQESNgHSI2ndvcODjABme6XFhvGxTl4BOgxQzsUXxDdPKaeHjXiD7DdFoan6Y1Z0YkpBrDzIF7EfghjpnOfkkCTAEcU08rZRhBzhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VnAklO3Jh7SCkeZbQTnu3M2BMquFz2YSYru4xIHrfNw=;
 b=kOF6y9pv77U+aP6ot7iz3NmCzV0+CvGAVonyadVJbrlhb8UiYF45LluhQu4keAZB+APlNU+ogowHY64xfidFv4vRWWUH74CLm1cEuR0LmdZAlJW2pMF5hH6fT9eE2DGtSgTSaGJ+OtnMdGmaHFpQJ+KbClj8dK7q99ta4h7aE2I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by BLAPR10MB5155.namprd10.prod.outlook.com (2603:10b6:208:320::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Sat, 28 Nov
 2026 19:18:17 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0662.004; Sat, 28 Nov 2026
 19:18:16 +0000
Message-ID: <07fc48dc-70fa-43bf-8d03-305fe587bf3d@oracle.com>
Date: Sun, 29 Nov 2026 00:48:10 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5.15 074/319] vhost-scsi: reject delayed virtqueue setup
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
        Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, Linfeng Sun <linfeng.sun.dev@gmail.com>,
        "Michael S. Tsirkin" <mst@redhat.com>
References: <20261126144006.732901931@linuxfoundation.org>
 <20261126144008.410759074@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261126144008.410759074@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DO3P289CA0023.QATP289.PROD.OUTLOOK.COM
 (2603:1096:790:1e::17) To SJ0PR10MB5834.namprd10.prod.outlook.com
 (2603:10b6:a03:3ee::16)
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
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|BLAPR10MB5155:EE_
X-MS-Office365-Filtering-Correlation-Id: f269d9a3-4f23-4e55-f49c-08df4d845ae1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|56012099006|5023799004|10067099003|261021123027099003|261026121527099003|261021121427099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003|6133799003|4143699003;
X-Microsoft-Antispam-Message-Info:
	GodNQaSXkBrGTYvzeIsxAG2ImjChngo9VY86lWFYdA0nyIxRopxi9d/8TKTNh5nmjGdga16sAykWamHGSyYeWLO03mhQMzSZvkDEQT0Pq+e3ET5PE4tAmD6MBaeEt15XtpMcKMONRvHYId57/35oYu3JxjkPyX2l1b/lX4By3tIE715pyhzQ/ako3RqNEDdOPqG37zIX9QYv2+MwlmY5uiDLS6ltlPAkE7sq3FQO1Y6DZWwbpOXdnkYS4QAZXKNfpLaoBPTlxUEiLJTFMLTzfsf8x/7jiLQiMYCnEJuf+OLXU0zRhsxr3ccMQ8aVXuKtSew5VI1WxObJRpKDjoabxtKkoKf52UmzTqHoJFhWxO1UY8VdYfrMW000pz8lWYkYjva3IeTFS8wktcwllxz7l9aHNh0qH7q1O8dvPwyMrk6OIm4ChKLjqaQASIbYeECBQ26pY63wtD+Ek+sW0e/JH8QZD4DPwOHvHXW4hPIDRAS9ZmVaYRFe5LiVlfJQPUhHm6Oj0rP76NuSyrJGgkbkz+spFNvvWUUqmiQkK0KzI5flTlcCbv4FnuJ4DGICUMbXVctrpG+hZfVJJlXrTqLEqejQsCwBiiisQzIJWNuwTigx8dtpGdG8iK16AQzRgmj3IQe1Daq0wHXWbso4BJ8d//ffbiWpQRm1LpEVmm6coyY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(56012099006)(5023799004)(10067099003)(261021123027099003)(261026121527099003)(261021121427099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(6133799003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R1hvRDE2ZWZEMjYvNjhwVXIwNlJvOENXVkEwR2c3UGlDU2pzUWJLRm1QUzV3?=
 =?utf-8?B?bngxQVJ6RVR3RmYxYStzekRxc1h6K3FHYktsSkNRd2JIbzh1bDcrVXJJNjlK?=
 =?utf-8?B?UnorOFVSbnZyVVMwTFkzVUg4K1FpUVNVR0VJUkM0amU4TG1xSnVxREF0dUVt?=
 =?utf-8?B?aDcwaUh6clg0Yzl4TzNIRTR3Nks4QVZRZDUvL2hpcHpIVk4zTHp5RE5sOVU3?=
 =?utf-8?B?UjRKZUJpa1l6bHZvK29DY2FnREFISVE1RiswcVJrUFU3L0ErT3JCMlVxenlt?=
 =?utf-8?B?NytNL0JZSEI4YUJMcjVDLytsc01Oc3k1MHJRN0E3NzJMM3NrQy9hNk1EYU1U?=
 =?utf-8?B?RDN1MTdlQXRzT1h6d2gzM0pVcnNqN3pqUktEL3lvQUJ3ZDF5RGE0MkZocCsw?=
 =?utf-8?B?R0gzQ3lkeE5wSFVGbjhrSHJQRXQ3QVRnVXlaY1BXZXF0VkhYMm4vR0lKR3NS?=
 =?utf-8?B?dFFVRTcwMWNuY1JvTlNyRE4yd2lGa3RpV2RQTitnUzJkVlg0MWdEa1FiaUZp?=
 =?utf-8?B?Zm1QQms1eGZFeEtTMGNwWlpHbUlxeE1WTlZuTjFZb2VIOG1kNmZXMktxd3FX?=
 =?utf-8?B?TWZaV3BpZjNPOEFtTnpEWXd1WjZDT1lJek1LQlpOYlA3QjRjOHhMSUx3WHZ5?=
 =?utf-8?B?SnlTcng4cXpmWGlGeXc2Q2h4M290VWhLV2k2K1EyVFhsWktMamRpY2NyKzNK?=
 =?utf-8?B?VEhJQ0VQN0l5S0xBK1pYbnJDa3ZORERvTEdhZmYweUM2ZjFYWTQxZ0tHVUda?=
 =?utf-8?B?bndvTm1YTnE3VVdaaDRyTEZEV05JRVNVcFY4KzFGTXBXbEZkeTFWd0lpODAv?=
 =?utf-8?B?ZFpINS91K094THBNWEdKb1pDblpwck5HeFZ6dTUySEFQNkxaVlBIdFA1UzlS?=
 =?utf-8?B?eFIvY0NKeTZLMHZxUWgwMXlJRFJNRmdKWlJXKzUvcFRpcFY2N0ZlTHFkWmJp?=
 =?utf-8?B?cDNWZjIvZDJsSHBlSWh2a0E3cFgrTG9ac3hFOWZIbkU5VlEvMlZuYlJnd1p3?=
 =?utf-8?B?YU9nM0RYY0FyV1pIQkpxblVsTU8wa2MwOFByS2tGcjJabTQ0bzA0NWs4Q1Uy?=
 =?utf-8?B?cTZkd2VBTmxhRllTc3dYemdTaXNjZjlONUk0VHZGTU9rV2VheGlCSHNleFNj?=
 =?utf-8?B?QWpYZGY3QnluNVNYY2huUFpCVEtOamhZQ2kremMwM09qak5TQjUraEhmQ2dv?=
 =?utf-8?B?TFR0ZHZ5bDlSTW9pV3NVRVArcGhsQmVBaUZXWXZwUFNodGhGMnpRbW9HbGd4?=
 =?utf-8?B?ajIzaVN2Nitzc2ZyYlJraGpKQzZwRnF1Nm43ZWhZWUl3c3hRenRLNExXcW9v?=
 =?utf-8?B?T2ViTmNpWFRBMjF1eFl6bmNWMTVSTm8xU3JIUmV0YUpsZHI3OC9BUkZoaHF1?=
 =?utf-8?B?cmw2MXloWUpObmtFRHpDMEN2Q3FrT3hhbjFnbjNFSk1OVnBMcDk4Z2FXV2hq?=
 =?utf-8?B?ZDQxcVlLR3VBcFJVUVdEQjVOaWZJYUhFMWhvejBNTkVDOHNydVN3U1R3Q2lk?=
 =?utf-8?B?Um9vYWtBWm9MSjZSM2doaytBRzVYaXdONVRVR09VMGgyY280YnVUbnhDYW9z?=
 =?utf-8?B?V3RDdk9PbFlGNkpGblVRLytjeWpHY2V1QU81R1NYMHk2eDFrS0NTVUo4TjFI?=
 =?utf-8?B?Q2s5eUcxbTVJTW5tdzVib3FyMWVEUWVwc3NtbUFub1hoamNhMEVnUWVIbmJ6?=
 =?utf-8?B?V0o4MzlOR1BnZW9UNWRBMFBaMjZzRG5qSHVlK3BJZWhxVDJQVkw5dU9uZit1?=
 =?utf-8?B?QXFWbDN3SS85UTk3bzY0bjh1T1E4RVJVL3ltVm1TbFdIM0FOODQ3SUV1d1Rr?=
 =?utf-8?B?UzZJeURrbnhyb1l6U2s4dm5rNFZkUHhLM3FLVWFyeTM2bEl6bGhvUDlaZjZB?=
 =?utf-8?B?YzZESXlLbitRVXIrRWs1VzRpVFZEczNjVktqcFRYQWJVOEFVd29qbkFzRTUv?=
 =?utf-8?B?bm1QRVh6YUlQS0o2SW9sOTNlc25DLzN5dU4rckMwVEcwWHZiMWRQY0dpQkhi?=
 =?utf-8?B?UXJDUDRhWXVwZzBtdEhzMXdLTzFSRTJiREdFa2pFeHl4aDJUeDNpblVoZnd6?=
 =?utf-8?B?Q2IxV1EwWU1yelltUXBVa01RcWpZK1hhVVNYSzF4NXFBOURtTXRxSzV6dG1X?=
 =?utf-8?B?aUxMa04yNmNpcW5LVFh2Y1ZtbVloa3VqVHJ0d2Q0azZLeHJNN2Z4bWJDdTM3?=
 =?utf-8?B?ajl1OHRyRnFQbm0rMzhVQklOL0l6dzNzamEwRm1wWmx5eTl0ZkdLSGVzNzg0?=
 =?utf-8?B?dHFUZ01wdGQ1czB0bUY5b3EvWnhzMGlFaGpkNnhpTFpwU00vaEdlc3hVZjZE?=
 =?utf-8?B?SUpPVzRoaWVoRXU1dm1IWEZOU0ZYcU1kdVFmK3g2M2p1MzQzQmRtK0liVWFN?=
 =?utf-8?Q?sh1+ATnymyRCwE5YAq2xbm20PI15QyulMiTdy?=
X-Exchange-RoutingPolicyChecked:
	QQkatwe/jhRNGi7NpqztPAGWOmAl3MGpyS4VTvhIV7OJcwZTsY4v3dU/hY0H16dISbTTWan0CFrni0I+l6FuH/hRE0bd3kQvLDOBBz4UYu2j92y5cEUDhjGtTGnLhuN/9YqzVwUXqEHnsSKGQN0Tn+s/PvKz1KrsE5UlyM9VDqklC0KT4QL0gUmmBUEzZvMdg+Tyg0qtwcWOIt/WPa7DRcqYLVYbYRq51oNUe5wVfwGcQtWOOaNipNQ7O2ncmu+eEIGJYq+kVUkkiGetytOz8eKGeuD72seKeCry2GX5QhxPdZghs3SErG++OP6aKcHNR0v9YiW5N/v4o22PKqLYrw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	CYlKSWW6daBJd+pLNmQ5Q9O/pc/MrbaBs0P/adK5nB0ycCOwPGDkCPkYz7EXLmUpvDpW3SAvEVcZ7Vwtk+2U9vdR9mpTsf+hK7iouY/76GRRTTEqGGlbIC8HxKk+1salCWJYTqBtH0uoaSLPWGo85hUQj4ddqSyI4QISn9USj7N/ARCGQm14n7BfvND6UKwQHsG8zdKn9UzP55ypynBRKWCfpiLkWk3/LL7JbgWOKGHxkNvBKRARkjC1DKj2RL4sJtX799smAoSWJmT7sghvLwxFV0FFRqqfhzmJoyVh1F2zQj0NzczWAUSTcoFNlRMzHdcxOlbXjNIrYtURqH8f/FopGrydpW2m3gUFFtkluFNJVdaiRXr10xFZvDwArKMaxV5v+I3zeSh0Qt51vGUHnYCbCYKjHZLb9dB/MK/0hRGaFun0VXRxKRHpO6mGa0MpM+jYAE3Llax302r2ZEea2VUmv98bOpOFmAwIFNqTl/sEMv98SqB5ghgPjXZow1UnfHZjhBcS4XGGdZKNCRScnu1yU8hx5DMGT4FydzawB9F4TAFdZIf9vFve0GokMQHlBLedgQw4xYJaA4r18N8ZWXIkfuyrcG9NwtNJZRNR+jo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f269d9a3-4f23-4e55-f49c-08df4d845ae1
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 19:18:16.7382
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mwDuiiEYl3+OBvc7tDHxv6bfp3Mw99Yb5hjrFEsD1GPhHS1vix1MYKeHNtLBoV1Qslaagcj45JwFE1dehYxzT+vOlAbYT1Hyo6GTTrHOBxLwFE/ELpjWttmMxycc+APJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB5155
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-28_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 bulkscore=0 malwarescore=0 lowpriorityscore=0 mlxscore=0 phishscore=0
 suspectscore=0 mlxlogscore=999 spamscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611280076
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA3NiBTYWx0ZWRfX0wFc6APv8Bw6
 B+Wd4MKirEUQ7mXDzyAHpho1aIKynBlf7OPX4TsHNgbI2+/l+WoniKYEPwHnaX9boER42Oqj5Hn
 vUYCthmc74yzy0nEuVd1KAtv3yjjI02cG2nXAHZHnwzoXYmuyQRN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA3NiBTYWx0ZWRfX7pSEDeupq9DY
 cyCs2bxDH9blZA+QSOV9iQqw4g4dxQEBBJQHOl8tQDnavwnq+uG0gFLg8cPfS2kTehKWL/t4eao
 Dn6ASwoGI1z7axqKagruoQ2eBNam3bQIWxmwt79cKYZGdVio9DppIj1tcP7nOU/oU+h2dbOtU3d
 y1+nnvQ3sFTIfHeZK+wb7AeRuopEU2Iaw8HlGiBt/UnMb5gF7OuxTccVnI/xV/ctxeisVvJBnZK
 zz+75ICXl3Mev6nZs25yevTyYnin3lXpP5D7t+Z51R6cjpSm/b/yhJ0v47bNs9LiUa30X33Xkvf
 dZ042VHlA+nc/WywmBgF4pEdxNmeyF5X/6WpAtaUHiL6vpuyBevAalLZHq8ap4cUoKBKWF0QWlP
 C2Xb7A6DQBIkElfuUp7H1b6PwRYU7jArkidyfXBhJAXMXWwdvOkqKjFNhwZAkL85JiHW0NZ/Q2V
 c0giCeAm07oJYverFdw==
X-Proofpoint-GUID: IXsQ9LeZku-QbYEgddZlzhHcVWlhFjhQ
X-Proofpoint-ORIG-GUID: IXsQ9LeZku-QbYEgddZlzhHcVWlhFjhQ
X-Authority-Analysis: v=2.4 cv=eo9KXYpX c=1 sm=1 tr=0 ts=6b0b28fc cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x0eKOSpe3m1H3M0S9YoZ:22 a=pGLkceISAAAA:8
 a=20KFwNOVAAAA:8 a=VwQbUJbxAAAA:8 a=SJKgHJiQW9PkgXbnZtsA:9 a=QEXdDO2ut3YA:10

Hi Greg/Sasha,

On 26/11/26 8:07 pm, Greg Kroah-Hartman wrote:
> 5.15-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Linfeng Sun <linfeng.sun.dev@gmail.com>
> 
> [ Upstream commit a543346b96a174fcee6812ac2764acc8dc993358 ]
> 
> vhost_scsi_set_endpoint() allocates command pools only for I/O
> virtqueues that are already set up, but publishes the backend for every
> virtqueue. Userspace can complete a skipped queue after attaching the
> endpoint, then kick it with scsi_tags uninitialized and trigger the
> alloc_hint warning in sbitmap_get().
> 
> Delayed virtqueue setup is not supported. Leave skipped I/O virtqueues
> inactive and reject changes to the vring size or addresses while an
> endpoint is attached. Userspace must clear the endpoint before changing
> the vring configuration.
> 
> I found this bug myself, though the patch was written with AI assistance.
> 
> Fixes: 25b98b64e284 ("vhost scsi: alloc cmds per vq instead of session")
> Assisted-by: OpenAI-Codex:GPT-5.6
> Signed-off-by: Linfeng Sun <linfeng.sun.dev@gmail.com>
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> Message-ID: <20261010-fix-warning-in-sbitmap_get-v3-1-33de562d1359@gmail.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>   drivers/vhost/scsi.c | 15 ++++++++++++---
>   1 file changed, 12 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
> index f0e259399db9f..fc60b10542689 100644
> --- a/drivers/vhost/scsi.c
> +++ b/drivers/vhost/scsi.c
> @@ -1631,6 +1631,9 @@ vhost_scsi_set_endpoint(struct vhost_scsi *vs,
>   
>   		for (i = 0; i < VHOST_SCSI_MAX_VQ; i++) {
>   			vq = &vs->vqs[i].vq;
> +			if (i >= VHOST_SCSI_VQ_IO && !vs->vqs[i].scsi_cmds)
> +				continue;
> +
>   			mutex_lock(&vq->mutex);
>   			vhost_vq_set_backend(vq, vs_tpg);
>   			vhost_vq_init_access(vq);
> @@ -1910,10 +1913,16 @@ vhost_scsi_ioctl(struct file *f,
>   	default:
>   		mutex_lock(&vs->dev.mutex);
>   		r = vhost_dev_ioctl(&vs->dev, ioctl, argp);
> -		if (r == -ENOIOCTLCMD)
> -			r = vhost_vring_ioctl(&vs->dev, ioctl, argp);
> -		else
> +		if (r == -ENOIOCTLCMD) {
> +			if (vs->vs_tpg &&
> +			    (ioctl == VHOST_SET_VRING_NUM ||
> +			     ioctl == VHOST_SET_VRING_ADDR))
> +				r = -EBUSY;
> +			else
> +				r = vhost_vring_ioctl(&vs->dev, ioctl, argp);
> +		} else {
>   			vhost_scsi_flush(vs);
> +		}


I ran an AI-assisted backport review and verified a new
ring-configuration failure after unsuccessful endpoint attachment in
5.15.227-rc2, 677773fe31b6.

drivers/vhost/scsi.c, downstream 677773fe31b6 no-match path:

     } else {
             ret = -EEXIST;
     }
     /* ... */
     vhost_scsi_flush(vs);
     kfree(vs->vs_tpg);
     vs->vs_tpg = vs_tpg;
     goto out;

The newly added ioctl guard then rejects ring configuration:

     if (vs->vs_tpg &&
         (ioctl == VHOST_SET_VRING_NUM ||
          ioctl == VHOST_SET_VRING_ADDR))
             r = -EBUSY;
     else
             r = vhost_vring_ioctl(&vs->dev, ioctl, argp);

Upstream a543346b96a1 exits without publishing the array:

     } else {
             ret = -ENODEV;
             goto free_tpg;
     }
     /* ... */
     free_tpg:
             kfree(vs_tpg);
     out:
             mutex_unlock(&vs->dev.mutex);

A first attachment to a nonexistent target leaves an empty non-NULL
vs_tpg despite returning an error. This patch now returns EBUSY until 
that state is cleared.

Upstream already has 5dd639a1646e ("vhost-scsi: Fix handling of multiple
calls to vhost_scsi_set_endpoint"), which keeps the first failed
attachment from publishing the pointer.

We might need to take the prerequisite before this backport ?

thanks,
Harshit


>   		mutex_unlock(&vs->dev.mutex);
>   		return r;
>   	}

