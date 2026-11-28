Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795893101;
	b=Ho104hgW9Vw1tSAYTrfR+MB/XK769h2gagDHC0pt1gAl68ONPPMT1/I/ZkP4/qAnw6wu
	 jQjIuHpebah0sJBs4l5TKWThFfAnXRwjuEuyC11F5XyAexqHuiLYXaoT3uZ2pQO2WBmYj
	 sZc/k5ocpE48MAgFwToORxTp8b0vIAj5LSvXrk3JazrIaSlXBjy3DKaXB4VsY8Oql2uAP
	 +mWKkwVVtHpAO4tX64knaWHoDQxVR7JJX77i412Iuj970DHmZsO+6zENR44mTzhjH9rse
	 MffPCI16wycbNIWHptpr9tZDuH6Lufg/m1xqkHaATZdHEHWi+YoLbWseYXZDlaJtu5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893101;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID;
	bh=SuHhdzFxPE3l43166t2Na0168iDIAm0pcJ4AIo82d/o=;
	b=oP4B2pLnXOgyiZBFC9DS7SS9Sx/X91nN+L4nvM1YReyLeobXSZH7suOYFjuiWdw3bfq7
	 Dso4fIzDhAyW+hEuysKO/CYnkP3L8hV7kIrZG8XIkflnTv590r5p7+MqUBgvz8gYExhW4
	 +J4wiW3f0aG76Njndp8CzDHSKdylHUJmkFaFJf3tHUOoqsO2zS/ne+8abkViBzpAgVq+3
	 I+8INNfLx907/zi7eoTa1M74WoEV+wJ55wAC+DXkY1YbIOCisWe2iuw09XZHY/JboK4xJ
	 6rlPKQrWFutt9i2GWu5n3XiuXBcK13RuD1sDi3ZQGsJ26DbsclrQK5jr8UD5vaN/RHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=g21osvHr;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=SG1yNE1l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D4E606A31C
	for <patches@lists.linux.dev>; Sat, 28 Nov 2026 19:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72D4E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=g21osvHr;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=SG1yNE1l
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASJ9oc82869227;
	Sat, 28 Nov 2026 19:11:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=SuHhdzFxPE3l43166t2Na0168iDIAm0pcJ4AIo82d/o=; b=
	g21osvHrSywBVHBcdZv//EM+qevrb+FuyM1tNu/m5NQhYI6XgVk/JksmkDzPti++
	ycxzuxYYUqXML7vcRsgqlA4ySAre0PE27JGf0gyanvj6odJ6bfURmhjz25pdt0Fr
	XIGvPVpfalmMacYeWmTth5lPACrU051JUQUDVm+tsjxCLu44AtjZq8Dq0oC8NsDY
	dgzCb7sjda083qNO/ilm4XzX0wruzVlSFRaeS50iVMxqaKAa83xqym2uuu2+pnUw
	56bxdKgM38jQqPeOd5RjDwuImnrtMD9X060HMEKwK/bPHTW3C1Q9dvolZeMhN7aA
	RHGd+XZjDcLSnm9zNcFAFg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7nr1gbvn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 28 Nov 2026 19:11:32 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASJ9sYE1099404;
	Sat, 28 Nov 2026 19:11:31 GMT
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010070.outbound.protection.outlook.com [52.101.56.70])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4j7xeupaev-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 28 Nov 2026 19:11:31 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=thZtVXAIYke7Ro+B7qFj214Ah7Reos/mM9yzGDvfOj6v1OGi9/PyfuN0Xh/y8HPgxEM95m4Dgc2IUl7tr6HTJwnigBtRUQYkZ4a9LcmZPojukBTHCNPmJRqPmkWlt62wS/pp3wJSyKJzjR1pMvk5NpNdTRGkj9KX5UFwkSHPPcBRjdj+bk1UIrVj7oBeEdxjilvKQ02gYivkwLHfIEC7U51vQXQf2jQsjMYut48RSDLCxVjey6jf1oINIC6By8bhAkzXHuuZ9I6i9+TwYouakyTokkPHk3eKcqAGrTNTJoSSJf0A3Uv4DAzGO4Y8K5vB7aP58SAC+1r/SobC+RYbiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SuHhdzFxPE3l43166t2Na0168iDIAm0pcJ4AIo82d/o=;
 b=b8YhnG+cI1zE3K4rmWjuJluTAxcH5LAL8FIr/ePdw4Q/VXbI5UfeXJ0dL3BomYANA3dNxu4yvcO7GLDY91lTVERtF5wHaCKSulrSv4EUsXJjYf/CkYUiNJyq4I6cwD0FdjGmaO8Juhz1AkYshgyf4i38Zyr79jzhv6KAZ5L7UGxczrQoxbTYgBk4Oz8+cdL0XQruG5PnscMQbfudivRBwoHmLNX+2las/8NUz7g4WabH87uY2kDZACDsAIJPOL2r6fILCTiX6/qdZkTTOiPyXiMWNm9ZVoK94AOdRlQPlqWq8yy+AIB5I6H/++WqkJFt9XwBxXq4s2pN9vmgUGqv/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SuHhdzFxPE3l43166t2Na0168iDIAm0pcJ4AIo82d/o=;
 b=SG1yNE1laVXBDsHOmIXDMmP0zPQHirYEvC6bghfeDOPntkgZGLiP0nTURFGqrae5p6DDP4QYXImdJyuE9+Q0u3K2L0glPrQu+Sv1oSRm5xyXLjrgdTq5PVHq9ZhMYEc6ePLlDNFC8RMxwfX24K66ebqOJLzDX1od+5TQ4fsCNqo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by BLAPR10MB5155.namprd10.prod.outlook.com (2603:10b6:208:320::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Sat, 28 Nov
 2026 19:11:29 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0662.004; Sat, 28 Nov 2026
 19:11:29 +0000
Message-ID: <43b40424-3605-430b-9944-d08d94cee8f5@oracle.com>
Date: Sun, 29 Nov 2026 00:41:21 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5.15 026/319] ath10k: add encapsulation offloading support
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Kalle Valo <quic_kvalo@quicinc.com>, Sasha Levin <sashal@kernel.org>,
        =?UTF-8?B?T2xkxZlpY2ggSmVkbGnEjWth?= <oldium.pro@gmail.com>,
        Edward Matijevic <motolav@gmail.com>, Zhijun You <hujy652@gmail.com>
References: <20261126144006.732901931@linuxfoundation.org>
 <20261126144007.331844209@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261126144007.331844209@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-MS-Office365-Filtering-Correlation-Id: ea308451-1794-414c-a7c4-08df4d836814
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|56012099006|5023799004|10067099003|261021123027099003|261026121527099003|261021121427099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003|6133799003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	xNIwyIdkxyul3HQG+Iixzk7Cb9MgEbOPC+a/NQqbdzWElTT1GtZ9RGNlBfaeHSXv6B/chM3BT/vUqVddOzRxmOAS1lvbGq0aODu1SnODprqX9b/8W7z7XnysbSjyb1HjpkMbL+l0Nna/k7ScnONhr/vkNqIdsUokWtJuAQDVxBq9lAFX+l/3hcJcSsdkarLt9JaJvL9T3h9KTDCPPg6XDLSV8o/VqykcFi2aaTOGfEiEJ6/pfUavcVRpVn6IifcoWtilUJPsKGmtoL8UIPTZlL2K8uZomulRK7QTO64B0yQ1geeqgNSdNFRXMkIrLJ5VRGZ6gblcRtjpDfAAYs3ZlL55HLhZ6l+O8W9wkE8dmsiYhHSJlxqaoEkA7YrlkxnMJkNq1vT443uiduyNds6P9s2ULeCVDEwPerdLUSFcfDhalp1qgFsTb+H1wR0RI1ENkDjLJClGc75gVU9kc00jB3Ydk/hapeeyri3qrwIsrJRTJ1OEVcT3ty0tJ4Yl04xp0szkwTfRNrGcSaqwNx40qCREt6Gepmx+nUDZDRx5TpQhkepxlCKsUevejUQsmANH5cftd7iRuWdHDfkkZ0cd9f0MxmVnjuP0x716fmiAEPeKgU2PDRtTPChM6Y9RBd7d
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(56012099006)(5023799004)(10067099003)(261021123027099003)(261026121527099003)(261021121427099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(6133799003)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bVpTYzRiZ0lFWE95WG00YTRoUEVnNnA2ekVzTGhLTGlVVVFFcmRXMS8zdlE3?=
 =?utf-8?B?UlhhbjR6UDZLS2lhVElBbzRtYm1sT1hRVWd0OEhNMFQ4WXNVdnJxUThmY3Zy?=
 =?utf-8?B?dlFnZnh2RXFEM01URGo2WTBMS0NmbDRPTlBDNW02bk9qdlIxLzJNSStwV1JE?=
 =?utf-8?B?VkZNbXUza04rby9oSGk4YkRVVTJuUEVYQlRuQ1NwYi9hRnFUVVFUQ2IyVnRl?=
 =?utf-8?B?SVBIdUdxcXMyeVVIeXlwcWZWZkpkT1ladFVxRlMwbms1bDdYZHVwMDZwVTZj?=
 =?utf-8?B?TFNvbUZSb0Z3OGllN3ROZ3lLOXJuOVIvcTc5NE1ubHExbFpUeWIvRytmOUly?=
 =?utf-8?B?K2hwOFlmZXo3L0NjNFhWcnFYSjN2anZlTTZOaXZNYjRmcjdrU2RpQmQ2YXl5?=
 =?utf-8?B?My82WFExWUc3U1NIS0pmRFVPZCtIaGdXdHUyZUg1UUlER1JHYmtBcXRNZEUz?=
 =?utf-8?B?NHE1RGo1OHZJUi96bHEvdWlTQ3RpbEJUM0NGUld2ZmVFaHRoWmVaUWZEWGI4?=
 =?utf-8?B?K0VIeXJ4bEN0NzFjTSs3c3k0b2Ntdkx2R0gyanozRjBTTUM5STAwL3ZyWkFF?=
 =?utf-8?B?OTN1SmhRU2svMXphSC9Kd2tsZytSSUJ1ZzNIZGpwTm5hS1FxZkRFMWVUNHlM?=
 =?utf-8?B?aWgzSGVOMXQ4SVJidUJldVJIaEVLa0N3QW92Rnk0eWZqakVJaGFoak51aVVF?=
 =?utf-8?B?UGFhaHpJSTZ6OXRlU1J6Z3dnQ2kxczh0VEV0c3B1SXlURWRiVWZRRE5QSFFX?=
 =?utf-8?B?ZWxPNUZLcmFTbWlkc1NuUnlIQkxDa1F4VUdzT3lvT0U2MGQ4RVVUTTUzOWJx?=
 =?utf-8?B?WHYxOXBNMHFLeS9BclI3bDg4VVBhSlVFSlYvNVpRWFlWZkh4Z3F1K3I0bURG?=
 =?utf-8?B?TmxIOE5UMmZTMFFoN01vK2JaRnhkOXhTTy80NHpvYkIvOXhndXFLc083d3o4?=
 =?utf-8?B?WmxTU1NIVGljTzcwR1JUZ0dqWnFuTnVzWnhjT01ISW5SQ0p4RVpoWGxDL3pD?=
 =?utf-8?B?akJGS1ZPeWg4bEtwcVJ3N0RmcU5rUDNTYlhQdDdGNzVUM3dyVUp3SlV4dDl6?=
 =?utf-8?B?dVh4S2x0aGMwMFBubHlkRWx3MzV4MWpyaUhCTG4rMEdXT1JWRkRJNjV3a1RB?=
 =?utf-8?B?R20wcGtqY3FQeHVRSEFGaG8vRHFaVEF1ZzVvN3MzN3ZjYkdzcXMzdGJxTk1I?=
 =?utf-8?B?ZldVcmF1d1pRVkxmdlN4dWVYdlZyazd3QVE0L3lITm5OVUJOaGRGZnVWK3E2?=
 =?utf-8?B?RlRaNG1WY0dzUTQzMlJBSTIzb2U3TTlsdURBNFNDdDdzMk02MUxlRFVTbHFR?=
 =?utf-8?B?SGJuZ0pnaXl2aklyeWV4cEFPMWVVUlRpYUxEaTgxUkc0MUhOaFJTNTJNZjBr?=
 =?utf-8?B?a0Ewc1hHZ3RVcG92K1I3TTRjUXZwVnhGdUZOM1dCUmM5TGlPb1lUSG1Ea1FP?=
 =?utf-8?B?dzIyNjlyblJ2WHh6RHpnQmFqaVRnNmVBVkhjRHZQeDBKbzVrMFVHeHNTWnZZ?=
 =?utf-8?B?dzBFb3BkYlYwa01RRER0MS82UVY2Um54YjVpeDZzbWNKNElYV0VJdnMwaVpE?=
 =?utf-8?B?OXExbFp4SDVDbzdiL1JEUWhCZkdHQ1hBN2JyQnZVSVpFUjdPa0I2T0p5Zk14?=
 =?utf-8?B?OEQ4NkJSSXAyVlRVRFNCS2xyMzFQckp4NGU5aC83MUs5eisxRnJpS0d2VUda?=
 =?utf-8?B?aUFBU0NXNkNUVEFwQzNOWG1wUXloV0U2a3RkbFhsaWJMdHYzWGt2L2phamNk?=
 =?utf-8?B?WXFzV1M1QWhPS0dGZGhmNTNJRkVCdU56b0hkQkI2ODVZL0o3YWxsUTl1c3pB?=
 =?utf-8?B?Y0RVQ29EdzlMR0FRNms4NHJHQmxrYi9XY2c2Z2RWVkhRVGlFcEl6b1l4Uzk4?=
 =?utf-8?B?ZnArY0RwQmtqeUovNThIVVZWVXBCc0xrelA0aDV3d2xoeGgwWERiTTUyYXZU?=
 =?utf-8?B?L2hMbXFETVpmYnpDdmx5UVdOYmdSUkE1SlF1NVBnVFZEb21oQXU2V0Z4WFA2?=
 =?utf-8?B?eE5CWGhBSkxWQzVHUGU2RTMrQXJNM2NmVXRRRHN6ajlFUnRKK1JhSk54Vzd4?=
 =?utf-8?B?Zm1rZ1Nmai80NEJ0M2p0dEhBOWo3dGx0eXUxYmo5bDRWRVBzem9BdENTTEQ0?=
 =?utf-8?B?VnI4QWJTNDBpcVoxaGMyYTJtRXhwSDJOVjY4bTZYajF5cmQweWpvUVd3clpB?=
 =?utf-8?B?b1J2TnZ5ak9kV0Y2bXc0WU41cTNXVlljblFaZHNHdjFCbWlialBQcmZ3L0ox?=
 =?utf-8?B?ZkJHanRJbFZsS3ByT0xtckpkdWYvaS9VdDB6RXV1K0xOWDFFOEhVSGJXZ04w?=
 =?utf-8?B?QXU5T2RyQmY0QzJFQ1N3RlpyT1NhY0pOVWl2bE11TFBKN0JycUUydS9XcGhV?=
 =?utf-8?Q?Z9oZkBUm86/iYyMWQ38DtGSTlyIxOqdnOFvwo?=
X-Exchange-RoutingPolicyChecked:
	J0WLUiQKZj2SMWd24R4v/0+5BpOEIhY0m7lyYRHK393G/U+/IxUI6Pf0JBFQ98Ou+YCOZaek8pxWUCgpJ/ahqJdvkwqPRJcxgmpXX7Ydugh5ilyIZFRo5vp+w4zfD72ZVy3JbpDnb3GfV4RE5VJ8vUAVKO/nP0qzbtraP8LwYZBPWENRa/KX9eapWTljQI72iboFT3VvVQN8APP5uhCV7Xr+YhgGpGmyTFhwk3vmiOCNvsSqtx/jdWJRmPFNdwg1pdqP0Exn2SK0ZROCTBdU+3trH91IhLxmTuEF8nYnYcIoeK1vIp/3ldEtQLpMysuF97WxSmpLBcXSjryxmkR1bg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	0+l9vLOopS4Ys40MSKb4fUCMT4v9qxThLVd1s/GE6RzU2M49JRAr311yHzk1oxbmegx69ebR8KjFbeEr2Zq9H3eroCjtE4qkop0VhgTiFTCmUWqt+EFcHdVNgsEoJ6QLr+/w4cr6e5E2ttcs9+vV+AnsWj9OIFYUd+S2FchVyK/IkaDYuUyDfjgZSiG0kpcNv8kb302bLPTLPeeZmw029/glrDuYdfYZfDG4UPq7CYUVCT7HnHcrFc/Vj3Wh5yBlAWFsO0XyawD7+9LzEHDyAUKluJgFIgVF6XUwvCk337SRpztAwYW+HN2aAnoqvc8xtuzs3odGlSTMXl8MsHT2+iPeT0++bfmISoRp2+JFo3Em9kZbWzFxX3hmJWfbI8yD+evPRWG2NoOuMKsXs/NclW9lh9yCbNFIMIVTZEz2m4bQmxbfj3IeI7RuO9s3KhAclklLLeFQDIHtvE66tsVN0VkTyTIXxPr0PcuIh2cG3kC9rmNJofbXLxRoJp2vGKL2ipjfjTut8G0kbRma6QtPPuL7/JQ0bevpklmGhpUgNLJfpVEu9k4kQpItK9tOT72CKN++bX3mPS/8DpN/eLpyulG6dmd0OW6zQVnZxnfXOfI=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea308451-1794-414c-a7c4-08df4d836814
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 19:11:29.6372
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7xGK/8Jurd+e5M1zX2M95WeQF6un2cp2pSXfpO7+0D+zqsCZ0us6TnkQzWqFpnT+wH+kBnicLImDcI3JFd8kw91OT16zWktzNOHW7xMCVmsL6Ar/Z2Daw+VUSzOWIP5U
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB5155
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-28_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 mlxlogscore=999 bulkscore=0 mlxscore=0 spamscore=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611280076
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA3NiBTYWx0ZWRfX4aoduJTPH0TT
 rTb+/eUIo+H1cT4HZ/YBljEQ4Zwj6GUVa4P4qwMlMdgyBXyAQQ///+QViVc0d1g733n64/D+H//
 gF6M1zqCmFqhMM1FvH+35QBCoQ0b8wiAoUYANNC7jiW3wVp52GKyg5L8jHfS+gm5aeNab9dCTfB
 G/WHWvkVVRQtjuOhPsovJgwZgGI8uhMusNZErRo9oAz0SHB5OKCPJYxhI4+XHHEofVpUR+MuV8Q
 8br0JgSmCgHbr+YSaPkD9TlK52t25HmpBP7FHVu9LYnElY9KjaF+cWXGZ41lpKPoEpapdtXwVD+
 SO81Zzx8Ju0bTcXk8CEUQOJS5cISmKXGJGWKx8E3ZadgT6K5YDpZ0je++VyngSnWBK2E8jonWNX
 xHQ9lxIcpzIdDBRDXpmM8rEYBR0Nq/cSGIvEAnNLCI6nPcjQmhneeX9mE8fW75oC44nIkSNfdKl
 Ac6qsApeFqxzLcQEdXMsmSI+fWhcwKFaBn+aYqho=
X-Proofpoint-ORIG-GUID: JG30gSOi9t-6FoCdUUsBAB-5l37aer2K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA3NiBTYWx0ZWRfX7un3c/9VBEGM
 ZitfzpYFlOBpgg8Hy76mFBmUcCk0E1aNGEJg33Cf/oMXPj6uhMdUakBvDZ1Ofwnjy0DZlcponiS
 qcVsDqh94B2MOMNzxX5RR+/5WiQih64fOEeHjETAYHKQkfOXToRW
X-Authority-Analysis: v=2.4 cv=SpcFe/O0 c=1 sm=1 tr=0 ts=6b0b2764 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=o5oIOnhZENCTenyL_yNV:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=COk6AnOGAAAA:8 a=iJvQ38AP8sGWLixPBbEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=TjNXssC_j7lpFel5tvFf:22 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13532
X-Proofpoint-GUID: JG30gSOi9t-6FoCdUUsBAB-5l37aer2K

Hi Greg/Sasha,

On 26/11/26 8:06 pm, Greg Kroah-Hartman wrote:
> 5.15-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Sergey Ryazanov <ryazanov.s.a@gmail.com>
> 
> [ Upstream commit af6d8265c47e46881b80c6b073f53c8c4af52d28 ]
> 
> Frame encapsulation from Ethernet into the IEEE 802.11 frame format
> takes a considerable host CPU time on the xmit path. The firmware is
> able to do this operation for us, so enable encapsulation offloading for
> AP and Sta interface types to improve overall system performance.
> 
> The driver is almost ready for encapsulation offloading support. There
> are only a few places where the driver assumes the frame format is IEEE
> 802.11 that need to be fixed.
> 
> Encapsulation offloading is currently disabled by default and the driver
> utilizes mac80211 encapsulation support. To activate offloading, the
> frame_mode=2 parameter should be passed during module loading.
> 
> On a QCA9563+QCA9888-based access point in bridged mode, encapsulation
> offloading increases TCP 16-streams DL throughput from 365 to 396 mbps
> (+8%) and UDP DL throughput from 436 to 483 mbps (+11%).
> 
> Tested-on: QCA9888 hw2.0 PCI 10.4-3.9.0.2-00131
> Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00157-QCARMSWPZ-1
> Signed-off-by: Sergey Ryazanov <ryazanov.s.a@gmail.com>
> Tested-by: Oldřich Jedlička <oldium.pro@gmail.com> # TP-Link Archer C7 v4 & v5 (QCA9563 + QCA9880)
> Tested-by: Edward Matijevic <motolav@gmail.com> # TP-Link Archer C2600 (IPQ8064 + QCA9980 10.4.1.00030-1)
> Tested-by: Edward Matijevic <motolav@gmail.com> # QCA9377 PCI in Sta mode
> Tested-by: Zhijun You <hujy652@gmail.com> # NETGEAR R7800 (QCA9984 10.4-3.9.0.2-00159)
> Signed-off-by: Kalle Valo <quic_kvalo@quicinc.com>
> Link: https://lore.kernel.org/r/20220516032519.29831-5-ryazanov.s.a@gmail.com
> Stable-dep-of: 2a87e367c628 ("wifi: ath10k: Stop unanswered temperature reads")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---

Hi Greg/Sasha,

I ran an AI-assisted backport review and verified two missing
dependencies in the new AP/STA Ethernet offload path in 5.15.227-rc2,
416c9816844b.


Completions still select the station from an 802.11 header.

Downstream drivers/net/wireless/ath/ath10k/txrx.c:

        ieee80211_tx_status(htt->ar->hw, msdu);
        /* we do not own the msdu anymore */

  net/mac80211/status.c, that wrapper:

        sta = sta_info_get_by_addrs(local, hdr->addr1, hdr->addr2);
        if (sta)
                status.sta = &sta->sta;

        ieee80211_tx_status_ext(hw, &status);

Upstream instead uses the known TX queue station:

        rcu_read_lock();

        if (txq)
                status.sta = txq->sta;

        ieee80211_tx_status_ext(htt->ar->hw, &status);

        rcu_read_unlock();

Those address offsets are wrong for Ethernet, so station completion
accounting can be lost or misassigned. With nonzero AQL estimates,
pending station airtime can remain charged. The missing behavior is
in 2587d5198aa5 ("ath10k: improve tx status reporting").

Let us drop this.

Thanks,
Harshit

>   drivers/net/wireless/ath/ath10k/core.c |  2 +-
>   drivers/net/wireless/ath/ath10k/mac.c  | 67 +++++++++++++++++++++-----
>   2 files changed, 55 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
> index 0a8fc3cd74038..4ffb9b0adc586 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -54,7 +54,7 @@ MODULE_PARM_DESC(uart_print, "Uart target debugging");
>   MODULE_PARM_DESC(skip_otp, "Skip otp failure for calibration in testmode");
>   MODULE_PARM_DESC(cryptmode, "Crypto mode: 0-hardware, 1-software");
>   MODULE_PARM_DESC(frame_mode,
> -		 "Datapath frame mode (0: raw, 1: native wifi (default))");
> +		 "Datapath frame mode (0: raw, 1: native wifi (default), 2: ethernet)");
>   MODULE_PARM_DESC(coredump_mask, "Bitfield of what to include in firmware crash file");
>   MODULE_PARM_DESC(fw_diag_log, "Diag based fw log debugging");
>   
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
> index d90909ffa6780..5d0aff78fd6bd 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -3725,6 +3725,9 @@ ath10k_mac_tx_h_get_txmode(struct ath10k *ar,
>   	const struct ath10k_skb_cb *skb_cb = ATH10K_SKB_CB(skb);
>   	__le16 fc = hdr->frame_control;
>   
> +	if (IEEE80211_SKB_CB(skb)->flags & IEEE80211_TX_CTL_HW_80211_ENCAP)
> +		return ATH10K_HW_TXRX_ETHERNET;
> +
>   	if (!vif || vif->type == NL80211_IFTYPE_MONITOR)
>   		return ATH10K_HW_TXRX_RAW;
>   
> @@ -3885,6 +3888,12 @@ static void ath10k_mac_tx_h_fill_cb(struct ath10k *ar,
>   	bool noack = false;
>   
>   	cb->flags = 0;
> +
> +	if (info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP) {
> +		cb->flags |= ATH10K_SKB_F_QOS;	/* Assume data frames are QoS */
> +		goto finish_cb_fill;
> +	}
> +
>   	if (!ath10k_tx_h_use_hwcrypto(vif, skb))
>   		cb->flags |= ATH10K_SKB_F_NO_HWCRYPT;
>   
> @@ -3923,6 +3932,7 @@ static void ath10k_mac_tx_h_fill_cb(struct ath10k *ar,
>   		cb->flags |= ATH10K_SKB_F_RAW_TX;
>   	}
>   
> +finish_cb_fill:
>   	cb->vif = vif;
>   	cb->txq = txq;
>   	cb->airtime_est = airtime;
> @@ -4046,7 +4056,11 @@ static int ath10k_mac_tx(struct ath10k *ar,
>   		ath10k_tx_h_seq_no(vif, skb);
>   		break;
>   	case ATH10K_HW_TXRX_ETHERNET:
> -		ath10k_tx_h_8023(skb);
> +		/* Convert 802.11->802.3 header only if the frame was erlier
> +		 * encapsulated to 802.11 by mac80211. Otherwise pass it as is.
> +		 */
> +		if (!(info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP))
> +			ath10k_tx_h_8023(skb);
>   		break;
>   	case ATH10K_HW_TXRX_RAW:
>   		if (!test_bit(ATH10K_FLAG_RAW_MODE, &ar->dev_flags) &&
> @@ -4658,12 +4672,10 @@ static void ath10k_mac_op_tx(struct ieee80211_hw *hw,
>   	struct ieee80211_vif *vif = info->control.vif;
>   	struct ieee80211_sta *sta = control->sta;
>   	struct ieee80211_txq *txq = NULL;
> -	struct ieee80211_hdr *hdr = (void *)skb->data;
>   	enum ath10k_hw_txrx_mode txmode;
>   	enum ath10k_mac_tx_path txpath;
>   	bool is_htt;
>   	bool is_mgmt;
> -	bool is_presp;
>   	int ret;
>   	u16 airtime;
>   
> @@ -4677,8 +4689,14 @@ static void ath10k_mac_op_tx(struct ieee80211_hw *hw,
>   	is_mgmt = (txpath == ATH10K_MAC_TX_HTT_MGMT);
>   
>   	if (is_htt) {
> +		bool is_presp = false;
> +
>   		spin_lock_bh(&ar->htt.tx_lock);
> -		is_presp = ieee80211_is_probe_resp(hdr->frame_control);
> +		if (!(info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP)) {
> +			struct ieee80211_hdr *hdr = (void *)skb->data;
> +
> +			is_presp = ieee80211_is_probe_resp(hdr->frame_control);
> +		}
>   
>   		ret = ath10k_htt_tx_inc_pending(htt);
>   		if (ret) {
> @@ -5478,6 +5496,30 @@ static int ath10k_mac_set_txbf_conf(struct ath10k_vif *arvif)
>   					 ar->wmi.vdev_param->txbf, value);
>   }
>   
> +static void ath10k_update_vif_offload(struct ieee80211_hw *hw,
> +				      struct ieee80211_vif *vif)
> +{
> +	struct ath10k_vif *arvif = (void *)vif->drv_priv;
> +	struct ath10k *ar = hw->priv;
> +	u32 vdev_param;
> +	int ret;
> +
> +	if (ath10k_frame_mode != ATH10K_HW_TXRX_ETHERNET ||
> +	    ar->wmi.vdev_param->tx_encap_type == WMI_VDEV_PARAM_UNSUPPORTED ||
> +	     (vif->type != NL80211_IFTYPE_STATION &&
> +	      vif->type != NL80211_IFTYPE_AP))
> +		vif->offload_flags &= ~IEEE80211_OFFLOAD_ENCAP_ENABLED;
> +
> +	vdev_param = ar->wmi.vdev_param->tx_encap_type;
> +	ret = ath10k_wmi_vdev_set_param(ar, arvif->vdev_id, vdev_param,
> +					ATH10K_HW_TXRX_NATIVE_WIFI);
> +	/* 10.X firmware does not support this VDEV parameter. Do not warn */
> +	if (ret && ret != -EOPNOTSUPP) {
> +		ath10k_warn(ar, "failed to set vdev %i TX encapsulation: %d\n",
> +			    arvif->vdev_id, ret);
> +	}
> +}
> +
>   /*
>    * TODO:
>    * Figure out how to handle WMI_VDEV_SUBTYPE_P2P_DEVICE,
> @@ -5687,15 +5729,7 @@ static int ath10k_add_interface(struct ieee80211_hw *hw,
>   
>   	arvif->def_wep_key_idx = -1;
>   
> -	vdev_param = ar->wmi.vdev_param->tx_encap_type;
> -	ret = ath10k_wmi_vdev_set_param(ar, arvif->vdev_id, vdev_param,
> -					ATH10K_HW_TXRX_NATIVE_WIFI);
> -	/* 10.X firmware does not support this VDEV parameter. Do not warn */
> -	if (ret && ret != -EOPNOTSUPP) {
> -		ath10k_warn(ar, "failed to set vdev %i TX encapsulation: %d\n",
> -			    arvif->vdev_id, ret);
> -		goto err_vdev_delete;
> -	}
> +	ath10k_update_vif_offload(hw, vif);
>   
>   	/* Configuring number of spatial stream for monitor interface is causing
>   	 * target assert in qca9888 and qca6174.
> @@ -9380,6 +9414,7 @@ static const struct ieee80211_ops ath10k_ops = {
>   	.stop				= ath10k_stop,
>   	.config				= ath10k_config,
>   	.add_interface			= ath10k_add_interface,
> +	.update_vif_offload		= ath10k_update_vif_offload,
>   	.remove_interface		= ath10k_remove_interface,
>   	.configure_filter		= ath10k_configure_filter,
>   	.bss_info_changed		= ath10k_bss_info_changed,
> @@ -10049,6 +10084,12 @@ int ath10k_mac_register(struct ath10k *ar)
>   	if (test_bit(WMI_SERVICE_TDLS_UAPSD_BUFFER_STA, ar->wmi.svc_map))
>   		ieee80211_hw_set(ar->hw, SUPPORTS_TDLS_BUFFER_STA);
>   
> +	if (ath10k_frame_mode == ATH10K_HW_TXRX_ETHERNET) {
> +		if (ar->wmi.vdev_param->tx_encap_type !=
> +		    WMI_VDEV_PARAM_UNSUPPORTED)
> +			ieee80211_hw_set(ar->hw, SUPPORTS_TX_ENCAP_OFFLOAD);
> +	}
> +
>   	ar->hw->wiphy->flags |= WIPHY_FLAG_HAS_REMAIN_ON_CHANNEL;
>   	ar->hw->wiphy->flags |= WIPHY_FLAG_HAS_CHANNEL_SWITCH;
>   	ar->hw->wiphy->max_remain_on_channel_duration = 5000;

