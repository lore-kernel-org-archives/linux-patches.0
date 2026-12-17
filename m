Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797532748;
	b=ms8P06w98g9qKY9AUSiKzjg6jFVlVpKoUdC8QMUTWZpG86kiO6PVlV047Qo32tUWa5x3
	 dvrSky3u4DmiVbVYUU9beyxVrNwfe5JeWYK3ffviXR2lwDcwXh7ZDdevKDWCOlpsRjGa8
	 /132sS+TPGdmUmvSM3o8p60Rcekp3tvsC17aM/nokOEu5yLfbn+sXsY/KH7x3QZVIXc7u
	 50EqnmPLJWgb7wQBKFrelgK175g3xULuhgCB5oh7iCaQOQdYIrVaKYYouttX7+nkcgw1F
	 1GWPY6dbLoJZyyswWvMijzOH2KJUY6kQkBHiKgCL1lhm/ZR5KjPtmO8VM1ygcciOeOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532748;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis;
	bh=1q3hxFD1Je9V8IIceYk2VVlsGJ7fDsrMjVkauSU+qjM=;
	b=OI9LoynjieJx8cqDHFrtrt2vC2kwo0ZB2xk/KO8Y/9Iqgu/7PCNayQYKQurJYl8+navC
	 AhXfwTpOUEWmohgOpOXLGiUap5X+Wde9bKwfHV1S3xFOhx6J84SaaUNcE1rzLkl+Bpx1k
	 dfb6Hw6dxnW8FG8luP5ECpgt2a53TR0lsX9TVNAi4TMQw5euqTgdpU9iKFU8KdQfHeABp
	 11GoPxoMI9sgcSRxWnB8wXGuQelCblkvYSTBg224MSPaxQ7x2h0QwnWJf2IEn9l+Z5cF+
	 dBZv8oIswK++dw1QTC14JOolQzZMtKcOpPOYSwCj0PrnsHM0PhnJ/5xJoHKpPkj1SLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=iH4Vcgyr;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=dNMTQ01T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B596F606A31D;
	Thu, 17 Dec 2026 18:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B596F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=iH4Vcgyr;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=dNMTQ01T
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHCWhGK1072736;
	Thu, 17 Dec 2026 18:39:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=1q3hxFD1Je9V8IIceYk2VVlsGJ7fDsrMjVkauSU+qjM=; b=
	iH4VcgyrtwbzoSVywaTz7rdvCI1kQxTAjH3EpB4hVwSAQPU5u3D6bdio3PtTF2rF
	cPnLE1cfz2X+kw/RJHr3rR4jEghUI/qfXiUXTuMA05pUM5QiK5zZ1CnCLqLagRYk
	0AVLvYpOsXipcaUmPf4FtrHSckpmvMfcZuj7Hljx+MgQekgAHTffnq4dox9A3d5V
	/cQCEb2VZVr2kB8rsVhCdam12FocbjVc9etOmg4zdDE3axUkAP187nPIwbjmewrv
	erotAwmVbPEAn8H8w8p21GrsrwN34V8d+W+pXiNgIfDMbYfkT+cvUyWYJG81MEQA
	intM+j/EA0/7YmyShgBaeg==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyen8ktj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 18:39:02 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHHabYs2495058;
	Thu, 17 Dec 2026 18:39:02 GMT
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011044.outbound.protection.outlook.com [40.107.208.44])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jmjvf6ba1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 18:39:02 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VAohv4uTfE9A1dts4dOxiGpD8HQOjdBGbWrH9BVEF9SkhE5iHDlAgsMumHIbEMYrMPcqiYYemebBq5DCqhH2izC2URHll/N7L2uLIhFWqXchnEMUc9GiyWH24sFvRztdmB9Yp1AH3/3Yyer1iMrQCbfiDLHcl1QzsAxahgBikV9rPGCLh6vjDBAHfWaxG9f/vxQtbJ31Ui1NcVPxDX8zktdaUco4xbcxLWxJrZKzL3Ou3/fswRiShxEfNUBsU8zh1+dIfuhjuqmZB/MzW2WTWbpA9Cc7HL+depTLE08cCkaFmMBBEc9oWCLU37OBBmzQ69aLFQItWUiLnliNiy8R6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1q3hxFD1Je9V8IIceYk2VVlsGJ7fDsrMjVkauSU+qjM=;
 b=ACj4rBm/XNx2vPqxCnfPTVhC1qPuE1R5b3K8pL2JYLwsnA25PuRd2BPOQM3kf1zr5JUTG1/uNPR0pH45TQ98in8YwOQqX7lPqihjfuKR/4JPup7PPOaWUrP2ywJB6CpciJWNtFtFAfQjSn9PhUQDQNFsrLyOrcjbcN/apOwlmD4WLVRK+1fUDLAwwcjqLRIED/qbArC4marsJcbB2y1WiTBNCuArjqKlfYcP6v6kAio8jud9WdXOJrz6FmkU1oWMzpgX2zrq+ibccW+HyPPtsaG5P8wxQZC3oYRHEjsbPlT8ar81Qo0AEzvwyHLF3ORGc3k3jxNsJMSKhKd77AonKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1q3hxFD1Je9V8IIceYk2VVlsGJ7fDsrMjVkauSU+qjM=;
 b=dNMTQ01TFN7Ie5h+CL559BYaHp1RBUdwPoe1+kERKiw2MPPR5YSdQmERyYiZG8tGf4WVTpgpW5+rOfEEXUIeti6hQJDF8tD+QsNV4SmnF2NHk04rt67FqVAbxcjCXbKX9mdN0RY0lBcwxH35APz3BkHP5jBfF0r/ejInUqICmYI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by SA1PR10MB7556.namprd10.prod.outlook.com (2603:10b6:806:378::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 18:38:59 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 18:38:59 +0000
Message-ID: <b40fedac-1d65-4a49-b074-ac20f83eb9c8@oracle.com>
Date: Fri, 18 Dec 2026 00:08:50 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 165/747] ice: avoid rebuilding if MSI-X vector count
 is unchanged
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
        Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, Jacob Keller <jacob.e.keller@intel.com>,
        Przemek Kitszel <przemyslaw.kitszel@intel.com>,
        Rafal Romanowski <rafal.romanowski@intel.com>,
        Tony Nguyen <anthony.l.nguyen@intel.com>
References: <20261216145305.510565757@linuxfoundation.org>
 <20261216145310.137815470@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261216145310.137815470@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AU1P273CA0038.AREP273.PROD.OUTLOOK.COM
 (2603:1086:200:67::6) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|SA1PR10MB7556:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a37ceb9-f18a-41b3-32ff-08df5c6d0369
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|5023799004|4143699003|261009223027099003|56012099006|6133799003|22082099003|18002099003|261022075727099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	DEx11xJtYcUAYGgSV7uWxFXIx6qipTuUDphsbe1khlGGC+kZgHNk5PVs5SJRxVEyzTpWwPsmoCeZG05Oz6t4bjTDPqAJuvg3s06jeUcFkE0lzXjs6Q3VsKamNWubHowm28/fLsyaxwvX4wl2x8fdfBthQ7XjdHrgW8EKK0PiWcCrzgIahG+EiYTb56hl20e1Dy56kGuyWVXSXEdcMcF2RcGzzB1mQTimkK8zWrcKtiz1NjjFtiYZFBIcuAcY7pZ9pQmXR1K+5Vozgzl7senjrM8pbEmSJx5QDKxDAhRxEsVnkKEkPI7SWuZ4dQB5q084tdPX1eDsXygDoWZxqru/iI8yDL6RLPw2uGB7NrX2KrhKVLqkRrG6el7BcfhKlAaR6iS7N3tY3cxzhFiDJzYYaKDU7OcTUDv9BbbX/fGgq5tx70qrB768PwBJLWqKldXG639T1qvCDUZpGBtJmZOlYtT3KfawhJmvrVRC+qKyvt8bT7GYFw7QE/wVkos0cLQ2+iRhAOw+pJOt1O4njC6tpFIukcYnKcboosXs0WBDmgk7fBcaZkYlUms6ySIdygXHgT2IFC/QIB3MnrchbJEMnd0HgM2B7vCv/M2TZwuFGQYanL1dXguSDgUOhY9HQ6VxDHG0+BPXPHcevP34bXWiWHHEm5q5y2pqsFxG/29Kp24=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(5023799004)(4143699003)(261009223027099003)(56012099006)(6133799003)(22082099003)(18002099003)(261022075727099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZHg2YUNSdGl0djR5Z3NBQkFFUG42UlRDSCtvaWIvUUplQitMWUwwZ3BnQUdB?=
 =?utf-8?B?WDdOQmpTQXhEdnZpWnVPeml1Zi82amJXaTUvRzZXUENuUVUvQldPQVJBbUdH?=
 =?utf-8?B?SHBTbUxwdkNHaUJHNTdOMXg2SW5NUjZydFlBd2hrUjV0T05BdXJRb1o4VVJX?=
 =?utf-8?B?Yy9tQjFVUGNMKzdYdzh0MnN4b0ZIbkRlSTc4QkxWSmtPK0I0Qk56UXJzVjdh?=
 =?utf-8?B?d2dWblI0VlZ5dldNNjROY1l2VnpwNkUyaHhTYWF3dFVtdDcxb2psR3VKR2Zp?=
 =?utf-8?B?QUc0Y09RSDBscFpONUY2cWtJTU1kYnJVeFdJS1BLdjRXcEJ2ZlZjdnN3RTIy?=
 =?utf-8?B?NHF0Q09mTVdsaVJnWnNkakJFbnpJTldvd2lMOG1rZDVDM01qNVJTSkNTSG1C?=
 =?utf-8?B?dXUzS1cwTW0xOTlpNGtudHpsRG9oUEFvNCtXRXRMOFNjcnFYc3plcFhldlR6?=
 =?utf-8?B?RVJRU3pLSnBZQStVa2ppeG5WbTlhdzBIY1RpaExwMzhJSEhsTHR4ZjNaS1JM?=
 =?utf-8?B?UE1NL2pxeFlrYm5KTnhLNjZUTkJyZjY0Z2w4VjZjcWM1c0tPUy9GSWQzemNW?=
 =?utf-8?B?NzlRTElscHY5VGFFOGpXSVRtQ2hVYm9ma01HWU91cEtuQVRnYXVjYjJlbmxV?=
 =?utf-8?B?TVFzMTNjSUVqS1BVN3B6aTdmazkrTDd2V1ZsL0xjR1d3bEM5NWxYaEU2VVR5?=
 =?utf-8?B?aVFXTVJMZEJGYkJ0WU81cFkrR3hHeUZnakZMVTNNZGxSZGREaXRJL21mK3Ir?=
 =?utf-8?B?cnlUUG5Samt2STF1RTZJVWRoVTZxLzkvRUNPSkxmNW83TFRzSnBBT0ZDUitU?=
 =?utf-8?B?L2Y0bVdBdWlFb3JSMmFRQTlVcUpVT1l0dVo2RTZXTE1VSWRkTWNtbEdvVlpG?=
 =?utf-8?B?dlFJODV2VHJvRDJPV3RoS1hpOGNkTzBERXhvWG10S1RVU3pOSUd4RTNLR2lY?=
 =?utf-8?B?S2RJS0hqOEdkUjNWWVBCTEJhVDhIZTFTNFAyWVlEd3NOeGIwdVZLOVJkU0hH?=
 =?utf-8?B?WFQ4dVpxbnJqS1NoOTkxWS9VRTU4clhONWhERG91aTBxRjhneGUzVFRUTjJU?=
 =?utf-8?B?NGlTWWtGZ1VmQWozYWh1dVNld1V3WmVKNWFsc2xhNUt4VjB2dkpCbUV4ZGli?=
 =?utf-8?B?ZmlvRWY4bEV1M3FuakxUd3lFeTRJWEUwUlBaM0ZTVDJpTDNHL3c0OEF1SXdZ?=
 =?utf-8?B?c3ZxZHBHOVEwNG5Pc0lPVGM1RWxTWnBYdkVrdzZ0a3lIVzkyWHRwWElNcndM?=
 =?utf-8?B?NHF4ZmxqUW01ZG00WmhRWk8vWVVhTlNMdlBuSHZZRWxFRkpmK0VFc3pUb1R4?=
 =?utf-8?B?M004RnBQc3pVcjgzUjdURHVUUXlRcDlDTWtKYlRHTFhERUFLdkliM21VKzRr?=
 =?utf-8?B?RWF1NENVVk5GU3FYd0lXRGdoNzJmU1IyR0g5UGM5bGtETUUzdlZIQ2I3MFhE?=
 =?utf-8?B?TXhNcE5Pbi9YN0M5OW9hNXhZQnY2S282WkFLL0xjQUIvd3h4UllNQXJOZDUr?=
 =?utf-8?B?VTdoUjZDVnpGS1FIa2UrYzhuNW9EL0JoN0p2cnVXSkRoM3A4d2xKSnZ0L1BG?=
 =?utf-8?B?Wkw3ZWpFL2lFbHoxN2lrRWdNVzBEV3ljQUpQcm1VUkRuVWhlRFBrUThJYnlv?=
 =?utf-8?B?MzVFNDk3T1AzT3VPZEVYU3BQTWNEbVdNU29qS2x5Z3NQeFFCdTNQU003STYz?=
 =?utf-8?B?YmJMeXljQlhrR0ZJbUJEakpoY0NsbEhDU2w4TUFYd2E0c2tOL1YzNVE4ZmRt?=
 =?utf-8?B?djV4SmV3ZUFQSC9SZlRxWkNSYXBzdDZ5bVdYYW5wNHFOdVk3dXhrTCthMTBl?=
 =?utf-8?B?MmxXT00yUWpCNGM4eG5KM2g3ZHJ5cVMwOTdVS2RIT2JBdUpZbFJIT0NOMzhn?=
 =?utf-8?B?WGpjeHNZZkJhc2NMUEVvVG1BWHZNWXVMMjdYNklsWXJaUGdub1RzV0Irc2lS?=
 =?utf-8?B?QnZrQkhHM254TzZyaFpxT3R1SFNxT1F3YlFzY1Jueng0RzBKdXFQMnVkWlJG?=
 =?utf-8?B?NUdXNTBZTk9NVjdIbnA0bTl0YzJxeWN4YW5NQlEzZnRZZlUrNGwzWWt3VFNU?=
 =?utf-8?B?OWo0WW1xNmQzSjZIaTIwZWp0RmpQdjdkbUJOamhEVEJrdHdPcnJiaWdna0t0?=
 =?utf-8?B?Z0ZBWFZ2YnJJQ3UwVG53M3ZZM283MVZibWVKOGRZVWg5YWJwZDFMYzRPbC9O?=
 =?utf-8?B?bk5vdiszT21lVkw3ejVNcEI3ZVMyNzh0MW95UkRaY2s1ZDJXbWRReUFYcGNv?=
 =?utf-8?B?VktlUjA2c3R3ZTA2QnRsZjYxWnJSZXlhRDhQV2tIRUdUQm5NOWhCc2M5N21z?=
 =?utf-8?B?VWJ0bXBUdzgvZ1YvUUJxa3ZQQXVzb3V5cy90S2Nxak5OMHh3OVlMdi9IWUVS?=
 =?utf-8?Q?dnVQ7Ay55+YsAuho9siFrLrCa2AhFwYYvw+Ef?=
X-Exchange-RoutingPolicyChecked:
	iLB3pjcssQDhAnHYjXP286gLsBgpPJIEMk1xZVNJMMZwB7o2qqH0D8qZa8aaLIU4C/74hEfsWSBOsnkHTFOuh2ZDwZiheoBMWIT1jMSzV6uhYSSkq38Kg9k6OSvdz1fXf5iBztjqwRwHgwNDSP1OOzTbIAQk6VwWKfnAYvDrotQVEjaMspzDBGO+NoqjMT4S6JI2k5g24wc6RSEL/J+yNfkmlO4TGmpSJ3y/uKHz/nRaVELk194bVqozu1vKTRmt8RGdk57UiZEErdhlyuhaFrjc0a8yTsRPHvf8o0Mq+OIcMb8tFq+NUwfbkF9hcL8dlWtYkckfaPjRqTijrUY9mw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	q6hlnt/d82N5fU/IAY0xhHQFbxTsMATx1EsdnzGWg8MZ7WRcqd9OSy4SJljUNLOaxaD2+skFss2UCF30mxbBnx4X4EVIvnMxahB+feh/QuoQToKfL8MoR9HLi8Y615O2JuJkACYQ+JANQgnz/P1ftNxujqhqbLdQPaNUReEEkdejq/JUk/I8UAPoo9mg2iZaarDi2ITTs3DnTDYXZCJi1fJKAg0R23Ni8iYWt9mRx8IoogHDzQ8w1iGMRAc+HcjPTO2kcDisvtS5aKOok2dvrWkkiY3TF3lGZDiB6tgLWMt8/O17wu5j0/k/GUkj3D8htn+8KEINr85/S53f9FA0W+2uz1Zx5WOIXeEXdUZ+Bj8F8LoKfn+2HQPMVCLTDlwF7zQ8xGLv0ewmxfqyp3MxJZlWM2vcrf6IzNBncButcCo7Ev0nscHuSSZ5op6izUtp6gqUKPiemWV84L/SvkKco++fEWCLRNhOATtvvTR8oySGNO3z7aavppTB2A06IyEwAUd8wVxjLm16k8lK016gQ8zgAf611lXIOnYX1GcAQDvuMOcHN6JlhnrDN8dqAgy/mwXZCBCPK9Jts8KtRvZFIteCdRfgL2jf9kpey9GKkto=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a37ceb9-f18a-41b3-32ff-08df5c6d0369
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:38:59.1564
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lBeFgTaccWPXfMUYjxOd4IdBYYAH5ID5NoqkKR8TYmTosJHRaETCsr9GsE13O6VAqqXSEDNl9iIbV9kJ+nK6RNIWZoyK8qpAUxFjQr1L/mnM6wXqv71XiBWsXwopkc1t
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7556
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0 bulkscore=0 mlxscore=0 phishscore=0 spamscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074
X-Proofpoint-ORIG-GUID: _XwwxOtj8u5zNHsO3lfzi3DxYuY6hrsI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX2KEeqawTB/kt
 BGEdId4gxMS9xqBqJe7mmEAi/IRhJEFiB77S7GJY8MFuuGpCm8XXkepo3e0kX9KT5go5dAnDHzN
 vLZYZbOuqAfBWeAsh0TMtde2WPJpfIlVE9i7oaDFnF1P/3X8eWntbV9/JxtaovNI1z7HRumyV0K
 DIIXimIYKaFhFWI33hePDPzgWD6i94jloUWf8yIWXqwwAECIDxA3aa/mgeVnDflKcdf/294khE1
 Nl5WS83YHeQmoKhCjdj1pfOmXxiTUtYHpl5RE/Jqs+BJ6XAiLi6/fcGlTeYDdsgugeOkWoX7jcS
 fRZhL+RwCTJsDR4TiP9+NqaIKufNdr9axHQxvKwjhlkHtjmx4iDSLCKeq4BdVwF4LC+WSGKh9bs
 igpyYCzZZQaF0vlFLQQ8n99l+ox8tEgf2c1xhNMIpSCPhrdKo46BZSyMgW6Cdq1JuRNI/Y5RmZt
 l5DPSnUzLxgDYiXxj8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX2uUHl3GdjjK+
 g3vAELnJIFEYibqfJiFARgp3fQSn1x+yFTfKLJHt+6rTg56zn+frztIBEIyrLsnm2GIKyc1w8tU
 OLYMQZXpWUUHAKOnTZS4FSYzKrcgKNYttmXMBuiqJqm1+K1oh2pO
X-Proofpoint-GUID: _XwwxOtj8u5zNHsO3lfzi3DxYuY6hrsI
X-Authority-Analysis: v=2.4 cv=K+K3jCWI c=1 sm=1 tr=0 ts=6b242c47 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x4eqshVgHu-cdnggieHk:22 a=QyXUC8HyAAAA:8
 a=VwQbUJbxAAAA:8 a=Mgb62PeBqUR2JJIC_TYA:9 a=QEXdDO2ut3YA:10
 a=WmVTiCyuxqgg3mnwYu6p:22

Hi Greg/Sasha,

On 16/12/26 8:13 pm, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Jacob Keller <jacob.e.keller@intel.com>
> 
> [ Upstream commit 922683498e847ef8b2db14afb2c52b7184dde466 ]
> 
> Commit 05c16687e0cc ("ice: set MSI-X vector count on VF") added support to
> change the vector count for VFs as part of ice_sriov_set_msix_vec_count().
> This function modifies and rebuilds the target VF with the requested number
> of MSI-X vectors.
> 
> Future support for live migration will add a call to
> ice_sriov_set_msix_vec_count() to ensure that a migrated VF has the proper
> MSI-X vector count. In most cases, this request will be to set the MSI-X
> vector count to its current value. In that case, no work is necessary.
> Rather than requiring the caller to check this, update the function to
> check and exit early if the vector count is already at the requested value.
> This avoids an unnecessary VF rebuild.
> 
> Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
> Reviewed-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
> Tested-by: Rafal Romanowski <rafal.romanowski@intel.com>
> Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
> Stable-dep-of: 3ce88c9ab2ca ("ice: lock VF config while changing its MSI-X vector count")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>   drivers/net/ethernet/intel/ice/ice_sriov.c | 6 ++++++
>   1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_sriov.c b/drivers/net/ethernet/intel/ice/ice_sriov.c
> index d33a761cfdc04..9dacb33f37dd5 100644
> --- a/drivers/net/ethernet/intel/ice/ice_sriov.c
> +++ b/drivers/net/ethernet/intel/ice/ice_sriov.c
> @@ -1101,6 +1101,12 @@ int ice_sriov_set_msix_vec_count(struct pci_dev *vf_dev, int msix_vec_count)
>   		return -ENOENT;
>   	}
>   
> +	/* No need to rebuild if we're setting to the same value */
> +	if (msix_vec_count == vf->num_msix) {
> +		ice_put_vf(vf);
> +		return 0;
> +	}


I ran an AI-assisted review and the finding looks correct to me.

The 6.12 backport of upstream 3ce88c9ab2ca ("ice: lock VF config while
changing its MSI-X vector count") misses an unlock on an older error
exit. The mutex leak remains in the completed queue.

In drivers/net/ethernet/intel/ice/ice_sriov.c,
ice_sriov_set_msix_vec_count() now takes vf->cfg_lock, but retains this
exit (whitespace reflowed):

     if (ice_sriov_move_base_vector(pf,
                                   msix_vec_count - prev_msix)) {
         ice_put_vf(vf);
         return -ENOSPC;
     }

Upstream 3ce88c9ab2ca has no such exit between saving the old counts and
changing the mappings:

     prev_msix = vf->num_msix;
     prev_queues = vf->num_vf_qs;

     ice_dis_vf_mappings(vf);
     ice_virt_free_irqs(pf, vf->first_vector_idx, vf->num_msix);

A request can pass the queue checks but fail vector-boundary expansion,
leaving cfg_lock held. ice_put_vf() only drops a reference; subsequent
MSI-X configuration requests can then block on the mutex.


Lets drop this ?

thanks,
Harshit
> +
>   	prev_msix = vf->num_msix;
>   	prev_queues = vf->num_vf_qs;
>   

