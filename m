Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795886842;
	b=GUDPnMdIvJ0ZP95+UGj6RVwm9BUdZCFVBBnbZK9u5xzLfPFUJ5TayuqFere7itnXqn7s
	 WoqPa6zqY43oaiy4YGxukcEcZu2laoSpPTcsWeOhYxSocDCmXKgTmCh4nw8Vh9fOYC+3F
	 lqIi4ZR0If/V7tYPUOWk1DvrHGwW0tuDDMrth0ZhLu/JOEKN/JHYCvUoycHfHNdzoppVz
	 gOvCeIZVAlWEjauVA0wjeDuKYR8j7OWKP998cNnVhDsVP5hZRCn0+13pby1N9Ay+P4E2f
	 R7KmtK2FYNKrPsehzfFP7LQBFzhqsbcUIhvd5oa9VPL7ykw+AQDmeqb0jeL3cYi02ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795886842;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis;
	bh=5CzS6Qq2dWgpn3NPqQrt98GT9KgduAFXJ7+ELZhmg74=;
	b=igD9u3D49eVMpk72N4m7tc0DtB5UULNZh82a2ZcpeMTrtCdeWZvbc9s7PLlidR1HUbpb
	 NrgbLjZLAR26pof7lIWOH8h/CdaFFac0JAmO0UaaU/lrXNXX4pd0xF+M+D8eN2vvUbSST
	 zqz0dkkuE4q8zHXvvyQXQecLC1zKgIaNIJSHsgiT9yMMyfKNo/qTu5L1/NsGUDqTTxjaB
	 eGI84dPiSqlvqwN/nCxXH8P3zvNT3T4VSiCS94uwYp/opboDk0cg9KTxILNvhCo+C451O
	 qOHirKCtSWB4WOOyNqWpfsLpTGnUVPvuvvFpJGBZ8BvvZ1hU170/HDD+I0/QDwB7T/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=FuUWNjdy;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=fAMD5Vun;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CCF606A31C
	for <patches@lists.linux.dev>; Sat, 28 Nov 2026 17:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58CCF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=FuUWNjdy;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=fAMD5Vun
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASHQAdc3927104;
	Sat, 28 Nov 2026 17:27:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=5CzS6Qq2dWgpn3NPqQrt98GT9KgduAFXJ7+ELZhmg74=; b=
	FuUWNjdy8P9W8VmDwsbaU73JZq+sXIrT9VI5M7UK6g7gTADAnzsaTNy0vQ6M4pU6
	I/LL4YQr+57jCJuyPgjFs2Md5VGZuW19Vbc/EcFOTV7EW2Pk4HMtAjw1Attuh53X
	4Ks8YNGzNvFTNzHs/UxSWICG7f67btsGCnQy4oy5lY+NA0aR7DuGw7RyHaX+OeQ9
	5u04jaq0XdrqOZB5bUWtdx0S+1e6DDSAAjJFxReKOpnc+b/uSXH7emTHHNJtNFlh
	ICX9eqGMfbWuEbdrk7bIBzdJ5PregNWYLL27WuH+34JboYuF5cVs18DZDlAlZUXE
	J86dIKiMd7ehO4FzfQx6rQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7nv8rb5x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 28 Nov 2026 17:27:06 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASBpnZ7386169;
	Sat, 28 Nov 2026 17:27:05 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013008.outbound.protection.outlook.com [40.93.201.8])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4j7xeun0w0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 28 Nov 2026 17:27:05 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZitRxjWZAdUzkl+1vEc3Ed1c25fI1y6eWirwvYCQ2WKknt7paFFHj9v/zL2IOXId6edYSwT21KkeCNyfdollH13eAGzuRrpf5PuVQiOjx8x94ItgdJLUzdD/vGhQgJt8zQAMm6aw88EEV2Z+b/tepB4Q3qkurJGHbcSOZ8QEUypTwuD7tKgCBCsAXtGJvuR1A28VJCbNY3eHpQWloqvZv88hWqmTTiOUV9cARweUCF8GdLgrK6nLsYK2e7v52gIEWh44n055yMROmygTm4MTgdbqqe/A+wAvCLH0b+4Uovo0zlhHpbIhAjpFDx14qwou4bJ1MgOFVzjwnsep2QUp8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5CzS6Qq2dWgpn3NPqQrt98GT9KgduAFXJ7+ELZhmg74=;
 b=Xvw3xSIMOY44NzdNqPNGfPNdNl3B8ZjkSMgHozdygn1Rc9paDewjc6CsbErOWsadqQs+FXB1q0fhu/9lC/LXY3Efu9dC9nmj7AXhrNhRg+UxxCviMLDCH58uyz8CJV5aZVOJ2ZW+/vnjiG8ZYLb34nEdiFofFvhw2ZlryuuzHL2wujhbewru0+IMWXDhpFMW01k/kE2PSVkj1uaww3rjp8Kdr4wFYFqoZUkidwYAYi47W6SBv4RH7g0SjhoDb1lt+xDYNszo7F0ciRt7Re0JR4c/W39+pzp50zVFYG00Uza26+FLtwR8BrGCsqeK46eedjjyPDkc8df6qMsJ0yftkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5CzS6Qq2dWgpn3NPqQrt98GT9KgduAFXJ7+ELZhmg74=;
 b=fAMD5VunSNVWjDXKRhJpz+du0rLRmep13HY+94K+/M4pvyQRVvoB13prNmKmwRqmnrxRWa/zPIU/rW2TuW2va35sS/YM3drRGOBkrQtGTRZjrCBDE3ioPMGevj3Vo6TfaizC3jjcehe3Cs+zYGjq3+uCGxBZ/qNXUcCHydMBxEQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by DM3PPF3D2127785.namprd10.prod.outlook.com (2603:10b6:f:fc00::c20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sat, 28 Nov
 2026 17:27:03 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0662.004; Sat, 28 Nov 2026
 17:27:03 +0000
Message-ID: <e13f4dbe-8041-44a0-ad2a-f6b436ca6494@oracle.com>
Date: Sat, 28 Nov 2026 22:56:55 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 230/816] net: stmmac: set XDP metadata length on the
 page_pool RX path
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
        Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Daniel Machon <daniel.machon@microchip.com>,
        Nicolai Buchwitz <nb@tipi-net.de>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Paolo Abeni <pabeni@redhat.com>
References: <20261125143849.205329330@linuxfoundation.org>
 <20261125143854.531926940@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261125143854.531926940@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR5P281CA0040.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f3::20) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|DM3PPF3D2127785:EE_
X-MS-Office365-Filtering-Correlation-Id: 80e81fb1-ff11-402f-76e6-08df4d74d0f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|5023799004|261021121427099003|261021123027099003|261009223027099003|261102130727099003|261102123227099003|261021135927099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	HxQXNhQdlhAbJ6KqaQFehqKp9kbfD7d5Ayt921+iHBlIjK7lqA0c7KjpATrguypBjUUYeHbzsrImTGZRBov5NftP2J/Uj1ohstB42zPZIDzkjH0cVK2Fg2bKV0SfEya8D1+1M/rCLrv6nGxzuzyB29C0odJdvOWu73t7DAVXOOBuNMrK4dYEAk+O6wrObh1L1t8u+Q9cjKLUikxRMFufEJh9mEyZvSCbIyVtGUldN1JV0/uk4sd60igqKUrtbBEmSDYPIk8f7Ls1evonY5SWaQoSbfIsu44zJDNKRwHb4CNhsgUsebUE5HlbZq/qV57/pNa2xrBTaJFVPE+sKWgHD+Jnw5OBxyRUUOJE2iXrMjCw2Z04m6jgkqneX8FjgoBu3YYV9hJ5HmaWE8pPMYu90b8q07p87g+79kkE0tqBcB3aNEIhUZ8kaLrmzHmTPNxUoKrQLXuo9nD0h+aIuKQgn1QIUNBt92Bunr83Ujp8iA5VNqAmxGV34bwY+GAvOGgk578GABPi2FQir7fARaZaHz31CmgI8rnhRNg53Eg9n1sD/VLSgaxjYr2GkAd5WEjUYHoi+iT0j0w0SjvzSk4dCxkAT5fA3s216hoO49LB8lrIiyn6j5shyn9bLlecdglo
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(5023799004)(261021121427099003)(261021123027099003)(261009223027099003)(261102130727099003)(261102123227099003)(261021135927099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UzNLWkxLRFpOdGhDYzJsclZYWlR2ZmM1MUFpZ0dWU2pwMG9CVUVpREI5L2lY?=
 =?utf-8?B?VzZKSGc4M2xDQjFPL0hpSmhacDdxdm5jSTNmYWVNb29LZXB1YTVnQi81bXdv?=
 =?utf-8?B?WDRWZ3hoRVpXbk1sRmV0dmZyY25PemtMWGl4WStqTUVuZDllbFU2NngzQWJk?=
 =?utf-8?B?eU56clhzeWRLREZlUklSSEh5ZU9tbVVGMldRMU91NnptQld4dnBEb1VDQlQ3?=
 =?utf-8?B?am4xcVFZc3cxR0txNWVGMDV3S1Via0NaMUpLYXl3UXZ6bFBWTFpSTk5xbTVF?=
 =?utf-8?B?L2ZUVE5ETnl5blIwM3pFei81U1lDOUxpY1Y3TkJGYkF3Zmt2alBtN2Z1bHJQ?=
 =?utf-8?B?R0RwUGpXMkNNWXBjTm9xUm5IQWxpTGxKbzA4RkFaVFB1UVIxVEFpclk5Mk9D?=
 =?utf-8?B?cUVha3VsSkRoUTd6OElFK010RmZmczhVc1JVUVhsUGRyamdzdjBYbmZVbnVi?=
 =?utf-8?B?Z3V4aDd6K3paTktjbEpjVE8wSExmemd3cnE2RWpDSGduSndHUlB1bVRIWklD?=
 =?utf-8?B?N0QwYkhMRjNMT1JCcjVDWU9oc3FuaU4ya3lHK2xwcDJqQkRhTFlJNHUrMWRV?=
 =?utf-8?B?dTRQeHJyUjJyQUwxNkRhYVE5QUdCSlAveHdLVnFpYWxCeTlRKzNTVE5rNmZj?=
 =?utf-8?B?cjhEcWlGMzBLaHROcy9BTVJZdlU0Vmg0SnlobVFVdVhUY0tnR2d6Tm53ZEdk?=
 =?utf-8?B?aDQ0cDZkNFExOG1KQWhOdm0wYkRyb2VqaWZGQjBMOHdqbUZuVXd3YWlVRTBT?=
 =?utf-8?B?RitPSTNSZzljVzNmYmVIODVRL3RJY2hGUURsdkhMZjFqOWJxTnlnY1VSU2VZ?=
 =?utf-8?B?NWdlcG9qTW9qNFFIWXFHNlpKY0FlV0hWWHJIcjdEOGFTeEtYWXdPS0tEQk5R?=
 =?utf-8?B?cVNQMHZKSGRCZ2FldVgxRzAyY1pGSk1HR3l3NEtpUjhIRFNOdEw5NFkwNS8x?=
 =?utf-8?B?bHM1TGptQk53czJGclVRcFZ3a2dBS1BMMjRKY3FDeDZwdWdsZEV0aUJZK21a?=
 =?utf-8?B?eTRHRHJtRVFYQ1p1RFBIM0g5dVhNMjR3S1YrU1I2NGVXY3Roa20xSU1mYUNK?=
 =?utf-8?B?cVRHSUg3QlNWaGhEaEc3aFhUTVZYc1Nwc0F3WFpRN3VJT0xCUDVIRDd6TUxK?=
 =?utf-8?B?RHg5dzJJMllhQ016cmE2Rm9vS2Frd3loaitmN1llY0ZsMFRuU1RCTUs5OFNB?=
 =?utf-8?B?emczUjd3ZGpwUm9sK1lNYk01Vm9nUWVSSnF3ZzVZSVJHRDF2L3ExMlk0SnVR?=
 =?utf-8?B?SkNvNFhKUldnVG1jM1BCQk5jZ3VRVlJJWTZ0Nlp3VStOTzNNVFlWUUdpV3Nv?=
 =?utf-8?B?OG1OM0NWaG83djdlQUVDUkJXRkdUQ1VBRXVBSEVUcVNhbXRENUl4ZjBzY0dZ?=
 =?utf-8?B?cWFvOHNneFR0V2x3WUJtczIxUkZzTlh6V1BUNjFYaTVNUkgxY0JEN1ZJSHlz?=
 =?utf-8?B?SWtZWndIMHNIR0FxY2UrYWhlVThNRkJLWURFK1c2djZKVFNHdFUvdk1XdW1F?=
 =?utf-8?B?S0RSMmo1VDFGZzhaYlA1dkVmTllmTE94Nk5ObnQ2dVBVbTlxdHFLMTFYWUN5?=
 =?utf-8?B?SllDaTYySDZmaUZ1bVkzWWo4MmpSUDFUcjZtZ3RlNklhR2JNNmpUMk84anFZ?=
 =?utf-8?B?VHVVZ2NFRzIvL0lhSmFoMENaUmE3UGEvaXRveHQ3bmVubWtodXg2Q3ZQQnFn?=
 =?utf-8?B?R0Z2enRwU2g2VVJrbFkrSHdSR05uNGNnMkdKaHJZcE1tNHlYaFArSnY5RDg3?=
 =?utf-8?B?bnd5dFN6bnRHM1JLcjdFcTdvNHJuQXdQWTRTM056V2gvMXN2UjRNQ0hSaHZD?=
 =?utf-8?B?YkxISWxjS1JDcGpvaHlPbFJldE5ya3o4WnErTjVJbFg0UjJWd0cvTWlmWnUv?=
 =?utf-8?B?WVIxcVQ5S0pWWnY0MEI4TGx0S1d5M01RdXovQVZMZXRiV1dKVEMxSHJva3c0?=
 =?utf-8?B?OUZDK0NnaWRlUHJmbUhzS2pFdW1ybWU4Zmt0NjNLQzZ1VWpFK3plZ2lJYVg1?=
 =?utf-8?B?UWtLd2tlN01Wd3hqaE84K1V2YnM4N2RjTXZWSGpZdkt2am5USGRoRmRuc1BW?=
 =?utf-8?B?cEZpNWdGaFE5bDJnNmJ2UHhWeDNGYWs0eEMxcUJsZkoyWERwVlkxcWdVZkVj?=
 =?utf-8?B?WnIyalhEa3Jkd2NBd2dQTmRvVjZpRkZRTGE3amo2QkJCVTdHZi96Vzg5NW4z?=
 =?utf-8?B?Zys0WjNIeHZPQTIyVXlXRnUvc21OVkZSTkU2bjBnVXk0aWdBSmJrUEtKamx2?=
 =?utf-8?B?aHJWL3U2T09IcmRUblAvbjBZTE0xYUMvZTJvNTJ3OFFBYisrNTlJMzNqTWVo?=
 =?utf-8?B?SmYrUW9KN3pvVklWUGt5Nkh2YStxTGV0OUlWdG1qc1JrdUloWkY3YmtQbWF1?=
 =?utf-8?Q?Gh4hndNMI1nC7i6uFiTC/U2k0vjnh0/bgd+ZS?=
X-Exchange-RoutingPolicyChecked:
	KTgIo7C9fYAIKcnwUYRHbK+W/F0W58xU8NQ/bjSa3F03YWLydEiaVwYQWYB7tDIK/HxXAvrOXxjecdWUX0WCgUhXC2ZAOLyecb3C/jWqi/7cVTxI4Gxw2TMxnV2IFHjulAt1t9WuvnZk+94v422zx2bpUuzWJP3MsaYFniik69EpDu3dQqurUmPZ07OROlNEDSFcb48EBH2EbANKHHGvRorcFoct/0kAn/KH4N9Rr8z8IX5x8SKhu6MJv8QYgroUE7jBYBVK7+gO/8EZNX+Xn7IZB1brr2MqOcx4X0kpuVVh87Lr9u9DEcENxndiiRMVNfUefCfcDk9dwdJidmrs6Q==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	pyoERUkQjcn86w2TRf3lZ4HJAOJzzH6y+1mhIsuQaI25j0p8R60yVVHldx9aUIPmh7sPvDAL9cCo4rFR/ndh5FEYNncMvOcNCV7Wn+hKwyqiEnj8YZwqk7X4TOf9RpJ4mnRWyz+IYR79K1Xl/2I0Lnlw4Mwd9O8Z1XHWt4me4ryDr/KpvQbusy4aeYocAtX3+ExTAldUgkprnJoxIwR3hCVRFhZhN2NWQCS04Tbte5aDjYiacXP2emcVy2uEulwtdFpckefj+nNatoSLFhe0xI+InCdS6ubruS+qgxzWULfPZGrqH93tfCjVpfE1mRSkSuzzs14J2rDjIFpuhVPlCO2g2Ui3ItmnQ74iyyZRIrUuLWi8I6yqTR4Ha24g9T8pxHfuiYxYuyRDfUJRMN8VvNw1Rj2S//1nR3SfBTk6jFpc7X1a0IJI6poWG/h0qbsHX7LgodplUpe4cTQR2nFsuBB7qJFGO0MlY7kuoxOKBRkAbAVarYc0nmV/bkkPPoPz5dleqNcDdEJvCj22tvPF9KtEIvOVA12x85BkAEvdsvpudNFcTDkgxbg/YzVYdw0XQOLxRIir8qqxpywYf8EnDT/6jFMDZmdPRVCusWuD/8E=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 80e81fb1-ff11-402f-76e6-08df4d74d0f7
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 17:27:03.0068
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: goL11Z5OhZmYTo1BblK1azKD9xp4CBmo2yBBxaAz5gw4rf0aFB+P32kNwXL+McW25i6OoFE5qlNh/s8QZILS1a4VRwADkhQIhMmOh1lMsRvjIFg/jws3HoCfxs7JAah4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF3D2127785
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-28_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 mlxlogscore=999 bulkscore=0 mlxscore=0 spamscore=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611280069
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA2OSBTYWx0ZWRfX/nVQxR0NW+jT
 x+LRWmVv1aAvTZ9cX+m8ofrdi8wwACKEzE0svih2vq+vvfWMwYD0+W9UtP5hBZT83qai5PzIf+l
 shRhuPjJS6DyflDrS1JCieF7ue/11A6B70V8TGN7ALrn+vw0GGVI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA2OSBTYWx0ZWRfXww/mnO4UchWM
 +UyApUotzFZAKIawHgsgcpXojeIE9scVmlLQUsno4UJHBG5l7yeKXIA13C1aAJGkGG4908hARdR
 Ekr0HHQ6nZJHaswhSptwtIhUEbCSLa+oY+SkHXQj8QWUoxN6hOm01Ee8D+N57KNzK2tkCUhdenh
 IqUtKuhqggtbEn5Cj7cL9lO6Nn6cgWr9L86V+fWWg8im+uU73dkG/WaR++siLsTWa7S0e6maZef
 kQDPw5CNtgA0kNLSUDZYfzVWrxi1T1+Cvvnt6YO/k+EyF9RJxYzVEXJioljTje51RLPb8JDOqdm
 Sem6LFqJFXm5vBhBDH5dcMjiyHT2St8dnqf/a3k4PljC99DzakSzgeIS6cIC2V0iZIlermAUrf9
 GKZ940UfT5QLgX1KsrGeMQnDlaVZFNCCFkYJEhBnJhvWcM1gFoOgj+a1pn8TCeWSBBKR9enAahH
 7P9bTy54kXOn8FM3qPy0nRjcVemzyixVuNi5mqZM=
X-Proofpoint-GUID: yuQW63q9dyd1ptIF2AOBFYB7tOeXvIYo
X-Proofpoint-ORIG-GUID: yuQW63q9dyd1ptIF2AOBFYB7tOeXvIYo
X-Authority-Analysis: v=2.4 cv=eo9KXYpX c=1 sm=1 tr=0 ts=6b0b0eea b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x0eKOSpe3m1H3M0S9YoZ:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=XYAwZIGsAAAA:8 a=P-IC7800AAAA:8 a=20KFwNOVAAAA:8
 a=VwQbUJbxAAAA:8 a=T0ZzNoxMR5Bt-pJNeJwA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=E8ToXWR_bxluHZ7gmE-Z:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13532

Hi Greg/Sasha,

On 25/11/26 7:59 pm, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> 
> [ Upstream commit 6d9b7c85af57305ec2bd5907124478867edcc60b ]
> 
> stmmac_rx() initializes the XDP buffer with the metadata area valid, so
> an XDP program can reserve metadata with bpf_xdp_adjust_meta() and write
> it in [xdp->data_meta, xdp->data), for example to export the RX hardware
> timestamp obtained from the metadata kfunc. When such a frame is passed
> to the stack, the skb is built in place around the same page with
> napi_build_skb(), but skb_metadata_set() is never called.
> 
> napi_build_skb() clears skb_shared_info up to dataref, which includes
> meta_len, so skb_metadata_len() stays zero. The stack and TC BPF then see
> an empty metadata range even though the bytes are present in the skb
> headroom. The AF_XDP zero-copy path already records the length in
> stmmac_construct_skb_zc().
> 
> Record the metadata length after reserving the headroom and adding the
> frame data. No copy is needed because the skb is built over the buffer the
> XDP program wrote to. With the length recorded, the software VLAN
> stripping path can move the metadata together with the MAC header, as it
> already does for zero-copy frames.
> 
> Fixes: e3f9c3e34840 ("net: stmmac: add Rx HWTS metadata to XDP receive pkt")
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
> Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Link: https://patch.msgid.link/20261102-stmmac_meatada_pp_path-v1-1-d93cc4f9a864@oss.qualcomm.com
> Signed-off-by: Paolo Abeni <pabeni@redhat.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>   drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 10 +++++++---
>   1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 818722d5dbcba..16eec53ee9222 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -5700,7 +5700,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
>   		}
>   
>   		if (!skb) {
> -			unsigned int head_pad_len;
> +			unsigned int metasize;
>   
>   			/* XDP program may expand or reduce tail */
>   			buf1_len = ctx.xdp.data_end - ctx.xdp.data;
> @@ -5716,10 +5716,14 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
>   			}
>   
>   			/* XDP program may adjust header */
> -			head_pad_len = ctx.xdp.data - ctx.xdp.data_hard_start;
> -			skb_reserve(skb, head_pad_len);
> +			skb_reserve(skb,
> +				    ctx.xdp.data - ctx.xdp.data_hard_start);
>   			skb_put(skb, buf1_len);
>   			skb_mark_for_recycle(skb);
> +
> +			metasize = ctx.xdp.data - ctx.xdp.data_meta;
> +			if (metasize)
> +				skb_metadata_set(skb, metasize);
>   			buf->page = NULL;

I ran an AI-assisted backport review, and the finding looks correct to me.


The backport sets skb metadata length before stmmac_rx_vlan(). In
drivers/net/ethernet/stmicro/stmmac/stmmac_main.c, that helper still
does:

     memmove(skb->data + VLAN_HLEN, veth, ETH_ALEN * 2);
     skb_pull(skb, VLAN_HLEN);

Upstream 6d9b7c85af57 moves the metadata with the MAC addresses (omitted
lines marked):

     u8 meta_len = skb_metadata_len(skb);
     /* ... */
     memmove(skb->data - meta_len + VLAN_HLEN,
         skb->data - meta_len, meta_len + ETH_ALEN * 2);
     skb_pull(skb, VLAN_HLEN);

With four metadata bytes and software VLAN stripping, a later TC
consumer sees destination-MAC bytes as metadata.

This needs a prerequisite of commit 68bdbffcae08 ("net: stmmac: fix VLAN 
tag stripping on short and non-linear RX frames") before this change.

Should we drop this for now ?

thanks,
Harshit

>   		} else if (buf1_len) {
>   			dma_sync_single_for_cpu(priv->device, buf->addr,

