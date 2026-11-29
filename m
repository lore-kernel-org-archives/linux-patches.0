Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795938094;
	b=DLNTu0bM/F8lYhlJDkgkG0EAZIjPeTa1itMT8V0gygmqfx5I38G70AkFThUBxrPWUdvx
	 Wm0585B+R1sVElWxCvlEqP49p4P6tiGQjPSRmuAlXqVGOFHIdpIqEnOyKIX9P1KA8LT6b
	 PKyf158JKQLFr9gfkWwiktu/bYjSqUzrDOrOPLDrmQIU4eMh6DQTDJ2Bnr1PyMlwjQFgW
	 xtlpwRi+Y1BbKde8LCRRpH3fhokYhDtA+CxJaQ06vZsPllHXdYH1AyiEzF7GE15eN7qz6
	 IRkyePWxVwBR3XCHpFUZYLp9FeLd0ZA/xYdmhSUMoe2oqBcEzhdmrCeTGM+ylX1oQlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795938094;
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
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID;
	bh=sKu/su6YI8zFQIS+9isGU+kpOGSlXroW0FeCB22ZIoY=;
	b=LMvZWMQ3RDEtXDbLU7/5bxQuZozRfVFH76DS0lIva2brvpN4eRI4FD6UQEJVIpoSXCWD
	 GSSxvch4Y7sXTUxl4vpovvLZLZ7qi3ba5w1klZPVNaZyGzUePEm5Ywqb4PzR6d+VQip5N
	 pFyOyclRlXV8lcKOi6PRYE/lOYwvOjT76nlkewhwrrU2HmXUHAFCzs3KBjrtUGbKD8mUS
	 I/YoIMgW4HyRecxu7iY+lVckcDMuiiDxH7lOizx5omeU6jny8rA9fbmELjTq61qK2pG8V
	 fpkKOgvU0JaX81bbOXnggS/iQvi5ZR6qLX2hf/+TvDGuIMC+O8AM77Ygd6Mhe7Z/cCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=gY0r9xlb;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=vyG51JuT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 349C8606A31C
	for <patches@lists.linux.dev>; Sun, 29 Nov 2026 07:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 349C8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=gY0r9xlb;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=vyG51JuT
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT7fF7o2312070;
	Sun, 29 Nov 2026 07:41:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=sKu/su6YI8zFQIS+9isGU+kpOGSlXroW0FeCB22ZIoY=; b=
	gY0r9xlbBNdLo6S1MFkqnQdax9l13GLbh0SOzZ2H2gJv1wOh+Bu8tmjmvmccSzOE
	IFYWXpUTHbGsFVAALrzPfEa0ZtvhceuUb27Yc9qlZ+oqj+74uU/mOU9akViehHxk
	aPfrN6xNUo8w9iU6lgdrf2fLdhacjGsWwkKtJIV42+LLLP/e4c4nvuunoFXF5Cqj
	y7A6nRe4GnzFjl/NoIWXzTxQX6CIbBkoP79xNCBBcwo+XUBcnhrBznUmlr/U/rsC
	bvVK5rBBuI856OVX/K8esW6lEY3oVeE5DDAS8AigMxXKsf8j5LXOuNx4D1zaCo8C
	Q6LEE9Y34pblYojw5TBlOg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7nhy0kxm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sun, 29 Nov 2026 07:41:15 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT4JCaA2066322;
	Sun, 29 Nov 2026 07:41:14 GMT
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012004.outbound.protection.outlook.com [52.101.48.4])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4j8804xuh3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sun, 29 Nov 2026 07:41:14 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZiF9NxbKbPd6bldMeLWJ7v1Jiudc8ALiBaQo0oI7NBaUV4CNVEifyOvwyvkPPxFZxPDqFPkHvsiHv0Di2LaCwptEAD5QSozAwhkcJcgYIPUXlMTn0C/BWOG3CmcKpXiNYzQhPe7FfEY0xOweNWi9cIpaeH4VqNoyuMtSz0M7V4kAwpsbfNYM/PJEZzGWrVU4Z2bVo1TPEh2Es04V9jkwIcsTsjCHNLu4dk96Grh3Giz4MwLyCywmI1fZboWOX0xpPFpw7bdWNiuYo/bZyfM3IrZh8Jntc68VKRGDOUEZALjL4T+ZV/JTiLCLBPVoqWOnyiRMDLU0a7+E46arbgIzIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sKu/su6YI8zFQIS+9isGU+kpOGSlXroW0FeCB22ZIoY=;
 b=cSEDtHF2MonlnDGk2mVCqZQIA/aykJDgHqXeYd4bRdni3po0Y90Ed/zTFI5kVYZYra9bt9BrqO7f0yDp0h57AAfzg1a+z6n+IPgjKrTfFjWvVVL+EHdTX7Hxu2oae47OxcHMXn7iLsVGYyzZFq1PGVrglZQ5RL0Sb6gSU7MvHeb907SpJAfcM8jI4Levw8shV0XVNvgFWwYSv+Ws8ocqWEIWU51U4ALDmEM2nkvZxCrVeEdb4PV+CgatW72c/LdcI1QIr/nw6a0srINVisugyvjyQFo2fyA1tHr29Baly0Mwg7XjR5JcMNt2rHxenhIXNoGGVlVXJ/9XC1u7Uc3CqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sKu/su6YI8zFQIS+9isGU+kpOGSlXroW0FeCB22ZIoY=;
 b=vyG51JuTmGhAjp4kHpxubieeEmWEbzOXLyjyDDiUvcrcWAHK6LfSCzeJFTWrLeF8Ajs43ozuUHXUdKJjCTqHN2JANvgw2LRNJZ/nqHRVjmT9W2Fb+kdkkKTGKT4MRGhZ4fliIEqhc+c/zwcUp4E4IMC7oVO5DhlqrzphFtzEZr8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by PH0PR10MB4631.namprd10.prod.outlook.com (2603:10b6:510:41::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 07:41:11 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0662.004; Sun, 29 Nov 2026
 07:41:11 +0000
Message-ID: <586ad026-01f4-4b7f-afc1-8c4e6bac55d7@oracle.com>
Date: Sun, 29 Nov 2026 13:11:04 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 002/816] netfilter: nft_ct: move custom expectation
 support to helper
To: Pablo Neira Ayuso <pablo@netfilter.org>,
        Mark Bundschuh <mkbund@amazon.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
        Jaeyeong Lee <iostreampy@proton.me>
References: <20261125143849.205329330@linuxfoundation.org>
 <20261125143849.271192413@linuxfoundation.org>
 <4b81813c-6a7b-4a1e-bb6d-6831e2358a44@oracle.com>
 <awtQI-oB6jp7z7Qz@chamomile>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <awtQI-oB6jp7z7Qz@chamomile>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0296.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e7::16) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|PH0PR10MB4631:EE_
X-MS-Office365-Filtering-Correlation-Id: de97aef3-7828-4cc5-25c4-08df4dec233e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003|5023799004|4143699003;
X-Microsoft-Antispam-Message-Info:
	Z9tMhi7VE3Pzwc0CkahDtPEg7bd0feqAqt56SWpSorq7J+7D8W41npMZNgXZGKBGYDOPr6sh11oC7JyvZxtXRG0Ck6DkSY6NJ+gZyW0Mywgaje4UlDPaKoXQMV7lX6dncX9xW7Fo81qjXPhvliEKYQYme14kN0eiuaD+84d+bQPNPKCDZVjTD05gzFTp43/dS4W86qc2gU69Dlgo09IWY5TQs0YbRI7MQETtlsr2TVdAI4QoXpegfNsn0j1+027EpKHEAAFukye169PmM81SdQtGGwGEWZ5zZYqmrqhZg0z6oUj6vyIw+c2asvhBCQJ1q7SMkGawsIVANLCccDMp+oeJqo6l03ZJ0GqTEqOaoJG+VO/Qc1kljMutjq6s2elJYB1JCr6qUT2mGAxoYoKcwXl+Up6kSQqey9Gxb9mB4f+aGStKmLgU5ur6CdLxGoFFz3QyUa36IwVYLk4yAr0Cet3kChtQxrRdGyXYkLWTvUSpgbJ9GkW4e2nOpZNdqZoISNoLdF0/Kj+S7hsuzoIqxjStNQSwBvRaaIiuaU5DvrkNMVC9k9VYXvHVbQZm43YIEFdJPlZuVWv0CuFuqBqprKHIIG3/m6aZJojpgWYX4KqDoyF1WEJt4NK5iHNHEUM2aKT84oeexfE/WVtQOIEf0K2d0QElHJLpCKIvBqadgmM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Rk1mN2tFOWlCeEFoTU1wNmI2TmI3clJza0FCOEs5eDZEZS9UNDZjTUpvTmNV?=
 =?utf-8?B?bGpvTzRZMUNadC9KWFh3ZFVjV0R5VFVMdjlDS1VWWnpvYnN1b25aenJrZE5D?=
 =?utf-8?B?RllkYWt3WFJGWHdJL2NFWGUwQi9zL1FaT3VhcVhqMmJDbDR4blY1bGIwcW9x?=
 =?utf-8?B?WjVWcXJmN2hucE5ta3ViRDBlZi94a0Jkb0lST0w2cjlwYWx0dDFzQThSTE1W?=
 =?utf-8?B?VnZyNnY2Z1I0enphMVpUcU52M3l1dSs1NDBhR01tYXZNQXdYRGsvNUw1VUlV?=
 =?utf-8?B?RUNTemp3cUhMSm1XbHB4Ti9JYU9QMUd4Q3dHNGdSV2RoYjJSZlFZem9KRkt2?=
 =?utf-8?B?Vnl6VkI2ODNoR3FUa3dlZjViV25QSVFRdjlWN0I5Zy9BM1psWCtrN0t6WkNK?=
 =?utf-8?B?dlhDTXdpbXE4TWlEa2kzQUtHMEI2Y3FxV2xZdE1KSnp5cXNFK0FFMmw2NU1Q?=
 =?utf-8?B?bitTUnF6SWh0QjdQb1FhdEo2ZVNtRjdlWGVOeDlPb3hzSU9oRSthVlVVb3Bp?=
 =?utf-8?B?T1ZMSis0dXpPbG9KbDlVTU5icDVJdkhlTW9TWnZMZWsxZXNSa3lLTGpFL2Zu?=
 =?utf-8?B?M3NRMlZkYm0wUWVKWVdMOEw0NytyTDhVaWsrSCtNVjBxcm0zV0p6NWliUFY2?=
 =?utf-8?B?YWRMdDIvbHdjTTBSdU1JMkdRejJSSnFXTGMvK2VyT0g3RU1CMU1rOENsNnhY?=
 =?utf-8?B?K3dlU2JvRkZ4Y0k3dkQwQWsvWEJPYlJZRHppbzlDNXlaSEh1L0NMVHg2QldL?=
 =?utf-8?B?YzVTaGdnejRYT241cUs4c1hYcFZCd1hHS1B0Q1gyay9JR1ozS010ZWQ0dFho?=
 =?utf-8?B?Q3Q1RDRNaysxTjBCMjVyNE9SakxOemRxTW9yZkJpazg5a1VmVytQQVJOVU41?=
 =?utf-8?B?czJ5bDVCUHVNTnpYSDRTamhwS212Vlo2a1dLSEp5OVdFMk9yMllGSFQ0Y3hj?=
 =?utf-8?B?V1lGNzQ1UDE3V3phVTN0YVB2VkZaRXVyeTNIcHhOU0ZnaXpQdGNMZnF6OEdh?=
 =?utf-8?B?YjVJcmhwUWlFWXQ5bUxRS3VsVHNPMnVNcHRpTUtsaExBQmlhYUFMMXZtckpD?=
 =?utf-8?B?ZTNHd1FyczMvK1FDdzAwdnRDaExhWXpHUWprQ0lINE9MRXNrd3luK1dicEZF?=
 =?utf-8?B?Z3lBU0NwVC9WUmU5Q2ROU3dZYnFkQTQ4S2pTSDUweVE2eWhyeDJaWTBoVHJD?=
 =?utf-8?B?VkFtdEptTGwwL1RIS2JLY0hSaGsxTVVzRWI1RTVCSVg5ajU3NkZPRUx2WUpx?=
 =?utf-8?B?cHBpZEhpTis1aVJHUlg4VW1uQU1YYWhFU05sRjFSSTRRZHo2eVZNakUxODhJ?=
 =?utf-8?B?NXBhbFRDU2tYUDBSVjVvaWUvaVpxRkRSeUl4cmxIZlRLWDVoWlZMcUZPSGk3?=
 =?utf-8?B?cVRkd1dPSjFuRkdEb0NBYm4zenhXdFJBbmdqcG5XMkFWaDAvdXBWQ1hpbURH?=
 =?utf-8?B?VzZ2cXBKd1B3Z2ZlamU3cXdvdC94S29uVFV3MkdlbDI4ZzhGck5SR0gzdWhl?=
 =?utf-8?B?eFlWQytwS2Myakw3SCtxdU9hMnEzMHdJN1dFUTRaYk85Q0MxM2JhMldrNmdO?=
 =?utf-8?B?VXpKa2d0T2RseGJNcHV5c3BxeUpuR3FMREhGTkpJZmxVOUxRbENaOTEwb2s0?=
 =?utf-8?B?WG4zVzhEQnhPZ3F5SFc5OUFTTGtwMHFEd1lYRkZGV2Q2cU5ialFPNjNoQ3Jy?=
 =?utf-8?B?dGFkZjhIZkpDbmNqbGhHRlQ0V3VzeHh3bmFrYzgyaWZwaGpTZ2JBend4WlZw?=
 =?utf-8?B?c1JkeWIyVUJtM0Z2U0c5YXJSOGgyclBzeWxTRS9LbFdFdlE0b2dKSFJkTzha?=
 =?utf-8?B?eU5tbFZ4NE5wNjZmdlMzZ3JBZ3diQUlGczhZSksyRkF6UUdnQzhtQm5QaHVF?=
 =?utf-8?B?SUhGRU83OUl5MFNzajI5d0VSNjlsS21TRnpNeDN1OFhXZnN4aENzMWs0K1BH?=
 =?utf-8?B?QjJhWDQxbFpyWUtDaEkyYzdReHM0Rmh5c1pNWmlpNGFjbHlpbUZyMlVQclBM?=
 =?utf-8?B?ZS9YTUxGRWRaSktwWHF0ek53SElZYzdteUFRVHdyWHh4cDhvaTkrYVpFVkZk?=
 =?utf-8?B?dzA4WHpiREpvVlptWG9KYlFpdWRuMk1QdTZxZUNnSC9VdW1pS3ZRVUxqMExa?=
 =?utf-8?B?UXlnOGp4ZDR6Q2NxMmVyNkhYTEVOVURaanhoZCtIcnl0WEFzMjZUcjFXWjlr?=
 =?utf-8?B?V09XN0pBTTlucHpxUnYxWEhpSzU1WUNGNkhEbHN5Q21HeWg5OU9zMnhOVWZs?=
 =?utf-8?B?dkdiU2d4ZTQrNFRINnRWL0RCdUg0TTRETUoxL01waitQcld4dkIyanJDYlUv?=
 =?utf-8?B?OEJESEtOS3lwMVVGNXVyQkV2cE1GOEl3OWVhU0NvWUNKMVQvYzJqWHlJYVRz?=
 =?utf-8?Q?BghxXr9gCHKJNgRP6rP/yFKQkDux7XrQbTXkc?=
X-Exchange-RoutingPolicyChecked:
	A0LhhHNBqovSSe5mvvVm8IfhRxjJfhDG/hXkVltP3yQKFgemFv2GnF+jU/qxBm7j/yX1UMgrYMpXNhtxc1VxQNg7bU2cdftG+9hz10jrrHvb0Wf7dJoJPanTgS64nmLUij5bm+e2QbCQETV3lu9Xk4YyP0ey9bmdT4wDISU9q6eY1CoL6n19z4+K/1f8v/tM2dFz9GXr1iASr8FhtnYwrt4bzcV+6lMrjHOsNeJH0DvUljcVEBzuQHndz/sJ25QRwLRTVPQ95P7xzzHeXzABLyeslUxccrxMUo8dQEuXdYv+DTmug7iB6dZbqtp4cBbERTYwBaLXytU0/L0WbH0BlA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	z4EovMGnXyArmdkAscqKwhOIpBi0tO4Lat+h/bJmv1rIdOUPvv+iyjlJ6YemAByyh+Bzg9++wpQaVs/1/qxgd5+1goJOYcA+1CT2zu4hzm/p3pkY/56aSP3Hhwv6Xirybl4ig/yeMz3mpm8uOiQDbfFvHI6tY+S1v8EO6kaBI96X/mTrEcfRjPxJTnaRelgSivsk21fz8XAZDOIT0yA9Fry5sUJTnJetelRnDS0ZdFx8jsOS4x1U6oHgv+nCIJ/G5kyK3FurswXB/wLt71I7RRoFOuqQyZ4OvfveuCdeaynioxBcAzz2O8WqiDvGRzXI9b0GfPfFN6O1ONt8HJYYG8PR9v9iy573d9CP5MmQUHT6TGEde2cn1AVheiUbc/zf3yB//d3s7uzoQgBIlQ+RDsbus7/OYccVkr4jAOBjxhFuyBJXMmzfLCFJS8qLVmhns7KJ6RN5+OSb45AMxazQeL+gzwys21RgA6IMdQEG+EkLPlsoKYDVyjzdhcKCYJwPIOXZEN1mG2QbCUCgw1aOyV3rKPBpdc3iirbOHlLecqoT5Yu0amIfD8js8LVw5Q1F8/oY0QFTbIXU6BHHCnP9be0ZP1YeIjwIJorwVU34olw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de97aef3-7828-4cc5-25c4-08df4dec233e
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 07:41:11.1341
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q22DzP/HHYaW+TySipgLlfeUlLhzIkCF4r7ZBTlQKZLgX2jVgGfHqL4e45f8UyDbFLtCB9uwWBhQn/4F8v9E6Vv10Bb9wdiszCuXwqDgk94bSJ06AXuRNSyUQ550/tjc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4631
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 spamscore=0 adultscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 mlxscore=0 mlxlogscore=999 suspectscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2611040001 definitions=main-2611290029
X-Proofpoint-GUID: fEqOGK0J73MleIapihYjf1n1smfm5RPU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAzMCBTYWx0ZWRfXzgB5V8ZWwZxZ
 +IuHb+BF2NUPDzXOdAu48Anb3e6KERD7s676Z7mTKaegZaMx5n3cK+h5fO8odaw7S6At3QJMaUb
 UPowdi611d+Kcl2K4a6Rjosyba4AOOzHyLrvzpEiUNf2+lnaZEbw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAzMCBTYWx0ZWRfXzQkYYlEI/iNR
 vrmC979Aj9gF5fFYoYlYdtcqXuPTxi2ZuZTPjCUAiZFjyY01pU4z38vEJPP7nankAPAGgeHd6Ug
 qMw/GK0rvEBf2IHuc/I4VtHEdgRObhl10drR101w2lsFz/aSe7F5QSJMSj2D3qVKOFq/3Mr8QCp
 kYzdIn3Ln+Na/kizX7ax0PqwksN1OcEKCTfanfb6znkRKnKGt04gdf+7XVge/x0/tH15BY4rAkh
 6mK9vfHRmnK6mRQgFYftPXZERyyO+RDiy8UWA9WFn+VSlfwWRH0x0OOyzMGLTxM2Z1yRsIgDvn4
 sUNPY5d8NFbEvOAPazvV0FbKlRUmmbGqm6YITKOkjD/4Jlv4NfLvWPCCvJzClO1vsknEvipR4FL
 5ebGDCJ02XLc9ge3QdZeyvLDf0Xy4EtIl9URMttlmhghYW/L8KmkikA+zhZQNg85r9lurdNzxLU
 ICJ8SePnqscAwNZW4AwVkB8YP/p0fsv+jMRHEuFo=
X-Authority-Analysis: v=2.4 cv=RZ0FmFtv c=1 sm=1 tr=0 ts=6b0bd71b b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=RD47p0oAkeU5bO7t-o6f:22 a=ctYTNooW3m9quiGx_NUA:9
 a=QEXdDO2ut3YA:10 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf
 awl=host:13532
X-Proofpoint-ORIG-GUID: fEqOGK0J73MleIapihYjf1n1smfm5RPU

Hi Pablo,

On 29/11/26 3:35 am, Pablo Neira Ayuso wrote:
...
>> 
>> > +
>> > +static const struct nf_conntrack_expect_policy nft_ct_expect_helper_policy = {
>> > +	.max_expected	= NF_CT_EXPECT_MAX_CNT,
>> 
>> 
>> I ran an AI-assisted backport review, and the finding looks correct to me.
>> 
>> This backport replaces the configured expectation limit with a shared
>> maximum of 255.
>> 
>> 
>> In net/netfilter/nft_ct.c, upstream 3679da4ad8be gives each object its
>> configured helper policy:
>> 
>>     ct_expect_helper->expect_policy[NF_CT_EXPECT_CLASS_DEFAULT]
>>         .max_expected = priv->size;
>> 
>> The backport instead gives every object the shared maximum:
>> 
>>     static const struct nf_conntrack_expect_policy
>>         nft_ct_expect_helper_policy = {
>>         .max_expected   = NF_CT_EXPECT_MAX_CNT,
>>     };
>> 
>> The backport removes the evaluator's priv->size check without replacing
>> it. A size-one object now supplies 255 to ctnetlink's eviction check
>> instead of one. The supplied tip remains affected.
>> 
>> I think we should drop this patch.
> 
> No, this feature is actually broken if you run it.
> 

Thanks a lot for checking.

> You cannot create more than one single expectation anyway because
> expect_clash() will not allow it.

I went back and tested the specific ctnetlink case in QEMU on
6.12.120-rc2 (4d01a7c6afd6) and upstream 3679da4ad8be. I meant this:

A size-one nftables object first creates an expectation for UDP port
40000. We then send IPCTNL_MSG_EXP_NEW, for the same master conntrack 
but destination port 40001.

The different port avoids the tuple clash. The destination comparison
in __nf_ct_tuple_dst_equal() includes:

   t1->dst.u.all == t2->dst.u.all

The request then reaches __nf_ct_expect_check() in
net/netfilter/nf_conntrack_expect.c on the 6.12.120-rc2 branch:

   p = &helper->expect_policy[expect->class];
   if (p->max_expected &&
       master_help->expecting[expect->class] >= p->max_expected) {
	...
	evict_oldest_expect(master_help, expect, p);
   }

Upstream assigns max_expected = priv->size. The backport assigns
NF_CT_EXPECT_MAX_CNT, which is 255. With one existing expectation,
upstream evicts it; the backport preserves it.

   6.12.120-rc2:      original=preserved incoming=expired
   upstream:          original=evicted incoming=expired


The ctnetlink request succeeds on both kernels. Upstream evicts the 
existing expectation, while 6.12.120-rc2 preserves it. The newly 
inserted expectation expires immediately in both cases.


> 
> So no, the AI assisted report is non-sense.

Sorry about that. My earlier AI assisted review based recommendation of 
drop might be too broad. Thanks for checking

regards,
Harshit

> 
