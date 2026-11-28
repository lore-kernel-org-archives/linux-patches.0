Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795886132;
	b=xReKrq9Ar5C6uIAcogHXlxGnG+gSrRuzJH61IYCD/HvLDuiTXReSVByoo/ZU6uFMkln7
	 8i4VuH8aXyT4H9+/IGeVu+/SfT07bgFcCqklk8loTUYGCxTtu8Br5wS09OkfCTxInKsr1
	 voF8pDxCyf0dIYFZqK1pePgNx5xHaqc4lFaQt0wlf2BZ0jMlgq1jh6S2G7y3f42KkoG5I
	 rPwt3q9/16NEZzJrp3Xfz9aV1bEQUG7Qk8pFNy9JX7Mnzo+uMBr60c3SvY6JX5rWhLzIw
	 2QkcGX5qadX+gApiE7QcPcqS8MhwJfjbxo5yplYB2ypysQ7jxzp7xn1F0oIxf7z8gxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795886132;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis;
	bh=aZG8999XE6Rlvw5u9ohd5PEwjS0L8PZpIy8NLJGeKsc=;
	b=IkVeOTUHJwQSpfDLl8NDR5moTFAxvoQiIaukfQqVK+pmthJpeg3fDBwU9RTOlaktT16u
	 jl4LbE1eL7KSpWLjqu87xSHAc9hv3U9ezN9+DNGylDr1+KNwiiUqOWlliioG+XbifPY0V
	 PShTwWw6QmsQUkXqmmGFJvN6yR/GOk54nfzzYgh5gZSAGBcRF2ej9AKZ0RoqMsVaA65vA
	 uNRU+CPV6T0YlMlDnfJuHCKPm2S/ELtPB9y1FzwDxZ4Q6USYd/XyHc/ivNXYFGOw3lOQK
	 aLmqy38/ZTyo3nJWGmk/ZqCQkq5uNEzArBG97PASBxdPvZdgrJbsEE72oGICpS0qEHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=HReRjbDp;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=OmMH+tcj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F08E8606A324
	for <patches@lists.linux.dev>; Sat, 28 Nov 2026 17:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F08E8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=HReRjbDp;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=OmMH+tcj
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASHF4OG1749540;
	Sat, 28 Nov 2026 17:15:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=aZG8999XE6Rlvw5u9ohd5PEwjS0L8PZpIy8NLJGeKsc=; b=
	HReRjbDpKxl8AftjJeLLrR0P0YGKp5K9xjOTtsVNW7K1unO7yf289fO82m4tsFa3
	c0oXGKOeVAwSuo2pxeUMYoBke0FKqBzZulxCxXAYt6W3uYSlnMQJCvJHMAjap5a3
	C8A3MEDOL/swfndF9XdBUd/xxZ0YwDzIuJkRrNlheLwHWcjNQcMs5UnbZs/zKZRK
	OUNtzpAtyp5plHWBBn7T/QEvfEj8qsa9K0Yu7hwYEaLX2BuoTwJ2oqFagmRrZ7Nk
	Ne6bdl4rzuXizv0pENMtEMeROdpmL/LHIRNXaULvdXd1C2L2OK8A/pUTM4n0I/41
	hYdzJg4A+AT0aJR4wP9iqA==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7q0b89rc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 28 Nov 2026 17:15:08 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASBTIrs3858066;
	Sat, 28 Nov 2026 17:15:08 GMT
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010053.outbound.protection.outlook.com [52.101.85.53])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4j7x4f57d5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 28 Nov 2026 17:15:08 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jYNWIsa9qMTfaL2kSptBrlovoWZCcbG8eb0E2x93TJyoJDKIcXObrFmqAKu0NjcvUWGW1oliEuta09nG9RJNH9N1TrHMrHSTMoC5W88Vy4nHM9ejrpy0qnVkfjDief6aYIJGOycSgNd2oSn/zo3g+XtRynYKM8CKBRCmJcnqW13a/CKT7+n9Ac3RUavVpNMQTO542K12TNDkWtxIHv0Xff0NQH5+X9SGsK5COGH6xQeB8NGA00GOY5pnhAUjBYvHC/BWE4M9Kr9BaMrJ/oEYflzPe4pGlOKNKVNnJgmMkS5PdrFjyEk6fbOjmfmd46xDQlg2hwf5W57rvs6u26Ir7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aZG8999XE6Rlvw5u9ohd5PEwjS0L8PZpIy8NLJGeKsc=;
 b=CfQl8YYFlPKfyNJsE7lgETS1tGNUIeFMlqKvdTWSbQZnPdDRpvjQ0FVRM2fO9kYuzXlgdKoS8mnQRJb7D/+ZwX9OdDRcCVfZUWFBftWkvwJUOIenNpwx1kcuG9p18tpwPNiTPhUI/MkZZgQJ+ct5Rmj6Zv+0CvBjFj+Zqu3jBO9Z7c6Db2wgQao/aGxp+pG68f9Hma00tyqHV17+6iAlep5lklP8jPUSSfzzmVQOe2Siw70Xkoa3dyW7/hA55SEUOKDxPDUOxQu6ClkdKeKBhlIkqTok9YbhJsMwQICVR0FUzespO+hu68CsdpHPtSA6gdgalXEkrljNqnAZHyDAJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aZG8999XE6Rlvw5u9ohd5PEwjS0L8PZpIy8NLJGeKsc=;
 b=OmMH+tcjq7BM40GloSzAz0gB6SdJlDbKwulncTdIZGGqavuMsVCXwcXH4Ka239PWWnXS9MRlJQNkYeAFKeZgeLTVvt1kdMlujEmXlPk29i37poLcdNSq5PEj/lmgz0Dxjs1z2MIQSKK7p9aC/FLRV1Wm8dTUlEYDSOvbRhLd8JY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by DS0PR10MB6775.namprd10.prod.outlook.com (2603:10b6:8:13f::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sat, 28 Nov
 2026 17:15:06 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0662.004; Sat, 28 Nov 2026
 17:15:05 +0000
Message-ID: <4b81813c-6a7b-4a1e-bb6d-6831e2358a44@oracle.com>
Date: Sat, 28 Nov 2026 22:44:53 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 002/816] netfilter: nft_ct: move custom expectation
 support to helper
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
        Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, Jaeyeong Lee <iostreampy@proton.me>,
        Pablo Neira Ayuso <pablo@netfilter.org>,
        Mark Bundschuh <mkbund@amazon.com>
References: <20261125143849.205329330@linuxfoundation.org>
 <20261125143849.271192413@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261125143849.271192413@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0090.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::6) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|DS0PR10MB6775:EE_
X-MS-Office365-Filtering-Correlation-Id: 510475bf-d186-45a6-ad5e-08df4d73257c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|10067099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261022113327099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|5023799004|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	8X4ZXB5XM/x40OkgfRmVGltRCdn1e03DQIQp/j8n1eak9oOKEGycxOSIkgvo0fEC9K5qXXXNnMWe3lkfYABDJrap44xUSIupBRIIPRWloDe+iDZ34LS0uVRzR7babii+f3BDdYAOfFiFn2VnEO5tssl5QmOQMSPEHYC1MdPXkExeLK4iPQAxF0FxgZJE9rruirg7W6Yle1dINLC0DScWBJKImwBE7kKDy/3cOFJD8CSRCekUYdo7w4dArNArfUHfM5kQlYmZP5CIlLEUAXxFQGpVZnFjs8wrSXybqQ5QfK6gCqv7E43er5ps5rv5S32FuB53T9zETZXhZOh0ZIZFJ12bBs6oP7aktnHOCBkw/OTmqKap7Se3A2QT+kIkFYiC8+77x3Pvv/S1lZADbHjo0rSNpYIAPHFJVcBMyB77ViWhbVsMHR8kIgMZP2dlzj7jPCZYyLgf5CBV+ca8mIomhk1qL+OQbx9EHHbtwv2Bbf4PiM3kxp7wS9DlfSPY01IQHUgbmHKt8PW8qYBdiyeuwt+AnQk7rQsuEh5mJ14QZoeudBqcXF25bcPq6P7NerMS6xb/p2BWvQ6VaezMf3YH5YL6ik99wJhiLbyPyhmk3FEVj6mZSlpRf/2RzJWghCvd
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261022113327099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(5023799004)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VW44K29PNE14bDhwb1NzTFRhaFYwMGdzR2tkdUtiQnVDalZOV1h5N1kvYTY5?=
 =?utf-8?B?bENtc2JOS0hQRjFTU2cweHM4U24yaWQvaGdlcDNSRjlkRVBMT0RvV0FPeS9K?=
 =?utf-8?B?blFBYitDT244Ukt6K2E2SDNtRk4wYzZKR3F0MDlpY0xlaSsyYndWZVE4eXla?=
 =?utf-8?B?ZWFjRUtldlpVVFlxdWVmYkUzd2NlNGE0My8rT2taRXlxL2FUZ1Z6ckNPYmVF?=
 =?utf-8?B?RU5aMHhRSi9wK2hIdEhlbFIyNTloY0ZWWTk1N1Bkd0w5Vm5rTmxaclllUFJu?=
 =?utf-8?B?SjZ1VUQyeUl4YmQrV01YRm1XbnhCMUxKdWM5cG9Vd2VPU0gxZEJmcFdQeCs5?=
 =?utf-8?B?NXNEMWZQN1hISUI4ZWxvZG84T2RDYnVtRjFFOHZKRWJubk4xSHR3QmhvcUtv?=
 =?utf-8?B?UjNPOGR3WWRIUjZxUE9EZFIrVWNXd3Fja29ucEtLVElSL2FQVWd6bWVIY0VF?=
 =?utf-8?B?QlB1aUNpdGl4VzMvRGtGQWcrWXpWdHJ1alRwV25jUVZEdG9oaHdiWmhQREUz?=
 =?utf-8?B?K2tnYTBIYTA2KzZFVXA5RkpsMDMzZ2JEOWJ0MUg0T3E2VXE3NmRZaHA3YktO?=
 =?utf-8?B?dkRzbW9IMHBwcTd1RmVHUE1HRlBDclRtd0VaYXRCejl6NHkrL0NoaHBZc3JR?=
 =?utf-8?B?ZGcreUU4cGVzYkYyczErc1Rxalc2NTdFUWpVb3NjeGVCV0M3YW1lelJPOWtE?=
 =?utf-8?B?TllrcE0yeDVJb3VjMVBGTFF5cTRxc2hKQXlZUWg5QkI5SU96UHVyWHBOVllW?=
 =?utf-8?B?WFhzbENEV2xQVC9KV3g1S0JpeWZ4RDZBZUUvZk5tZDFJY2lwSmVvMVMwb01X?=
 =?utf-8?B?cFFCakFDeHk4N1A1eHhOcjFEckxZZGNFMzNzUjdscWVqcjhuOG56T0o4VE9k?=
 =?utf-8?B?bHFrY0R3dytHRndDL2RNWTZrMEg4d2R4VzU2QTlyck04bEpIZUxIcDdBU1NM?=
 =?utf-8?B?c201Y0o1Z0VTZ1hCdkF0TDR6MDYyUG5hNGVkRjQyeDRpelpua2JrOUEzTXBK?=
 =?utf-8?B?R3JhdEJUMWZZOVAxZ1liSUo3V3lpUytEY09SKzFzdk02WFoyaUtCTmNkTUJv?=
 =?utf-8?B?MU9HRGhldytjZm9GRUc3VXRna05QQnJFZ3UvWkZxU29qUjE0Q1orc0F5dmNX?=
 =?utf-8?B?VUs1L3YzK29oVGpFKzM3OEYrOVRmK0FCeGF0a3pQbnBxcE5UbFpmRVBSc09H?=
 =?utf-8?B?RjFhMFpad2FDSnE2dUhGL09KYnQ3ak1yUzJLcWNQSFlVS29xZ2FaZCtuMmRq?=
 =?utf-8?B?REduaGw4Y204WGttVkhCWGFIVXljYlc2ZUtpc1F2T1hBdWoxenFIbzJVZ0Zq?=
 =?utf-8?B?MUVWVHFzWVUrcWh2Y2hrOXlnbjJncnhSeWJnSllqbFc5RkpZdkJKSFowekNm?=
 =?utf-8?B?ZnpDaTRxR3JycnJrckRCdERBd3lXbFZsa09FdXhvWTdyenpnSThrOUxQUGRl?=
 =?utf-8?B?cHI0SGJIYUNQOWh4Y1dnWG1zRW4zakpCb3ZNZlp5eWl5VlJTcjRFNFB3NXN0?=
 =?utf-8?B?K1ZCQU1xcXJKS3Rab01wYU1GUjNSMUJuQUd4Ylh4bTBXdWlHNjVFWndpR1FK?=
 =?utf-8?B?SlVvR0l4MS9Udy9LeEhjTC9oS0U2YkYvZGVGK1JGRkpHVXAxRjFTOXQxbkRq?=
 =?utf-8?B?TitWUFN2a01hb1lTNnlMMHJDLy81Q3RuZm0zdTgzV3RNa2ZYMW9RRm8wN1oz?=
 =?utf-8?B?SkpFVEhYbDRJeHU5Tm1BRm45bS9qNkhUSGV1ZXd0eERuM1VWMThGckhaMHhM?=
 =?utf-8?B?UFIzNnJHUytoNTZtRlJMVDl5YS9mZlhYKzJGQlI1MS9JWituN25PMzRuN2VC?=
 =?utf-8?B?c3FiMDFUTHhjMnZIdEhpQTJHbUJaQnk4N1RnUFhlUUxvQ1ppaFB0cTBQNXp0?=
 =?utf-8?B?K1pTMWVqWWJua2NxUkUwYm42anFlTy9JZWFlWVorRlhHbEo2U1lOMGdmSXJq?=
 =?utf-8?B?N2FhNk1kYWlqalJ1a1lzN2lkc25henpwbWVVREpIaDhMQXE1dWlZOE8yOXpo?=
 =?utf-8?B?dEppNXNBM0xNUFFjK0NaeHdkYWxwRUJsTnFjNzZOQ0VDNW9DQXNMSmx3ZnNZ?=
 =?utf-8?B?VE55cXdPRG1sVjNGVnlHYWZPcFBYRUI5Vk5id0p6M3VnMUNlKzJldnhSRnl1?=
 =?utf-8?B?MmpndnlvS3dtQk9GeFVLc0FXa25hMnBib25sT2NWeENyT1JvQlRLUFhKeGdZ?=
 =?utf-8?B?c2IwTU5sTzNDazNFbTQ3WUtVVmM1L0d0M3RiaC9tZmJHUTM4cEVhZnVFN3Fz?=
 =?utf-8?B?S0VjREVEdTdoNGx4aXh5bmhYLy9yWjdsN214K0ZMWjdxZ2hUU2ZrWXRaYWc1?=
 =?utf-8?B?b0lsY3NxUkVGVGVHWXBxbHJaZWNDUW80SitSbG12dUg2OVRwVlhUTlFQcENy?=
 =?utf-8?Q?9HhiHIFloCOv0sNJvg5r36IcpQdQuP/qCRSC9?=
X-Exchange-RoutingPolicyChecked:
	l+ZGuKO0QGdxddZJKWj6jgKVY+6x2nOE4Vo6GjUIO67JJHh6NnoMSexH7zjyxv74WE3BmmJ0bRK13M6bJDltbvyFKVVRN5E6HiN2hD/n6oJxmJmB2eK67dMlp470iQjN1oBgUIMzp7Lq/eDOZTdC5boj+njyKLUd8fX82tgBvamyt7kd1qs/lXymMZcfGZ6ya5lQxlLee4HOlYzMGPfDOM4kvjv0Rcjmq7UFyC63+0325UktSDgoCBjqO6xLI7fmfQHaKqa8aiIQ6pIEPE9vFiYyNeQaBcZLsu9No+SpRd2j/JhDeyNYk01lBeI6yNVR81ZXHsf/OuArampBLsZ2lQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	usVOtRZl4I6mQyrS+gjEb7mpueA8psPBVFrEOp1RT4qy2BIa7QLhrDTSN09pge1yw/othucQjrss6GNvo6ar73ElakyB9Xcq0xP3sRppWhKk8XUzAeF1l/sy/T6bKV4idlp4HtjXWqGfjeLT9WEfPGwOLvRD799vHS/4fS0el80PEEXCJbD0XY27MmJlJHOHJ9Nvp1ldi8+m7OpY4OV2cqPJ5COio9TVBioYLjaOjmTd0oLSuvDlW3Cmlz5pKZlsvjtxby53qIfJBVOc2Wrnu+PH2HhJFN0qjhOmbTkdbAA/MEPEEFFES05LBd5UbFfgJRjm0SFSs6emzzl4LIMGYP+O0vAV5K2r6lhUSRJTCeDMl/xJ5kvbfQlR+F8h9ncpmo3RWnylGDHNKaenk0utoJGd3sn5fWJBtnQh9syEpDXmIxV3axcwp4n190UoCc+wkSqe8ZPh/pXdVYgxguxVxdGA2sQWMWYxMSh4A7AiM8u/yTk7NxMpiy9xqBzyzIq7JTuQpRrm2Umu8f3C1AVm7biojfvQQf4Cm38zlZCrIsXMiJW6sXo68Y4E9hJkBZEniTcsUc0HoLLOixQLEBNwhRtAZWOrkcfIWJx8QKtOlno=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 510475bf-d186-45a6-ad5e-08df4d73257c
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 17:15:05.7045
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZFUomw9oVpzdqlfKYkTQjLPqnM8sYEl7tzLktpVjaT7kwgl0+dO3rZ/iKC5yumK3NS3SfHeK7f2zOyh9nNXMgBQopRY8lJ1Xwi3aBdLwEWddRcp/LaTNxtpZCNJoDIyL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6775
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-28_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 mlxlogscore=999 mlxscore=0 malwarescore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2611040001 definitions=main-2611280068
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA2OCBTYWx0ZWRfX1OuZaSjlyLJQ
 76zoLgkiI8fKS7V0kdbjfLn4GozegAa2csFZke73yQ85F6d4NZY+eGA0wbSSF9T3E2DELJhmRQN
 IBsqnoMrkm05NxXJKzV3NH02giKlxHGGKy/UBBCNJQDobllZjqibJ0+q9m/e06Xc7+4t8LobLTh
 VLh282gDz7jKKDzkPKS3YbZJbLUT4heE9GN55yJ1h6t6DqP1jJQbALYbTPG6Kq+NNrGfBVqczmG
 1hWa5a+Rx/YRJ+sIp92L/gIgBdCydIEgiUOjdXeuJPCndtrCfwwT/H5lCWVPcnCnDOXme46OwAP
 n53hovm0AgmjsdXc3Eus48v3LkcEmozihBYOaikGW0o8XjA83sF9GcUuMRaNEIluWrCSYGfa/vF
 d6VJYiZgio0vRMpQ9k5SncYiIlaijG6VB3fbdAQA5eeq2dPHDKk0B+JkMPN64/I9Zza1AvU6ho5
 Jl0cWg0F1eizr+VC3BAkxMqCysZxafz7j2Iv8Rls=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA2OCBTYWx0ZWRfXxBfOj4lER1Wu
 1dHYlbkwajSBmQs+/NCxkjFbCUSxY+Hmz1uDIaI7ICdGe58REuwGqo8AWy0IB882J9DX1ngYakO
 QItn121shmwzHrrDZ9oX1bwhHhzbUoAjPfIgZpDZC4DomoqrsocJ
X-Proofpoint-GUID: F-H1xYqltO4NXPKoZESNvzY-ZT1GEloI
X-Proofpoint-ORIG-GUID: F-H1xYqltO4NXPKoZESNvzY-ZT1GEloI
X-Authority-Analysis: v=2.4 cv=OO+yTiaB c=1 sm=1 tr=0 ts=6b0b0c1d b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=BqU2WV_vvsyTyxaotp0D:22 a=bC-a23v3AAAA:8
 a=3HDBlxybAAAA:8 a=vggBfdFIAAAA:8 a=VwQbUJbxAAAA:8 a=7KCOOp1hwXTkaIIAEgUA:9
 a=QEXdDO2ut3YA:10 a=FO4_E8m0qiDe52t0p3_H:22 a=laEoCiVfU_Unz3mSdgXN:22
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12101

Hi Greg/Sasha,

On 25/11/26 7:55 pm, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Pablo Neira Ayuso <pablo@netfilter.org>
> 
> [ Upstream commit 3679da4ad8be84cddaf40bc307fef1fe13e051ff ]
> 
> Originally, the ct expectation support called nf_ct_helper_ext_add() for
> confirmed conntracks, which is invalid, triggering a splat. This was
> fixed by commit 1710eb913bdc ("netfilter: nft_ct: skip expectations for
> confirmed conntrack") which restricted it to unconfirmed conntracks.
> 
> However, early insertion of expectations into the expectations list when
> the conntrack is unconfirmed leads to stale entries pointing to the
> wrong hlist_head through .pprev due to ct extension reallocation.
> 
> Commit 7c9664351980 ("netfilter: move nat hlist_head to nf_conn") moved
> the nat hlist_head to nf_conn for this reason:
> 
>       1. ...
>       2. When reallocation of extension area occurs we need to fixup the
>          bysource hash head via hlist_replace_rcu.
> 
> I'd rather not increase the size of the struct nf_conn for this feature
> has very limited scope: only one expectation can be created at a time
> given expect_clash() will make nf_ct_expect_related() reports EBUSY.
> For this reason, relax nf_ct_expect_related() not to drop packets in
> case expectation creation fails, therefore, expectation creation becomes
> best effort.
> 
> To address this issue, add an internal ct helper and attach it to the
> conntrack entry to streamline the custom ct expectation support with
> existing ct helpers.
> 
> Expose a new nf_conntrack_helper_release() function to release the
> internal helper that is allocated and attached to the conntrack entry to
> create the custom expectations. The nft_ct module removal always waits
> for rcu grace period, then the NULL helper callback is observed after
> this.
> 
> This patch also restricts the creation of expectations to different
> helpers other than this custom helper that is created for this type of
> expectations.
> 
> Fixes: 857b46027d6f ("netfilter: nft_ct: add ct expectations support")
> Reported-by: Jaeyeong Lee <iostreampy@proton.me>
> Link: https://patch.msgid.link/20260715144755.00ea7dfcd9f@proton.me
> Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
> [ - ac46f3f35b6e ("netfilter: nf_conntrack_helper: add refcounting from
>      datapath") is not backported because it reworks helper lifetime
>      around a datapath ct_refcnt in 9 files, so one static nft_ct_expect
>      helper is unhelped at nft_ct module exit.
>    - d4beefc90a66 ("netfilter: nft_ct: support expectation creation for
>      natted flows") is not backported because it adds expectation support
>      for NATed flows, so the moved expectation code has no NAT
>      follow-master part.
>    - Context differs due to commit: 6031487d4e27 ]
> Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>   include/net/netfilter/nf_conntrack_helper.h |   1 +
...


> +
> +static const struct nf_conntrack_expect_policy nft_ct_expect_helper_policy = {
> +	.max_expected	= NF_CT_EXPECT_MAX_CNT,


I ran an AI-assisted backport review, and the finding looks correct to me.

This backport replaces the configured expectation limit with a shared 
maximum of 255.


In net/netfilter/nft_ct.c, upstream 3679da4ad8be gives each object its
configured helper policy:

     ct_expect_helper->expect_policy[NF_CT_EXPECT_CLASS_DEFAULT]
         .max_expected = priv->size;

The backport instead gives every object the shared maximum:

     static const struct nf_conntrack_expect_policy
         nft_ct_expect_helper_policy = {
         .max_expected   = NF_CT_EXPECT_MAX_CNT,
     };

The backport removes the evaluator's priv->size check without replacing
it. A size-one object now supplies 255 to ctnetlink's eviction check
instead of one. The supplied tip remains affected.

I think we should drop this patch.

thanks,
Harshit
> +};
> +
> +/* No need to register this helper, this is internal. */
> +static struct nf_conntrack_helper nft_ct_expect_helper = {
> +	.name		= "nft_ct_expect",
> +	.me		= THIS_MODULE,
> +	.expect_policy	= &nft_ct_expect_helper_policy,
> +	.help		= ct_expect_help,
> +};
