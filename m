Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534882;
	b=04DwJp9mz29QA0UeqMQdZIXQlVnugDD/GVWNWzOcO1PM9f+K1pFooqGas4B6uad/9+Yy
	 T71ymPpTIw1dSnyUh+oGDmVMrg979OrGQGAuzLNixHGzLsszu7nEvzvT+Rx95g3JFcF6P
	 wQvIN1IiXNCRSOvj7fjkUGdvbxbHY0sxFlazonczhWsNXt1VOYviwV64jzRNycUpN0jVC
	 rXumlY3DVowp8nRJOmNC0TlaT+LxbD9xsoyg50OXscHR74Gf7btnnTndXgh5v0biuFE0p
	 SlI/TN+PVCoUvZDkScR3B9cxfvnL4F0w+ZQkAzWhU2r7wysdIdDWxVoUALHMywCfeSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534882;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID;
	bh=Tc78rBOLAz22vzq8XFbzuYWXe9nYn9IzDbbH33ns0UM=;
	b=Rso05MDrPuWMNERm16qWZgeXxDL5rSWW34lB88do/K0dTJh2lrtD0p2Ym2J76dBOq+Sz
	 OGLveCcqdrQ/Hfyq0xmEy61vWe7tK4UP+fZi2IHaoi2Stwl8cRxLDfXju0rgVLBcPxv4f
	 lLUVeQELdBKp2pZX+Kl90xkA2pKk5MvAYKRF2chJLZ85fWiuXv0V65aOmrSYcntHnjwKm
	 MWfz+uq4rXhzdiiiIUMbVXjaXul8lJT4NClNUaTFbIcOxoWzjGklM9hurGJG23Pwpwzul
	 8iAbx+NAsaoxupJo+JM+9O7tfn/GxSFLNs8BIMxDXcY870sT7NcVZ7K8+zkQ8xkkFMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=oOiRobdV;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=it1Y2c1D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D12606A688
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 19:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D12606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=oOiRobdV;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=it1Y2c1D
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHCWsND3623019;
	Thu, 17 Dec 2026 19:14:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=Tc78rBOLAz22vzq8XFbzuYWXe9nYn9IzDbbH33ns0UM=; b=
	oOiRobdVNynRGx5qypvAO2WuXdbSYM5IV4cuvLJMpnR1lUQtOGxY+hAOvLSlBlRJ
	snfsgRL+N74KzTCvk+WbNoVpq3VPepI1yYBJkU9POe14r21TSF2ydJs49Dq+N3L9
	HdheF/cOSFSDbhXBOa58Sby3N2N3YmGAYMa6/KE1b+V6jP8N8kZgQusfTWxxWNTk
	XM6a6T5yjlwEB6JAUsJLvjCurRzZ2U6+7PEjECGoFcBmhXDoo+BI8wuaRwDcMu1q
	96N7WwiEdjXYc3/hiUadN3G424M+OBoJ2xeoxgEaLY3LaEuahvPX8Z2ZnGjacwEM
	ytLgu2nLz4cl++FxHDJvhA==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgypu8svq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 19:14:32 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHIqRhq3059817;
	Thu, 17 Dec 2026 19:14:32 GMT
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011031.outbound.protection.outlook.com [40.93.194.31])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jmnd5gqqp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 19:14:32 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gDQhKdJclGRee+cxhc7H/IujGqMX1659oO0jR95i1hSlOhEvrCRHAxrI0ZlBCCWbd6Ru2Hl9g5TN29GCLCsmi6ku0HwakPwUlqj3xBuHcvHSp8ixNkpF2X4Qwwfzo6AwhFHVLDBypLpmzbdI24xszv2BnXRi6R4TEGWMfYBVX83RYiOmd3fLLqaQXrR3GyaVd/HofKgzpP7PzSNdIdVagNkTAI/UBF864YV4M7W/XitPCPeSHNcifr/jGBMBD5L3D8S6TWNgbZF6hA+62nSp4o2ouY9kqyUAdtIkKayn2t5X8iWWKjRltBs3wItEU5ANYFJoUSttyUBzUQ/QiR/bqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tc78rBOLAz22vzq8XFbzuYWXe9nYn9IzDbbH33ns0UM=;
 b=hYYPBMBvxR9OmU5Hejryi97PpUsi7il7s11J/+yVQyH8dGef3DdU1PkLFXugPhLMwtIXmCz8223Any9SnKusyqePKKSRPksrderoKbgU9AYlnw+rzavc7qfRDFWvBlD7rO3AZUFoJKH5f6cU+mf+3P2aBVwALLqkxKOpaZ0GgGuoXw3ZeivuztbZg3vi6OWItxcchGxKh6j475cYoTI1jGDeMQTGPAlk3hQgj84kFiKb81k9JS+2K5JgqvNMQbI2Qea5xK2PHJN6AiRT/MTOShW/E+BShkIntJoRzW4mWlIojF35PHPv7YlQRmZ+q3uUQLX5LL/0kbg+nisOGpyjWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tc78rBOLAz22vzq8XFbzuYWXe9nYn9IzDbbH33ns0UM=;
 b=it1Y2c1DOVOGNXEPQjSGX0KUN6eCIhb46G8Od2CxbNgr5nVUlHoPMu86Kp80B3OwszuE4HyM8mlVfOD1ngEiKRoy8BzQ7uCV+eMxQh/HN3vW1mpN7EWXNZkjQZe1uSRIY4wlbIv3kGwXqiIr0cXQkMdKm8PRzf8w6/yvJ7PECvQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by MW4PR10MB6346.namprd10.prod.outlook.com (2603:10b6:303:1ec::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 19:14:25 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 19:14:24 +0000
Message-ID: <84e0b8d1-fd1e-4eef-89fb-2a839dcad95d@oracle.com>
Date: Fri, 18 Dec 2026 00:44:18 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 286/747] net/mlx5e: rep, Fix races between devcom
 PAIR event and uplink close
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
        Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, Shay Drory <shayd@nvidia.com>,
        Moshe Shemesh <moshe@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
        Paolo Abeni <pabeni@redhat.com>
References: <20261216145305.510565757@linuxfoundation.org>
 <20261216145313.645920707@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261216145313.645920707@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN2PR01CA0180.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:26::35) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|MW4PR10MB6346:EE_
X-MS-Office365-Filtering-Correlation-Id: 1efb01f6-1d40-4af8-9342-08df5c71f665
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|56012099006|5023799004|4143699003|6133799003|22082099003|18002099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	inzJsedL2gm2IZrQSyA9HRWyS/x4a19q9S6Sm2ubCTtCZkKZFO17ldXUS9jF0khT6bGMNXoK+BfwC8Uy4tisJYl/3ks1NLTZV6lMuQ0jzobISQuSK+Q16cquTVnltE1pPpj5b1BuMgVuYFz8Zfu0AZ1rafEuZOGgaKf3+hD50SHhCCHyqi6D9idWLvp4AHAPkEb3ZFX9Dy76Tv7kWi2BtOuqJNDU9FHszLqonX88iQaq1YLz+945lRN5ecF5M4i1XwKR5Rxtue6ZIL4IJ705VtDizrJ/HIc2XWoIefV4uahwO5MeFxI8Xe0zwkf0BKvu2/DLCmu2iDnn6m9ukEIul1+5q0lG4ZhjrTjvnG+VqoVUF+cL3BmieCdi0k4PDjy322lfl8wztsi929doSVhr/YzjlidDtuktIEqulerjAHG9Ts4qM6U/7cBfwaVvWnlMUbktFTyZn3x02IliyavjqOyqXOOxCt7cpxitbSOchwWVjj5BI0NnPDKJHt9/N0klnUZ0oVqMnYsTSObm6+hKvDm7h1tg1IbzMfI8VeD/usgOTiU83XDyBg4hzwe9cck+h5nBvWYICAyUxhiKGOw4uArlfC7bJZOzB1hYiUa3hyTdXCHsIZqalChjZR7ZKqJDT7Wch00VwgrGgIrJ/PYiILaN4xaslohLIjfTy5PDqTc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(56012099006)(5023799004)(4143699003)(6133799003)(22082099003)(18002099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VTZDYmRuMURGWi96TzBQQ2JNY1pVRmNhcmpvNitxT2JCZjF0UDdMQjNWa0ZS?=
 =?utf-8?B?MEFmWUpkemNFVHNBL3M5RlRkM1lHZzU2ay9nRS9DZTJveUE3cjBoUUY5TjBv?=
 =?utf-8?B?VjdKdklHRHR5NlYvTEV1U0Iwdk9Pc0ZQZy9aSjR4Y1ZHTURKai9IQ3VSWUJ0?=
 =?utf-8?B?bXA3ekdkVnhJcDc1eitScUwrbm9ZUm56SWdFODI0YTRjUS9FZUJxa3ptQm0r?=
 =?utf-8?B?UXhXSXRaZmdvQ3E0MEtYcG9hK29yQnJiOEIrcHhzUk9oT1BhbWFaOStuWGli?=
 =?utf-8?B?WS9tcWJrRlVXUEhtRWxVd2dDZXp6WjQ0elhkNG1RQUFsQytIVUxzbTRiL3Mz?=
 =?utf-8?B?dm9oK0V5c2lGUTh1NDRmQ2JnYlRoTDByL0d0VmhzTnpoVStYUnlRZ0pySHB3?=
 =?utf-8?B?L0I2MFFsWkVRMnlYSVQ5KzJEd0ZVdFZLODZzczZNRnExeWJpdkc5VlpQVDFN?=
 =?utf-8?B?Wlo5cFYyMGxVemZ3OGhXckpYem4yRTREeCtFbk1zRyt6Z2FYMWlMUWJ1d1ZY?=
 =?utf-8?B?anFVelpERVBUUUZlL2REZnlUZVpLMHg0YnkzS3FJYk1xSmV4bllBdzFFN1hO?=
 =?utf-8?B?MjRxN0dxcFVLaGtlQkR4N0NLZzJzNWw3YzRjVUE5eDZZbEJudFljUDVEbTRq?=
 =?utf-8?B?TTduMWxUUWczMzZNc01OZXhxT1ZlTFk3WkcrSDFnS0pBd3JCY1llRjN2eVo2?=
 =?utf-8?B?bXgrVFdWVGJSUG5GWmxIWUthYm04RGJJeEVnZnFxeU83TzNoQTFTaFV3UURP?=
 =?utf-8?B?Tk0xRTM0dXZUaXAreWxzUmxTOVlRdXhOb3QvWC9CZWozcXlPcUEvNDQ5d2Fa?=
 =?utf-8?B?QXlMdUhqSUFCb3d5TEM0UHhQZkJrWnhwV01zbkhuZmJSYjNOQmJFNDFjZThv?=
 =?utf-8?B?d0traThOajY0ZVU3NjllOElBTU1ZQlpJS2FVTXQxbVpQaWtQMHVxN0xGdzdn?=
 =?utf-8?B?YmVwK2txOHVXZEV6dmZIeGlPN2lkazBXNjJudzRSaGRDbml4dytsYkZ0ZUp3?=
 =?utf-8?B?aTZ0UlhBRVVzNG5FR21TMmZkODcxTW83YUFHcUR6TXMzeGxWZE41WGRydzZM?=
 =?utf-8?B?ekdvR21iM3BHZm5aYnlXU05DNzdYam14eFR5VzQwdDF3akZkQXpVa0ZSd3Fq?=
 =?utf-8?B?OUZ3dmN3elRON0NuTUhtU0R3SWU3YUVwbXJtNkh5K1o1WnBidjlkaDhHVi9N?=
 =?utf-8?B?Ti9uZ3UxODNhelNMTEY5UEkxRWRVY1hsNVNpc3NXdHhERkxBaHdMSVhZMFhQ?=
 =?utf-8?B?eWVKQzlPaE1panNmeit4R2hCaGdqN24zZ052S1ZGY1Rmdmd0UnBaZXF2NHhu?=
 =?utf-8?B?bk9KdGMwSUhFVGRmZFQ3M21UZ004TzZSSmd0UFZSWnhQWmx3SXhwV3UwdVdJ?=
 =?utf-8?B?Qm1PdUduMWx6YkNGYWZWTU1uYW56NW5weVhRT0xpVHlpaXc0Z1Y1VEpNd09x?=
 =?utf-8?B?djJWaklCU2FqVzBPd3YwN1pMYzkyYTRwN2dSRDFxTGh4dU1EL05ob3NPVHhq?=
 =?utf-8?B?eGtFZi94UGNWSngybXB3WmdiRk9wU243ajQ4TCtEZmFISmNody9SUW5hMEh0?=
 =?utf-8?B?Qi9vamVUL2ltZ3NpRUlGblBjUVhYNExFUXBHQ0k5NkZqU3Zwck9KQ2xEK3BI?=
 =?utf-8?B?WEtPVXZSY3lNdmRVdFBaSXUwWjFCbDRiYnJ0Y2tpdDNvRFFnTnFuNFRkUllo?=
 =?utf-8?B?ZVpqZ0pDdzUrUVp2c2hHRkM3NEhvUDQzQmFIMUo0VHdicGdiVzl5MXNaWlU4?=
 =?utf-8?B?VHlaTkdYbk5Jd2g4a2VSMnpUNFJKT3cyalhvSVhhdEdzdUNhVGpUcVd6SEZ5?=
 =?utf-8?B?NXZjZ0o3UnVIOFgvU29lNmtnckh3SzVzZHI3bEgzb3YzTzRYQndyeFNNUFRZ?=
 =?utf-8?B?Y00xcGZydWxnaVZGYkh3ZHVpOGl3dkp0TUkvRXRhV2RUYi95MnNhaEdabTU0?=
 =?utf-8?B?M0JFZlJnYzVPVTYxcDRHZ3NJSUpncFErb3BxQ0VnTDFLQTN6L1REeHdjMlZK?=
 =?utf-8?B?ZjBuUTJXc3JVUHNuZ2JWU2RhU1kvZ1RMMFpkN2JiUWo0R0kzalVYWkV0YWZx?=
 =?utf-8?B?c3poUVAxYjEwa3NhQTJBVDNncFlxcjFXVWxvL0JSMFd1OFNnRk1keVRlWEd5?=
 =?utf-8?B?bHlLNUt0UjRNWGJpOWQvbTJEQzAxejdSb0JDcUhyZjgvMjZMdC9FQVR5dUh4?=
 =?utf-8?B?NTNzNzFBWS84eFBOMytTY3RPUW5md3ZVVmZtb0t5SFZEbnFVYlhUL01MOWVT?=
 =?utf-8?B?MTMyYTVsNk5tSlVXSGhRVVhSU0Q5cnozVG9wYVMyeXFyOWJwczhCQUQxM3ZY?=
 =?utf-8?B?OHVhRTZabVBqZEtyT2NYMjhSMElMalZ2NEUxSUljblA0R0U0Z3BubUR0VlJI?=
 =?utf-8?Q?jJAuKQY8LU3U82XafhofroR/n+cVSgFnFtqWv?=
X-Exchange-RoutingPolicyChecked:
	NMD9lQW1fR/1E1gVPy9cqlkc0TX0Gf5K+aV4LYyeNhp8sbwJ0v8FGk+scQ5WZrB5kdgAuo/8HYYS8+UujCxa3P9yjslrZDYF3QIY7uCNtKPs7DmQPHo21DrgvMnk6Y0USaZocv9vQDFtdmvWU9eCpxecrvZuSaN2QGRPMEchy7p+OZuhqfJLPTdwMt9ncYsbSV74YCmcSPUoK8PQhMg/fKvDbITmuygWX8HpaAoGMe4+WRXc0SkFDJ31Jd8iG6nwMmLOR5/kN3fV+RWQR/pz4qdNGKMWIs1ekNN0RN+rGE/DHy/D1qLOG7lnakNml5VfVzCm+3TjcgL1GlKO+ZedYw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	3OFTeJzGRO4eDAxVsgXJeTqfAyqJFOGduEEdmV3vdiUJusK0N8NL5KSK/Mb9DEv4KU1go59LfBqaskzXw5QFWJjQU//7bztgeZcKcxHuSsX+rffgsTH/iPZzlFWbOmXvpZC8BCDb1zMGDp22jJldWezA3+K91dCxFKOeAvez2vPvwcZMhsEVRYKX6+2kNLVkMfUdLPPJfF0FuPrF2KQw+zdCHjrPFyevEp0rZHbXtjfQXdpiNmBQ1VGZW9YcG8R55c7X37ZIRWA1FFOoGNGrtn1ZhiS2F+dyaZ1LtlFhd9iOR7X6rsGRAcotSptyglYLFGian+lK9JGD3E5pYW6AI4gIfyPO8+iv3dnWI87q2mjoZfFI6fNzTAcOb2rx+8ZRxS9gkAafFdlXVvfuDCk4afx5S2NLVC4q+bjYSi6RbzelB7mTF/RyXTRdF5gHmZLZ+S+C6W8uGJ+MtO7zNlC0GmFDHvw34XWdkArYVAhSGlfQqHa4mKBbsFhbSwbWA1cAQbDMdVfYdMctmmXpq4xaR+zNPDb+x+heq369DfY8iM86jJNQgPSpM84TEr3gYnfBmyXB2yG0pj92842vxlqw3Zlst5F17XL5u5W9yNH/hq0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1efb01f6-1d40-4af8-9342-08df5c71f665
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:14:24.8618
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PbRNZr25q14KWACN0wwSPUGyp3YwK8CZiH6tXQobvNmQMkyo8wi5xSWWmMFpqSjvC06GHTmgNSMkApSfB8uL3v3fBlavu2nXnatQvY/uy3DtOPP98ExkolpcwlM+1mH7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB6346
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 mlxscore=0
 malwarescore=0 mlxlogscore=999 adultscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170076
X-Proofpoint-ORIG-GUID: DFRnOfghVLxNyeMMEYYXtK3S-1kmLfp-
X-Authority-Analysis: v=2.4 cv=I5fw19gg c=1 sm=1 tr=0 ts=6b243498 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x0eKOSpe3m1H3M0S9YoZ:22 a=Ikd4Dj_1AAAA:8
 a=AnKqt95JJMnv3z33N-0A:9 a=QEXdDO2ut3YA:10 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NiBTYWx0ZWRfX9xCkmQuj66eN
 b3S2cckME5KJmNl0qSAb293lAavVPsWR6iZ5btqgFH7Z60/C4qIArdIV+maN59rI4A00C9Vg6VS
 OU0/p8d1cXx2bxRR2gU2X3RYZaBapaBzL8eKCswRDrFzmpw8km2K6wh+vRZs8cGf02Qwb/YEncK
 s4njmMK5ze33IvmCSKYrE+CG46B4YcGXUUFL3Jk89MYqqTR1OJU5NDBfDpTtnpAbdkzCUHfX9qX
 3eiCQQJmggKaPhZGmInyqN9CngN30h50vyCZzi9x8rZsRVGZvzaen1OpFamy0kVsMuijW6O+GFQ
 FyIpQu5lNdQHPumu0gYTIL6vHHmtnBvEvdF6yCJqG6NmP8D+sbH/JEPKOcvxCvlO67EsNfaBIWH
 ycCb4NChSxTaBg6QcCM3W5lQF0I0DNHcCSDgd10vehyQUnV+9bOjmAUIUrRpmancmCq7/oXoDil
 1lS+Lgg2qc0o/sqRarg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NiBTYWx0ZWRfX6t9awSXKH4EY
 vj7KPIxIImyWgR0XJ4gj7FGs2EQuN9yWgcOZqF496MhSQqB+7OAhQk/AzneV+zrLeD/KR3VHorq
 VYnDQWJXucmollHK4XJvdk0LG0luKT0E9YMSw32l77XBC6L25NH0
X-Proofpoint-GUID: DFRnOfghVLxNyeMMEYYXtK3S-1kmLfp-

Hi Greg/Sasha,

On 16/12/26 8:15 pm, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Shay Drory <shayd@nvidia.com>
> 
> [ Upstream commit 5e9b2ad9b8384cd3c417cd5e2c3bc7eee4a72791 ]
> 
> mlx5e_sqs2vport_stop() frees each rep_sq and its per-peer send-to-vport
> rules (rep_sq->sq_peer) while holding only the uplink's priv->state_lock
> (it runs from the ndo_stop -> mlx5e_deactivate_priv_channels ->
> mlx5e_rep_deactivate_channels path).
> 
...
>   
>   static int
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c b/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c
> index cd8ce2abcf189..fd8e6748caa3b 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c
> @@ -412,6 +412,20 @@ void mlx5_devcom_comp_unlock(struct mlx5_devcom_comp_dev *devcom)
>   	up_write(&devcom->comp->sem);
>   }
>   
> +void mlx5_devcom_comp_read_lock(struct mlx5_devcom_comp_dev *devcom)
> +{
> +	if (!devcom)
> +		return;
> +	down_read(&devcom->comp->sem);

I ran an AI-assisted review and the finding looks correct to me.

The 6.12 backport of upstream 5e9b2ad9b838 ("net/mlx5e: rep, Fix races
between devcom PAIR event and uplink close") adds calls to locking
helpers without adapting to the destination's error-pointer contract.

In lib/devcom.c:devcom_alloc_comp_dev(), upstream 5e9b2ad9b838 uses:

     devcom = kzalloc_obj(*devcom);
     if (!devcom)
         return NULL;

But 6.12, including the completed queue, retains:

     devcom = kzalloc(sizeof(*devcom), GFP_KERNEL);
     if (!devcom)
         return ERR_PTR(-ENOMEM);

Both trees use this body in mlx5_devcom_comp_read_lock():

     if (!devcom)
         return;
     down_read(&devcom->comp->sem);

The e-switch initializer retains the registration error and returns
void, allowing initialization to succeed. Representor activation now
calls this helper before the error-safe readiness check, so an
allocation failure can lead to an invalid-pointer dereference and kernel
OOPS.

Upstream already has 8f82f89550da ("net/mlx5: Refactor devcom to return
NULL on failure"); 6.12 lacks that failure contract. Both new helpers
assume it.

Let us probably backport this missing prerequisite or drop this for now ?

thanks,
Harshit

> +}
> +
> +void mlx5_devcom_comp_read_unlock(struct mlx5_devcom_comp_dev *devcom)
> +{
> +	if (!devcom)
> +		return;
> +	up_read(&devcom->comp->sem);
> +}
> +
>   int mlx5_devcom_comp_trylock(struct mlx5_devcom_comp_dev *devcom)
>   {
>   	if (IS_ERR_OR_NULL(devcom))
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.h b/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.h
> index d58032dd0df74..65ed3bdf2203c 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.h
> @@ -57,6 +57,8 @@ void *mlx5_devcom_get_next_peer_data_rcu(struct mlx5_devcom_comp_dev *devcom,
>   
>   void mlx5_devcom_comp_lock(struct mlx5_devcom_comp_dev *devcom);
>   void mlx5_devcom_comp_unlock(struct mlx5_devcom_comp_dev *devcom);
> +void mlx5_devcom_comp_read_lock(struct mlx5_devcom_comp_dev *devcom);
> +void mlx5_devcom_comp_read_unlock(struct mlx5_devcom_comp_dev *devcom);
>   int mlx5_devcom_comp_trylock(struct mlx5_devcom_comp_dev *devcom);
>   
>   #endif /* __LIB_MLX5_DEVCOM_H__ */

