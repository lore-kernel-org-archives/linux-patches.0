Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795887027;
	b=PL4JXR66CUhK2LB4mjn5WlOr8QxGa4siHfBctFQYpzHGp65eeOyDrPugl1yWMTJ4ExBV
	 4OtTzW5tY9bbdltvZ/GGcxK6/O4gpddEVnRnYCMymWkwq3TI9hXJJTuXuHMP2KoPhEMf+
	 Nmkv1j4rHVSaO58CYmIbtd0qROAH/BEKzvmxTHjMAOqR58n1gpvX61qqHiofdUBMf02Hy
	 78csmhbqrkFLUtYi8dRxb8faDseoRSjNrQ8kyEeK2iJqqIubsMuahHDRsMoY9XLx51N3f
	 tgKiV0/Y7Z5wuhBt+PNtsi7twM/byNWE5oEUnDCD9P8Yx+/r9muCLHKtZy22+JIKxfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795887027;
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
	bh=I9jwU+Jxfh1nbFCXJAM237qVyvPpTl2R5z743a5WPGc=;
	b=D4X8KsD8H6Ygd86h0K2eVubhYjLW3422IhP2j4HZ9VK7FVy1YEJ/n+f2iDhW+QQNsIU6
	 MyPAHpUliTXc2krelI6IVDIbDQIk3RCqmC0/U0wunmH5EY9Wf2mqB2iECWcRiuQdeDypA
	 DlqdBudXyNhy7HpyZgpP37gc3azO6IbRuwJa+TW/AJW8mDw15lPrjuerspCvunq+haoom
	 OFifZxBmP696DzUmaphR1w5LDHixgjxyLpAhyYwyYFGK7v3HLjPEMpI2clvohJUN/gpQv
	 zLVvc+iAaO4v51LcWuKFYyXZvcKXvH7me+5aU3LbgrwqfsdG331TdQVYmDHAdea3kiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=OXYgDxIV;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=VdBsjrMY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E2A2606A321;
	Sat, 28 Nov 2026 17:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E2A2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=OXYgDxIV;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=VdBsjrMY
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASHC4iv2502428;
	Sat, 28 Nov 2026 17:30:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=I9jwU+Jxfh1nbFCXJAM237qVyvPpTl2R5z743a5WPGc=; b=
	OXYgDxIVdE4cW9CllV5f5A3ATRFj9rlfDqOcZIwVaNGQsPOyK7TDtej3KDZaznET
	TKFNffFHPxBwFx+Jhcyfw+2HbDWxSz1Dq5Lxg5Tx3Bjinbnt6ouAwJCAudLinxFN
	4Ab7IwLkLAKSpM7DfzcInmFenqaIWPCabdSQu57th27TskMUj+2N0S2Q7CCdHKqD
	7bxcn28Gpisjsl8WUdvh375xtfISqrDQJovyyUEb4p8BPkgTWnsyQbSc4Ust/mis
	L9p8+anWG3xW4TksMOPZjIDYkWrOklw2K7Hu15Sd0DAoxoFJIhkgEgeJ0SB4KPXh
	9M6Ao09cHHKMyb1BoTYGuA==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7pjrga2j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 28 Nov 2026 17:30:19 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASGxcg91405334;
	Sat, 28 Nov 2026 17:30:17 GMT
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013069.outbound.protection.outlook.com [40.93.196.69])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4j82y80ddy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 28 Nov 2026 17:30:17 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NQoAFvdzcSFWCQBPona6F3xJB4Bc5xPdo90WlDWwDO8TTS7hwFR1GlaQSXYljni+GUhIkC+y2qhgPgHq4Z+HDgkumi1xtn3XoHHcLjDj1H4NM1qJj572hFYCGOqMbiQ1HarR6bpaIRgiRk+dv8UflLEgTLUUcO8RlUptkxViwzoRAsnaQ4b9Za0+nF+tqr951ZSdnR20ck5Mk/D25GCIp70vk5DjR8zAnV76eT6wOYNosq8Q6YCo92DZVyfQanexqtr+uGqn3H3b1kKX6EPyvfb4nLtGNJHv2i86Uz1zhbNZYThWExgs/RuEgVJLaVn9DbDgRqJfkHk+gkfiQK1Nmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I9jwU+Jxfh1nbFCXJAM237qVyvPpTl2R5z743a5WPGc=;
 b=rnWdPWIV4ElnvSgQOBksAokIWBPFzlZ+0lA4wUuB1ShDUnja07z6/IARXeAoT8ZXjuCcHjoy93CiTxT6dbZ/F5xQe9y4KsHOz8LnJ8oE2EY6i1zGgeqgIObMm9ag6xg3nJ0oIUv7GizbAHOk9anWMmQ5XaEzGf25hK7X7RYM1AUvuAd50VGySnzIm0psAkKBLQjpHydU6HuYFrxFYtFR6bQMl0FqyRT1o7nB2y6lXeXD0cxj1R+fluHpe7IxyeCfAi4/ZxLppQSW5d0Tm9oKkzCyC5nP+Loxn6yJ8tIc7lbBRdoTob2WQ1Vvp+sTaoBFALQNDNZAlImaYG6pJ116uQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I9jwU+Jxfh1nbFCXJAM237qVyvPpTl2R5z743a5WPGc=;
 b=VdBsjrMYJtvvgdVTl8e3NnFZbPukjnTSjZPi6g/SZ7zYd2zLUwOFKRD7pPrgxmGLott9H89yJPAEqK8BHBB0CD+cn7VvbL69rgbmaf6bBsdZDj3MKEIOyfzpCWiN4EUzl0pNr7j8q+Gvte5jJ+mMyox5o/uhyflq5Gxr+6LQXcY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by SA2PR10MB4714.namprd10.prod.outlook.com (2603:10b6:806:111::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sat, 28 Nov
 2026 17:30:15 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0662.004; Sat, 28 Nov 2026
 17:30:15 +0000
Message-ID: <0f55c0e8-f7b1-4707-ad8e-654b176f34ad@oracle.com>
Date: Sat, 28 Nov 2026 23:00:08 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 320/816] ovl: allow idmapping overlay mounts
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
        Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, Amir Goldstein <amir73il@gmail.com>,
        "Christian Brauner (Amutable)" <brauner@kernel.org>
References: <20261125143849.205329330@linuxfoundation.org>
 <20261125143856.607580328@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261125143856.607580328@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0323.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:222::13) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: a5c50f36-58b2-4cac-491e-08df4d754377
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022113327099003|261022075727099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003|5023799004|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	ylglMRVTr6khfpHV1HP+Nq5y5Q3GpjY8815bNonE8FQ+ig0uINnwFvNE3eMy+4TxO1EcmaynVYSH02sKInbmbZpb05tckXNcGBXPV7yppEgYjQTt7YACn8wYX94dlKufjfORHtEeP3QTRq8BM3aJIESkcOwxs3YftQ9ezkIPychf4LYwExIWXvGymGL09s1OGe+Cr5jrcovamt0PmxdWVdTvHSD8C6kq2cxF1QeYDB/hiK60ncq5ROuwU6uB1AlruIop6XLvDYo9nKCNSl+mJoDoIMgvkzZtt7BI0Q51Xnd1tlgs//jtTyw6tmWD8QNcZLfLPyceIWIGNMNQiduYT3+50HcYriAOHoy/V/ui5v4Xkojj49f19mJ0/8ax/KuPs0SI/PoBgupb2tKGn6zlm4merni4erpYigITest7kEixZEsK2vY9A6hdKIWf/i0ozacV6/kcEaQ0OrbTH+URRGFIZFR+VDPeuKWwL4tm0O/+p/tUT6FGsOI4FlVAxM9zFZbT666P+2aYwuR4q07eXs7Z2oKu5qEJr5gbnj8LiaLzjm51L+HHa/a4hmE9z7IDRKgbqYeoWGAvPZLn4h1PITw5tSLVqr+KhL0CTs/+SimBhAgFSboIV0Hvhun8jCD3
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NkZYbDNxUjE1eTRIYmtkVS9zb3hFYWdpY1owOVRhNDBuK2hSVURXemt1Vlhu?=
 =?utf-8?B?TkJVOHVNRjJjdVNjR1lqWTlIOE9LQXJPZmFkLzk1RnhuSnIzNDlLMVpUTGlS?=
 =?utf-8?B?ZTdKMUZxVnZZTUZDVC9Fc2ZaOXF2RjljNUhJOTRIaW5UdDY1ZFJsN2JkM3do?=
 =?utf-8?B?NkdxYlBJbWJHa2E1WG55d1hWYnFhRExpM1JKcW8weHNYNE1wTnhnRnducHdw?=
 =?utf-8?B?UU82eDRXaGgwQ2dYUmhvTW05dUUyY3I2dkg0eEgyRXBxZnM0dWp3V3EzcDNG?=
 =?utf-8?B?c1F4eTVDSjJJYm1wYXBETW1WSWRBTktTUGhEUllZK25udm5MZFJ3cUVXVDhH?=
 =?utf-8?B?ekJDcnYyK3pEWXZjOHloaSthMlR1dEFsV0Z1TTBONk5udU9nN0pUZ0FjQXpi?=
 =?utf-8?B?Y3JiUFl0dU5ac1V5STIrTXpaTVQybzN0WXQzb1ZEWGdhT3dteUV2aUpKenZO?=
 =?utf-8?B?YkdiNWJjK0k4TWY1aitVSEZXSWZiM3FXZXgxMWErTENabkszR1hLcm1FK0xJ?=
 =?utf-8?B?VVh0bUo5MWZoVEhUM3d0ajV5Zks2NkRwbWl0UW1GTmloTnZ0U3lLdWhXdGRP?=
 =?utf-8?B?cVZ1Nnd1Z1EvMnZiZU1zMWh2QWRscnJCN1gyNnh1eW1JY1pBUktGUE4rYXhT?=
 =?utf-8?B?ZEFVR0FyTVZDOXllZ3RZY0U5a1JkS3RLaEdqdXU1RWpKenBFVnBMVERPT0Yv?=
 =?utf-8?B?clpaMWwzZFJzYkI1b3dJOWdya2swc3JhSWdIdzR6Y1hVdUJlTFBYdU5CV2M2?=
 =?utf-8?B?UTBBNFpXdFRpZzVCUnBzT1FMemtkMjFHaXR5TUY4MVROZDhKT2pCb3dhVWFx?=
 =?utf-8?B?eEI4SmFpTVRFWnViTHlRN1BHdDZ2aTNEUm5HM0k4RW00RXhveGRLZzA0NGdz?=
 =?utf-8?B?bWg5U2tGVFBRb2xBMmt3SWlTRDNEYmpSbFZXWk5nVCs3WVdqblpoUGowaDdE?=
 =?utf-8?B?SURvSklrU2xvT1RRbW5hMUVBRHZ6bEduSjl3TlI5aTBPSExoenFwWk94MGJz?=
 =?utf-8?B?YzU4b3B5MjFwVXFMUDExak9NWGZzcFBYbmliV1FaNm9VZW9uVCt1ZzQ0NXhD?=
 =?utf-8?B?VmFseWNGZlZDRStLNXNwbGZRYWw1K1U0WlY0UTNKS2pnWFRkcFRxRysyUU9o?=
 =?utf-8?B?K1ZWcTZvWWovYWR6MXptMnljN0FrL01xVGJVVWtlWTQ2eFNDdHhIeFhUMmFQ?=
 =?utf-8?B?OEFpWDZramJGalFWaGRmRXdqOHI3aWhJb2VONVZncUVrSy9taEV6RTdiUURN?=
 =?utf-8?B?UVhvSnpxeGxoMmVGT2tZdXA5ellkQUptK2FNNXoxWVczKzM1dWVhNlRFdHVC?=
 =?utf-8?B?c3dpcU5KNmg5MlBsOXlHeDk1NHpDMnMrKzNJbDEzYmJ2NG8xY3BwSlFQTlNm?=
 =?utf-8?B?cXVhSWsrejB0aS94c29yR29SRWU3T2hpSkdXeDlyOFBrL09RMjZSY1ZBMjRx?=
 =?utf-8?B?S2lGVElNeGFXOGY0clgvM004V1ZUMnJnRVA2MzVuTlplUDVrNWpVVm1DTlg3?=
 =?utf-8?B?amNGRFhvaFpiT1FzUWYrYi8vOVRtS2x4ZUNJWHd3N1B2QXVETGU2RkhBVnRZ?=
 =?utf-8?B?V1ZDZ0s1dTFBMGtuWGkwVlI0bzJ5dDNZVk1IMGRjbER0OGFma0w2NmErZHd1?=
 =?utf-8?B?c2lnb3Urdm5YWUc0blBZa1ZLbndaUEZMNVVkNUJXY3EvSTAxaTM3aktZTmZi?=
 =?utf-8?B?RHpKYmY3RkNNS3ZmZE5JaG5sTDFONG9sL2tCRUVlMW9nQ3g3RXBUQVBXUzEz?=
 =?utf-8?B?WmJReVZpQ3cxdmhyWDBDeDlLZFl1aWRobUVPR1ozZzRQR0hUZDQweG9JQ0pj?=
 =?utf-8?B?R0E4OW5DT1VXZXgrMEh6NG5hZVI5OUtUay9wNDJxZFBTWHZ6MTBOV08wN3ZI?=
 =?utf-8?B?UC9XSVVBSDVjcU5ZdDBaK25MYWwxSGk1M1QxL21zeTFSbGtWQmwzMnhodWpM?=
 =?utf-8?B?MW05ejk0alpDckkrUGxOdnFMK1VFQVVzeDlVUTZYak1MajNSRmVRZm96dXZG?=
 =?utf-8?B?QkQzTXp1UUgrd1ZKbjdwZmhJR1hxaFhuOTRRelhFbDU4ZWRCd2ZjVjRJMkxB?=
 =?utf-8?B?OWdlQlV3Y3B5N3gwMEJMRDBnMkRlU1BNK2JQaktoMXJFZVl0MVRGb05tb21k?=
 =?utf-8?B?ODlYSW0xWS8vM3VNYzlqQnpvQWl4a2JZVnFPUXVHenpvM0xkeHhMbTFhNUYz?=
 =?utf-8?B?RGs0RVI5MHNVSFc5eEY5ZFBVVGFicjdVSmR5Q2o0T3pMa0VkbStSV0dyUjZl?=
 =?utf-8?B?WVJtM1dXT016ZFIzTEZwaTY1VDBtU3l0ZWkzdjdSOG1NNDN5bGpSRmFVL2M3?=
 =?utf-8?B?WVViOTdIU0VVQmZWWlBLTlVWQy9YV01uUkplME1pZWRmdzZ5VnNUZFJRWk9t?=
 =?utf-8?Q?XZVBrJuYzUUqIFoUFJoABwKJLgPPDnQcmAgwe?=
X-Exchange-RoutingPolicyChecked:
	R8lYFJUnXUKUmCx/+0nqoEFzNRDlB/8gQQN6sq1MmlimOQDT2L5PtYRrExtzBjaqcX7JpsYH43oe53s6pgBkRISagvEnKevULP+cvPRAUP5u7fzpchy2SOKgPTrH+rMhh+PZ/jiUYPRia04ksWPF7rkwTZlwnvWGdUiV1hFE/GgYdStkCouFOGweuYljBNSRZ3oSrNaYSUjtkPVD8LorhYXvMrklj4bx81qgWX6EYxMaGv0jMD2LODR5IfrhuZ2ExJw7HFFB9IoMIV/XXIZ/JGhuldJwGTp3fcx1MOI8SMT23my3WUd0ORP8UPvcXUyUuxFMlIrHal2cJOgS/MJQOQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	EMOk5RbZsmSRhuaaxQ10y2axkPH5q+HLIyZNzMNxBsya5gAys/dAhngXkLQP9469Hm+6tQS/yihy8o3yhHUfAhKS74SZKA8/sM9JSIsflFZK7Lz3K3qBCH4HZe27IQ3VuwQ3cqcrRJHGIaVNqMclQRfCeTLDGUWzi7GmnWbtaALvraYtiNau0i800dXKY6iLHf2V33UUelK5Re9SstsMEOuGJjtn/Boe3U90DNC3Twn2TIcB/3d/lxQxerQ5srU/VanCxiLayworuzILDEbe/aBhqWMWW44Kh8R3m4DnSU3FnSpQ8TdlMC7YAhTEzvtf8WqQgcOHEqUVxJ4b4UxFnPD6u3wmqaELLMTnTakKL6hTr1mjz/VF8IW8nknQXvV/vmouhRLRhCmjkCaVczais8fYsWmxK7PCdzzFYbeJvZtunh0/A7QHQWB4nWAPnn47moVxtUlUrmG+s/u1Nbn5dhBZoBsa2DzCgZ1w/L5opFanwsQ7s76GZUozwcfJ2lprXagxmsNgdzOIgD3jqAXa4m9ucON87tXBGv1LakRk6BAJtqHFA+e4Px0VM8Tx+wvIvH2gKkCaEyyn+0O02qB41yFeXyMT5+rsBZ2jzh7kPfU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5c50f36-58b2-4cac-491e-08df4d754377
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 17:30:14.9899
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OtnCyw1N4ZmnljPpvd459v2XF9fVlkkeSVN70THXHzCUaRHrO9ENT69G7B0Isw9THGlTSKdJYqYPjd0hm39gJn3xEBImohTbZCgLEz7lB5g53rAwPwOagnaFqXoeh0/U
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4714
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-28_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0 mlxscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 mlxlogscore=999 phishscore=0 malwarescore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611280069
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA2OSBTYWx0ZWRfX+mfxBhUmf/Ki
 U8rhcx2XqfK4ghek1R+XmvwK8PthYNAHbqmuN6TbaP5pSzVZcrfWrRajyeRYdOFtraV8bpz9ZJu
 DCOCLzxHLs79T9SfCIUFInNaa2PvsKpjsORDzO6OEjYlB5JOfIGjBUz71FxauIw9FHVYt04YQsT
 MGrGAQSfadyTpHdF1yNFjZDQf8zxaqEoBi8HQLGYwzP2SsydN0hgP2A7BtMle1QkyO9yqjnT/TV
 n1XEAuRjMSaKhBNR9MLnx1L+CtpJoQH6PwxXKyB32xE0vOQHn0GUjRRpdqCX1TrZHnAQjPKbNE+
 gsSTxG+5ObWOTkRXFDlD9yoKKa/f9VNFn1AxDzku8i33t6/MJtO/YrZ+YxAY8bZR1Z9WZZHMEVA
 Lu0pqV4lX1cIbLzBKESjE58JghDYpmfPpFQ8f2IhsSI3YnYMhf2ByYAd12KacrSc7zVPJtugKds
 MBKkMmzyJGQLgWXIdKw==
X-Authority-Analysis: v=2.4 cv=F8/C5ahN c=1 sm=1 tr=0 ts=6b0b0fab cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=3I1J8UUJPc9JN9BFgKH3:22 a=bC-a23v3AAAA:8
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=Y2KW4bjWj_aQq9MREqwA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: ZwdwVQW2b1JNKsgsECAj04SG0lS1n9Kt
X-Proofpoint-GUID: ZwdwVQW2b1JNKsgsECAj04SG0lS1n9Kt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA2OSBTYWx0ZWRfX3ZjW3z15VF1D
 N8JQMpbWTdExL6wsZ0ewhdvmJ3HuFaI7QHHw7y8RzFNWPgYmFwpOOZ6s83G9nnAapYpW7oz8l3c
 vTZEdyGvCdfFP6iqPYKB2ezUS7h9YZfLYWTCn3nVmxycMmpQxscB

Hi Greg/Sasha,

On 25/11/26 8:01 pm, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Christian Brauner <brauner@kernel.org>
> 
> [ Upstream commit adedb6a00a1e4c77b1de9ea1f63b5008ad0c21f5 ]
> 
> Now that every overlay inode operation honors the overlay mount idmap,
> allow the merged overlay mount itself to be idmapped by setting
> FS_ALLOW_IDMAP on ovl_fs_type.  mount_setattr(MOUNT_ATTR_IDMAP) can
> then apply an idmapping to an overlay mount, exposing the merged tree
> under a different ownership view.
> 
> The composition is clean because overlayfs already normalizes every
> underlying id through the relevant layer idmap when it copies
> attributes into the overlay inode (ovl_copyattr()); the overlay inode's
> i_{u,g}id are thus "overlay-final" ids.  The overlay mount idmap
> composes on top of that pivot: it is applied to (getattr) and removed
> from (setattr, create) those ids at the overlay-inode boundary -
> permission, getattr, setattr, ACL owner checks and inode_init_owner() -
> while the underlying layers keep being accessed with the mounter's
> credentials through their own, possibly idmapped, mounts.  The mount
> idmap therefore only changes how the caller sees the overlay inode and
> never widens the mounter's access to the layers.
> 
> This is deliberately the final code patch of the series: only once
> every operation honors the mount idmap is it safe to make overlay
> mounts idmappable.
> 
> Link: https://patch.msgid.link/20260615-work-idmapped-overlayfs-v1-6-7381632aa402@kernel.org
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> Stable-dep-of: cb6c084182d4 ("ovl: release the upperdir/workdir in-use locks before the umount sync")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>   fs/overlayfs/super.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index b0cf671b4200d..6a9db5b742598 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -1491,7 +1491,7 @@ struct file_system_type ovl_fs_type = {
>   	.name			= "overlay",
>   	.init_fs_context	= ovl_init_fs_context,
>   	.parameters		= ovl_parameter_spec,
> -	.fs_flags		= FS_USERNS_MOUNT,
> +	.fs_flags		= FS_USERNS_MOUNT | FS_ALLOW_IDMAP,
>   	.kill_sb		= kill_anon_super,

I ran an AI-assisted backport review, and the finding looks correct to me.

In 6.12.120-rc2, this backport commit adds FS_ALLOW_IDMAP while 
OverlayFS inode operations still ignore the overlay mount's mapping.


In fs/overlayfs/inode.c, ovl_permission() retains:

     err = generic_permission(&nop_mnt_idmap, inode, mask);

Upstream adedb6a00a1e uses the caller mount mapping:

     err = generic_permission(idmap, inode, mask);

Previously the VFS rejected idmapped OverlayFS mounts. They now pass the
gate but can grant owner permissions to the raw rather than mapped
owner. The mounter's underlying-layer check does not replace this caller
check.

Please drop this standalone enablement from 6.12.y. Taking this 
prerequisite commit to 6.12.y 21b9aa3b8025 ("ovl: handle idmapped mounts 
in ovl_permission()") is insufficient; So lets drop this maybe ?

thanks.
Harshit

>   };
>   MODULE_ALIAS_FS("overlay");

