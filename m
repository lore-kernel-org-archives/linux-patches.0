Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795938257;
	b=J/zoO8Vlvgb5FBqWgH+2UJApo2Af8OQftGb/ynbAP2PV2fkYR/rf9/xryPFFO4DmPkv/
	 GT48AqC3EBI9tFPyqR8jzkTzr4Dbo+92oJ2pwFHxiVr20sfVIh3Ki872dimyYOizif9SS
	 3QhRzcVXrhlkTWI8lJ/eKEMD/4xmWq1fVmxxXI3FDVOrBVJB42YXCtQLfrYOrRmFi5QHy
	 NF44beO+KmRNMH9jm9Ef8C0KgomBBtkLYDfXuPt3W+5udOiQzH57rW8BMLW3fqd+jF1mw
	 OnyuHGeiOrB2TRES6BGM3Oi62r2kuG5lzeyu9au+bNi/7hJukmSisr4VwPY5fr16wNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795938257;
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
	bh=wr41mrFzki8qXcyeu7SgdgLnqu6kKwf5GI058d9q6HU=;
	b=oLWA4uESmdYv13uIfr3hkF31f9XQnR/eQ1QVDjhdHm0Aahw96/G2aAdQms+rXHEfcoZP
	 cJb68vEEvA+GnisMGSmU1WJksAxxuo6NxpjDFy59O2FkiKlWcpxLDiHUkN8h6+B7S5I6C
	 GBtpywEqv+Qwp4KNeE8hri6u9HJ6Sy2xkCvuhzoLTWYj4nCrokuPtJg73xiR2cbxj9zgR
	 jUZlB3WiuFDp9phz9cm+v5nM83KLSPNBZLygwQNRq6itD21bQ+E9oDHS8QoTbpMMlXusv
	 SoAOu//pGa42i7HFuwconS2DqVawBE2QOoudQMdL99gjTCPZb5hnA9EDJ+W5frU8RDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ILlkdaAB;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=rnm5JiB4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBD6606A323;
	Sun, 29 Nov 2026 07:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EBD6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ILlkdaAB;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=rnm5JiB4
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT6cqou3048199;
	Sun, 29 Nov 2026 07:44:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=wr41mrFzki8qXcyeu7SgdgLnqu6kKwf5GI058d9q6HU=; b=
	ILlkdaABFFff210a3Szb3dXF9K7yzG8MDTBrQW///cvt1WeHEKgQOG31epEghKOk
	wqVnR/LGqHb1cA5ByNHNE2Mkrpn05kRPQ3x0AZo8oUSCnASoDleKi//qNlAwQZmH
	xaLYOvyxJMCqnnKehDm7M8LBqj6WEWbeewmNiDcBhFj3dqb+PP+xyAdPwETx09Uh
	vp6lUETJLI4/wesAYG89czV4zENmkOCbhKgZGcO0GoPlLWX2yTESTitT992tC9mw
	0FUD6aQvXRMXJaxXovvSOYvWRZfEmVx+mKxxSj8+o92g0PSVtXA7Aplh7KzLscly
	PCzTiaFICdp6KeZlMUF9cw==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7q0b8jjj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sun, 29 Nov 2026 07:44:13 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT4J12I2066135;
	Sun, 29 Nov 2026 07:44:13 GMT
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11010071.outbound.protection.outlook.com [52.101.193.71])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4j8804xvex-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sun, 29 Nov 2026 07:44:12 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ezo0tgaT3uNWI2sY/C98fIPqZLOlC6W2MgTKzTayEEbwt0mcofb6QKBUVKCcRTP7LsMZizmF+1jZGn7w6MgtitYgbwodGpLDvn7eWlA5if4g5QudRVbY1Yoeu9+09LHCVR9PYnUvojObabgEkB8jWucISeulCdf3qgvUKwo9xEBJbPKvh1yT7hdugrA4JYEMI0qPeBKKui2xPp1YSGE31v1oUM9zVzF2SWAQ2n6mni5rYM72WjSTZ2+gT/z07VqD+2rz5PGR7LuPfj7ZBf4vSNEcyZS4VXNp091zuwUDvOmwj6TRc0/bipsgesRXyTAW4PL+yAWP1JZZdcZ0nsek1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wr41mrFzki8qXcyeu7SgdgLnqu6kKwf5GI058d9q6HU=;
 b=iU9xM7YBA6sF6PGI/o1ofm1yCgp9M9mzBAKROftYFd5EStjQ6lj9dhmJFFNcLifSWBgmpA57l9O0LmJgcqL6M9RHTfWb6Q5+xu+Ci3ZHy0mBOrwMjWT2JkcE981h7kl/XvhBhadc+3c3fBtIvSjrgoXnPzXRneD4DXXr5AXm6o5vsYK31/d0YsLLBBt7UHFhEtmGr5+a/KCAZ4KVYA+pTfAj4nIHa4kcJ6KLAFtGRnADokkF8owXEevO6OaPygXCMiJ0VQm06X1dW4N2yb53clgyXkA0DmBea50rrrZckgbHT3QGdMyqpWmgG6CnubeujY9jYpZ7AKpSIXHDq/LlBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wr41mrFzki8qXcyeu7SgdgLnqu6kKwf5GI058d9q6HU=;
 b=rnm5JiB4vacnuivxQSzONHxEsqYGsiJn05jvrvN1ARurwocv1ezJ9I75dSP+YWggVKroBIV1a4nsSHZ/QenNsISYsRaz5S5O9/pNl9y5wJAFW1FXlsKIBVRe0COe59bn3WDJVEmK6BVs2vW4Z9qYrbD/+3QdogSo0BaoFyz0Nbg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by PH0PR10MB4631.namprd10.prod.outlook.com (2603:10b6:510:41::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 07:44:10 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0662.004; Sun, 29 Nov 2026
 07:44:09 +0000
Message-ID: <e8679a33-a37a-439a-aa1a-4a5545261dae@oracle.com>
Date: Sun, 29 Nov 2026 13:14:03 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 320/816] ovl: allow idmapping overlay mounts
To: Amir Goldstein <amir73il@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
        "Christian Brauner (Amutable)" <brauner@kernel.org>
References: <20261125143849.205329330@linuxfoundation.org>
 <20261125143856.607580328@linuxfoundation.org>
 <0f55c0e8-f7b1-4707-ad8e-654b176f34ad@oracle.com>
 <CAOQ4uxhOsNBBKOwqWis7ykvC=ARZ7x-D6RVuCaa97CBWzpW9+w@mail.gmail.com>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <CAOQ4uxhOsNBBKOwqWis7ykvC=ARZ7x-D6RVuCaa97CBWzpW9+w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0298.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e7::7) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: aa45a3b0-6a38-4033-d6f1-08df4dec8db6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003|5023799004|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	OmUt2sWPI05jA+/0ySyQlnRT0wByH33sgEX4MXgvgCNQJgxJC6z8iKJxy7wRmjUuxIqpy7dyWt2xvw4StUM4b/o+4FcRFKjdmaTu2eaXBHbaIlXqM9EtXusaDFf4tiIWibrAYe3M+gqR3MSk6AnDpeXjvO49pFQYlxPVS+NR5TD1U16osbipkAaLerMzhNro++5NLynIGyQlxndRmUCzG6NnfsffGeZy3xRu6XeFJks7yRqDJXwqJh7zjALNKjak9NLNPCPcC1cRyUwsQThrEsmFn22GQmCZP2iSBE8C90OhU3AZV3HQvQLXgjgrSbC2betmZ8Xrh2FmsRdU61nJn+Sh3pGYLnltHbfYdHuMfl6pp2AK/iIPuqT8OC3AG9JtFzLnx1HsKMjrLbnu6KvN1r9hk0gu5aMXe2byVdX8b5/lR5SsIZSixr2NfjgVN3E47XGTtnq3BkKbi4YyO6R5Y4tuGxuc8E3BjouvCnQFY7zqTBwDNM4UF80ged5eMMhwrI0IBoT89HhFVrS96KKxO7NLWPsFa48xnO8PEwPnqn/DUIp1TqZpV0+2C/WF1GSbg9reti4eAP+LKZMTB8GbJRCfqDcoiMPU+Nitdp4AvYgk7RWEp1IySW8Hji39ttHz
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UElUQk5VeGl1SVVnSjVRZDFkaGVKbGVqYmllbzZrbjZmR2ZFNTZVL2t2V1JW?=
 =?utf-8?B?NnVBTDdSSG1BZnBIWWJHUjByUkpsSmVTQnhHNU9GaGt6cHp5RmhMalFaZ3Iw?=
 =?utf-8?B?cGVZMFZzQ2hCVDNQTnFEZDFzd1NZQ2xYSGpWbEp3cWZpWndkcmdDOVJBNUlO?=
 =?utf-8?B?QmkzcFZzejEvR3BubTZDUDY2OFREREZvWkFqemdIVHNrd0YxUG1BVk5TSEl3?=
 =?utf-8?B?Q0xPeXNsOXoxVElkMTJXRUJFMndKTVlkdEV1d2s4eVM3Vi9RM2FBN1ZPWTJN?=
 =?utf-8?B?NFZYOXBEcURwT3Z0cTljdE9BSEZRSzhuSDNRd2c0SjBnYnBidGQxNjg5UUk0?=
 =?utf-8?B?SE1PTVlwZFR1YnhSczVzYThVR0JBaENTdzU2Nm1Da1g5VUJSUVh3eHZYTUY1?=
 =?utf-8?B?bFRIQy9TdVlVNXlnNFF0cGpySDRXdjA2ZU1vQWlVam9UQlBtU1h4Yk1DdTNQ?=
 =?utf-8?B?TVhPZ0Z2Q3d2RGI3ZnlMSmx5bXpEbEluUC9TVElDRzkrMVFjUjhpZVlib1Fm?=
 =?utf-8?B?b1hSZEhTNUlaZVdZVVdtOE1kZnZ0Rlc5Y3hNa3FDSER3clQxZWxpSjluNkgw?=
 =?utf-8?B?R2tya25yTFdVdk1QbWNwczY1ZHlPdTlVQjVNaGQ0NG4yaGMzVXVvQkRsc3JP?=
 =?utf-8?B?dUtnTFEwSnQyQndVeXkvQ0kycmhsRmN1NkQ5Ym9LWVRoWkFVVmJ4ZzAxU1Qw?=
 =?utf-8?B?bXhIcDhndmdHUW5iajg1N0dEQWg3M3VXd0xFT0gvZWFlbVhLM2xidi9Ka2p3?=
 =?utf-8?B?UlFJTEM5aXhFWU4vY00yakVuRlVsT3ZBd0dPVzRYZDlwdXVMK0U1ejJVU05i?=
 =?utf-8?B?SG5OanpicWRsZE1pWlZKQ0dvTUp3dDlXbkZQZHFwWHNNbys3VzR6Mzd6Z3Z6?=
 =?utf-8?B?NVFuSitQelY1YXQ3K29rcDRwZkM1YmJXaEZSOHlSUzFLMDRpOUhYWFNpWkd3?=
 =?utf-8?B?ck83NTQzbGhuUWM5Z2JpU1ZKNFY2RXM5d2V4Uk1DU091WHpZNEJ2U1VVY3hB?=
 =?utf-8?B?eXJIL3BqY09ubXNYdFpsd0lkOStaREtVV3lqRFVjZXZxSEk4b0FKYXVsMTkx?=
 =?utf-8?B?cDBxVitHeDNJZDVRWXA2cFRJRkovTXJRWEhudFdMNkZhanByTGgvRHdWSUdP?=
 =?utf-8?B?dUtNWEhIc1RPWVJvaEwyRlQ2U3B0eDdad0hWU0IyL1BoT0ZnenpkdnFQbHVo?=
 =?utf-8?B?djA0emN3azNHUnNVb0Q0MXYxMkZITWdrTmNKOTQwaHRTdmZvbXVDcWhtdyt4?=
 =?utf-8?B?aFNNbDJ6REJ0VUNFWHk5SHdKaXdLMXNWcXg0dmQxeGI3UnJxY1hBSlhFNElh?=
 =?utf-8?B?NE4xVzErVHBaR0dPR0RpdEFVTzNDa1VjQVhTaW5va1dyd00zUVNvR2xxUkFz?=
 =?utf-8?B?V04vcFhZN3l4Q0tqL0IxM1dFOEs3b2VMZnlJNEZSVW1lcGorV0ZxSmtqdzVU?=
 =?utf-8?B?TUtzOUE2ZHdIZTVFbEM0TzBFVGxVTnRXOFVLS0Y5STF5UVZoejZLcDlHN1VG?=
 =?utf-8?B?UkRnSG1RRnRlVEtEOWdNb2FvanE5OGJrUG1oR2JzWjFCMVBZSWxlUlRXdC85?=
 =?utf-8?B?Z2RWOGF6VGYwZitOT3ZWSWI2ajlObUgybzgveVkwd1cvUm1JakpydDNPUVM4?=
 =?utf-8?B?eGlKMUxiTTZmQjNNQW5vVDVpVERNcmpTZ0dMTHdvVlZoMTZYNDlsVnZWajU3?=
 =?utf-8?B?UUJqUWhVK21ubjZPakRybGFlQm82OTIyMlRRODdFZFE5VnVHZXdhOTJhV0xO?=
 =?utf-8?B?U2pUNnc4c3loaUExZitlZzFUL1BTYWxjbENwaFdzVGNsYjlSbkxNYTZMSWd3?=
 =?utf-8?B?WkQvaVhPQWFZRWtaTFkvR0Z3Vm1VTnRWUktuRHcwZnNOM2xOMm01TVdweC9C?=
 =?utf-8?B?dTMwTy9WTGpncnFCMkJJVEw5bk5HZjNiWnZRK3ZvN1d0MmhGQjk3NGppTXpz?=
 =?utf-8?B?L0t4UEJrM053NmwwZjl0N2JUUERGMndhSTc5Mjg2SThUcE5BRGphQ3lvUUFn?=
 =?utf-8?B?ZWYwenBKcUtjL0w2SFJyRUN4ei9DQjJveG5xWEl4dEFmVUNidGRoZ3BaT3Ir?=
 =?utf-8?B?UkFCdk5ORmFYd1JJbXVCYm40RnEvUHlkY09uK0E1WVlXNmZCYVh0UnY3Vmkx?=
 =?utf-8?B?QTAxUDJ2UC93RGdLdWQvMnF2ak41aGZiQkhZMXpVZlBCTzNmeE4rdHhNbmRj?=
 =?utf-8?B?YWY5dHE1TU5SL2RjK0NSNENKUHlBc2NPa0F4VTNXOWZENmNGY1pLMXo0TFEz?=
 =?utf-8?B?M0NMMHVUbUFEby9zdkpybUhZNUpCbDVFemJCMWdURnZrenZOcWN5M1BrVXgy?=
 =?utf-8?B?YmR3a0Q2Y29xMTJPRTBvR2Y5NkdROHdZNXJuNFdVSmdXSkZlOWhYQkFUZWNO?=
 =?utf-8?Q?FdWApukYVDPjBT+KQ2iYDks5D26XBTt9HA4qq?=
X-Exchange-RoutingPolicyChecked:
	FKFzQzPJoO4jc4nl7lQUEehIWsSA95R7snejzFep/63Q4v/fd6npuT6J8mYCBJ4nsy3Tmhos6ey4CTihQj4pX7p6KreGEaNLRSfp1M6WVil+jk/SlkUYZ7SgJO7v7b1BL4x+dCI+1ohonzWOHgRpdph8PHtRQxF/PxKCUSI76G1K8ZmT2LYeqZ6QkCvmoTxz8hyO7gjjOIDD9V24U9YawiszzwAMBHVBC7Gg5viOKW7jv+E3aCLsdqAf+e/0UEkbjHNfbGQso/EYxSZZvBijHaQe2eZmeVR5cg4zDa5s24s//feLhMuQYO/EZN0Z5ade5ZUXaDvFvU4pwBIA/Nx4Cg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	5tR3PJL1upTbAH1IGElBxt/VfESBEuvJil9Xbef4dhYsznFSyDxTq9z4QhjARxDraSyLKjpH+50UWn1q0bgWB8vqw2etztnpznumhhMNMLDysGV6eYafKGfGVGgLiUsmoVgk6oGzJU0IqinJEn3/r/wh9Hl5blCwek6jWjs4kzgrThGewr8yFwI8FP2OtmfPoP9NA6xsDO1sAjNotfaRLYaCGZ4PPLiI4glgqWQ6ajhazb8ZN4Gvv/uY8CItfxo9liElYDrJr0jCo7zTIN8W39BTtuOXT7GHRNSI8nmuNhdMETCJ/bFO8RZRSe33hNuGm3133zEC2nfYnAkN/WEppfqNjXQn92rrD5fXPenibSPbnP1EvdJkg36JSARHai4ZKDJFqPYcSrCkerwzCwVTIzHRWybfH/YEF0pKbcZuG4zX9bWREujveA7FvpzcIPqOWr8cPNDpell3kM2khQSg1K7XfPh99MaNHh0zK14kdQUsi+1i1wGGq+7i/H8ScR3hcyDhLLWAfJULYEW9bnAoveEwRnkT9pEpWWzOXlidUlui/x+6KVGzfMOyu3r95Dd0UYr0e61FhLOVzlsrbKPFPCZerDLLO1xWeFSLRMNXeCc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa45a3b0-6a38-4033-d6f1-08df4dec8db6
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 07:44:09.7716
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vgaX/Jo+OKVrAeqo1YSfdX21ly+aB4Gq/yxWZKV6c2XWRXMY/C0QSfDxEG6s00TGjLZ/X7HOa2qepMjAag2T5/WHCkxZGvCacFWMfLMECV/nbYsXU0OuAoDMMf3sN8S3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4631
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 spamscore=0 adultscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 mlxscore=0 mlxlogscore=999 suspectscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2611040001 definitions=main-2611290030
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAzMCBTYWx0ZWRfX0nehKG9wmkMT
 i6rjH8OzkFnXllPED9vLOe7uw8HvgMqeC5+STuxg2fKAOmm4Kbik164tVm3vPEfeFu05Ahn2wxF
 MuZrQsPwODdk5f5OjhlfAWMzhhcamXc664fQphFkPHp3+bAfYxX5jT0uPOiSCGtBJa/UJm9ZeOl
 3Y0kiPuuz2Fy+K8mRaVDBhsS6WkmhB4h0m+FKsMAjO2fngiLuIuWgZpPXOFzb2TS1ETVRez+J5X
 5T3/cPYkicdsG6BbhHE32E/mmx0a+GlKywpfIJpgevhVCwWTwg6zBNEq3TAxzhVdj6MelZzOo5p
 i7yw95X9IlIaEu0llqfq2oQ1bBAN4KejtkcrZ9BA7tSdNmT89Gwxs2MiIesYZxyYZXVaNronhsp
 rTb3WmjzUQjIU2zyPXwVmD16mB0Ur7aiFOrnwv0TpjmbGNnZIu/l9Q7mhnLTUDSo5Dj+52D9/k8
 1Cgpar1R067O6UavppE8/+4jSzv0BWV96OYkScI4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAzMCBTYWx0ZWRfX8q+p0QVHaE23
 tpwxnbJKdCekX8DYYIxt5z5TSr26YE9xI/cFF0HtFaOy/RQJlMte7UdCUQuEoi7A0djPgvRRtPo
 kc823u8JUhNotNvQLKxj0te63MVhMhS1vmy9MsaAM/kXrofelHqZ
X-Proofpoint-GUID: 04huzDKKCzPGi2wJiGETR11X3SZ1ajz2
X-Proofpoint-ORIG-GUID: 04huzDKKCzPGi2wJiGETR11X3SZ1ajz2
X-Authority-Analysis: v=2.4 cv=OO+yTiaB c=1 sm=1 tr=0 ts=6b0bd7cd b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=BqU2WV_vvsyTyxaotp0D:22 a=bC-a23v3AAAA:8
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=gdixNleHoTmcPp6lRdMA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:13532

Hi Amir,

On 29/11/26 3:56 am, Amir Goldstein wrote:
...
>> > This is deliberately the final code patch of the series: only once
>> > every operation honors the mount idmap is it safe to make overlay
>> > mounts idmappable.
>> >
>> > Link: https://patch.msgid.link/20260615-work-idmapped-overlayfs-v1-6-7381632aa402@kernel.org
>> > Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>> > Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
>> > Stable-dep-of: cb6c084182d4 ("ovl: release the upperdir/workdir in-use locks before the umount sync")
>> > Signed-off-by: Sasha Levin <sashal@kernel.org>
>> > ---
>> >   fs/overlayfs/super.c | 2 +-
>> >   1 file changed, 1 insertion(+), 1 deletion(-)
>> >
>> > diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
>> > index b0cf671b4200d..6a9db5b742598 100644
>> > --- a/fs/overlayfs/super.c
>> > +++ b/fs/overlayfs/super.c
>> > @@ -1491,7 +1491,7 @@ struct file_system_type ovl_fs_type = {
>> >       .name                   = "overlay",
>> >       .init_fs_context        = ovl_init_fs_context,
>> >       .parameters             = ovl_parameter_spec,
>> > -     .fs_flags               = FS_USERNS_MOUNT,
>> > +     .fs_flags               = FS_USERNS_MOUNT | FS_ALLOW_IDMAP,
>> >       .kill_sb                = kill_anon_super,
>>
>> I ran an AI-assisted backport review, and the finding looks correct to me.
>>
>> In 6.12.120-rc2, this backport commit adds FS_ALLOW_IDMAP while
>> OverlayFS inode operations still ignore the overlay mount's mapping.
>>
>>
>> In fs/overlayfs/inode.c, ovl_permission() retains:
>>
>>      err = generic_permission(&nop_mnt_idmap, inode, mask);
>>
>> Upstream adedb6a00a1e uses the caller mount mapping:
>>
>>      err = generic_permission(idmap, inode, mask);
>>
>> Previously the VFS rejected idmapped OverlayFS mounts. They now pass the
>> gate but can grant owner permissions to the raw rather than mapped
>> owner. The mounter's underlying-layer check does not replace this caller
>> check.
>>
>> Please drop this standalone enablement from 6.12.y. Taking this
>> prerequisite commit to 6.12.y 21b9aa3b8025 ("ovl: handle idmapped mounts
>> in ovl_permission()") is insufficient; So lets drop this maybe ?
>>
> 
> Oh wow! Thank you Harshit.
> 

thanks a lot for checking. Let us get this one dropped(and the 6.18 
backport).


regards,
Harshit
> 
