Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795887360;
	b=dAQgbbCSeIXsQombDu2+r3dbXK4OP/mwrM193ZeQ6xFmG/FsbBBJVuHOjZTf97OaE8kP
	 Cef7SoKP8XE7ZxQlsATNqnFGF1EZ02zOiv4ziqpbeG9oJZz/vKt2dzNA2PppvH+VKPo4Z
	 Kx8uHwtFXswR4BGzuZu4YF62Qq5VG4ER/Xcidb73loii16dZMNvMVLynf0BjTOxsRSaA6
	 mH8bV28eDnl6F/b61FJ7EKtdInL1Sj/fCjbfuOaSBIbtngAlHzXdSezh/Xnis8j3pWYmj
	 o8x8am+huOZs0Ec3VgbpqsTb6onf27vSMoeeq/f4tqwY+qMj+e2dznlPckA+PAt7sXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795887360;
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
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=xGZ+bixsPD54EgkuStmERXIWTjWPQ7fbGFj6jzW0T2M=;
	b=269HyL8pUA3nk30Hb2OXfJcG7PFELiapt32kdh050/oizn8meboB0uMrahy8Cy/bmsOF
	 EKr1TgsF3fnmLmrqjYeyN8pENuHyeUQ4Y1YPUhMm7XCGKiT6rwHaBD/AwDOVAF4+2jHXt
	 /A+FdBzkGWQFnF6XCFeYID6krAdmmTk2quQyvLWcjBLzkOfSr8UTe0y4cJT8w+VpdwZ+o
	 x/C0uUA+i+POSktsT5W8aOxb3TwYAR17r36xXG4SqzLY6iyhL9XjK0XOEccIROLwznEG9
	 MIZuoyRvg3GFJgqH7CtbvJzP8ht8IoHzcDmh6qOn0HOVOCRhmk0EXuWTMShWhBa6wog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=u97OQB8H;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=bGaNoh8a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDF2606A31C;
	Sat, 28 Nov 2026 17:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACDF2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=u97OQB8H;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=bGaNoh8a
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASGSZQM640895;
	Sat, 28 Nov 2026 17:35:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=xGZ+bixsPD54EgkuStmERXIWTjWPQ7fbGFj6jzW0T2M=; b=
	u97OQB8HW+0d39ZHNQ3ePT6Bo1nCbyEzLL7HX8yS1f5icizOcfABATh1bVTpeWx4
	MB65yhV5msjgq9yqH9VOk6mV7whS0gUQK5LVXcb4dGdHrU0O5p8ojciat8l4HRcV
	uyJS92X41ZqfsY77bveKvp6JhnRaOFu2dVGHB64OODHHGw68ptMw79WTeWhfZmlB
	RmfhByGXJFZBw09rci98hcPIZz/shgjxsEVUPXvy5BQjCNnYr13E9OIh+aEJtitt
	ZeMzNrOCQmlyYRzzTP5eG3GW2NTs5Dp0zSus1FjmOWpGWHcs5iAfKtGdrXqGIPxD
	6VC3R+bdIeLfb9BlBy0KjA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7qgrr9xg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 28 Nov 2026 17:35:46 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASBpJhW385948;
	Sat, 28 Nov 2026 17:35:45 GMT
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011017.outbound.protection.outlook.com [52.101.52.17])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4j7xeun47m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 28 Nov 2026 17:35:45 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GmmnNr2bgaxS28pxSf9c/ALszsqt+Zml6/X4MAzgAii7kB+vha9zQpGi2/VVDmm2gP24QNyfa0CxshFomdhYUZMArtRQ+Y0cHlQiyHAg5JXqHYjEswlrim2rR4boPQYWB8oknWWwa/sjUw5wTsZUOruYQ+I2kebxR0HJgDgpWs2fTjJVptB+w4nzlJhIFcedA+XByMSNT9/VgUkSQ594Ks1NXN3nSnVZ8ZFS6DhfltrECb3lY7oWG7HoxMhod+/5ixB2RUJFftyMMPyIon5yPY8h+RUUzLYRrPGMM4rHbzjxO7T4Ik3F7ARdcK5wF9O24XMaWUTo7HjbfQAtVdTAGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xGZ+bixsPD54EgkuStmERXIWTjWPQ7fbGFj6jzW0T2M=;
 b=NcaauLrmLWRMOrnBRi3AWwK7Ld6cdxktNaLhc++GuZCTQl3/Fr6ZRty0LqVutTGSWoUpYclzboKSPnkZnPfDgJjHLqAplnVZk1yXL1NExxyRnijj6htiQcZOUUg/yjLAdD/S9Vh51uoRnhKMLU6C/bgMRbIyNvp8fV0KO5HK/GOPHog+ezsP7lZoeRqSKOM/idClo2eZnq8wofcjaEwbwhX3+V1evRxOMsRaCS7twEP1OyecVVvcAjA1VaplNHSUUYkS4SytVcLFZwjGJ4/U/uHiNYzwyCs/nNoLJh1MwHteoWjgy/zXAoLe5NB6WO7fqBsXWU1HJoQMTobYUyQDQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xGZ+bixsPD54EgkuStmERXIWTjWPQ7fbGFj6jzW0T2M=;
 b=bGaNoh8a713uiMhC6Ry9n1NHHWmgbMQ2xGve9/1Y+tXy+d2yucON+bGXnNJ/jr9IYw5Ax5uTmVolmR/d0xZ/APJ3U9/zIEWrEzfVXxWY5MvLJuVSH4wzZBDI3vv1kDHNRrTXtQX7gO8Hhq4vdKUDinaLvn0Ppz/fU0EoGQG+B28=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by SA2PR10MB4714.namprd10.prod.outlook.com (2603:10b6:806:111::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sat, 28 Nov
 2026 17:35:43 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0662.004; Sat, 28 Nov 2026
 17:35:43 +0000
Message-ID: <05a8152c-eaeb-4d7f-b0c2-0568a3ba494e@oracle.com>
Date: Sat, 28 Nov 2026 23:05:35 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 453/816] scsi: scsi_debug: Advance the write pointer
 over the data written
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Damien Le Moal <dlemoal@kernel.org>,
        Niklas Cassel <cassel@kernel.org>,
        "Martin K. Petersen (Oracle)" <mkp@kernel.org>
References: <20261125143849.205329330@linuxfoundation.org>
 <20261125143859.675474150@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261125143859.675474150@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS4PR09CA0015.eurprd09.prod.outlook.com
 (2603:10a6:20b:5e0::20) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|SA2PR10MB4714:EE_
X-MS-Office365-Filtering-Correlation-Id: 3715e68e-3f3d-458e-66ce-08df4d760743
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003|5023799004|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	9fKPKB6agRUgDE/8LIFz/Pv64jQVDw4EklcFr5rTeL7bOer0pOe+TMfrBvCjlBV5qeagetM4/oydSXHJHBWARj5rb0se5SCHlwDq8uJtPBi4KS78PxdFCktFWYvcgnOh/NOe8mjx/Xa4XsuPEGs0COS253872EJA3OHqoIMnb0I3+ofSZOzLnEOSXXLNPaiOhlZ/+dhV9COQXv6tn0DmreeqQ+lwKmmaeqvJkKEqMPAiPggP/f/RXKih9ynHtPZnWUCzAefqC9rEi+DqLULF9UVZ1rfh/2HaIVkpcWYIRWYFRWYnBmrreb/ueH+RSoXlGZPnzKv12xiWFayqLtcVHyr4N8PKO3Q2ZD3gXEWOqmGF40YtL/uQJi10AWzmSupcAShIOHeSVSIeMO/2DjftRUU5Qgkb1TE4ML9Z38bpSyiobGOrk2q8xE3vv509LoG1mJzWZ5ht4aACoyF0GifKdHaNwSVWfpFFl2e8hWfw/dGPgei2lnOPuAU26fh0NIYr0QzHIo6WbLdNb1ecvk0qkB1+XXNUrLc5ZztbvWrEK9ypwM5XtAtrDgoItD8xwwR9EISm28CnHzLAluL/xYmMb3iCYHWFHlPM/Ev0qCDeXtZsoGWtshcC7/2KlaYNoRir
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NHFySm0rbnF4alVmbnN3dFVHVU1EV1RiTkpCYTRIWDQyb1NSOWNwNWNqK1F4?=
 =?utf-8?B?cXdNOEtadEhIYUFzdk91L2NDM3RSMWtETkMwam1XZ0pSbHY4MzlhbVNDazVB?=
 =?utf-8?B?VTh4K2toVjlnR0F3Sm4weTBBVHZmK05JbVFINElrSlNTd2lHK2pjZnQ4Y2kx?=
 =?utf-8?B?YVZkWGhVcFNwNU5RZkYyaDltbTNVVlI5V1AzejdUdXpXZDQ1TDVxc0lwdVVX?=
 =?utf-8?B?RzZrNlp0aXZQN1N5RVBQYUs3b2RyNUZ5b212RXRyUUd4SnhjcytWYzQ0VEtK?=
 =?utf-8?B?RThYZ3VabVVSZEEweWdPb0YzaHl3QTVZVmVxVlFybkxtVVpWeGt4Z1NhVzg2?=
 =?utf-8?B?WkF2d0U5WU1RTXByaFdybHpkWXdvdnV5TzFhQ3hQYUZOaXVaRlN0YVpJU05q?=
 =?utf-8?B?bXhYWkZZa2psaHpFU3VEanBaN1d3WFMxellBbjdaZHpSNVd0UEQzZnRzalZT?=
 =?utf-8?B?VWlhRjV6aEFnZllLQzJsWFpqNE0vbXNFbEVEZEZaanJCVjhJSnJ5UDQrcTl5?=
 =?utf-8?B?NXVNUmtiYVMzaVZ0WUFOd1lpNmlJdHlVbCsxeEozaElQOFYvUEJra2hEbzVG?=
 =?utf-8?B?aStTTTV1ajRRV0ZsdFNRWWRlY1JGMExRd2JENTFRR0ZRWVYvSkZrL0tzSFF1?=
 =?utf-8?B?ZlVTc0M2T2hYK2tZVmNNV2dwVXdqZlZwUVYrN0xXa0tJM1l2aFZtRTduVFF6?=
 =?utf-8?B?bWhCcHc1c3Y2eDV4VXhzWUN1WGNaSnRTbERFU2dJWjFveUd2cTFUOHU5MDYy?=
 =?utf-8?B?S2RUWXVGV2hjNWpvTDJCbzlzNU45SjBsRnFSVmZUV3RPWEFPVERZUmUyM0Ey?=
 =?utf-8?B?eVNNY1lKbTNnSlQrYkR5RXRSa0IxU3dTU2M1ZlU0WHc2SnBzQWFucTFGWHNo?=
 =?utf-8?B?dUNtc2wySThBTWF1NHR0MkQ0RVNZa1JKalZhOVNDeDdieENOajlqbFF3NGYy?=
 =?utf-8?B?RGVuVUJxWmF5YjBOWE9VQ0pFaWo0REtUaUNoSDM5Q1RhUmQwU3J3YlBBeldN?=
 =?utf-8?B?Sk4yMzczOGNldllQWWM2empqSHdKek8vYmk2Z2YyZVlqd3REQ0w3SDR4UFoz?=
 =?utf-8?B?SlZ3dVpDeE5XMWJEaWpIWndGTEprbjNhbWhHcmdYSm5DK3hrcjk5dDNzZzBH?=
 =?utf-8?B?MEFTNzFVQkpsVEFKYlQ0cGF1ZjZTQmxJZlpSalJQcE5ac1lXblhPS1JYRG5t?=
 =?utf-8?B?QTQ3Z1BJQVIvaTFEbzQyd0xOTWVsWUFpdElad0NQYmNKK3J2OEZrWER6QitF?=
 =?utf-8?B?NHhad3ZYSHpVVWZBa0ljSG5NQjFGY05SeEtqNlVXRmNsVzNRbUs2UDBJTmNC?=
 =?utf-8?B?ZnRpd0FtWkZxdXdHcWY4SGVvMm5NVkl2cXVmMFo2MVQwV0lLeTVKdFBoSGxm?=
 =?utf-8?B?b2hMODZOdmVCczlhc3l0a29BSlUweFFuSDJ4Z2ZaVCs5cmtObGRQekNEQnFX?=
 =?utf-8?B?SHl4TXNGNTRjL3RheERBQWlLNEVqVThLUXIvcGFmeS85aEdIUkRTMmNMUG05?=
 =?utf-8?B?RVo1WEJsTzlPS1ZlTlh2cUlZN0MzbCtZSHBCU01RZWpuSnJyejIvOEIwS3Bs?=
 =?utf-8?B?eVFIY2I1dmVyUitoQnFkSkVyTWZEWDk5T2VJdFRTMytQdzIyb1g1SVJlbUtN?=
 =?utf-8?B?WVBpTWFNZVpQbjJjWVhYZUxGeHlFNEdJZHc3d0U2NTZZakxHRnd2eFNuQXVR?=
 =?utf-8?B?Wll2N3huT09BUDdVSXNiT1RmNzlQQjQxWHZXQlJkaVUrb0Q2QTliY2YzYUo2?=
 =?utf-8?B?R0hVZXJGOE1LQnhUb21GWUltVENsWERMQ1ZreEZ3QmZpK2d2WmUvWFlKUjJZ?=
 =?utf-8?B?R3M4NjF0STNWQ2czL0d6QVYzdTBzUTgvdktRbzhEWllrVHBUTE9wQWNYTGNS?=
 =?utf-8?B?bDhWbSswcmVyMnRmd3pLak5ZWVFPWFV3eTFWMWlMcVNuUUZodnhtZXpVM1pV?=
 =?utf-8?B?aFRvdDQrWTF1dm9hQitQcmhSYzhBWGM3NFlMOWx5dUZ1ak5rRnU1b0p4dVh0?=
 =?utf-8?B?bWJYeDhvMWR0TjAxaUNGVEQyR3I0amRqY290YnJwcWhhWE9UWU5ZMGJVcnJq?=
 =?utf-8?B?eXJWNWxMWHhBYzNBMkZUeDZ3VDkwNHlIQWczU290OThzakVNNjhWam11S0ZP?=
 =?utf-8?B?UWpUMktQUXlMSDVzekd4OUMraThtSGtxZWxjY2w4NndGOElQMUhHNUtXOFUx?=
 =?utf-8?B?Mk9CdytWL3lySTVYOXRkbVB1S2lrWllIMTBMZmtORmcvZjlHcWVlUC9RVklI?=
 =?utf-8?B?OTc3Q1FWeCtSZnhqOHRaT3ROaXFsS0pUTGxmemltc1FvQkJDNU1jRTNxR0xs?=
 =?utf-8?B?TzlmVjNZQ0NINkdsZ2dIK2ZGSlptZUlHb2dFU0NSMWpneUtjRENRS25tMFgw?=
 =?utf-8?Q?SgQ7Geqx5nidTssLHMk9Hp2iukUYvYGqi8gmL?=
X-Exchange-RoutingPolicyChecked:
	VCOo6eTH3jkX3cugdOWVNAMryu79j9RTYN9FbWueTbOxrguCqxbBdT8BND8ONRNgtsvg8Gom57nBy79exuBKPi4Y+6KC7uuM4QD4hOHAT0za6ov+JTDeO1kUU35Egf8jf0jAuTjrTrjfTqkwMB3IE0Hwq2orOfH1CuH8EFRx+ob7F0aDqxBTBmqN5H5ZJo2ZgfcLwVvMA5LZljn2bBXyH7O6gbm6Fp1rMzCge82L6g9gBhA6HwVDPAfo4hyDHbb3Wr/ratbeW/OpTSdyWHoVQGe9DEtLb5ghdPn9nkogXBuB4vUN0kU/mBTXflCJGLOQcoN60pG1/H1lBCww0F4MKg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	RZ7yM2WMJX2dO2bOG0ySO9ekyc/l+klnqrsXXWBGriOWRcrMl3TyYY7ZoocswyBFiPV286sclqxaMRyGrzxKDdnUqM4dLV7M9oTpXTIqAkRjq7NW9SA2HM0Zg6Y2hz+iW/X2QfmZGHx/P5Zxj8oDKmPUG9XhB+zI90EmgHrXO8yYd8IrBnMuAPdvGKyk3x/xdoo8XWITg+QrKMazUht9iuYRccBYVApLcarolklZdxXZxHSKrtjWCE945S2gY/g2Lt4Vc4cMxO/AhCkAE6aRcFgiykyFPro6PM2Ot9JEnUsO1l/a9duJunH8tE28EU91wSiNHhSJMOkAZXAAWaje4bhEgksYA2vXn8zLl0l2rAjwFsMtVm00YYjSz5D+NHDMQXG+ijrgeprQRS0XjyxWXRATzOJYIHeD4/6V2G92OSnpCWDRkrnBD4qAyjQHhiLBchQK4gU2dn3yy95baW6rAhD3EDNi2pvJfzCgM1IHEIyAGkcynAMWCErYQf4jAeroP4rka+vX616UTbKoZMpdhx5gqf1Qz8+f/796VDjXf+tQQT848mhSGiKC5Az96a//RZ37NbAhKKbvS7bbYfL8NNrNizwSmUTvJwq+ZvFhMKo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3715e68e-3f3d-458e-66ce-08df4d760743
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 17:35:43.4705
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ckDOybEkou2r8WtyeI62/4Fxazpdj7FpVCKY56nqUkTxg2KE+RmU0PWfrMU/B9EmGKN4elLscwmtV1qlSa+eEOcQplYWJX1YjZnM8gFUkJseXzWXULwtyYGGF1FuQRFo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4714
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-28_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 mlxlogscore=999 bulkscore=0 mlxscore=0 spamscore=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611280070
X-Authority-Analysis: v=2.4 cv=RrtQvymK c=1 sm=1 tr=0 ts=6b0b10f2 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=7Gl3-_t3PgB9XO-mQDs3:22 a=bC-a23v3AAAA:8
 a=VwQbUJbxAAAA:8 a=sE3R75LigmWRmv_9PloA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:13532
X-Proofpoint-GUID: bMLIYPtpuFszhyvhOdQE-nstHpWiskNo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA3MCBTYWx0ZWRfX9b3ote6fW6Uv
 4MJjKAoytjTUhZrH0MZMFHLFoLnPY8AcRpcF9ErgTa/4kIh9xKPS7rGXMlU5EeS1qZ9KhI6PCLf
 Wp0PUBQD5lyHdCAzUiBxOOmO/3CoRFwFju8tNB50ZFqHhAm3t96v
X-Proofpoint-ORIG-GUID: bMLIYPtpuFszhyvhOdQE-nstHpWiskNo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA3MCBTYWx0ZWRfX8wSeAiGc3zXX
 dZ0r8nP5zo8LG21X3DbnjBrB93vNsDvtnwJZsJZj6weno83DO0elo3LERcstI9UIlonSJUUdouL
 Q1cVcFiohImvHZI+vdh90E65reDvjbeu84iHR6vo/VHoVy0tJ+29kzuSHAINode4OM/aAsQo+B4
 cku4Ttmv1P4Kh91d/T/OY54Tok2tgXgEhPwo7UkpaLf/Vpw/VaUAbJFVJese7FVAfOhdSRmnZ2E
 RfzHemAr8+zVYAP4vCXJuUvs4JwzTFybcXKDI0o8WLgYtQvLel7PWEBm82vDulTJJn6BQ6Ohh1g
 yYkG+LBZ9sCBgdntxeAdo/hRK+TWp9eOEpiHTObg04moih+tjqgZ5BVpUBAD6uTLT8kSuKzbxky
 vrAPB+yktpfIsRo6ssClK1Mh0rXQnF1PHaZZW0HszvEN9twBMQHwKAc55jlnULQaGuFsOmazIxo
 nRg73WaAApv7Feq6r7e9zYOsHy74/lK35PwEdtco=

Hi Greg/Sasha,

On 25/11/26 8:03 pm, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Niklas Cassel <cassel@kernel.org>
> 
> [ Upstream commit cb2d2a7c80c62d1e5e476609706f29dd9584d0e0 ]
> 
> resp_write_dt0() and resp_write_scat() advance the write pointer of a
> sequential write required zone by the transfer length of the command
> without looking at what do_device_access() returned, which is -1 when the
> data direction of the command does not match the operation, and a short
> byte count when the data-out buffer is smaller than the transfer length. An
> initiator can produce both with SG_IO.
> 
> The zone then describes more data than is on the medium, and a write at the
> position where the data really ends is terminated with UNALIGNED WRITE
> COMMAND, so the zone has to be reset before it can be written to again.
> 
> Advance the write pointer over the data that was written instead. As
> do_device_access() does not write a partial physical block to such a zone,
> that leaves the write pointer where a write can end.
> 
> Assisted-by: LLM
> Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
> Fixes: f0d1cf9378bd ("scsi: scsi_debug: Add ZBC zone commands")
> Signed-off-by: Niklas Cassel <cassel@kernel.org>
> Link: https://patch.msgid.link/20260929082456.857423-25-cassel@kernel.org
> Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>   drivers/scsi/scsi_debug.c | 13 +++++++------
>   1 file changed, 7 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
> index ac8f313172e06..baef720719bc5 100644
> --- a/drivers/scsi/scsi_debug.c
> +++ b/drivers/scsi/scsi_debug.c
> @@ -4577,9 +4577,9 @@ static int resp_write_dt0(struct scsi_cmnd *scp, struct sdebug_dev_info *devip)
>   	if (unlikely(scsi_debug_lbp()))
>   		map_region(sip, lba, num);
>   
> -	/* If ZBC zone then bump its write pointer */
> -	if (sdebug_dev_is_zoned(devip))
> -		zbc_inc_wp(devip, lba, num);
> +	/* If ZBC zone then bump its write pointer over the data written */
> +	if (sdebug_dev_is_zoned(devip) && ret > 0)
> +		zbc_inc_wp(devip, lba, ret >> ilog2(sdebug_sector_size));
>   	if (meta_data_locked)
>   		sdeb_meta_write_unlock(sip);
>   
> @@ -4744,9 +4744,10 @@ static int resp_write_scat(struct scsi_cmnd *scp,
>   		ret = do_device_access(sip, scp,
>   				       min_t(u64, sg_off, scsi_bufflen(scp)),
>   				       lba, num, group, true, true);
> -		/* If ZBC zone then bump its write pointer */
> -		if (sdebug_dev_is_zoned(devip))
> -			zbc_inc_wp(devip, lba, num);
> +		/* If ZBC zone then bump its write pointer over the data written */
> +		if (sdebug_dev_is_zoned(devip) && ret > 0)
> +			zbc_inc_wp(devip, lba,
> +				   ret >> ilog2(sdebug_sector_size));
>   		if (unlikely(scsi_debug_lbp()))


Hi Greg/Sasha,

I ran an AI-assisted backport review, and the finding looks correct to me.

In 6.12.120-rc2, this upstream commit backport advances the zoned
write pointer by the actual transfer, but lacks upstream's physical-
block rounding for short writes.


In drivers/scsi/scsi_debug.c, resp_write_dt0() now advances by the
returned byte count:

     /* If ZBC zone then bump its write pointer over the data written */
     if (sdebug_dev_is_zoned(devip) && ret > 0)
         zbc_inc_wp(devip, lba, ret >> ilog2(sdebug_sector_size));

Upstream cb2d2a7c80c6 first rounds a short data-out transfer in
do_device_access():

     if (zsp->z_type == ZBC_ZTYPE_SWR) {
         u32 avail = (sdb->length - sg_skip)
             >> ilog2(sdebug_sector_size);

         if (avail < num)
             num = round_down(avail, 1U << sdebug_physblk_exp);
     }

For eight-sector physical blocks, an eight-sector WRITE carrying one
sector now advances the pointer by one, misaligning later writes.

I think this commit is needed:  b8fad9f02485 ("scsi: scsi_debug: Do not 
write a partial physical block to a zoned device") before this backport.

Let us drop this ?

thanks,
Harshit

>   			map_region(sip, lba, num);
>   		if (unlikely(-1 == ret)) {

