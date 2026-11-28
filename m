Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795893724;
	b=kBEtZ7o/abbmv6nL6sBYObQt3aWVgBiIGu8O7FcRqpmOQW8YuvZvwkjtpo4EkPxo0r8G
	 gD7eTkBTtPk4zB13RENWCG7FVQqvUEvv8Aeve4kpLfh2pCiawpZbxpgH8L4QO6DXbcXoy
	 I35VJ9IettIVXlZB5WAXwV8YX7q70sRqDBJeT34z6yeEHI/q7VP6IPhF2NAjvYXV8z4Nl
	 ATKuIb+8n12Facm5uJ5bVvxGn2v6QZfL8/H7aWiAcAPAslea8lt+Pp3G6fHn9mLx0LVFe
	 h+i8yA+YPymm/u1GlGDcAWcOIait1mM66w0Vm1VgLwdFMLBwNmA094as55L00f2gVQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893724;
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
	bh=Y1eqWi5QtdlVOqur9kYlSbUqj36PEnyQNyQw7AvnL/0=;
	b=xAPbngiTwNzLXw4WManC+B0Fo5EI7QFwzl/OJ2ir8eyrlZAYmksI3BX8KvdeJOVwIZOX
	 4OR0B/s17B+gImcrcX9CzUO9be5tcfRggAEmj79i7em7AeCwWSDuFnzHfLkPuZMyMJDQc
	 RqUlRva53NVj4Xxj33xURhd04NJ5AZK8AH3BnT6YF0lVmDSv2czx5brKhyWlYuJBF3OCS
	 P3n1w6uYJiS9gqwSbE5oZC55thpoKiJwFrkohGzyQkOM88XT79lczA+h29bxxufIrBv5q
	 iymKdOaKluB6qkkBVr1rL8BeJDpSaQPWYjOMiTc1x6HpltjilCTdEJXaozNpwM3hMjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=tCQSII+w;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=eKYYXPcp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2619606A31C
	for <patches@lists.linux.dev>; Sat, 28 Nov 2026 19:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2619606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=tCQSII+w;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=eKYYXPcp
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASJK15X1952920;
	Sat, 28 Nov 2026 19:22:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=Y1eqWi5QtdlVOqur9kYlSbUqj36PEnyQNyQw7AvnL/0=; b=
	tCQSII+wAm3f6ri2Ne4EzBlrIWykTKDZZ07zqeuIdAJ2eETgJ0gE7KgR/N8ldrAJ
	7K1AhoQfwHxqFpRcRpsdo3/BTZRUxr+drZ+t9e38Idn/gp6e2/ZtUqfruDwthY6y
	tHtQ4lM9Jiy7TqsuM9UyswTt6VB02jjJLU02cfj8hlD+tgLV6WmEAAW/q962eB9V
	iLR6LPDro5/mLOLIvVS9w/EpPtIZgd2E/l1SFy6kpN24fkqG5WxUuUxJTJP90nuD
	yoON5m6JmCWspxLenlSTSMgPODQmpRGxVKorxsgzfO+o8HP7RDWOmQ/m1VrBbY14
	8udcxh3qPxawIBgtrhqfsg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7q0b8b7c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 28 Nov 2026 19:22:00 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASJAAlM1100577;
	Sat, 28 Nov 2026 19:22:00 GMT
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010030.outbound.protection.outlook.com [52.101.46.30])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4j7xeupf4r-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 28 Nov 2026 19:21:59 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VJYTtF5WBuS6SOkC0FZKUvEJ4O6RQ/olYSoYe/Jn5lbAfu7Agyfg0g+F85WPswxRDP7MqtCUr5DqMx/NEUbOlXXmnUT9Jq7T3qXzUHgpgWrc5M2viWj1EigqM9pguKmmq7zYXVz6gAP6uH4mpn9dF6qlroEaTxvrjrV17jbtiStQICCcVA2Yi4O5LSthgVYB0gsie1yY/XyB0ICtOcm0bDY0jNzum5LhgQNyvNja1atkRUU7I3zcaq0ioTJqUvdjBEa2vdMFA9S9+5LoxeSNoSZNjCzcMNjtLSLreqLA/agxacvlLRckvFbqx7Pfl1MyEZmr3R6ScHBPn8qpPA/clQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y1eqWi5QtdlVOqur9kYlSbUqj36PEnyQNyQw7AvnL/0=;
 b=fXMeqg+9Gu8TmJeJyHdGqRvtseUW1rUXrB9Sh7Cap5m6wk6ClMSm0eobbgchYmK7DuOnGu0HyAnSNoPtiRTH/w/NCcGsIa3zdH/9YJ0U4vYduFmV7nHcKIN0KrSJL6gmzvB7DZfsbNk2B+LwvZB/qjjqtoWYMMHfuR6V1TWYnc1PCmHK7davxcPMT7GHrc+RFJ7n/Qailq52ekyDJXlDB5KytDfdUl8W4UuJsdOs/Pi+ddALCCeUamXUb/XvmVX7sZcridZyDoU/T5OwoipXOcAC4bwbQcYc9ThYYiSaLqHTAG/A9KCLoRkt5L/MmIlGPfSwc+rQAKBk4Scgu73YDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y1eqWi5QtdlVOqur9kYlSbUqj36PEnyQNyQw7AvnL/0=;
 b=eKYYXPcpaDMDoqO2aoE6Ar0lpfOFAdvoV4qBVqCfwOiKpSeAA3lWqOLWyOHzpCWXLwSbN2wNfs042hAHxLnDkO1YIV+lFjwJr7MoAgJ7DY+zYgIaJEE+qJF6XDCVjDcGljMmf6Uh6k8Y31M/f3v36dIch5ntoeHMEnnHdw9Jh0I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by DS0PR10MB6173.namprd10.prod.outlook.com (2603:10b6:8:c3::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Sat, 28 Nov
 2026 19:21:51 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0662.004; Sat, 28 Nov 2026
 19:21:51 +0000
Message-ID: <f7384b28-c654-4b1c-89e1-fba6ec864843@oracle.com>
Date: Sun, 29 Nov 2026 00:51:45 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5.15 279/319] usb: dwc3: gadget: Recover from End Transfer
 timeout
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
        Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        stable <stable@kernel.org>
References: <20261126144006.732901931@linuxfoundation.org>
 <20261126144013.050584373@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261126144013.050584373@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0119.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a7::7) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|DS0PR10MB6173:EE_
X-MS-Office365-Filtering-Correlation-Id: cd531544-1724-46ea-d61d-08df4d84dadb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|260925021911599003|260925022911599003|260925021311599003|261026121527099003|261022113327099003|261022075727099003|261026140227099003|261021121427099003|261022105027099003|261021123027099003|261028144727099003|261102123227099003|22082099003|18002099003|5023799004|4143699003|6133799003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	j7eGWikdOOUYkiZOrPtvi7NSqmgPIZykpKQso2YKy5reGyES9XtlkSelFE/a8RWgB5tIZZN3+tClUteytkM269gEF/H10UKL/H92H+aZQJ3qiO3HCX3yT+S7pD5Z+JUwe3ICj2rBqqldiWiD2byudd9EXdirbUPhpq776rOcHA0fEoFXCNmIAogf84YmbRUiE40cp9GH5LG3+VCL7AE04BIxy8XvsUuTfpoUAB9d4tFebo2jiFv1S/ydWmmmWoEDv77RUXx8xjwauLrGYNUdXrIbnpsqsXq4FVKxZTbCrjYP1gdTVGxKm57JbtjBRnXNkNrNEwI7xr1TwRHcjZ6Y15VwVs5u4Yquo0tXOj6ErvOc1fzVwUYj+vUAV2godjYaa0xXSoGPL6KFbQQz7DKfzhKS2h1U6Zh0ZIsYYZtrzwMdawrgNXumFNfXmSK1n1Pz3zztRtoZS7xU8onjH1j5bt8HkFWE7ixuZjyhLjKrO1iJY0rfQOravU1Hl2Ha0Z4urIH2l5XC8fvNpVc4ZFBQTaFs4JVR7WYg4hyRukZAF3dYHAKoHclYMcdO8UvlrDBRyu+CwcKaZOeq8Tsy72FWHyXAqkNZ4ZMWmR0rk/CAtcjr0ZYZcAKjVRpBhLNaT801
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(260925021911599003)(260925022911599003)(260925021311599003)(261026121527099003)(261022113327099003)(261022075727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(5023799004)(4143699003)(6133799003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N2dWRi8xMzFFalc3OEZ4a2dubUswZTEzaS9jV2hvdElzQTFvSkQvc0p4WGRH?=
 =?utf-8?B?Mm56azJhU3p6VGQxMWRwM3ZGZFQzYm1vSy9oN2ZYbHB5c2RVKzN3S3dIMDNL?=
 =?utf-8?B?cGdweEdrNDVGakcxY28rdVRaOGJrdk9ZMmR5dSsrNVhqczZTMVhFN0t3TW1x?=
 =?utf-8?B?dVc2cnh2TUJIdkptckJKRU9KVGhYMmVuSzAyKzl5aUdTdEJpQ1NiNGE5d0pl?=
 =?utf-8?B?VFM1OHkycmNBOTlQYWd5dDRZM09VelRyKytwZFFWTDZSdDUxUVFybmlnKzdG?=
 =?utf-8?B?alhLSEF5N0poNzZUWnFnVUxhaklIamhod1hYcUxkSlJjTy9EcmVFTnNBeWhX?=
 =?utf-8?B?Um4zL21XanZlRGZBNmpqMldMa3Fjb1YwcEZnNTdNQ3E3eXBTNlRhVWVmU01y?=
 =?utf-8?B?ZGIrUHhoM0xuQlVYYjlqWjRjL05vUWg5NWFOdEZzU0kvSVF5bmkycTNUMUh1?=
 =?utf-8?B?djFzMjVCcE9CVGdMS2tZWnpGVE1Bb1ljVm5wSUtKMWd4S2Iyd3JPSUl0a0lH?=
 =?utf-8?B?Tlp3VmVrdTFONG91OVFhQWtGeU85T3l0aDFmNEZmVzJqVnM1U3lzNzhua2Rr?=
 =?utf-8?B?WXFMcXdBQmw0ZlVUbWRnYUNEL2w2ZHpZVWlZNFhUVmtnOGZGSWs3V2l6TEZG?=
 =?utf-8?B?SVlHNGZqcm5WUE5KUlRBcGc1QmcxNlFpRm5rNzJvQUpKVmJ2RFBTMk1sMkZK?=
 =?utf-8?B?NU1NSzVWOCtzK1ZNeFBrd1c4M1BqWEdGbXd4TW53Tk9lOXQ4eHAyWkdzZTJr?=
 =?utf-8?B?L0RpMHBucnIrMDMzekFKUUlOeXUwSTBtZDBHQ283Sml4Q1ljZmFpMFlSVDRP?=
 =?utf-8?B?ZzN1eHREY21SZmtLVXhNMStwTFN3SXZEaHRTWko4OHllN2RQcXBpNmJ0Q1Vu?=
 =?utf-8?B?REFvTzkrWjZVWWlaQkErOXZzR21DNnRoSTIzMVBIODI1UnpQWUpKTzZOcGJH?=
 =?utf-8?B?Nmk5VW1VQnIwR2dOa0cyTFIxVENBS1B5anlsRlVXWGQ4REIvTTNoYXV5VXNs?=
 =?utf-8?B?WTB1ZjBxbnpGdnUzbmdqYWo3NkFDdHRoTGFtcUh2eU5uejBUcHZFNVd6ZDlW?=
 =?utf-8?B?Tk5CU1d3dzY3VXpDbEVXLzhZTXJ4K1FlNTYrUmdSOTBoWUhGWnVJeFZ1WFEr?=
 =?utf-8?B?SGptYzVwVFpCRVUzcUJYSnA3czdObzhVOFg0L05YM2F5am11RnBMOVRPVlI0?=
 =?utf-8?B?MjZYbXQ2dFJydVkzYUwzeU00bjhrWFZFeitPQ2NRR1RtaGJHY0prWFZ4aUhi?=
 =?utf-8?B?R3pmZXNSbmRFL2diNjRsQVJ4bFdXYVBsazYzUGVsQ0J2UlVKcUlJY0t4b0R1?=
 =?utf-8?B?M0FWWmZhQ2MyR0psVGJPdXVMdFlWTkQ2OU9LRUpYUHFicFcrcSs0dEF5bzFa?=
 =?utf-8?B?TGhjemZxNlo2SENSckhGMHN4QW9zeVk4d3RvNTh3SHpFdUliNmhDcWNaVlNF?=
 =?utf-8?B?YlR0ZFJrL3Fuck0zSm0vVjIwSGlGZmxaVHVxNmpFUkZ3cERlOVQxK2F4Q3VT?=
 =?utf-8?B?VjV0QVVQUHRJZUJabTRod21vU0hqVTVRdHk0QzdTVEorRmtKSlRQWHRMV3Qw?=
 =?utf-8?B?T2toNGU2Z05ZWnVIcXJKYmk2TmJPbG1oWC9VOU5DN2FFTnB3c05QYW50WlFo?=
 =?utf-8?B?WGxVYnMrczU1aUVmRFhzRVFENVdoTExpRzA4RWZnTmcrWVY2MFdudHYrWVFC?=
 =?utf-8?B?OUtpcmduNnJDZkxxS0k4bXFtYXoyMERxd0xWSVVOM1RFaTlueEVSdE4xRjNH?=
 =?utf-8?B?dXlZckVGL2sxR1ZHdWtUSGdGK25GTm9YNS9QaHd1MkZORmJwNE1YRzNqNmtN?=
 =?utf-8?B?SC8ycXVtajZ6U3dWY2NrU2lGd3BVU2VxQkkvTncxQVJiRURVcTFQSmRIVGFE?=
 =?utf-8?B?OFVjMUpzdFJsaHVMWi9TdTJOYTl3aWRON08vSzl3OTdJYisxRG5qSFdnTkxi?=
 =?utf-8?B?NjhTdTZjVGN5T0VreXZJbWw1b1Ard1Q3NUN3VndnbkUzOUNKcnowcG03R1Rt?=
 =?utf-8?B?YzVmeEo5eFVOWld5K2tXbzdNeUI2d3pRNUloTW1mMzFIOWJITUxFMlZraTB2?=
 =?utf-8?B?UlF0Y0x0NTZCTlg0akg4Zmh0ZkVOQ2hWaTVZQ01pMkRKQ0NLcXNaVlFiZ3BZ?=
 =?utf-8?B?L1VJWVJQUng0NmplL3hGa0ExZzdIVytmZ2tzbjZrNG95alNycklCdmsyVDlj?=
 =?utf-8?B?amx2aGhReGppMisvdUYyeUxPakZub0NYY0FEU1Z2UmJjZmpQQzJkREppdzlH?=
 =?utf-8?B?ZTRhcU56Vk9OQ1VQWDhzTWJ0bEkxKzRrdzY1VGhHMmVhc2ovTGFoY1BVVmN0?=
 =?utf-8?B?M29zRzdGK0VBTEhGQ3kvYXlwMzRGbkZXb1c2MUtYNW5iRXVZWHBKSzhXbXMy?=
 =?utf-8?Q?b/uwzpVov6zQIB7osl6go0x4aympx1Wy6wgB2?=
X-Exchange-RoutingPolicyChecked:
	oWl6e8zDjPBckiV4YONj7FBy1xqsJNfss8ToAS/4sMeI8MVVOHKorwtRV59424ibYvNEoJkA4fYw33Gef03c4Z98TqFgYgH1AMtq38QaEIEMBFP12m99Ayztb7afXSyWzSl4QXsCV08PEVXVlHevBuAVsbjLMeIIFBL1HdaY9GBlCLZEBppfTyhzZpaKHVJje5O0ip3kVCzo5oM/hbxVj84sSTHyLlX13t5S2DLfEu0V5RxBqybJedhUXV5ifEDNuhiRmIj0FVCfvVvdjrfKnK5dmVWNff0skR/YxnLTsZp3crwwDLXlGQYsWeho6FEsP0JkeSXKMkpwOuMKUn+bnA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	sS1sHxTU49sXxjRT5erno87p3PUH5aGJRSxZO2QFNJ5fpGuBJ0EzDy/4E7kfqXoq7WrESe8c+VeCE/zlLwsIriwu4df/cwEz5j8Ofsguy/5QGx9i3IA5Y6SefFklV4cmzlASkJF5uNfR5KMPYEutfAjDu9P8UI9attyCpO0pSafBsTZ5aXPMBQR9qsxdObnrOJrPdnXGmHpCWjmCaS5CH/CRlbNDAAVyDlXEMQMEbupPdjeUi8nB4ja+PZgiJZndVHzl7UCrZ4hisiA0hn/s9DSGMRoLMstlqfSqFI1P9bTln1FB6arasDpnui009sgkZng5+790jLgMudvofJMFRZoX1kq6HD47D/0ZGipHb/xt8ZoTpqHbEGjE2TQ9x3UPExPd7IS9tCaFMGH7ve4+VRr0h/tWf/FYkkV135sokOm5X/LYapRk1q9pshZi7fnRPuHpYmq/585lpr6pNSUJVr6U9TOKTQ2FXrk3kb0ZQpcT1bPivl2P+kiPMZmS+2OB9AkKS7pNVm3xkp/RTZkeILxwADLV8AorvKGexqofQROISpwf/87G4Gc6wWXdpdNjducBmMJ8aebSTMYCeU6MBEPY/gsDIsrxZt5JGuNaCgM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cd531544-1724-46ea-d61d-08df4d84dadb
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 19:21:51.5923
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xvZ9apQYnEMed9fpt7+Fz/B6eyrYTtrMwog3KXLF5Cp5KFJkCnwWJ8X8RLv9dzIKiKugtF+teLYeGEYbQ3AOn845oEQKUye1hV90rg640//CHJX8C4k53Ti0EMf2pSsu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6173
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-28_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 mlxlogscore=999 bulkscore=0 mlxscore=0 spamscore=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611280077
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA3NyBTYWx0ZWRfX8952c7vBaf+A
 GF8Q/KULQ8TJq8yCNpusCkUk0S6DX1+dspkFfu0DhtLzjdJwJ3rZLbgjqDsJADjC5Hy0YmnW3RL
 BitGtoSuEVECScqE/U2zpfUcLaXtkgRkY4r61VyL9Twg5SOGOd8TOU+OOEjqosuIZ/P0dKw2iWJ
 h1qD+bWaiiFy+/yAYpptXNVlRQSVKlKEfkd80gyG0V6qd4Io6xcgKVccRT35uQRcvl7aZOqxYrc
 iTEV1yzbqEbvgpPqiJEopanoYPX8YSt6YwzJWBEJe0sfYCmi3a8u3UtXzn5XAYO3OJra5Pf9KhI
 dlwWEtn0Zx2Zx/1aKkWoAHOWr1QsrBq7JLtncV9W+S/EQcIh8Ho31ESClwp6glqWwo57+J4ugru
 83RgsfAiTL4gUTQO4w06pKM7ZD2qc6JRIXeJAd2qzfr4QoubuTjo06FqMA3P7HVmAxv+JtbAO5H
 ycDv65o0RzyhY36TiF+US42tVvWxk2OIKCevYrQs=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA3NyBTYWx0ZWRfX8Xu6cldDbNMK
 M8HU91sO0J0qqPeA/PS9FKTX+yn+SIuzxPg86nZYXSUca1HWClFeQsRLN7HJc542SkYfCndg2yu
 eOgEjsedL5TWOc5QUjGsDjE1Ctk3LDdp9/BD+d0IM21odnBIypBq
X-Proofpoint-GUID: -AgrgRIWI1M3u-boDm140CRo2nsLY4-_
X-Proofpoint-ORIG-GUID: -AgrgRIWI1M3u-boDm140CRo2nsLY4-_
X-Authority-Analysis: v=2.4 cv=OO+yTiaB c=1 sm=1 tr=0 ts=6b0b29d8 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=BqU2WV_vvsyTyxaotp0D:22 a=bC-a23v3AAAA:8
 a=jIQo8A4GAAAA:8 a=VwQbUJbxAAAA:8 a=ag1SF4gXAAAA:8 a=ep3HN22MnJZ_kxIJw94A:9
 a=QEXdDO2ut3YA:10 a=FO4_E8m0qiDe52t0p3_H:22 a=Yupwre4RP9_Eg_Bd0iYG:22
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13532

Hi Greg/Sasha,

On 26/11/26 8:10 pm, Greg Kroah-Hartman wrote:
> 5.15-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
> 
> commit 61575534fb05d52d36979f38976ece74649f091a upstream.
> 
> If the End Transfer command times out, the endpoint resource is never
> released and every subsequent Start Transfer to the endpoint fails with
> "No Resource". Schedule an error recovery to reset the controller.
> 
> Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
> Cc: stable <stable@kernel.org>
> Link: https://patch.msgid.link/7523e9a11303a33acd0b92a092fb0e8218d509d2.1792542945.git.Thinh.Nguyen@synopsys.com
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> ---
>   drivers/usb/dwc3/gadget.c |    5 +++++
>   1 file changed, 5 insertions(+)
> 
> --- a/drivers/usb/dwc3/gadget.c
> +++ b/drivers/usb/dwc3/gadget.c
> @@ -1670,6 +1670,8 @@ static int __dwc3_gadget_get_frame(struc
>   	return DWC3_DSTS_SOFFN(reg);
>   }
>   
> +static void dwc3_schedule_err_recovery(struct dwc3 *dwc);
> +
>   /**
>    * __dwc3_stop_active_transfer - stop the current active transfer
>    * @dep: isoc endpoint
> @@ -1709,6 +1711,9 @@ static int __dwc3_stop_active_transfer(s
>   		dev_err_ratelimited(dep->dwc->dev,
>   				"end transfer failed: %d\n", ret);
>   
> +	if (ret == -ETIMEDOUT && dep->dwc->err_state == DWC3_ERR_NONE)
> +		dwc3_schedule_err_recovery(dep->dwc);
> +

I ran an AI-assisted backport review and verified a new
duplicate-command route through End Transfer recovery in 5.15.227-rc2,
3bcb308853ed.

drivers/usb/dwc3/gadget.c, downstream 3bcb308853ed:

     if (ret == -ETIMEDOUT && dep->dwc->err_state == DWC3_ERR_NONE)
             dwc3_schedule_err_recovery(dep->dwc);

     dep->resource_index = 0;

     if (!interrupt) {
             if (!DWC3_IP_IS(DWC3) || DWC3_VER_IS_PRIOR(DWC3, 310A))
                     mdelay(1);
             dep->flags &= ~DWC3_EP_TRANSFER_STARTED;
     } else if (!ret) {
             dep->flags |= DWC3_EP_END_TRANSFER_PENDING;
     }

Upstream 61575534fb05 tracks an interrupt-requesting timeout:

     dep->resource_index = 0;

     if (!interrupt || (ret && ret != -ETIMEDOUT))
             dep->flags &= ~DWC3_EP_TRANSFER_STARTED;
     else
             dep->flags |= DWC3_EP_END_TRANSFER_PENDING;

On an IOC timeout, downstream leaves TRANSFER_STARTED set and
END_TRANSFER_PENDING clear after zeroing resource_index. The newly
scheduled recovery can reach soft-disconnect teardown before command
completion; its stop guard then permits another End Transfer with index
zero. The incorrect flags are old, but this timeout-triggered recovery
route is new. Upstream already has af91c6322e63 ("usb: dwc3: gadget:
Track a timed out End Transfer"), which makes the guard skip that
outstanding command.

Should we take the prerequisite first ?


Thanks,
Harshit
>   	dep->resource_index = 0;
>   
>   	if (!interrupt) {
> 
> 

