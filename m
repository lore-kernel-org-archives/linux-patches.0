Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795887641;
	b=kmL2HnqGQJNuji0KDYczayDQ52ucPFQWH1P3FIQQ5xPPJqOum23w08kcw+Jna2/poJH9
	 yf1gGlqkx5EALgs2Pzu4BlZZ9cHwmXTG2273hju72ufHjRwSHKdNgPX9kDrdTzFtMbiVK
	 dzeY4ve3v5z5SL6sH8C0voGP+ezX2xpS0TsL6ol8cxvk2A/3Ts/ctIvBlAvvwbpLuXNhG
	 ccitqK2K0c4i1WgY42AhZ0SjcHjts9SxpeJeU+5QK1wiQ+CjzlmuJKVWFmQXrTfgrVj+q
	 nEnoEbLqz54UuT+zb2ELj4gO5lk01CccZzZ/MNjPFO4JF+1kjqxGpLM7aXjjagcH7GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795887641;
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info;
	bh=+DEXCc/XoFrVazmxttbCp8DoWwsjZBIwSTNW0EKbuC4=;
	b=yilAMglBKedDscE4oyuJ2Y5/rI6ki/sPqUrFaR6ggae2VPLKsDC9bWn2fgyQQO9GSSYT
	 rF87+Tvrpy+LqsrItHWnC1wAh3yigFc/u8Z6pPN0dEFQLZawxIaHbEjwk44nH2LoE+h0L
	 7DnCiZQTiQkLCVxlAT8txghuJbZEchaEGH0sD/dVa634NjyZ28Vzr7uubqjLc+xq+AaVx
	 Pu1w3fARENq9/1C2Z7oRPUzojM1ghZVUs4+bKeWMMEDUfRNKvKJ7GjifbqC1vY/zsqTtO
	 hhj+SXprn1wWlFcGZcrJxbRKEMfk0lGoKe1/2lAmmmg5sWbxdL8rFOofuehe/fM3DuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=4TBLy3jf;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=cItBS1V3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3283A606A31C;
	Sat, 28 Nov 2026 17:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3283A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=4TBLy3jf;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=cItBS1V3
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASFdhZ82353355;
	Sat, 28 Nov 2026 17:40:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=+DEXCc/XoFrVazmxttbCp8DoWwsjZBIwSTNW0EKbuC4=; b=
	4TBLy3jfnxYDlNrr76BrZNmwu8WLBEEyBw61YGxUtrTYXD2PUNn9rDMQq0RlcHsS
	+7zr3Z0m6T4WQfL3Gn9JZmokED2Nli7foORmW3H09siG11+vbY/NgOKxExsHyvgc
	QObBSzDYiISqjn4GW1SFZ0zvOIQ1wYzn+kNgQ/qsbAYk8pmUOBOgY7r38Ah7SNwr
	Ld/X02YIymNG/ZPL8YfUWLk9QsckercHmqNLL2812B1UAHMjEyUoe5eYMvlmFlt+
	WUzF7mnS86qbxkyrTZ8CFvDRacinG3Pel4dKEXfVXQ5SR8a6zhtB3uHyOUGyd4sC
	558Ao4xF3kFBtV/sJKjnCA==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7pjrga6m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 28 Nov 2026 17:40:32 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASBbZIN1638538;
	Sat, 28 Nov 2026 17:40:31 GMT
Received: from dm5pr21cu001.outbound.protection.outlook.com (mail-centralusazon11011034.outbound.protection.outlook.com [52.101.62.34])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4j7x85dcmc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 28 Nov 2026 17:40:31 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gqsAm/AoitG8Ke1a3+Pj/1MK/QJrVR8TUfkQn4lF34wLZrP53wKgA7rJmEDTDk2lly2Lcsa/8aH1q7dRGGztK11YVQFJqY7CtsUcvdIStjWMQnt4qkc/IV2M2im8J2qZ7N/RyFlW/7P/idyicaTcbLUx6HbMgd0X4sk8hG6P197y12KePxoGlRj2IHMX5diRpLPvVKhFcmWsFLhH2KIUmPzorbXoNHKm0mUGGZ62HNIb+uUqOUteONuMhylrCAe2cCQw80yZRLnq9alPJOGb6eLznvj/wbWWNeEn5EyRdj9ys2RMqXg9U4EKrTxOQXOi+vEVX1ZQDBj8Nc/Dzs+W3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+DEXCc/XoFrVazmxttbCp8DoWwsjZBIwSTNW0EKbuC4=;
 b=dVCq9mojhwc1g2IcWV33iPpaMPintCOY6lUOTbtXwmbInoelxw0Ar4VQx3vuT/N5YnCq/TyzRYdIpBuN7NuVmOO5m3KFEFdC5kkyETKWpxZ9VFoTvw0mTpTSJXxjbYikPdhBOtC1tW/fBNeAvICVU6FhTtzjlhFBdA8XHQbY5VZv6jfJg22W9NooQbQoEzvbXlLY8GHPUpQtiHT4jZLCZu7Trkrwj1HykkSzWlDFn6xe1h2VuMdH3MMeJTknsMQkW4CKUIH7DCFq7fJPGdHCcBmu1THyrBamVUeqL+JkgZdAIrF0Sz4TZ0Um87EVmkSmF7gL8F7jhvxcZuWW7DXs3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+DEXCc/XoFrVazmxttbCp8DoWwsjZBIwSTNW0EKbuC4=;
 b=cItBS1V3lweWtsv/mgm+ZwYhdX8YovItHwgfRlVgnhKK6EROqb48bD1/CZ0RXh0KaACUENWXq2T58g/cefuN7OjhiA8PFDDEsMraTqtdiuxwiX2LI3ScW5IUxU6JRCci0GVcZxesKmuu1jMqMhQHiL6383j56P1uZiJ36ntrkJ4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by CH2PR10MB4230.namprd10.prod.outlook.com (2603:10b6:610:a5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sat, 28 Nov
 2026 17:40:28 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0662.004; Sat, 28 Nov 2026
 17:40:27 +0000
Message-ID: <27473f99-4847-4ba3-ace8-f3c74682ad7c@oracle.com>
Date: Sat, 28 Nov 2026 23:10:19 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 813/816] net: stmmac: restore NET_IP_ALIGN in the RX
 DMA offset
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
        Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, Daniel Baldin <DBaldin@dspace.de>,
        Pascal Kneuper <PKneuper@dspace.de>, Jakub Kicinski <kuba@kernel.org>
References: <20261125143849.205329330@linuxfoundation.org>
 <20261125143907.989717262@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261125143907.989717262@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DO3P289CA0014.QATP289.PROD.OUTLOOK.COM
 (2603:1096:790:1f::7) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|CH2PR10MB4230:EE_
X-MS-Office365-Filtering-Correlation-Id: 34c681ea-6284-48ee-7a2e-08df4d76b083
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261021135927099003|261022105027099003|261022075727099003|261009223027099003|22082099003|18002099003|5023799004|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	Py4cgxJT9JCxk1XGKEV7k16gmm0185ZmZyJjv4YiHm21d2oNm9gJt5SIz3kf/xipHVqunAqeuC5v51tDJn6xoWfdfUFcKLYl21G4cAHz04D6kIEpb6M4s4zrXXnTpaEKz525P/VabrTXAXY2aQYwBgfDLP1gEscYB7nMJ8Lb4q8hTFlODLlp3ziHvqKkxf5LCByp1CiizkXYLFi+SCv9bxhj435z6gPvr7WPWfjoYqWAjT5b5aQvqT6bLrETkR37dBCUWam8ATKhaFzpCP2lhpIkSV96d8RFvsOXnDoz/QPveTJDkW1VM4Fk8SScVwNaU7g0OG5D/puvsh+RuCvY7cRl9psE05N1WJtV7oID9BvY+UA0tLDbY9NSYKBSn2SC9Btk1keCSI51zlLniNbAllC5rGqa5jlLAdJ9rrXNFQYXMg+mFY9UjvTqAO1imGjd2OR7QYcqfB9/8KFL0QTqZaAckW9wsdfjpPlcN6LyXGx0QgwalzSMTMOY8WvBZTvfmrNYCBm5zq22hQ3REDq1LfibdhlLqRQZhUEwCvOOLeOdM8DTgd6Ni2WNaJ8YwE5K8I7tmaAZolPDwGd3oe1BMff2Kgse1vJkguiW2uZKRZcOSuVCLBeOhCn65iavbzO0
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261022105027099003)(261022075727099003)(261009223027099003)(22082099003)(18002099003)(5023799004)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YkMxM1JpNE5OdzMvcWdSK1pJWjlJaTBqUnFhWjYxT3JlQ24wN0ZYd2dPZTRF?=
 =?utf-8?B?TWdPeEJkZVpLcTVuQUpaeEpxVkp6V2twZjA5RCtuN0J1WDZxYWJxSnM5U3JX?=
 =?utf-8?B?VFhra1dDelB1bGN5UVJsdzZVbGRncEtJT2djbmhEd0p4VWpzWUo0RHEzOVJR?=
 =?utf-8?B?bmJKTVovLzRJY0tLT1BOTjEzNHEwdXd1d29mNlVIeUFXQm9NV3lieU8xcFpM?=
 =?utf-8?B?eUlyaDNiZnc0ZkxRandZMEdLQnk4N3pXaStGdTJpZjlLMlVGc0YwNWVPM3k5?=
 =?utf-8?B?ZmtjcitCZ2NjZVhlN25WcURZb1FJSXJmMGlqaWlkOHlJV3MrL05UcnNVNGZh?=
 =?utf-8?B?c1I3VDFtQnJ1bnJRU09RS29EYzIrTFkxSmk2NTV0SFlIcnlhanl6K2JJNE9r?=
 =?utf-8?B?dW1KVjRlVkp3SXNuWGszMTV2M281MTlobVJGcEhqOEh5Q3BESnBzWUxvblQ0?=
 =?utf-8?B?YmJMdDVSVnB2QU1iQm1oUkowZnMwcWZaRlZNNFpnRVJaY3FERjlLd0JZMTN6?=
 =?utf-8?B?bkwxT1YrWmcvSWJhZ3l5a1IyK2h1UEx6aVVsOVhHenRBdW53d1RjeUxGTDZm?=
 =?utf-8?B?QnFWNWJTbkxkbHlmYkl6YkhFSys1cU94TzVCVytNZmVlUzNZMzNCbHBsZUgx?=
 =?utf-8?B?QnJUbzhxZUlkRW1FVzZHVUNQaXdFcmcycVJlM3EzSjZoWEdZYThBaFdlMkc0?=
 =?utf-8?B?cWNWUm0vMm9wN2poS1owOHJCdzc5MzJ6K0tPcXQ2UVNvUTM2WThaQ2FBWnUr?=
 =?utf-8?B?YnFWR1phWWR5aEJaZVp2NVFiMHBFQjhxcUtkMWZDMmJqbCtadXVvQkVKMGF6?=
 =?utf-8?B?SVNtcUk2T2tYYnRqU0t5NEdsT1gyaUd2anBWNGtZYWc3SHozWUtHa0hpeCs5?=
 =?utf-8?B?dXZsbHphSTZZZHo1YklxcW9IL1JFRFIrNEJHUnVWYWlsVytnR3NBdGdkQ2Vq?=
 =?utf-8?B?UVIrUHFvN2JCWlhwSGtyRjhUck8vN1hITWlPaFdDclk0Z09XZkZyOCsydG0w?=
 =?utf-8?B?TFNYVFJ5QXJKMU5rRGFOUWpyQWs3VXNaSldjakJlTVZYNFRjODZBWXhEVW41?=
 =?utf-8?B?SGl1WnJuNzBmV0t3MlQ5TmN3clN1VmVLNXNsWTVXMHN6RHhnaWtQaDM1UFlt?=
 =?utf-8?B?bHRuVEtmUk5Mbk0vTnNFSDd6YjUxYUcxOWVFZ2ppcitJb20wZXJCS2N1UnpO?=
 =?utf-8?B?NjV4MkdnNENCOXAybHhGeVhYVHhmNlluUUlwQ2FnNGJ5T1I3NmUzUHJpQXo4?=
 =?utf-8?B?Q3l6K1lzK2lrOGhxRzRwMG53Z2NlalltWkJXSkQzNHI0dVdaVmUxb3B3b3cr?=
 =?utf-8?B?ekRlSk5uMTdlT2tJY3E4ZDRKSEZtSnIwZHJqVmx4RUhpeVcrZHc4dEQrMjVn?=
 =?utf-8?B?YUViVXRMcmYyVkw0UnVsL2F3aU1BQTBaTHNXNzVxWnhRMDFvQ3JBMFFVZ01B?=
 =?utf-8?B?cmcyb00reXg1Y3owWnNLQXhSTVNBYStKZ2lGTHhocDNIV3JrSllnUEsxOXJM?=
 =?utf-8?B?YWdMS1gvRzBCdkQ3VkJlWU1FZGYxeFdSMVE0cm9TakpDT1JPN2dVMytkNnlV?=
 =?utf-8?B?ZDRqU3c1THhtNzlLYmN0VDNKcFo1MEpheGtZSGFGSCs4YzBDYXpWajdVSDBs?=
 =?utf-8?B?MmkySmhKWlVHSHBQeVhlNnlZTTM5b2lqNGl6eW05VCt6TFRpS2lmN3VUZ1dt?=
 =?utf-8?B?ZEMyRlR4aXdDZHJ2YzhkOGlFOUxjbi9JV3dzK29RSXIrRmpBaUsrU0U4bUw0?=
 =?utf-8?B?OEFoaXJyQ1JIRk9kcDlhQXBMYnlQcjVwc1U2Z3hzTjVTS1BkZ0FXY1VPNkx0?=
 =?utf-8?B?VzN4S0QydFduRGFnaFZxd2R4N21pZnhiTVNFcTdmZ3ZvTnJ4MmVCRHpMRUMw?=
 =?utf-8?B?SENjdFc0T2pFSGlsd2gvN2VEVnRobDhMYXVaNnFKSlJ0ZFlLOEZnVTJFWUxV?=
 =?utf-8?B?QkdTVjlQbTU5aDBOemtuZDRmQVpncEdEY2tGbzc1c3YxWXhEZjJIbVUybXha?=
 =?utf-8?B?REt4YUs1eFd3Ui9kcGRLOXpBQUt0dVkremxGSWdMN1BKOEN1L3AxVG1PTkFw?=
 =?utf-8?B?UWIwemRENjFWYWF0b24wUWI4aytVUCtwRWlWVjE3cWkyTTNESG9sME1lamRz?=
 =?utf-8?B?MUZMd2V5SDBrOTcwNDV6amQ5K3drbXJlZmxwVTBXSHlJTFhPUDZvTDV6eUJT?=
 =?utf-8?B?OEc2WGppYmpldDJhTVpGZUdJb2U3SlByWHFvNnd0ZzM3dW1oZ29sOXNmd1ZR?=
 =?utf-8?B?RnBBWjE2V01Kekk0RHUvdndaYnNqK24ycmI4SWFwYy95T0NHc25yRWEvdEhJ?=
 =?utf-8?B?ZzA1b3pCUlF0SC9PWU5HbWQxdHhFVlZhTFk3NU5DTUhJZnFic2Mwbkp3VnBN?=
 =?utf-8?Q?ApiP4zUgJKwyfA6m7t5MC1mBpSEhwjI9yUyar?=
X-Exchange-RoutingPolicyChecked:
	d4gcZuEJOyj+GWyXQ+NfKe5yj8QvlUna8vWsIrCq8jfiJpxJk5TUojIj+RQ1IDQrc+WGr7i5P3bPapcGkw3EYkpyC1yizVIX/1+77Era6wVz4DWbuBgy6j1As7IVcHQXTJqjZpAK5XAxlc0aE25AbeLGEkNozinT+eylkMm9Oww3wr0VYg+oHeS29PxGzH3JUlNJLME6iNW64rVVVKiZ4Z24nJ74zvYq1dKsR6uF4FWgg6Ak8GXiZWeeoY8uco/bT2mwxbUtNARNGPKjoKo8ntzwv1qqMnh3D5TR3LmpGuXrz2lw+faOmMDtdOwGLUS8AfvXvl/sx6/hqfL23xPTIQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	e3e2xiwxWV+QDwOGLNU900WDuu+FaLGZ5SsizSKh+3xxL5E2eCeF5yTJatAZifAg27cwwOv1BTUmsG2DIxXfz/f+OjvcdpQsvgVwpaX4Iq2w9XuPEN4CUOdwjmJf0u1/wiSDL+PWkDdqxz8Nurxg5BkK/g+yxQxy+vn01pHqDhN/ISnv2tD4W+kHaKqeQau90l3MEVW6a0KAa1OUJCCEwwId11UIyHuVkzHH82ZePt6B/X/9FoeYrNnH6nS1leZG/w7V9bu6SETn/acAH9MTvyQbIOiqlKRsUK1bs7YaD+O7hLVtGputIIzZvsriPU/F13ittHbT3OUL2MPc5SN043YOd+QdmmqXt55r+1DXPmtanUMJEEgFNoguOzgd1ru4Y5YpIKpSb8sFalGdPuYXR7A2Sfsycj2EWuIvvvsPpjEmqwzFLn98/03pvVkW43OuUbvMpl5Xr/A0/LPCqIGYgZv4peuu1eICFIuGtZ7E3lRzklMdZF5724CM1jShcbE3nQCQfBtfDO96KdqCCblhp8erOZEASkW+oVG2dmZJ0pwrfjbP/SjrzpkVNunLnIezvUhJOanYFgcOVowkqbnBev+dX2K8Wd4qh2DPRGjLLwE=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34c681ea-6284-48ee-7a2e-08df4d76b083
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 17:40:27.6694
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q2NOeZgc8ApqXMRGqO0ZOn477Q6rV5ph9S8/LJYOm7dv2A/6kBHZDj6DV7Efnk+bzBVENSgznkLRXancJCfHH1O4VrLG1MHqhuLPNd9PU4nymwWIfe/4d0CtyeFSpX73
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR10MB4230
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-28_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 bulkscore=0 malwarescore=0 lowpriorityscore=0 mlxscore=0 phishscore=0
 suspectscore=0 mlxlogscore=999 spamscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611280070
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA3MCBTYWx0ZWRfXxGjLJMUFnZC/
 k6pCiv6GbKU0wS2X+sWip94uOMsjgoipTrqgnzSZN2/jLa6d/w7Xe5AIQgMpw/6zbLgnaTxFVSP
 RB1ClMRl3sCOiGPf87J8RCDI49hnEVQmY5UjR7IGnxi5oZ6LvawTEB9kv/CSS8UvgXKfG8hnYvb
 YVEuQ5hNbkDNZQphhTObjyhOzlJ9IXoGpApoYUUdBDyISpNrNJlNPtKnhFqf486rtW6L8oA+otT
 Y7OTuWmWobwzuH9Ka5bj341tHAViN2ksEQ72iiGb628mlxc/eO0OSdLVElAap11gyXJDKk6fZpE
 hB2G/SHrpLSl5uTQhGrCZEKgser08T4kBmn4ik3u4WVd85MQsTrznwvJv+yTbj6gKGS40Ba894W
 JOIIwWPMhfEOcUiiY//A2G02ba/nWlVVj0jpHXUuP1RM7LPss8Ps8lnhZoQVVK5ThWHxP0vIMGl
 vyXsTzMGNNlyfY/xRxA==
X-Authority-Analysis: v=2.4 cv=F8/C5ahN c=1 sm=1 tr=0 ts=6b0b1210 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=3I1J8UUJPc9JN9BFgKH3:22 a=bC-a23v3AAAA:8
 a=VwQbUJbxAAAA:8 a=ag1SF4gXAAAA:8 a=kPMu_SnBWvenkqE_XUMA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-ORIG-GUID: zFj_VwpFBwJSmgs0FyW8RdJf66a6cvLF
X-Proofpoint-GUID: zFj_VwpFBwJSmgs0FyW8RdJf66a6cvLF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA3MCBTYWx0ZWRfX1kDv8NwOoyUc
 CxHO+9kqFxoPmK03Vxg3lpp57ueLauqOEUpLChZKwfi1/eaYWWCtwVL42f4/zv0TiLMpYTGATGq
 kfMR1PyheAmB1rYzRvL7LGsN3b3JfMzsx5I0p9EYoYRfwueeoeYl

Hi Greg/Sasha,

On 25/11/26 8:09 pm, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Pascal Kneuper <PKneuper@dspace.de>
> 
> commit 23680bf5f8c69c923546b84a8e6c401bef8b88fe upstream.
> 
> Since the RX path was converted to zero-copy, the page pool page is handed
> to the stack directly as the skb head, and the offset the DMA engine writes
> at is what determines the alignment of the packet headers.
> 
> Before the conversion the payload was copied into an skb obtained from
> napi_alloc_skb(), which reserves NET_SKB_PAD + NET_IP_ALIGN. The
> conversion moved the headroom into stmmac_rx_offset() but did not carry
> over NET_IP_ALIGN, so on architectures where NET_IP_ALIGN is 2 the IP
> header now lands misaligned:
> 
>    64 (NET_SKB_PAD) + 14 (ethernet) + 20 (IP) = 98
> 
> Same for the XDP branch:
> 
>    256 (XDP_PACKET_HEADROOM) + 14 (ethernet) + 20 (IP) = 290
> 
> On ARM32 this is fatal, because ldm and ldrd trap on unaligned addresses
> even when CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS is set.
> 
> Any received echo request panics the machine, e.g:
> 
>    Unhandled fault: alignment exception (0x001) at 0x81873062
>    Internal error: : 1 [#1] SMP ARM
>    Hardware name: Altera SOCFPGA Arria10
>    PC is at icmp_echo+0x38/0xa8
>    LR is at icmp_rcv+0x22c/0x370
>    Call trace:
>     icmp_echo from icmp_rcv+0x22c/0x370
>     icmp_rcv from ip_protocol_deliver_rcu+0x2c/0x224
>     ip_protocol_deliver_rcu from ip_local_deliver+0xc8/0x1a0
>     ip_local_deliver from ip_sublist_rcv_finish+0x3c/0x50
>     ip_sublist_rcv_finish from ip_list_rcv_finish+0x110/0x118
>     ip_list_rcv_finish from ip_list_rcv+0xc8/0xdc
>     ip_list_rcv from __netif_receive_skb_list_core+0x170/0x1c0
>     ...
>     napi_complete_done from stmmac_napi_poll_rx+0xcb0/0x1030
>    Code: e24dd068 e59020a0 e28dc010 e0822001 (e8920003)
>    Kernel panic - not syncing: Fatal exception in interrupt
> 
> The faulting instruction is the ldm of *icmp_hdr(skb) in icmp_echo().
> 
> Fix by adding NET_IP_ALIGN back to the RX offset, which restores the
> alignment the stack used to get.
> 
> Note that commit a955318fe67e ("stmmac: align RX buffers") made a similar
> change in 2021 and was reverted by commit 12d125b4574b ("stmmac: Revert
> "stmmac: align RX buffers"") because it caused packet corruption. That
> patch raised the offset from 0 without adjusting the buffer size
> accounting, so the DMA engine could arguably write past the end of the RX
> buffers, though this was never root caused.
> Commit df542f669307 ("net: stmmac: Switch to zero-copy in non-XDP RX
> path") since derives the page pool allocation from stmmac_rx_offset(), so
> the extra bytes are accounted for.
> 
> Fixes: df542f669307 ("net: stmmac: Switch to zero-copy in non-XDP RX path")
> Cc: Daniel Baldin <DBaldin@dspace.de>
> Signed-off-by: Pascal Kneuper <PKneuper@dspace.de>
> Link: https://patch.msgid.link/20260824125014.47862-1-PKneuper@dspace.de
> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> ---
>   drivers/net/ethernet/stmicro/stmmac/stmmac_main.c |    4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -1327,9 +1327,9 @@ static void stmmac_display_rings(struct
>   static unsigned int stmmac_rx_offset(struct stmmac_priv *priv)
>   {
>   	if (stmmac_xdp_is_enabled(priv))
> -		return XDP_PACKET_HEADROOM;
> +		return XDP_PACKET_HEADROOM + NET_IP_ALIGN;
>   
> -	return NET_SKB_PAD;
> +	return NET_SKB_PAD + NET_IP_ALIGN;

I ran an AI-assisted backport review, and the finding looks correct to me.

In 6.12.120-rc2, this upstream commit backport adds NET_IP_ALIGN to
the RX offset without reducing page-pool's synchronization length.

In drivers/net/ethernet/stmicro/stmmac/stmmac_main.c, stmmac_rx_offset()
now returns:

     if (stmmac_xdp_is_enabled(priv))
         return XDP_PACKET_HEADROOM + NET_IP_ALIGN;

The page-pool setup still uses:

     pp_params.offset = stmmac_rx_offset(priv);
     pp_params.max_len = STMMAC_MAX_RX_BUF_SIZE(num_pages);

Upstream 23680bf5f8c6 uses a precise RX buffer length:

     pp_params.offset = stmmac_rx_offset(priv);
     pp_params.max_len = dma_conf->dma_buf_sz;

With native XDP, 4 KiB order-zero pages and NET_IP_ALIGN=2, the sync
range changes from 256+3840=4096 to 258+3840=4098, beyond the 4096-byte
DMA mapping.

Please backport 2324c78a75c5 ("net: stmmac: Set page_pool_params.max_len
to a precise size") before this change, maybe let us opt for dropping 
this patch out ?

Thanks,
Harshit
>   }
>   
>   static int stmmac_set_bfsize(int mtu, int bufsize)
> 
> 

