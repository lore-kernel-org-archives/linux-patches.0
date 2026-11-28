Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795893905;
	b=YmH6kTCkEcHCbbngt9REqMPPOxHjNgxjSfY0EBw0AB4W7E7ifekzAVkNQLKmmIuCP9q3
	 yS2YtXC7Y5wtb0KqG5iv+0vGcPrW3dGbTDLHRjYsh3zPmOeokGsvgTtCzfaCVh5O/2WHZ
	 zu+AQdXJrywLVzpkB3XkOlAzgVH1oFCyHDpowf6U7Lq2xrt1AuqfxicgxMpvm3+qnwmy9
	 SaWJWrYV9Ps5LiIAjXJ5XA21LJHeJtyk/7JJKDArNn73+Ohnxeo/1fRAFGIzLU4S2n/x/
	 tmjqfHgQoDNu4k3Fjajxa4qYewP1/GInyl6X6626Z+hfQL/E2lkSyaVjTAFrJ/n7XAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893905;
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
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc;
	bh=3tyMz3VoJUEqkuejCrYOus1VNtS/Iq7lmsUiG/MEWnU=;
	b=ZwGARe9eLdXr6ainnhr0rDuLEb06bglxRmFAUyjm3DECTfg/seuNVgs91Qm7nqTtB1LY
	 wsIKCL7DwZDKmyYszytA1CAbC9uuDGCjJH1ZRbN1pivduc7f66XUJv+NpNtcuVfH+kbyw
	 KoEZQrkZs1yL7fbBJYbCmwJfVyNWfk+LmFcWTlSC9T4oTq0s3redkobG7g9UcORP5eeVa
	 PVcRziQh9g4r9/ikPDmI9zx25cMFjdz5Jte9IK3onJ4NocnCV6TR9MByDzyGI6P92DlVC
	 DND4sRLEF4bxaRIAw4U4upsbcLgYplEFe8ILpZzODK0y8s5WhD7fa+5flYaOERuVi3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=odfgqysT;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=wQ5JCPdZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC83606A31C;
	Sat, 28 Nov 2026 19:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC83606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=odfgqysT;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=wQ5JCPdZ
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASInkVb3373431;
	Sat, 28 Nov 2026 19:25:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=3tyMz3VoJUEqkuejCrYOus1VNtS/Iq7lmsUiG/MEWnU=; b=
	odfgqysTgRGKQ+ZgcnTDb9APlyaK5CtT8QXRzHpT9CXUkpWQRbOgtmZeZfLV3Cw9
	taW2EWnVM6jdR2l44tuPIFq5iG7GIvf7A5K2xqQapf6dicnhl0cZlVt5x2ZYk9u6
	0jWUUc9smDJDLDsydgnZPJSVE7/3/4Ua6g2AjFz5U4zkRLyqYr67zbkSPqYYzbRy
	Od3dvLSGu/gBp5SceINDWGgd4PmHPwuKaq/YxD73XWMykPpRscODhaUVS+JXQH3J
	gtu+TYF2c4E7cJTzAHr9v2K7+/ZQt12pSuJqle8S1mBvyg/Zd5HBJekeGJ8DkUMo
	gF8gFa71y5Fjd99urpqkrw==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7pu70bnh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 28 Nov 2026 19:25:01 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASJ9q6n374012;
	Sat, 28 Nov 2026 19:25:00 GMT
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010002.outbound.protection.outlook.com [52.101.61.2])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4j7xxynv84-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 28 Nov 2026 19:25:00 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b5VqOfseQvsXkhhBmHWiwZY/afcNtbpR8hzng3ROUvfdmIehHkMLoVwOEgShOK4tgaGKZXLsRI8XQAUPxo6mkJHgWksVWrVLw+ld0/+lHwwIMXm5c+T4VKU2AIpxEdToT2fIG0Mei0gTVfrZCyzTLplLouLhFBL/a0Px27JQKGk3+tCF2EPodUZXhYONHk/tZ2iY8txs32QpYL8bZquwg4uCLGUIXv+GKcuDL+XoNsQpWvQojXVrpN1k7cqx4KuvIZ2NcvNBarXxReYeAPuvRAIodihsx/Qvzwt4LMmE6XXzvZhhsSS1IEdQcEgAkHVnNX5T1AuMRHEyPATYvtezzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3tyMz3VoJUEqkuejCrYOus1VNtS/Iq7lmsUiG/MEWnU=;
 b=j2xY/Jnl40QSx38yuNgddFkSMdVcNgKqoylJjymHzV+jOOfd6u/yHgdCexrSkscGLrhPwLbrZyqdiD6pmBctpT9WPJVMjutFESXxHI+lVmXGaGaiOwhJ6XbwyyoYGSGWMLadsJ5+CsUYnChoM/YItWLG0fY2Q7VlED4Lc3GXQAp2ROWmnTPXSHDEU0M1YgVBbT53awCCqeczpOAr5Z6PC8gMDycwdWklPRz90vaXdBxYYou72uGJmxGhQncJKOtYQI9ljJPfQpQzzQbblL7KDZ/Yc1vOBpme6OBRLYeQIrnTHBds4EULXZsOPVQtQfU3uqAfIsD8Pl0j0rZ4Yj2+UQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3tyMz3VoJUEqkuejCrYOus1VNtS/Iq7lmsUiG/MEWnU=;
 b=wQ5JCPdZh/6NUjoyjTk11wh8bTd5u/dIKJ2w/vhu0Y1ntNQRY+h2m3XXDOD5PWrqHIzsUnQLCnckMMGp8LaHiO8x0X5G+peMGJuD+NDbz+ZadamwzWXzGvtzyWCJvHdkPDA20bStq6qSEVn25bPltKmIe/HocuMRzMxBaQdowdk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by DS0PR10MB6173.namprd10.prod.outlook.com (2603:10b6:8:c3::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Sat, 28 Nov
 2026 19:24:55 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0662.004; Sat, 28 Nov 2026
 19:24:55 +0000
Message-ID: <cf2288c1-321a-4ead-b43a-255db38b11aa@oracle.com>
Date: Sun, 29 Nov 2026 00:54:49 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5.15 295/319] USB: serial: io_edgeport: serialise MCR
 accesses
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
        Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, Johan Hovold <johan@kernel.org>
References: <20261126144006.732901931@linuxfoundation.org>
 <20261126144013.416596762@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261126144013.416596762@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DO3P289CA0026.QATP289.PROD.OUTLOOK.COM
 (2603:1096:790:1e::14) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 42cfb680-2712-4e2d-1289-08df4d8548b1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261026121527099003|261022075727099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003|261102123227099003|22082099003|18002099003|5023799004|4143699003|6133799003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	ezWzr2px82J9vHAV0sM8Y6u0UR+axo01BGBmWDMU29WAbgJarhLiI2pIIA4JS0Q3JylAuf8Xhs/gxL8NPFkn8oBH5onuww3I6Wg0ekqnMnT2wNRXPCEldniUMj5vrS7JCg8R6Pa3hODXH+oTyZHjPYmE8c+rg4rTg6gGX4UdNt11vdFFwwos6qflOeamP8Oo8vKJZmRc/FKRkF5eWSqdPDaAsfYXXRztkzpPoc5UQGoiPHwX0+5DAYQ2W0M3viPZIewjXtOBbq8E7uugLG5At6IGa93SzF61jFpi+g5oie9ZQfedEOB3Cq6VqKglCweYHRMj5257K5oHwZQQyF9AnoRHye1o8cP6nkfw45k9yza0Es3eUtjhZ4EJbXV8XnNRXMapTKrrgRmqSvk1iLOatYlVB9IxlOhZeNrGnmCGx2IWkxhYQ77xUlCC4K60k8e8YnJWtub+ZTVE1mgST2ynH9Vj6TlUN7CYwf5cW2m+S30bMG8rDt41nvn/1S3kwgjKn5fQ5asG/yJbIPXF7S6U0bLFEd+BrycmhGXDarBOkIMhRgOAbvRV/qCeCUUPFh10Wfc3MnmX+1voVZnC7uLM91tdZqc8wjqKvyzVwzcyqIBHWP6bo+etNPBwNxnhmFvekVopIXILZuNA+XxItHf5jbfGC6Ew4tl8KiD9SZRwmK0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(5023799004)(4143699003)(6133799003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V05vSmM1QkgzZENWZ3NRSnk2VllWbTVxZFhDNzhTUmVtM05OTVpTcS9SRElG?=
 =?utf-8?B?eHdwR0QyQW5zeXJMNDZVNjZFU0ptVm43bnIzZTRkZDd1Q3ZNTE1TdVhwQUQ0?=
 =?utf-8?B?b1dWelhCcFVKU0RmK25jM0V5elJZZUpwUUVQZHZEZDQ3bkdXVnVnMjFJYUFw?=
 =?utf-8?B?cjdEaEhqd3l2RytnTVczSktNekpnUHhKS1k0TVB0YXR4Ui96dW9MdW4xb2R0?=
 =?utf-8?B?S0NLazM5cjI0N2lGUGt0V1dZMzhkUG9FWit6dTR3allSMzRvcmY0cVZTOE9Q?=
 =?utf-8?B?MkhDNm5rZCsrVzJLZXFkRWJ5QytWbGZSSlhnSzNFUUs4WlFXK0ZEVDNxemJJ?=
 =?utf-8?B?ZXhxVVpIajR0UDFpZTNEWW4wWmZwaEs4SklMbVhYQURvT3VlTldEUUVzVGNV?=
 =?utf-8?B?em9GVnRKRzRYdFhTOGpjY1dyTVVHVEs5YlUvZ1hWVDRFdWYvQXpwRy92TGhC?=
 =?utf-8?B?MkRPRkRDZm1FdE42dlE1Vkt6TTBkWGw3Rys2M0dYbTlpZ1NUSHRMUmIzZ3ls?=
 =?utf-8?B?cWVERU1ZOUhXUnVYTWg3SzVqLzNaZFF3S1Z2RG95dS9zMjJUY2pPcU5sbkVG?=
 =?utf-8?B?cXVsU0RDMzhMc2V0WG05MGtOTE1TTEg2bFhoT0ZiR1ozcnJ6czdEeDRuNzhp?=
 =?utf-8?B?YjViRlFMbC9PVmEraWwrRkVQc2Y2c2Jhb0lySlRPb3liSUs1OGh3K3UvdGlO?=
 =?utf-8?B?ZDloN2VRNjJDYy9Na1FzWTZsdmljaFJ2NGp3cm9BYVRFWG1hYnA1TUZ0a3lJ?=
 =?utf-8?B?YzdPT3dNTGE3L0o0b3pDZ1RaOWZjWWo3OWdyeVladTRXck1taEdCSldrUDQz?=
 =?utf-8?B?bnZ6WWU4eWZETzcxWHNHY2YvRGp2Rkdxb2k1bDczNnVyRVp3LzFONjZGRTBG?=
 =?utf-8?B?T0wrSFJMZnRFejRSUEczUmtDdWQ2b1RGOFBaR2F2N051THpWQTJWUXJlNjFV?=
 =?utf-8?B?RlU3K2xHdXVZM0ZTQ09zTFhJRWZ2YXBaWXRNY0RwOUlDNHkvbjBuUzFDZlRP?=
 =?utf-8?B?SjB5QkdWcVpGeEFjdzZEYWwwc2U3alhNMUloVWtJcm8zNWpBc2Y3L1pIVWpL?=
 =?utf-8?B?S2YyZGEzdGU4UkVCVXQwV1VkRmpMZWYrUk1vVjk2Q1d5emZPRElEOExxUVR4?=
 =?utf-8?B?enIvWEpXOHgzZ3VJNnZpMllYZ0ZaaC8zTjJubTVlUlVnZ0RhblN4VTNVWUtn?=
 =?utf-8?B?dFE1ZUtGWHBXRldCSDh2ZHhZbU1lYm5lbk1PNTh5L0RTNzRIYjhBYjRCb3F0?=
 =?utf-8?B?TitCVi8wYWVUaTlNdDRaU2NNU05LK3RmUVBEVVY1RnJkWEFIUzczTWsrYzNy?=
 =?utf-8?B?VWtlRGl2L3ZLZlNZSFd0V1BabGd6NFN0Q2JqaVJYWlcvajJVdUVsUTN0Q3RI?=
 =?utf-8?B?TXkvVGMyenZZdFJxVU8zeWhFNmV0SHVrWVdlZm00dTdZbTJ1YXFjRy9xclRz?=
 =?utf-8?B?Y2NpRzcvd0RQVmI4WW1Fd01BQVoxUkRRU0pGK3N0V001em9CVzdBeGhuaFQx?=
 =?utf-8?B?cTJxdS9oUmV2TmFlU0psZzZ3ZkhOZ2hteDlvYXlMZDEycnNnamtHQ1dOMFN4?=
 =?utf-8?B?dGIrcWkzanVUVVVSMUNkR1BJRms1QVBQWXJ5anhvWm1MOU12aTNMMWRqREpk?=
 =?utf-8?B?VEp1SVo2Y0pkeWhkdTZpVGhvblFKVFVuRTE5OHhESFplRTVOTnZjMVdDbHFv?=
 =?utf-8?B?NThta3dFNzh6L0V3enNuZWdWVVovSWJLT1E0aDNWY1ZWWDFoRGJlczV1UFlD?=
 =?utf-8?B?ajF2MTdzcklQV2VnZXhsa21mMXdMRmVVbzZNaWpkOWVxbjQ4YnNBa1VmKzJW?=
 =?utf-8?B?QTljRDdJcUNHclZDOGZQTzE2Q3J2RUJBcnBTOXlDL3JYQytsaUhrR3VHK2dX?=
 =?utf-8?B?T3FxMGRLRTNnUE1YUDM4Wm91UVUwZUU0MzRpUjBTTmtKclZuSW9uSHJKRWI2?=
 =?utf-8?B?a1FadGRmbE1keDlPeDliY3FnSkVGS0ZhUFAyNFVWSnQ1Z1hmM1dRZUl2bE4y?=
 =?utf-8?B?dDFIMTJTUnkxODNYelZHQjZVUmFRamZRK2U0NklZdHZwUlprMk9oVU93K2Q2?=
 =?utf-8?B?NjNUYWtOQ0Q3V21lQjYwY2ZUMTA2bDFCaDBpQVdkM1prRVBDOTN0bDVCTUQx?=
 =?utf-8?B?b0gyUm1GRXNaM3AyQ2ttK0FEQ3RhektQNlZPK0ZucEhmdzVON1NwV1R5cTMx?=
 =?utf-8?B?Qmw3THYwdHRTaVVtaVFWbXJtMm1OWW9xUXBYc3EySGhhOTNvNFBTaFpxT0Rt?=
 =?utf-8?B?OTR3MExnZkZOb29BR0NIODRVdUxVWisrVlpQc3hLcmE2U3ZKUGpzcWF0aXVs?=
 =?utf-8?B?RFVlS3JKQTRYUWd6ZW8wNHhFcnBhTkRzZUlzc1VqZkZ3dXA4cDZZWkJmaFFh?=
 =?utf-8?Q?+tX1Igi3TOrAxvlpclcjRj25H0i/Qyq0EuC7U?=
X-Exchange-RoutingPolicyChecked:
	Ms8rMtcWlaDkW4g9KhGjd4nSh5TlDcam7dmqBC6OMN+y3PYAmpHV1NnKJmqrGSvbo9MoL+mnj+VuZTpfkrB2MH4PdhHyGxwg+thLNdpV4CU5D85b7OuuxkaiMNodnkHdkieU0QoGWvA6585+tFSXtZUOHfduQKsZJN+/i4BLozjLZ6AoU18sp188YTdCX+ruvTW8s+CEkmhyJjPa3fRUdjIi7B5mLWVVJGr9WB+y2ujlsJcfMkMw/U3UEyTrpLirqi12Tokv5sJKPHm9FdSpAuqWX+/YmxUgfEFipAcLJ+Szju6W3piWN4qbJCA0dvWjbB+db7mOn4bs9N1ab0PiMA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	HzwaGwwIATM1hgaYznkmEv2MRKz8OwvxeCsP4hBZ/9SvX8NC85prsNBSkGIyEAOupkzspvGVyu1Dax8UODCNwQFTrPDUfo9S75H1F7E+MmnYpb8qFKn42JvQN0bVXYl4C7M5KLbpDhnb7evPAp0+j/WBejR9ZfrJp0rOnxXnRjR8PhA9zADaGMjUMUMQE0Q1YBKoMt9bhRzrDeQVBspKxwMdHvmgCyurXbw+oEflOgcZ9X/GF8BCNHZ5+ecWgrPvKR2N3BdkidBY9bvsYQWF7MMuMwJ6Zf5KSfmX1BlbZiyS+Qs+1CnBnWoZJg82lFD7G7M11ZGu5Z9XLlC58xcj91rkcaYfoE3brjLRfDP8e2bs2mSXBg5hRYp7eBTeYLJZ4JIsVR4SAFszb5dnzeDwhChfyDzKhubywC1lasRzGEOUgoPLefLCW0ssQTz6UZaxM1VJ1dpXdQUOI1sFvXf9pwQHOoOjcOL+ZAUi3XrOSFMlmRld74UeP+uCLoRAdoN1ucga5wOUQf1prSbRVJgI0LkJYWuVF3f0ZgWmnxaZZq5qnyDxZMX9yUMhZm3sdGXhIkYJ3kX1Odn3A/6wCIOToeGRuSatCZK2xKtf/kl54sU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 42cfb680-2712-4e2d-1289-08df4d8548b1
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 19:24:55.6823
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yrG4UjhvduzO6pDXSfptYmGDJTwv7qMsFY15oZJmkdF9NAMzIhlittFu+OlZbk+fS92DCkeIv0Hpa7Et5H2ENcxV/m4BWniqubSPcciQXcNowOfiZkiI3u+l6xAV/ale
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6173
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-28_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0 phishscore=0 suspectscore=0 lowpriorityscore=0 spamscore=0
 mlxscore=0 malwarescore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2611040001 definitions=main-2611280077
X-Proofpoint-GUID: nf5inXxJXUb-QLSgf0RsTni1A6zigNQw
X-Proofpoint-ORIG-GUID: nf5inXxJXUb-QLSgf0RsTni1A6zigNQw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA3NyBTYWx0ZWRfX58tif1HiHtnh
 VC5jmiDITRUUwTTXgvqfGTx5PvY506s41+nb6EfjbdnPlPTAvrNysCQMRyEl7rqSRlidgd0UZNH
 A8VXRpKMEzUHYx7HTzwk9VmA22ckzsy6Kr0TfOlJ+bvc+HiJkNdq
X-Authority-Analysis: v=2.4 cv=QpDLTlyd c=1 sm=1 tr=0 ts=6b0b2a8d b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=EIcjfB9IiI4px24ztqRk:22 a=VwQbUJbxAAAA:8
 a=ag1SF4gXAAAA:8 a=h9amUoFlLmNuxPggXSsA:9 a=QEXdDO2ut3YA:10
 a=Yupwre4RP9_Eg_Bd0iYG:22 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:12100
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA3NyBTYWx0ZWRfX8+PanaYQavHW
 CecHOQ3zq6YBrEPV1/MdPirGVM3Kn++dulXezzr6fw4eaaIrlt+2l71bQ1+SoNc1+PXvGblx4fJ
 GWtOCT2aRMyMxOceC6wGcD+yBV0UjsR2GXGAVqLLJ/Ffajecv0XYEngsBucV7oOEtqYXUA470AM
 bR7OOA72aJRBzG8T25hLraIZFYB4no7K5xZvNFr2qaEAeuay9DV3EB+VY46FHyqXMRMgbkzA0jj
 B8mShCmDTrPIRoDw49ic/9Vf3kicWm5t0M9J7aDDh1xmmZ+9wSLrQ4e7fk1bQU6NftJIvsMS93d
 zj3DW8t2fLsQ+QbJ9Xn1Q5epiIZ83ZBnzBBRCuCoXFQuWkrQK9LKPe/rW+vgPJSYL5wHXccGAB/
 KPB1ay0bG6zJffiInGZ50/SSeuECG5LTWRtwHgnUXPZTHUpoSpHJxhVIHBrCr5wnsAy3OxHMw1s
 DxMwpgJdQOlAb1tnSiRzQGCig3BjeLgkw1AyOVx0=

Hi Greg/Sasha,

On 26/11/26 8:11 pm, Greg Kroah-Hartman wrote:
> 5.15-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Johan Hovold <johan@kernel.org>
> 
> commit 6e4629504d7e5a22dd26f3b262f0a0f80e3cad6a upstream.
> 
> Add a mutex to serialise modem control register updates to prevent
> concurrent tasks from interfering with each other.
> 
> Note that the register updates are currently asynchronous so a task may
> read back a value which has not yet taken effect.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Johan Hovold <johan@kernel.org>
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> ---
>   drivers/usb/serial/io_edgeport.c |   15 +++++++++++++++
>   1 file changed, 15 insertions(+)
> 
> --- a/drivers/usb/serial/io_edgeport.c
> +++ b/drivers/usb/serial/io_edgeport.c
> @@ -168,6 +168,7 @@ struct edgeport_port {
>   	struct urb		*write_urb;		/* write URB for this port */
>   	bool			write_in_progress;	/* 'true' while a write URB is outstanding */
>   	spinlock_t		ep_lock;
> +	struct mutex		mutex;
>   
>   	__u8			shadowLCR;		/* last LCR value received */
>   	__u8			shadowMCR;		/* last MCR value received */
> @@ -878,7 +879,10 @@ static int edge_open(struct tty_struct *
>   	spin_unlock_irq(&edge_port->ep_lock);
>   
>   	/* Must always set this bit to enable ints! */
> +	mutex_lock(&edge_port->mutex);
>   	edge_port->shadowMCR = MCR_MASTER_IE;
> +	mutex_unlock(&edge_port->mutex);
> +
>   	edge_port->chaseResponsePending = false;
>   
>   	/* send a open port command */
> @@ -1396,9 +1400,11 @@ static void edge_throttle(struct tty_str
>   
>   	/* if we are implementing RTS/CTS, toggle that line */
>   	if (C_CRTSCTS(tty)) {
> +		mutex_lock(&edge_port->mutex);
>   		edge_port->shadowMCR &= ~MCR_RTS;
>   		status = send_cmd_write_uart_register(edge_port, MCR,
>   							edge_port->shadowMCR);
> +		mutex_unlock(&edge_port->mutex);
>   		if (status != 0)
>   			return;
>   	}
> @@ -1433,9 +1439,11 @@ static void edge_unthrottle(struct tty_s
>   	}
>   	/* if we are implementing RTS/CTS, toggle that line */
>   	if (C_CRTSCTS(tty)) {
> +		mutex_lock(&edge_port->mutex);
>   		edge_port->shadowMCR |= MCR_RTS;
>   		send_cmd_write_uart_register(edge_port, MCR,
>   						edge_port->shadowMCR);
> +		mutex_unlock(&edge_port->mutex);
>   	}
>   }
>   
> @@ -1499,6 +1507,7 @@ static int edge_tiocmset(struct tty_stru
>   	struct edgeport_port *edge_port = usb_get_serial_port_data(port);
>   	unsigned int mcr;
>   
> +	mutex_lock(&edge_port->mutex);
>   	mcr = edge_port->shadowMCR;
>   	if (set & TIOCM_RTS)
>   		mcr |= MCR_RTS;
> @@ -1517,6 +1526,7 @@ static int edge_tiocmset(struct tty_stru
>   	edge_port->shadowMCR = mcr;
>   
>   	send_cmd_write_uart_register(edge_port, MCR, edge_port->shadowMCR);
> +	mutex_unlock(&edge_port->mutex);
>   
>   	return 0;
>   }
> @@ -1530,6 +1540,7 @@ static int edge_tiocmget(struct tty_stru
>   	unsigned int mcr;
>   
>   	msr = edge_port->shadowMSR;
> +	mutex_lock(&edge_port->mutex);
>   	mcr = edge_port->shadowMCR;
>   	result = ((mcr & MCR_DTR)	? TIOCM_DTR: 0)	  /* 0x002 */
>   		  | ((mcr & MCR_RTS)	? TIOCM_RTS: 0)   /* 0x004 */
> @@ -1537,6 +1548,7 @@ static int edge_tiocmget(struct tty_stru
>   		  | ((msr & EDGEPORT_MSR_CD)	? TIOCM_CAR: 0)   /* 0x040 */
>   		  | ((msr & EDGEPORT_MSR_RI)	? TIOCM_RI:  0)   /* 0x080 */
>   		  | ((msr & EDGEPORT_MSR_DSR)	? TIOCM_DSR: 0);  /* 0x100 */
> +	mutex_unlock(&edge_port->mutex);
>   
>   	return result;
>   }
> @@ -2471,12 +2483,14 @@ static void change_port_settings(struct
>   		return;
>   
>   	/* set up the MCR register and send it to the EdgePort */
> +	mutex_lock(&edge_port->mutex);
>   	edge_port->shadowMCR = MCR_MASTER_IE;
>   	if (cflag & CBAUD)
>   		edge_port->shadowMCR |= (MCR_DTR | MCR_RTS);
>   
>   	status = send_cmd_write_uart_register(edge_port, MCR,
>   						edge_port->shadowMCR);
> +	mutex_unlock(&edge_port->mutex);
>   	if (status != 0)



I ran an AI-assisted backport review and verified a new mutex
acquisition in atomic USB completion context in 5.15.227-rc2.

drivers/usb/serial/io_edgeport.c, downstream 74dda3de0ac4:

     spin_lock_irqsave(&edge_port->ep_lock, flags);
     /* reject stray open responses to avoid FIFO corruption */
     if (!edge_port->openPending) {
             spin_unlock_irqrestore(&edge_port->ep_lock, flags);
             return;
     }
     /* ... */
     tty = tty_port_tty_get(&edge_port->port->port);
     if (tty) {
             change_port_settings(tty,
                     edge_port, &tty->termios);
             tty_kref_put(tty);
     }

change_port_settings() now reaches:

     /* set up the MCR register and send it to the EdgePort */
     mutex_lock(&edge_port->mutex);
     edge_port->shadowMCR = MCR_MASTER_IE;
     if (cflag & CBAUD)
             edge_port->shadowMCR |= (MCR_DTR | MCR_RTS);

     status = send_cmd_write_uart_register(edge_port, MCR,
                                             edge_port->shadowMCR);
     mutex_unlock(&edge_port->mutex);

Upstream 6e4629504d7e updates settings in edge_open():

     if (tty)
             edge_set_termios(tty, port, NULL);

     spin_lock_irq(&edge_port->ep_lock);
     edge_port->open = true;
     spin_unlock_irq(&edge_port->ep_lock);

A normal open response reaches change_port_settings() while both es_lock
and ep_lock are held with IRQs disabled. Adding mutex_lock() there
introduces an invalid sleeping-lock acquisition; contention can attempt
scheduling in atomic context.

Upstream first applies febadc65a4ef ("USB: serial: io_edgeport: move
initial termios update to open()"), removing that callback call.

Lets drop this backport ?

Thanks,
Harshit

>   		return;
>   
> @@ -2971,6 +2985,7 @@ static int edge_port_probe(struct usb_se
>   		return -ENOMEM;
>   
>   	spin_lock_init(&edge_port->ep_lock);
> +	mutex_init(&edge_port->mutex);
>   
>   	init_waitqueue_head(&edge_port->wait_open);
>   	init_waitqueue_head(&edge_port->wait_chase);
> 
> 

