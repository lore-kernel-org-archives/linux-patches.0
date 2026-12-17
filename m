Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797536202;
	b=P8g3cdSU0dL3GPQ17XNBDsiXFS1klxTN0R32p4I3gc+UuCKv+X3CTGlE8j+RmV4ysRbZ
	 K0ovYHmBZa7dx5Nu5HZyDMYEUl2rPKp4WY+YNymYMiMBqtR7URpGA9qLvn+Jk7sFT4N9f
	 teXL6nLVixw2zn/ULZosWNCQdw0ojm1eTVIZeWYFyZ9FumGstsZzfV2d3fjvRGr9QEd1o
	 8izNTRERDfhsvyVehSCjc10dEjfZJEJIuT+13vyIXnRkmaPjZubDZlQhXS3aGs5fWLum2
	 hCqFAOirVINVPNrV0SFwe6eDdDh1sBAjKdc6FxJRgj5pR9KtYAlMtds/6MBhOlVWGGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536202;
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
	bh=b2+gEBAwl+uhRWOHyeUzYXvsEN/9NoEJKwwWtjLi9UQ=;
	b=if7n5owQWbI2WWV04B7gepJb+4T02n3XPufo/5ZNU9+b4DAex1erQSdCsGMKTog79xBr
	 tk2lopcK9B1f6+lbcPKYbP5AMlGfTZnZDa4AvqQv1l72FyTmFoihMZWf/ivlt3ckINnLm
	 uK+ZCT9T+vEw04HWDf5Fg5NRknb9EXdqzNwO906OEajph72QzZXqh44TXjCb1DQ57uC7G
	 5/k34B0G7Wu3NLp1V6o2YRatRN6cOOjik9s2xjx73DKux35Iid3Rk0sQ7fn1UVd1sdplp
	 XVJykfBfGsWjvESBWrC5CyY+mspDWDaNtuxL6wWtzIZiSydvXqAL/Vcg1TmkaYQvllQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=YNAcLWrF;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=BBuz+yRu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F4C606A33B
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 19:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49F4C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=YNAcLWrF;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=BBuz+yRu
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHCWsA63623013;
	Thu, 17 Dec 2026 19:36:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=b2+gEBAwl+uhRWOHyeUzYXvsEN/9NoEJKwwWtjLi9UQ=; b=
	YNAcLWrFaXGXG8qcmqENcyDM25ZyR0AFHNmjvx5mK3ldVwfvh2gRF9v0kiwNluFL
	dwG6PWGuERHeg3Ec/80zIOgqZmknormpDQFg2cGI3ibsSQVLxWllEN67scifW7Tt
	/S24z0e3bvNYPZ6A4gujFfL1xCpyMYoqmfw2tA3Ibg5xC3Bly8UspMwgXwfwiOOI
	hdFwRSjZdnoQPlNAtTB/ETw8eFReVLeKFe1Aed2XtQq4lfYy8CtxDF283njpplCP
	wgDIYuMtUCrLDmTxMzjBGe5JtibCUrG17ngToLXOeGoVRCqP0NfXD2HeHwB+zoTR
	S7mzdBg3Y5kKLeMhy44fGQ==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgypu8tuu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 19:36:37 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHIqf783060446;
	Thu, 17 Dec 2026 19:36:37 GMT
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012070.outbound.protection.outlook.com [40.107.200.70])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jmnd5hcry-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 19:36:37 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QzGY3k94VcwyRCyl2WTqccPbdkJkjeWBKxj5qRuw3w9DfPGDdM1R2KVlGF+doH+lkoIENKAClqRp5z5G4xdXQsZ0l7vVtCKtNRCYJs0AKcqTmx4zmbWfmehsLSipBrqRKUYy1Ut5/jIR3fnoeGDnF6N5ko5GsWMUkmaUYwkl+nu35jOA97JNRvk2N14kV/17asy0VOAsKZnUCknvQiPRCDB/QR5n2BDhIpoDRG4az+vZZppfrjmHrBCAOo0r6iC/VvZqmjpY1yJCwYs50muNy1WAPgDCo3rhMrR1RMmLHjxOKN4pbDRbKfgNDQ/YKM+XmfaHo8klVlMddD45P/444A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b2+gEBAwl+uhRWOHyeUzYXvsEN/9NoEJKwwWtjLi9UQ=;
 b=EOuD7qs9ZRmKdE6/vA/UUhjlxhEVPtAAsG2lSArR0imrpKjp/7M6mnWf2PlwQkHJbcJ6GQQOSyJGkikbCrE90CbmAPsIBPMm+GdfAuZBd+9BoOyT6bYkXT5D/htt4gbjJAbj5SjopktvUV54BTFfoZSURaTROLxL7z6mKvHYELlJ6r+ofpchvXjkaKB8xfoBVdJte8MC3juxBFqF9KZ7Wb1uMRYxGDU/KWNPXD5fTg1p5gdMoZZ5m8VlR1YnYqwIVHYv6PPsj8Z66qzHJxUwAQTY1KH5axAxI2T2d90R1g6iRQ7xyea7sPHyHChODncM9VrTtxqdHN7Bbbaef/l6EA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b2+gEBAwl+uhRWOHyeUzYXvsEN/9NoEJKwwWtjLi9UQ=;
 b=BBuz+yRuMOHPGTUQPN11Hn/9+YsAA/P1mzYz1MKjfnLPl5di5T7YEl+97ZdOSlCeHDz75DJSa3gzArtKDw6B5iASGB5bkjmfi5lFV00Ni0O6fzTSYg4VF61l5n6bpyFkOyjBF2hwSmhBEKNFYQPi9pUwPnKQSSzZpKGnqbV/820=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by CH0PR10MB5082.namprd10.prod.outlook.com (2603:10b6:610:c1::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 19:36:34 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 19:36:33 +0000
Message-ID: <9c7d6f65-d7e2-4a89-8c43-c02af23d1115@oracle.com>
Date: Fri, 18 Dec 2026 01:06:26 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 289/747] Bluetooth: hci_sync: Disable connection
 works before draining
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
        Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev,
        syzbot+5897b3c764f5989ea942@syzkaller.appspotmail.com,
        Jeremy Dean Clifton <deaner92@yahoo.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
References: <20261216145305.510565757@linuxfoundation.org>
 <20261216145313.728943940@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261216145313.728943940@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4PR01CA0042.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:277::11) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|CH0PR10MB5082:EE_
X-MS-Office365-Filtering-Correlation-Id: cf069aba-16e6-4e4d-5a51-08df5c750e2c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|18002099003|22082099003|261028144727099003|10067099003|56012099006|261026121527099003|261022105027099003|261102123227099003|261026140227099003|261022075727099003|6133799003|261021121427099003|5023799004|261009223027099003|261021123027099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	Ms4r0DkGLvFImPOsj917B9s8b8pgMm2Xqw7eoivvkLZZyR/POEPE5hK6NfN5Qyc0Qz1bmH/1+yr7bEi7Pzi91O5aA4AFJQmuPTW1bJaNFeAP23BsFUSNSPKloAZgnSkoj/xLYfqAftKbiWaGoOvDFf1vD8pjgCm5t7l49jera4bRUpXGvUERbxiJXhvwnbpP8V3E8JreWsrUt98HfK1gWhqFpaTHtsM94+thYZOfMugPoHlMyFGewvQ0rmg3v+cAatJsfgFUsJtxnwWIsqLL/VedJQGfw6wkElqnE4Yn1jewVqSAsoXDuV1SSGsNUnFQ4Ouf4YlOIsuJQvlBlcHpKJfZ2Y9EK37hVWZZhSvuPNxvCAB93SVo4xZKoOi2ovC7GeJKbuOjp4Y6MENXblF690//nGrIqQDIrYlJye6JaxTa4oOpD9qoiO65MJ2+CfdzwWlA+2LLEb1alqSzRU1I5717HzXt/OkeSfBaTWbzs80LxuUBYrcniAV1I3GkfoGegoXsoNFFghxyDNMgasvCnVMvfYN8YbMcPPA4He+D6ZbdfB8sLATLxYvw/yrlALUIfoMbyTED3u8afPx8sYH1JFCQ/7lF8ySsjaru4ePxr7+dZOjTmaTMvPdhIcqgt5c7
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(261028144727099003)(10067099003)(56012099006)(261026121527099003)(261022105027099003)(261102123227099003)(261026140227099003)(261022075727099003)(6133799003)(261021121427099003)(5023799004)(261009223027099003)(261021123027099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ajFZeWp2cmNmQ0JXUlZRNkhacUpZTHFRcE9BeVNtYnBaME1TQXN5eWttSEdz?=
 =?utf-8?B?K1l4K1Y0M3dsZVNnN1pDM1JaYlZrVUQzU2NXdzVnQ3IvQ1Z2Mi9vSGhNNC80?=
 =?utf-8?B?dmFkRmdnN0loMWh3c3pITzlIMUJEaHBmNWxEakE0TjNNNHZDK0FZNVpjTDhK?=
 =?utf-8?B?UnRzK1p4MVZyL2d0Qnp2S0c1cUhLWU5LbExxRGF1Y1JkTTFjYmZFZGIyZ3NB?=
 =?utf-8?B?SFc5dXg3UVplOWZBS24rOGlEOTdhclpqVTdkWG9kQUJKSW9WZ0JHVk1ESGxT?=
 =?utf-8?B?TThLeFVGYkFYUU53c0dUMkxxTnVEVzlnT1o5MEV6YW9lemRsR0xCNU5TcWtP?=
 =?utf-8?B?eXYxQkZUdk1lZnYvZjJYUFRTbW8rWkhKY21QS2x6MXozY0JzWklnUE96QkRO?=
 =?utf-8?B?WlAyaTM1ejJ0Y1prbHFhY2NvazZ4MXlwS1F0SHZiNHBqZGVnQmpqUDB0Mm03?=
 =?utf-8?B?Y20vaSt4YUREV3gyblRTVSt1Y2Y3Tm41NWs5MVU5MEs5OEZmbk9mMmVHNGJ1?=
 =?utf-8?B?TkJyc09wSGdodXpSNlErcWx2ZmQ2QnB6V1Z1NGF0OE1zdldpMHUyb2JNV3Bm?=
 =?utf-8?B?em9oT0Q4ZW8wQUtZaTMxQTZTdFArZ0xUVWtBNEE5UkoySFdTVFQ3bHRMV05K?=
 =?utf-8?B?b1hSMG10cHhEVDdkMTBYczY1VnY5MjRHeGgzVk84RGxqUk5zRjZYSWJ0WFpX?=
 =?utf-8?B?QlBKV0xUcVRkODQ4ZURGNjBzQ0RSUjJOZ3hRVVlZKzc1NnRkdnUwUlY3SnJX?=
 =?utf-8?B?YlZnOUx2Mmx1U0VyMXVRL1pLeE13aDkzUFd2SUJOV0hxL1BhMExleEY4V2pQ?=
 =?utf-8?B?aVV3N2FEM1M3SGZ5bVhkOGxEdUNPSXAxWlVYK1pFMXZLS0dGYlMyYjlqOGk2?=
 =?utf-8?B?UU00alBEd2dBSjNrMzY3RENybmxPYWU4eWZHY29kM2VyMnlnN0ZoaEQwOE1z?=
 =?utf-8?B?U055MHBzSFBkamdpKzFRYVYyejlidmZFbHlmR3B1cUhvZitONnNsSmpmVkVq?=
 =?utf-8?B?cFFQeUp1SGhCb0lJNEo3OFZzUEt0ZmNhdGNadVVHUHFBaExlWjJOalBBb3Z5?=
 =?utf-8?B?Q25vWitETGNIWllhczIvc0h1ZEFXNWJuWnN5dHk0ZjBkVDBNR2g2dXppdEVP?=
 =?utf-8?B?dGVocHFvUlRTQzIxSDdiZEROZjUrTXJmZ1JWZmlicFB1bzhFK3pTbE9qT2Vt?=
 =?utf-8?B?czB1amxmNDlZdCtlQ1A5YnZXa3JrazAzeUJLUUlJL3dkUjJjQUszUHpGWlhI?=
 =?utf-8?B?OXFDUDZ2dmNHRVZkblhqMEM4ZnQzYWY5WGRlb3JXTlJpQ2xCbmZBNEh0ZWMx?=
 =?utf-8?B?Vy85S0JjbmUyRVFHSnlJd2hEUTI4VkZvMHBva3pDMFhycUdDSWdZM2hkWktm?=
 =?utf-8?B?ZUVodml4S2pZd09UMmFQYlVFZVhqaTdGVWhwMU1saE40M0tUZXkxSllpSVRP?=
 =?utf-8?B?bmRxK3hyNEJlUnM1TzBDVktzRGxkaWZJaVI0RkxIYnZ2ZkUwOGRBcnE5TzlV?=
 =?utf-8?B?S2l4MklTcklWdXYrR3ZlTXdrTm9BVit1RTRYempTWUZkdXpEclVZd0taZ3hK?=
 =?utf-8?B?NVBML2lmQk4rTG5xZmluODA0Si91QVRlNVhMNGFQdXB4YVkra3RDVTQ1MnpY?=
 =?utf-8?B?S3VPZ08vRnM5OE1kY0lSUXJPMzZTRkl1RCs4RWJxV2g1RlhhcUc4bURYZjI5?=
 =?utf-8?B?a1BUSE1wNkptSjcrVGttamxqU0R6anEzT2diMVJ5YmwyUGlTQytINGNKUGU2?=
 =?utf-8?B?S1NCQnB2b3BCNVVlVlJQVUc3djBKYi83SVB2UjRLakc3WlZ1K0RMdUlWdEtw?=
 =?utf-8?B?ZGNtTFZXNGNTbGNBMkU4bkpjeW1nSmJxVkQvSldOTVlSaDEvL0VRbGw3Zjd3?=
 =?utf-8?B?MHZCN1VhZ1ovelZPUEJwN2htZ3NndFBWblFKTnpQdUJKZlU5b0t3MEdkeEtn?=
 =?utf-8?B?RE5RbmFZM1ZCUXhaY3MyNVZ2VEY1NlorakJNRW1YUGZqUklEVzF2djVBK25k?=
 =?utf-8?B?MDRnZll4eXlPdmxmbVI4bVhQR2paYWhDd0NzM1g3dU5zWG53bFd3RFl1dkJZ?=
 =?utf-8?B?RDJWK3YzcEo2eVoydXpHQ0l6VGZqc2svQm5hM1FwOTlUK2tLS1NTc0Q4bzV1?=
 =?utf-8?B?RGlSejZ1MXRCNzY2Zm1sdFBXRzZCS0xvY1BkbTdabWVTcUJ6RDllZnROWGFR?=
 =?utf-8?B?d1ZUVWdicWs2b2pJWnBkT3FNOEgydy9xOUdRRStUdmx1K3Y1UmVuYWlZWDA4?=
 =?utf-8?B?TlZuVXZoa3VIQVdiQW8wWmpIRlJkdFEyYi9FK2g0K2h4aXZHQzVpOCtGMGtm?=
 =?utf-8?B?QmJXTGE2VGdqUVJIMEpWTnZhMzRISWpiS05Eam9RcldDUFR0ZDMxRFIwRnVR?=
 =?utf-8?Q?EyENxGbV+MEoLpIqMUx5iKwV6Cvpmjb5JAhFo?=
X-Exchange-RoutingPolicyChecked:
	W2QRDTLpJKG5N7Zid9bNm/ijN4g5E4u4FP1WQpYmSKMaRlGJPzR6Krwlwd2iGIUZwVlABAG+xcI8lRMUxIKNajJVz7eIaqGsMRsFF7AHWVavrC96JBYlWmGZHYxaNmsjFj9GgkK/i3wDKevLcQEd8Njej46U1O7lxMHj6FV4MryOvCeNHAXT0hl0q317V0N3EULzSvxcaHjAFZnOaibCnqI1ixHILV7vRWaoq0ptB4UlnV9UHKIZe/j1/gPiun06Aj4rMhKvJhB41jyjhbt3pg2iFSFjZvispMVc18/MSOMbeMNhu01GRI5z9ZL2zvL/zEX7KRPU0CXtaEGpniA/Ww==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	pVMJPmmjmyyTtyGd3/Iv2R8XAW1cN44kdoWmTuVsg3nwKWVyrKilRvjdzD8yLkOkyI8Wnm5UL7L8cfonpfjl41jWIB5mqG1tmqRmEhmRnQQyQF299WePE1myjJm7QZWcaro2GhQMsprb1ITlWXWJX4A7okHAhOPheo39Tfia8UAtdxE7tAxQXOLUBFCpkKqWnCv9Gg9pX0bphJf3+VDAcJJSlyallzD2eoapCGW4apfZv9RTpBZzJvMuQDjMLkk1MELePx80jWJje/7rbNhE+Ozgw/mlH25zUMWHa8RetMLdkbmDkZyYWeqa1fDR2SX9kDI4q+ryfUjf66hDTPjuEFc70AZrqQLB4EKI4q9yC7GUMQsTjipBFdfUY2d3iVIYg2t+Zyd7WIxyWaWTr4MBHe8wiBBbhf+dkIT/7uxOcYU7c9QsCSdvfxkwFcZ2DqO04dmnhaNAApdzQAndLVzHHEC4d0FUrp5cvsaNRm9oDiIry0/bQntbtLww+Q8E/3AHPlJ8zeXcSE++folfCJx3fMMailLMVz815t1D0MkzpkmAIMmm4vK2qD1Nk/4YuCFRH6ITFMOoBImqBtZeT9Nl4rqk8STo1jA0rg2DW+uQsIs=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf069aba-16e6-4e4d-5a51-08df5c750e2c
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:36:33.0583
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: b62mAgjqlqpkETt2n5wEGyT2dGVrIJ4QQEb57LAqQB5o1IAPLyFlQswf4ByqOWLCnXBpbrPSweFxxmrDhCj5t7206mgj0tTlvVBrDd1mA7pnnzPPCP8Pivt/QzYvQC7D
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5082
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 mlxscore=0
 malwarescore=0 mlxlogscore=999 adultscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170077
X-Proofpoint-ORIG-GUID: 01KIKlJpsg2DJSLKnDMXmLExHq9RbgUl
X-Authority-Analysis: v=2.4 cv=I5fw19gg c=1 sm=1 tr=0 ts=6b2439c5 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x0eKOSpe3m1H3M0S9YoZ:22 a=edf1wS77AAAA:8
 a=CjxXgO3LAAAA:8 a=hSkVLCK3AAAA:8 a=QyXUC8HyAAAA:8 a=VwQbUJbxAAAA:8
 a=F_6ST4Vt_19FRVxE7JIA:9 a=QEXdDO2ut3YA:10 a=WmVTiCyuxqgg3mnwYu6p:22
 a=DcSpbTIhAlouE1Uv7lRv:22 a=cQPPKAXgyycSBL8etih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX+K5plWXzqund
 tvr2TLzgo+1lcTa7hi2NypLHOrZVpyuAERrGBspA930yXuMJRSwtAqB8v5PmBiErf83xvQAO45z
 8iXno/gK2zVyX0b6QLXWylWEUdMaxTFCYZSSGwrErj9mb+eqDjYsHhsllqGYDLm91AYLksvi938
 U68DcyzO1pcXhGtH4m3HejbmYAqnfUyEXc36F3oLJYaPcSZQacHYdkBHZaeKkaJ7tBTfwyStS6o
 Ik7WUaQI5sEmnr5q3QyBSKDWmDwQhd0Yq+YiM0YYR8OSR1RceYZThY9HjEAvU8AW/t8uga1YQzZ
 02BNLAIgOtEEUdjJHIhBXjoq56mlUfz32GDvZsvjtXEnL0oMKmv9TPfWeE8ctMjX+KmM2OLeqfV
 IzxCNAjQXs7gxZGYHaQHcLJBJT3nAsvPqV7vwd4tw+NdDyF+rk30L7YAIjy+Pp0woAoZrAWBCtI
 NbHOgEckwwr1civAIog==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX/PjREL4gsd5i
 xGVZfeAoQV4sRHA8vvutZEc8Ue9j0yo/d2PbngP7VGroUGMAoA+kf+p7xiECh8ccEyvXJ/xi2Ze
 +TGB0HqDy20XBmgMWZbPYPr5TTgaqEMSSfGDI8xwPoGgbIm9/Oz2
X-Proofpoint-GUID: 01KIKlJpsg2DJSLKnDMXmLExHq9RbgUl

Hi Greg/Sasha,

On 16/12/26 8:15 pm, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Jeremy Dean Clifton <deaner92@yahoo.com>
> 
> [ Upstream commit 1ea7a0946b9ea0a962640fc314bdef268e7c2791 ]
> 
> A connection delayed work whose timer was armed before
> hci_dev_close_sync() can expire while drain_workqueue() runs.
> delayed_work_timer_fn() then queues it on the draining workqueue and
> triggers the "cannot queue ... on wq" warning. hci_conn_drop() can also
> queue disc_work from another context during the drain.
> 
> Disable the per-connection delayed works under hdev->lock before
> draining. A disabled work is cancelled and any later attempt to queue
> it fails, so neither the timers nor hci_conn_drop() can queue it. The
> connections are deleted by hci_conn_hash_flush() below, so nothing
> needs to re-enable the works.
> 
> Fixes: 76727c02c1e1 ("Bluetooth: Call drain_workqueue() before resetting state")
> Reported-by: syzbot+5897b3c764f5989ea942@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=5897b3c764f5989ea942
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Jeremy Dean Clifton <deaner92@yahoo.com>
> Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>   net/bluetooth/hci_sync.c | 17 +++++++++++++++++
>   1 file changed, 17 insertions(+)
> 
> diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
> index 29e9cf0be979c..35c2a945356aa 100644
> --- a/net/bluetooth/hci_sync.c
> +++ b/net/bluetooth/hci_sync.c
> @@ -5805,6 +5805,7 @@ static int hci_dev_shutdown(struct hci_dev *hdev)
>   
>   int hci_dev_close_sync(struct hci_dev *hdev)
>   {
> +	struct hci_conn *conn;
>   	bool auto_off;
>   	int err = 0;
>   
> @@ -5874,6 +5875,22 @@ int hci_dev_close_sync(struct hci_dev *hdev)
>   		hci_dev_unlock(hdev);
>   	}
>   
> +	/* A delayed work whose timer was armed before close would queue
> +	 * itself while the workqueue is draining. Disable the connection
> +	 * works so that hci_conn_drop() and the timers can no longer queue
> +	 * them. The connections are deleted below, so nothing re-enables
> +	 * them. HCI_UP is clear, so no new connection can be added after
> +	 * this walk.
> +	 */
> +	hci_dev_lock(hdev);
> +	list_for_each_entry(conn, &hdev->conn_hash.list, list) {
> +		disable_delayed_work(&conn->disc_work);
> +		disable_delayed_work(&conn->auto_accept_work);
> +		disable_delayed_work(&conn->idle_work);
> +		disable_delayed_work(&conn->le_conn_timeout);
> +	}
> +	hci_dev_unlock(hdev);

I ran an AI-assisted review and the finding looks correct to me.

The 6.12 backport of upstream 1ea7a0946b9e ("Bluetooth: hci_sync:
Disable connection works before draining") lacks the admission guard
needed to close the connection-work race.

A connection can be added after the disabling walk releases hdev->lock.
The walk matches upstream, but the backport leaves this part of the
existing close race open.

net/bluetooth/hci_conn.c:__hci_conn_add() Upstream 1ea7a0946b9e checks
admission before allocation:

     if (!test_bit(HCI_UP, &hdev->flags))
         return ERR_PTR(-ENETDOWN);

Downstream starts with the type/MTU checks instead:

     switch (type) {
     case ACL_LINK:
         if (!hdev->acl_mtu)
             return ERR_PTR(-ECONNREFUSED);
         break;

hci_get_route() checks HCI_UP before the caller takes hdev->lock, so a
stale route can reach this allocator during close. If the subsequent
l2cap_conn_add() fails, hci_conn_drop() can submit the fresh,
still-enabled disc_work during drain_workqueue(), reaching its
warning/rejection path.

Upstream's preceding 56abe5c17b4d ("Bluetooth: hci_conn: Refuse new
connections once HCI_UP is cleared") supplies the missing guard;

Nothing to drop, maybe we should apply this commit ?

thanks,
Harshit

>   	/* Avoid potential lockdep warnings from the *_flush() calls by
>   	 * ensuring the workqueue is empty up front.
>   	 */

