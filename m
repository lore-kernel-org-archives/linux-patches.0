Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797537321;
	b=oQ86Ppzw1B8hXOuPSVjNzrVioxQ691ueEwoy4uKnc7hN9omGvd1GG8AsuJtg3tRxDzNb
	 p5Jyh0N6lyFDNhQ34RbkprOEcezbPLEIagRjlLqxLB4AItij7KeOKlHQhrdA13BbI1UDS
	 UjcxoHPxin73cYEXSXFD/YCr0wsLrDMQQZNVrmEJxXRwOfcehYBxPQSg7dnEn886SxwtX
	 z/zeEfqpPMk9EoEPSZY6TO9Gj1V8lc+BrRzgAId6lQv+Br48Ho/ev3yiaVgdnbHICATXy
	 a6xfxC4+GXr+aAy6FH7I95o3HV0vsxmHmjihbumPI3BAAM9/aPDBBJxjibLlxoC9V/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537321;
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
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc;
	bh=3Y/tj4OBpmP5LJaRwd4VzXpfExZw9OtMQ2wTR+G0Uf4=;
	b=xmkxm4KRK6H1VeRJQFzJnWtteCfKVb6txnmqia55Oa+YaP6qUSy+ro4ehTdn/rPP2nGO
	 Fw/JDYeB2LulZci7jyJEetMNF4AxFYCDlocB/VgkepiwfYJTH6O/3BjMt6GuI1wENmPSP
	 1coGg9yryuhgHj27z0+0s+tzCDZzzlMXx3SMhhujK47haW2xk1nVPLAwvSVBwwE+uvHJS
	 o777lb/lIOPpgrbAyeO0TNZ6QZh8mCdQ0tZX15ejXweTSQEQaaDoyP1DiBhZLr1I7n/xU
	 Td7nqoLtPdtiSb5ObV/V7duuWZC6mXH4utR+bKSNyu6BqrdXYViCEjRj8cVdWKO/SLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Km0ohsfW;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ble6QaaO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AAA2606A31D
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 19:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AAA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Km0ohsfW;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ble6QaaO
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHCX4sI2903052;
	Thu, 17 Dec 2026 19:55:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=3Y/tj4OBpmP5LJaRwd4VzXpfExZw9OtMQ2wTR+G0Uf4=; b=
	Km0ohsfWrVN70x3p+Str3xTdmbYpQSmSVwEp1LS1o+vhmfT1/+M0KWh0ecv1hx/P
	xSOtEK5eDaF2SGPfPn2vFpss0b+eKG5PR9vZSLExRY3v2Up3mTr/CaPwu/YIq6g2
	E7EWnsATkCNqLMQRdrtrlKDRkxMCgqWkAhcaPV0llHe6ODuTjE8zC+ffYcpGf0ju
	whHBqn+DPxGhaoY/N/oUdJAn6YngqdAVPf6JycG6hlIYutlsOf7FAcqJh/pTgOSf
	iiRQDdCspTA1XIETq5H4cbXK8ruSswAjfVv42LfmtU/69WfLniLwmvHjKuC/G+5o
	9ZDwrlkPcpJNsfwg3da74w==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyh58sxf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 19:55:17 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJcghA3072817;
	Thu, 17 Dec 2026 19:55:16 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012058.outbound.protection.outlook.com [40.93.195.58])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jmnk8heqc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 19:55:16 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MqehiBEccfWvChL0dy0PlZwbgEWctuA5auKHYZsbbECl0KAqnc/uQ61VRErzvk2M+eyGSzBbc3+PcV3b5Ys1vRfDmPe1OCXt0FfTC+YONsasVKmu8hGeJ5TNYmpwpvU64bOK10D4I6N06FBITUqcsMiJVgCh4T2AmSNhn7W2e5JVKW+qyTZjIwRii+j3XZZHh4Y5lwz+QmId1QZjy1R9qMe2BpBYPP2RrHD851UAJU/P+na1NSh37RK1NFG6SdoAuW+QXzxo3VVVbtd04zidWL376iSBhpCdtzWf4sYE4DyYJIQSZ3rOFqePVS35oIBQ1T7f2I/IyL+dUINt5i5XVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3Y/tj4OBpmP5LJaRwd4VzXpfExZw9OtMQ2wTR+G0Uf4=;
 b=buGDJXV9Iu0BlfrPFMeSwZlHjZWSdHaYpCaqMj07OjYqQDKGFmrvra3GgmYAj/qhL6ZrdPV40O8TUEEYm/XP2OptoL56FzWpM4xUOirVmWu+TDrlyCnMKoFEVWeUQqmFAU6XY8GCkwGQS+NwRKT4BxJQZ6VI7aWWlqczDhAAVVVII1PGxSN5+djSxTd5YlgIjYbyioYSFvOAAgGbeOMDV72k7nc8yo7CifyVbJvGLh9ALHLvBoF825xn+g+hiEKUO8F9JE6VW611F/uIFneS6KSUMOt8ybVZKy6o9b5XTBLeC/ndGfut9mTQ+9z4OC6BV1j55zfAHy3q/Ut9lv3SyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3Y/tj4OBpmP5LJaRwd4VzXpfExZw9OtMQ2wTR+G0Uf4=;
 b=ble6QaaOMuQTs6GtDYYv3OIXeqG9Y/jfa9mpRstq89emgWhBpMPmdVSrweEzZzV1txPk46gqFRL4BPLx8yB62Bl2Ub8FCi2xyKkrMcl6b6ZeumceXvITr8+T+m32xEjF4W4oW0Vpe7J032XLcknUHrp2q6eHI4lba+wy7PoyaZ8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by IA0PR10MB7381.namprd10.prod.outlook.com (2603:10b6:208:442::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 19:55:12 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 19:55:09 +0000
Message-ID: <800f9967-9fdf-471b-b394-51b5aa4b7101@oracle.com>
Date: Fri, 18 Dec 2026 01:25:02 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 596/747] tap: clear the socket file pointer on
 release to fix a struct file UAF
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
        Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, Juan Agustin Niccolini
 <juanagusnicco@gmail.com>,
        Paolo Abeni <pabeni@redhat.com>
References: <20261216145305.510565757@linuxfoundation.org>
 <20261216145321.701934377@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261216145321.701934377@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AU1P273CA0018.AREP273.PROD.OUTLOOK.COM
 (2603:1086:200:65::8) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|IA0PR10MB7381:EE_
X-MS-Office365-Filtering-Correlation-Id: ea7971df-2451-40de-3dcb-08df5c77a797
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|4143699003|56012099006|5023799004|18002099003|22082099003|261009223027099003|261022075727099003|261022105027099003|261026121527099003|261021121427099003|261021135927099003|261026140227099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	HKW5sqccaVZiyKuWd7RUQ55u2Idb4Yw/FR8rJ8vGRbXJZtDEmUt6ZzoZ361JoW2Xg4vhcQiD19w/c6hHU9/ey2VDiSs9eeUuzzFnCAnK1gE9+JEN/M0HxRYu5MnF1Rpr26McszQM9YR+NHZYkVL0EkLR5PQ2tN72KLlM+ixwEAun+RqrI0xjyCxAp1gOqQ3N/AYv+F/OKmlxR1yngoldEUpAjSVLyDPXNxwS7twB98QzDfaG51BdDXCNTYrSuobDI59Scp+gZX0FXuOcC5+oqg4clPVuBI8Y40t9rXl4t3j3kpUuOphM4I3Id2huQZSHHCg7p3iDplVY1Fuj2c9zHGToeEsOdOjvT9fd83ggsBsmxxNPNcEYYW6O0/egWMcNY4ic56gY1DlW4weyciwsdsrmXvcYX2oKJ9YzuruNyg/6oY1v/wPYm0wuEz+pQbGURsYb7OvWzdzBvUVlIKP6guZtOyM2p8+rg8ISEzomse31KoLpfl7yu+YH37I72TUpHjsqRhWcSRmqjRB5z4wYq/PwXdm4oyarWezfMgcRShgaTTUUCtwehDhatrVc/ktGklJrHO3lx7JwP+EdUgYupQlh1qLqeP/FYbaeI9YD927HzwkFmIdMfMn9q4S1S/TY
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(4143699003)(56012099006)(5023799004)(18002099003)(22082099003)(261009223027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261021135927099003)(261026140227099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OEk2OC93RzkzL2FSd294K2I2ZjFHUTRHcGhBaWZpOEZCZ1ZycTI2UEN1MnAy?=
 =?utf-8?B?ckxva3pneSt0UXc3SEJ4ekFWVk12c0tuVUhlY3lTTENDRC9PVFFESVpMY3lh?=
 =?utf-8?B?bkxsWnlLWVVUUmJuUTVLZzRNcU0xcmVTOE1RZG03Y0g0cjIvSTN6eWFEL3kr?=
 =?utf-8?B?Snl1ZnE3S2VIZ0o5bzB4YWw3Q2JsUlpPS0ZqNjlFRFUvOG9hTVU5b3NIRmM4?=
 =?utf-8?B?RDFMSDNKWDg2a1VYYi9NcFNYdUtrVk40L3M2bXpibFlUeEVSZlZPTnFtcUt6?=
 =?utf-8?B?b0dybjYvd0hEdlBuRkgrNjBwUlJIVW1yNitTWnpZbHdDQ1NhVm5pZGZhOW1o?=
 =?utf-8?B?RjREUEx3UmdIY2lOZU1KazgyajUrbGRrL1h1YjQ1TWlGSlNlSFpBbFU2ajcx?=
 =?utf-8?B?NmI5UXg3VUl1MUhHNnJtR2ZyRS9zV1N3dXZmS0pRdkxwR3R2VjRHYXpOUGQz?=
 =?utf-8?B?N2dlL0Z3eW5wWitBcG1QR0g4bGJTcUtLS2hqSjF3Ynh0RUNXM3l1UVRWblAv?=
 =?utf-8?B?NHNGRUZDWnNTaWhJeUpoQk9XSFVxc2dEYmp3WUxIVDVrR0xlZ1VyTnJBUGtG?=
 =?utf-8?B?anRGVTd5aTczYmxMSnhXN2tUMmVXaHBxTXBJWTZOWXpxK1AvdlRKaUxEcTNL?=
 =?utf-8?B?UmwrUm1UQ0tDSENGeWNIMDJMRFIwY3pCZGdsUEpZTEw1RldhaEowdUMvcFVj?=
 =?utf-8?B?RGp2NHlUb0JMTXhJcEVnSWRwanVjVFhLcFNQNXQzdFloVU9tU3RDRlJOakhD?=
 =?utf-8?B?WmVONVFLWU9hVHFQem9lanVPNTNXRzg0TGFwcHhaOWN3b1djaXdMNkpxMURR?=
 =?utf-8?B?eHlNTkJPaGNUOXNTUGVaWUxHSm5FRTFkaFhySWsyYnBOMmc1LzFxOVlaWFpl?=
 =?utf-8?B?bWFVQ3JaWVFkUFBSOFNlcHQzNlRJbktQSGU0VDJWL1lJWEhyWGM5TjVRTzBt?=
 =?utf-8?B?SWZrYVJOdG1MU3VnYW5hT2hLREZJUEdUNzlGOHdUOXY3ZlYxWVVyK2lWRjlp?=
 =?utf-8?B?STR3RnM0YWgyREJnSXB4K0hGZi9yMGtDNFAyOXc4enM4WnJQTS84NGIwRzBJ?=
 =?utf-8?B?R3ZaUWVtNXlMNUhpWHpZclZxWlVPdE4zbzhlbC95Z2dnK2tsV3VOdDBkWHNn?=
 =?utf-8?B?UmFmRnpNSnJYOVhCVWNlcDdCZjZNN1kzSlZ0aExtTmVIUWd4U2w0cFY2Z0Fm?=
 =?utf-8?B?anlPK3cxdHI4THBkSWlXT0Nacms4UHFvSlgwMW5CZHpDZXFhbVEwZVBLZW9G?=
 =?utf-8?B?WWlLcG9RQUlUVlVPRGlWT3cxemdWdFZwTWIvVWlhTjlhTjdQdnZOZDdacnN2?=
 =?utf-8?B?U2dVb290WnhBRE8rcFdwd0p6ai9iWW41aVlCbHVoRFVBbkxnM1V6UGd2Tnhn?=
 =?utf-8?B?WGNScGtRbHdZMDh6SDE4TmxWOTNTYTBiSjBOSm00L01Mci8yRi8zNHlXMWZr?=
 =?utf-8?B?Z3ZvUVFTYXpLRW9pcHhkU3ZSVldOZmVmeG14VmgwR0RXWHo1d0tLdDVpSmRx?=
 =?utf-8?B?c0gvbmY4c1gzMzZKRFJWUzJxZlVBVVNwZmtkV1Yzdjl5WFN1cTJCZGpQYXRi?=
 =?utf-8?B?MFdnMUl5cnRQcDI2TVg4aHRuTW1xeGFtMklQc2NMTWRRaVI4VkQ1bEJIeUdS?=
 =?utf-8?B?V2RRUXhHMFAwOEF0NXFkbFlmcTEzSEh2UkNsbmFOS29sQWNPR1cyRW9mVW5L?=
 =?utf-8?B?cHhNVC9pK0VweVRubzdud1pCNGZBTWZqRXNGd3FtOC80MHVtK1lDK1Z6MDhl?=
 =?utf-8?B?bmhpWTAxU1ZQb0s1V2k5MmV2Rk56ZGtEZUdxMTJtejkvVnFHM3V1R21EWStm?=
 =?utf-8?B?a0NRSklLSE1pbngwQXovaS9SQWtYUHgxRlU2WkpCM1RhY3lxWFF2SU95NmVi?=
 =?utf-8?B?TWRxcmpMVzY2RS9jUFJuamdVanFTZU9KcW9jelRpVHhnZXFhNGx2SEpuVzJ4?=
 =?utf-8?B?OTE0RmRpdkJaWVJWbHk0T1Jac1RwczJ2UUYwSjFBL1phd2dLWWRXMEkxYVFZ?=
 =?utf-8?B?TnRoNEJHMXkvckVJczhqSHUraGZHamVvMmovdGtMZG90eW1aRXF6NVpMSjIz?=
 =?utf-8?B?RVFYSmluNzZRb2kvUkJCay9UWWVWTERzRitpeDRveFZxT3J5ajlxcG5qa25u?=
 =?utf-8?B?UXUzMTlRcitNRVB4Z09lQXJJVmpxN2FuSC81a3lCNmNOQ3Ryb0NnSTZVVVZX?=
 =?utf-8?B?U3FUOXU0UnRkd21CZXNQWW8wUE1OWGVFMWIwMzh4QXNCeHZDem9YNFRORWlV?=
 =?utf-8?B?eHRxVUY4M3ZZY0RSVldpa2dHNk41UTl2TWlIaGdxV2xHcFQ4bDhQWjM0VXdw?=
 =?utf-8?B?eEsvNUhmdWM0OWNzaWNaQnZBUzJhYmRJeW16alNWb1JUdWppTDBoQzhhM09C?=
 =?utf-8?Q?+4IfVRXEV4IMc+AHypr2rJoHPRP0rtFnXSo38?=
X-Exchange-RoutingPolicyChecked:
	mr+j1MZOwz3HodtSNhFbNsItjJcpsnbO8/coO6BBDRF/TFtQReSbq7J6qd62djQlANfl80U+PV6v92ydYzZsh16NWbtla0IYCGcEo+5ocmbvL/q/dqbuwX6NA5tf84lWpuDank6JP7dLyodRIBz7uWfgHVQcUp9Dmjm1COGBbCNiswdscv1UJyRFmscEQ7oYhsj0PPRigDhPDwqPRYP3Jn3KX0S9fBS4ubFIFtNhuY8GAQMZoNwNvZGfHOUISS6OinL1u+Wq6v/h9GO+VLgFXTGIoywR/Ey0qf/yQ8ebQSkrxX+kCBx6Tzg168Dftl+YCHGEhCM9ZKZ3brxjJ1+wqw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	maCszo9VFDQwlkq6DGVvTPOmw6mUrTQrw7YcHuFk5LC8ezNvdPBQKn6Nwn/K0ZdJuR6zgB1p6JK5SdrPBHUSRg89P+6XBhSHU/pzMyxGSsfPL31KujulICy5sHYeyzuAc7U4741B3VtS6R/FtkIlValuq7SUNTcF++lW/X9xfurZi/qJJ1dOMzQsqUoBCMzlKOjni8Lv+9W26AVPsPy/hSgIqqh7oeiFHc2qksY1RaaIgMJrN5fpcRRx3iDu9A9iBvIcb70vjyfToKaD4njE2zuRq/fjeC8HmwHX0zik+mkwynhCq47BjokdpkdZ9sLL16IzEcwF0KXk+OfUz0tMKLHPKC6RhT9HOQa0ljJYesbZbLmeA52nn4JcytO+17l26hNh5ySAZz2u4sR3V1XzrJIDi3gJD9R9tWbrlG5sIw+0SmXItnYHgWIeTx1X7fkxoSEcs6U6eUuGtqtu7j+lyCMjz+w7FkqPO7Tg7OyuJ8I0dgSCvdYqWfXCUkGM4FgJQtbjFILVi5xbbFcsNOykh/bTZVKDXyTLDfRg5+6GoTjQccl+345UZ723Gl675EATgUbsomFW73xvpKtGxv3sQ7wDigBRa3QI5nVeo4TV5hM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea7971df-2451-40de-3dcb-08df5c77a797
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:09.8419
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y06MWtgNrvxiVuyzDJ3/ZoWJlFCEk7ypw6TcZ7gHEharOpmbonfP8jvUwdAV4xSGcneAFkQaJp7fGznyzUENspDTmNM1M8f+lyG3g3gqhgBbcY87MRl3r4+BMo3U0a9R
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR10MB7381
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 spamscore=0 mlxlogscore=999 lowpriorityscore=0 suspectscore=0 malwarescore=0
 mlxscore=0 phishscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612170079
X-Proofpoint-GUID: COkKXn_5omHRTOSUBMqh6MdRGFn2cUWa
X-Authority-Analysis: v=2.4 cv=RMsmjIi+ c=1 sm=1 tr=0 ts=6b243e25 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=EIcjfB9IiI4px24ztqRk:22 a=bC-a23v3AAAA:8
 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=ag1SF4gXAAAA:8
 a=xK_LXnj1zeZFihZ-1msA:9 a=QEXdDO2ut3YA:10 a=FO4_E8m0qiDe52t0p3_H:22
 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-ORIG-GUID: COkKXn_5omHRTOSUBMqh6MdRGFn2cUWa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OSBTYWx0ZWRfX5+2uLr1191jC
 lbyZXQUKMqI/h8maopMKR4yGhaS5DEO6mk3/qsE4SurvkvUDEmjMAzh+AKz/kPgWKhjrMxDd92+
 VWF+BleQXcFDqXv0xqUP7vsHPHcvD9fT6cW0txSpsTNZOr+5+SsU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OSBTYWx0ZWRfXzWNRInsqwhAr
 LmL3/XQbK/q1q/WZlNsLl5I7aUKMhsxyNGU5orke6e5U0pgb68A8A3ohmjx//KY/0yUjDtKg2uf
 ttuQ3OcWOhIuxT8w7i2lHswxU59zJCrtFwvoZWx2Aa0oyKQKSkKAAp4IFLTOJgvzX8Ic5gcR3Bm
 nICkqMyQcC7EaNE8R73C0bho8dDlZMQobqg15hF0c5Yky7vdY3nFrpSZsFUeZwhUNSTFN5QDz7j
 h+qUnxh/0l8i0doOvAb9zYz9HzgMgGyKbtXNIkCoe5ianbhuE2ZW9Yb5z1ehtsmN9BQxvYmZJvI
 fxsdMgPcPZHhLIiMD2GJtjz6W2qliIyPLHkrp+EPG9NN7iVXBL0lneQ41JcNcdkFyMQ17Rl/kM3
 3lTX7YnNjg4WCoks+t5vE5OkjFs4Af9FmKnAhxJieS0OxGrCRrPEC3/nHxCTzi7mjUq7z/pc/Cv
 0xrtN5Ios5hgvAlOQ0Q==

Hi Greg/Sasha,


On 16/12/26 8:21 pm, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
> 
> commit 602cf8a57e5b474e23240e5c86c800691cff07cd upstream.
> 
> tap_open() stores the file in the socket embedded in the tap_queue,
> and nothing has ever cleared it when the file is released. As in tun,
> a frame written to the fd keeps the socket alive after close(), and
> sk->sk_socket->file then points to a freed struct file.
> 
> A frame written to a macvtap device on top of a bridge reaches
> nfnetlink_queue with the tap socket attached, and NFQA_CFG_F_UID_GID
> makes it read file->f_cred through that pointer, a use-after-free:
> 
>    BUG: KASAN: slab-use-after-free in __nfqnl_enqueue_packet+0x33d0/0x38c0
>    Read of size 8 at addr ff1100000ff59a30 by task tap_nfqueue_uaf/272
> 
> nfnetlink_queue reports the fsuid and fsgid it finds through f_cred, so
> once the freed memory has been reused for data the user controls, f_cred
> is an address of the user's choosing and the eight bytes stored there
> are returned: an arbitrary kernel memory read. This takes CAP_NET_ADMIN
> in the network namespace of the device and access to its /dev/tapN
> node, which is not world-accessible the way /dev/net/tun usually is.
> 
> Fix this by clearing the pointer in tap_release(), as __sock_release()
> does for other sockets. vhost-net also uses the pointer, but only
> while it holds a reference to the file.
> 
> Trees before v7.1 need the clear to be done under sk_callback_lock,
> which the netfilter readers still take there.
> 
> Fixes: 501c774cb13c ("net/macvtap: add vhost support")
> Cc: stable@vger.kernel.org # needs adjustments for <= 7.0
> Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
> Link: https://patch.msgid.link/20261128174844.53113-3-juanagusnicco@gmail.com
> Signed-off-by: Paolo Abeni <pabeni@redhat.com>
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> ---
>   drivers/net/tap.c |    2 ++
>   1 file changed, 2 insertions(+)
> 
> --- a/drivers/net/tap.c
> +++ b/drivers/net/tap.c
> @@ -582,6 +582,8 @@ err:
>   static int tap_release(struct inode *inode, struct file *file)
>   {
>   	struct tap_queue *q = file->private_data;
> +
> +	WRITE_ONCE(q->sock.file, NULL);

I ran an AI-assisted review and the finding looks correct to me.

The 6.12 backport of upstream 602cf8a57e5b ("tap: clear the socket file
pointer on release to fix a struct file UAF") misses a locking
adaptation for the older destination reader. The mismatch remains in the
completed queue.

Both the backport and upstream 602cf8a57e5b use this unlocked clear in
drivers/net/tap.c:tap_release():

     WRITE_ONCE(q->sock.file, NULL);
     tap_put_queue(q);

But 6.12 still uses the callback lock in
net/netfilter/nfnetlink_queue.c:nfqnl_put_sk_uidgid():

     read_lock_bh(&sk->sk_callback_lock);
     if (sk->sk_socket && sk->sk_socket->file) {
         cred = sk->sk_socket->file->f_cred;

Upstream instead captures the file pointer once:

     sock = READ_ONCE(sk->sk_socket);
     file = sock ? READ_ONCE(sock->file) : NULL;
     if (file) {
         cred = file->f_cred;

With UID/GID reporting enabled, concurrent tap release can clear the
pointer between the downstream reader's test and use despite its read
lock. A reload can then dereference NULL; this is a source-level risk,
not a reproduced crash. The later synchronize_rcu() does not prevent
that pointer change.

We are fixing UAF but maybe introducing another NULL deref ?

Thanks,
Harshit

>   	tap_put_queue(q);
>   	return 0;
>   }
> 
> 

