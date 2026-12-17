Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797537485;
	b=wjaxcWdrmLL2JT09l8S8mDyLJYIUK18DgoL6/eIItBMCiXLzrrqgP/RRWRZFpVpF/wXh
	 r0iuJoxLto8LHHJ5yxeppBnBzfutUl6a12KO04L/MHJNo3FHm+0Zs8j4PbxkHKboWgEze
	 ViN2EODId+c+BlSUwo+BQGpHGDjSV1UqtdB24ZN0MTKcl5cjJlrUwT7vtl9JNpGNAfmHX
	 L5WbLP1DMaStXVKRdQxxwXaBtECE5kMLSHLeSb0vCgHy2Z6gP4B938l9CgXwcmZoP3DTz
	 GgHRpWmO9bOG3lxh1sfOcemom7sQqUWpmky9FA2Iyrs0mFQsBSnyBXQ+vlooWnYrAhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537485;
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
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc;
	bh=rQKlbYznjM8p4/gqNSKf/bTJvJ7SD5xSw2qLCubU5kI=;
	b=Kah33Ac33JR1akqKN+tIf8L4Np8vesXmcZ86Fno1ISzWXhAPYp9WEqwvriqNFwKnb0K7
	 T8OL+Eleug7Bu1In97n5ZG4FjEappXf+KE33SKuqb88+3Q7alFsbi3fs3dRUIBO+FpDRy
	 bvvCIRhJBiOqj8dAoQP6C/kHkv6f1orE77aRhovSeF6hCudpgU4C7+DkA2Pj2nA45NkGz
	 Z6lEGgCaKayJ15bLsr2pRV9OS6NB2ixz+405jzGV8gW4GTlgAWpXd6PXtb9cjA99PSGt8
	 GuHtSeOjIDaF+OuvaKxrMYfcMcJl7OzZLR8WVZLWhJYOae2BhzaRwwPIhTATWaiVOQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b="v2L/7PQy";
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Qh2ZnyHI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F734606A323
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 19:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F734606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=v2L/7PQy;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Qh2ZnyHI
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHCX4kV2903043;
	Thu, 17 Dec 2026 19:57:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=rQKlbYznjM8p4/gqNSKf/bTJvJ7SD5xSw2qLCubU5kI=; b=
	v2L/7PQy3/gu5mYxOuoZPyHZ3+nUbuVmKI9zj8GQxoCkixAGGw5h7LamNqKRo51b
	0b+8LYHoz69yCikQurEol+yTrnIpHgmOzt8rpwo5BQqjzzEGIENYyR1b1AntFE09
	87vCa5o42kObr6qCXWYkkpbJydOHv3Pf40Svvj62mAWuZ7YqXH3CMRz8FYDsEy1B
	jyzcQPe7+Bxgv2O+F6O1+9k0DD1wDDBIZVVFq5Dhf1HP+zocETdh5QkP6MUh3Nma
	OfR5mGi1M5dRQq/dwW+RX1JmNwCX/rRdSHT0yHVEUzr1jR0Eqnv5bWCQThpi9+K/
	7gE2x9RPtzwofSXoqmT0QQ==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyh58t4d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 19:57:56 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJd0qv3190079;
	Thu, 17 Dec 2026 19:57:56 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012032.outbound.protection.outlook.com [40.93.195.32])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jmnd5j2jb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 19:57:56 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yGT88dEQmCpICt/4KWO6KZEQjNzucaRnDpBUXzl978I6bNY4GSZ4h5FhiK3Ao4LWtVAlWaA3fpqChi3z7iOBNjJnUNMCPBVhr9RWwdnAw1MpnUhhEow/gTtJGOk9bfMJhonJxKjTth8c4ERzXgYyJVSrwLJaEj8OlIkanTZ7bcgw3xJwlmRLThCLEH//Ty1l+DxX9SAezMio+8g2Iw/V1CEYsYTSVTpH6SFSuJuJroC4gplffVfrrhyXtBiDAZ/Xu1ElDFFTj4Ca0wtjZPEsab8fuPDVJ5NIb1kLZuCrXeFwwK0eZdE3inSdyAd6OJ4IlymRsWVKz2FOKWcf4MxQWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rQKlbYznjM8p4/gqNSKf/bTJvJ7SD5xSw2qLCubU5kI=;
 b=DaRJg45iYl7G3M8QjypL+1ACZ6unuCdXftBWGirKnEM4BSlapIIIzmeTeb//E9egwF7k2B5AAMSKAEyysTB26An8sIqL2cmt8Fz3cllSZvztNkbcQ9+vAEBIDkxO8zZAe7EUaIG2mDQbE9q6OSTPhq4Sf9L2j7ORsATXPWzd4M2z0hkliMWb/nRDUPDCYujtqUKziO4e8y4kbhEz6Y6tRNDr7D/sTQMUH686qDIKxW6LxEivCzp0iamgx6g11QOlRH/3jnrpKCKvUbupkC7rOL0Qaksz487JgUW4FFpp36V9iJrJL6MShC8czzH7TieeklIhar7aTzXiStD5ofYlVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rQKlbYznjM8p4/gqNSKf/bTJvJ7SD5xSw2qLCubU5kI=;
 b=Qh2ZnyHIdLzqclumlFQbN52CRAeMQ2OQYo/7lYTgWI6LVb4mrp3SrJuKd0VAhrkDlSwmG8DUC/ggqlDj9AjdOx5i9mWHU8VAZM01TO24jJ5eci4XNc3xvXHEXTohcmvbyoGkoi5eH6MYSa+yjeP5AsTVRM2fVDzBeQU2AokzPps=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by IA0PR10MB7381.namprd10.prod.outlook.com (2603:10b6:208:442::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 19:57:52 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 19:57:52 +0000
Message-ID: <819a1cda-e7bb-4c40-be7a-91858e0922f8@oracle.com>
Date: Fri, 18 Dec 2026 01:27:45 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 599/747] tun: clear the socket file pointer on
 release to fix a struct file UAF
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
        Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, Juan Agustin Niccolini
 <juanagusnicco@gmail.com>,
        Paolo Abeni <pabeni@redhat.com>
References: <20261216145305.510565757@linuxfoundation.org>
 <20261216145321.772945365@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261216145321.772945365@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS4P192CA0011.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:20b:5da::8) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|IA0PR10MB7381:EE_
X-MS-Office365-Filtering-Correlation-Id: fd012b97-2312-4f64-a325-08df5c7808b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|4143699003|56012099006|5023799004|6133799003|18002099003|22082099003|261009223027099003|261022075727099003|261022105027099003|261026121527099003|261021121427099003|261021135927099003|261026140227099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Bmk5qP+t/nq7oZINT8+5dM3G3EA1Qz82yl/Hh1ucREcHEvL7a2JbWjGt0Chz5eU0/st1nehn/K3MHmXn2IYmACKRmKYGzv+q2j9tzUM+Dpb8Kzs0BDAQ3iOg2+P3zzLPVn6fuyzO2S+D7UhM1TRrrnIQ8Lfht+AF4gWBKZmEDv/+x60LuYtNLZLDGrK1ZrILmeR0BFLab9/Xoy4uC++lyLPVuhwVR7qRmosMoUSR7+WGgXKgP108TdxWhI47qNJTHl17fhq9fWzRo75DSLN9loeZSqV8mBX6nuHA6uYAjdxv/vc+DSGlsHLuYJRysoRi+ig+np9sLHk0srb/xcdUpwTb6quPXNiu5BdIk3HJ6MWhxJ4Dgp2hmTxvgHL8+EWsfSFBToYlI0Zv1G6k6LlzIGNqcAAu8H6nQyWiqzODqy7ACO4f9Odv4VCk8eJ6jD0pL5bIJBGrsStK0sdHsTpIYsQ3tZuYvV1SbA9Ar1VzZw5iGGlM0yHw9B5NrvdtZBNlRtk7tv1Ti4zOq+urvMNkBN7L5SdCTjvZGNqo99bWoSytDwbJ8KwrKVw/dV6Cs9TCCcnsWAGBul6VeVYiHWHDpP8SbzlgU/9N9mYeIlYq4QXqWsX1RLqFCe/fTCp8yAF+
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(4143699003)(56012099006)(5023799004)(6133799003)(18002099003)(22082099003)(261009223027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261021135927099003)(261026140227099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dXNaTHpIWDc4bzZuZ2ljRE5wVFNhZXVneEt4ZVo5WVRlN2hsYkdGem5zeFJC?=
 =?utf-8?B?cUxkbVRyS1BWbjVMbzY2bnpGUmVsY3o4djRZTWdWV1pITVRLQyt1SERnMC91?=
 =?utf-8?B?UmYxWTNNZlUxcUVBbXd5QjVUUXdoQkx1Q1lHMFJkdzduRmN0YnhnTjIyNWNU?=
 =?utf-8?B?bExocW55U21aYWFYTnQyVFZnaThGVGxibUhCQnJOUGMwdTVaS0p6ZEVUTW9U?=
 =?utf-8?B?MVgyS0FLYXdSQ0dMY1NGdUJpU2lBT093U29Dc0JIZkNwRjkvMDVGY1BTWm5L?=
 =?utf-8?B?UnhZR01YbnVnbFNHRWpNL0xBS3NPT2xuS09UZ2FvWHdPTVQ0dFJ5c1A1dGFY?=
 =?utf-8?B?VE9mMmY2T1FtUSt6S2NMM0pkMnJ5b0NDaGpYY2YxOE5Ma21ZVHhocFV3aHdW?=
 =?utf-8?B?VDB0NWcrOEltMDBqTnlneGZEM0cwVDJZV2ZjeDJxVUY3ZjFJVzI3T2FkT1VB?=
 =?utf-8?B?cyt4cUIzZll1dVgrWWVOTFFYRHMvV08zRDdvZWZQV3dyV1JqSHpCM0MxSFNp?=
 =?utf-8?B?OUN6S3c1OUlSMHJaL0ZtS09Xd3hueXhNYWltc25ObkROcHcwQ1dmNGg4d0U4?=
 =?utf-8?B?K2dJVkx3TUpnZ1ZtZ1h1TFpsN0ExSEJaaHFySGlQM1VWNkhHbmo0eEd4ak9k?=
 =?utf-8?B?djRyb21TM3VoN2FIYjhBdTdtaU5JK2tJK2UzeXJoSTZoZENNbDB5SE1TNWRY?=
 =?utf-8?B?TUxoY0JBM0dXK3REUUJZeWhmQ3dDcW1PUjlhWVRrWGhEOGVVWmlLcmwvVUJs?=
 =?utf-8?B?YWRNMTVIUDB1WWFoVFAram90a0RuaWJ1NVJ0L0VIMDZIK2p0blpGMGw4UXo0?=
 =?utf-8?B?RXVvQ0Z0d2drWEFETENWb1NOWW85TkVZU0Nseldnc0pFTDRxaWNhVFordDRJ?=
 =?utf-8?B?NGNCSU5UUmtFZWNva3laRXpzSlh4VGEvQ3FsYTFIOHJ5aHNMekVlNHRibHpk?=
 =?utf-8?B?dVdiQVlmaUZVVGd1QngyMm5ra2RVUGZTMmZ2bW1SODY4SzY1N1c4eXJiK2ox?=
 =?utf-8?B?ME5jWlZBcWhaY2VTSFdCUkpjKytJc2JUQWNQYTJNNG96K1VHUjlPRG4zOFJw?=
 =?utf-8?B?bzNtV0hkcGR3enVUaUFVS2dXUjlESEJFUDB6bk8weERBWHpjV2pyVk9Mb2l5?=
 =?utf-8?B?eGIvQUlqY0NScmZSSCtUTEkzdGszRE5WRFlacXcxcjJSZzJsaWIrYk0vcE5V?=
 =?utf-8?B?UG85Mi9Jckk5QVNNQi9rSXJSSjdqMHI1YmYzZjJHWEt5dnBrVjJ5emNjY3Q2?=
 =?utf-8?B?T29ZME42WnkvaFM3SXBvNkEvbE1YOFMwK3lza3YvN3QzZ1B5YVpYMXl3WkZL?=
 =?utf-8?B?d3dGQlpLMzNlRDN5UXpDZndIK1VsRGhHakRiL1lvTTR0MnlscUVOSXB0ektO?=
 =?utf-8?B?b3htWE1wb25PZzY0WEF1dVBSa1c5RTRURWJLd1BPdTFkR0loVFNBejhyQTUx?=
 =?utf-8?B?WXMxeUpwL2ZKMk9KNnc2dlN5SzBKei9tVHFzL3FOUGFWV2VjVXE4dFFFenc3?=
 =?utf-8?B?cng2TzFFMUk0anNJeWtMbENWRzZKczdVTnpDdW1EazBaeEI3K0NyMG9IV3M5?=
 =?utf-8?B?alJwL0ZwcEcxMTRKQU80NnFjc0J4aGxRdlRnQkVuelR1V3ZvWnl5cFpOa1lV?=
 =?utf-8?B?WnJtWGUwTitrQkZxYmdlNEtCdUlkeVdFOGRGRy9FaXZKeUhUbHJOZnVNcHJP?=
 =?utf-8?B?bDBLZytJR083OWYvbzdSbWJUcHJsSEtPMm9GczU5UWpDVHNYTXZtdGpvMWNQ?=
 =?utf-8?B?VHljTEFwREZrSkhzUlpvc0NzbXY4S0k2Y0h3d0h0dmlpTlU5SUpSZDVHbTlj?=
 =?utf-8?B?Q29OQnRzdlFYWFh3cExrSjNpbHdhejc3YU1BMnRteDUyRHpGcW53YWlnVTVl?=
 =?utf-8?B?V2I2NHo5ZElWbFU1ZUpqeVl0MTc0TnFGWGliUG5DejFYdW5Zd29zeGdzaWlH?=
 =?utf-8?B?TTl0ZHk2QzZndkhXMHY5bmRtVERZbXFmb1hENkVvOHJUcktjZWJncW90WHM0?=
 =?utf-8?B?eGpvRjVoU0Y2Q1JGWlQwOHpuNFV6aUF3TG9TT0t4Q1MvVURnN2lGWHY3ZEFE?=
 =?utf-8?B?K0hTbmJUSHJNUEYzdWZrQzE2N0FlMXdYMXQySjh3cWtNSkFMNnhUMHhWTHlt?=
 =?utf-8?B?b1puZy9PdUI1TzQ0OTZNNmhEcDRwaW5EcVp2c3A3enc0emtpUUhhSEtubm9u?=
 =?utf-8?B?WktMbWNpRkNtSHFYeVlCWmcwQ2tGMkdhLzNIMXRsdlFBazU1K2xnOEhNd3Ro?=
 =?utf-8?B?c0g3ZjFYR211UFpxeDc2eGo1bFNkQmtndWNlWFFVZ1FQeDVhdi9kc0FxQlc3?=
 =?utf-8?B?QndiSm8vRG4waXFKM1FZWnJ0dzIvSGV3ckVXK1dNNjArU1pxRVlFdDA1Sms5?=
 =?utf-8?Q?Ov56Z3x1VT0HVXURvKVcUyaTNZUf3zZKSHeVr?=
X-Exchange-RoutingPolicyChecked:
	kEEWftaxcsO4mD5Oz6BVx2SDgQDtbx76qtuCmTT2QkT7aV8lo8Zq9YBbEOSF4y57L6IWr2350/OycUeLF5dbvNqYMgCk2yqGIewPc9apzvtVVfnbscI1sGuccdH8QJIYU8rUAC0rxBFAiJeM74nZhiAuRQJXNAOlbwg2/S26Rn619dutNVv/A8PtzE6dh0FwTz5RY2UZU3k+SlxC85gHFd5V5cs4P7sAk0oiH3AuAwL0lBAsTRWBc9INaoLLGxJNDkIfpwx2CvZ1P+12zMiCH9VLk6y31MkskmeAn5kYIef4unDZFuM5JtusELBnbOLsqirnHG8+xKwP/YZ/w/e1Wg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	48VDBKYLixy4pA0sVCkyXSQz/MMuQ6Y+wWZl0NwkM4/DSHcUiqPZrH6XzwX8QCKHLEtoaXLpBMabnelqlEACJ7lJbSiKOH0LrPNvPOVioydKClOysHiOpCqWA+DWlU9bCBXAN8UZ6JEnnanT+mhZ8eDnoMwPRHCMH4pr1va4lEWQVuwYl1ipObNQ06dnfYLwFIWjqdxN4vcNEmJlMsqD2dlXHrtGpT9r5+u1YxDLdcnR/+DlUjqymb3a6nS9aj3/ULFMXOvs8+4ANF4sqHfmJW0zYizfbvyVeOwLu+kNJ/3dQK6irxL5xxJiFW4uQfr/gH5dQS8Ztq4asY3J4ultjvkHJ7Asq3g28O0/srvni/Ex6aInPMzwvJxVTW12Ly87Ca47TBIdhRCxikuPTGUyTlMDLVS5SwybXBucI4AQN8yae1cUdCaHesTfHyh6+ryVidN4gN3EZIFbUOr0kjV+UQ4g1vXn48UgkSeaaaEtEArAd8VJJ2j5mGlhPICc6KxtWovx8SliWJWrnEY8t/dovU7fuvbcB/VDND81mVRqImJjTufrZKMzLFEaImBeXqUbvBW1m2bPs9CRa30HoHx6RKFdjJ4YO6W4vMK28F+wXGg=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd012b97-2312-4f64-a325-08df5c7808b6
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:57:52.5639
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +Mr3WBiib/2+6uPgTAvnaKPeYjm2s6qc8313utNXrr8yU8q6a/M26oeO+C+dUNTeDyIcr56HWMY1vm3xjr6c4/ejaDkj+7luWuMy3zCA4Ok8awEFdSuDI9uVZL/JQA/M
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR10MB7381
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 mlxscore=0
 malwarescore=0 mlxlogscore=999 adultscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170079
X-Proofpoint-GUID: FuBA4NTz7hbblU-yR5JZwEUjVrRu7KqH
X-Authority-Analysis: v=2.4 cv=RMsmjIi+ c=1 sm=1 tr=0 ts=6b243ec4 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=EIcjfB9IiI4px24ztqRk:22 a=bC-a23v3AAAA:8
 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=ag1SF4gXAAAA:8
 a=-OWMs4tURx8SNgrtTpUA:9 a=QEXdDO2ut3YA:10 a=WmVTiCyuxqgg3mnwYu6p:22
 a=FO4_E8m0qiDe52t0p3_H:22 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-ORIG-GUID: FuBA4NTz7hbblU-yR5JZwEUjVrRu7KqH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OSBTYWx0ZWRfX/jl+gOKvkFR9
 gjS0/4sPhWhK9S9f10akIkfQ3jdQMZrBEIQYuDgK3jrIDJfAeYMjmj4Lb0UD8EVseIL0TqHXHAV
 p3JElSOkTMJ4MjhfclMHmoIKK5kIFDIlKQ279I67d6DCuhYMZu5a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OSBTYWx0ZWRfX94FGyxauY+23
 HlqMoOmwsnZBRXOJNhllpLnQHydhQfTvenZhEjpBbS3WV08LEncGzXEK044WfJY37FCyLuA1qXJ
 V7UwTzoT/Vj01vaYw3Pm4keOWfoGfHJHvQrKed/Z8fpfZ7M+iF1E1XvkSRcDxqhLh8sr6OLP2xD
 SpdCO6fjpo+MdoYc8Ur66GQj2gKlJUiq0m2jVirKgDq+C9G4qliP+OsaP6tPI3X3acS25twBfFB
 3dhKzxG0dpK9zXafMwXUqiptkASkLxB441sg1Nxls2fjfaqNelt6E+GtA1ulqt10tW7ZKektO/s
 Dw+gGf6p0MZYiA6nE3X0vZrOD4KI98SjRIRO4YavvzuuJxGj35vW5KuQHCoMrs1mrBW0cPx5Afx
 bvVCdmD5xdv0G2sTm61NA+iMKaXupEmdaWRmDRXVxMqSVNtigpYatxTt+/laXEGAtqTysGOBj+h
 tpBdOpzTnEloR3ykIzQ==

Hi Greg/Sasha,


On 16/12/26 8:21 pm, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
> 
> commit 14eed1b19c6680dd9c8f6d8db5092a5fdeacb123 upstream.
> 
> tun_chr_open() stores the file in the socket embedded in the tun_file,
> and nothing clears it when the file is released. A packet written to
> the fd is charged to that socket and keeps it alive, so the socket can
> outlive the file. For a packet that is still in the stack after
> close(), sk->sk_socket->file points to a freed struct file.
> 
> xt_owner, nft_meta, nfnetlink_log, nfnetlink_queue, nf_log_syslog and
> cls_flow follow that pointer to read file->f_cred, a use-after-free:
> 
>    BUG: KASAN: slab-use-after-free in __nfqnl_enqueue_packet+0x33d0/0x38c0
>    Read of size 8 at addr ff11000010d09930 by task tun_nfqueue_uaf/270
> 
> An unprivileged user can trigger this from a user and network
> namespace, by queueing the frames of a bridged tun device (IFF_TAP) to
> nfnetlink_queue with NFQA_CFG_F_UID_GID, closing the fd and requeueing
> a frame with NF_REPEAT. nfnetlink_queue reports the fsuid and fsgid it
> finds through f_cred, so once the freed memory has been reused for data
> the user controls, f_cred is an address of the user's choosing and the
> eight bytes stored there are returned: an arbitrary kernel memory read.
> 
> __tun_detach() used to clear the pointer. Commit 66d1b9263a37 ("tun:
> don't zeroize sock->file on detach") removed that in favour of
> sock_release(), which already skipped the tun socket by then and which
> tun no longer calls.
> 
> Fix this by clearing the pointer in tun_chr_close(), as
> __sock_release() does for other sockets. vhost-net also uses the
> pointer, but only while it holds a reference to the file.
> 
> Trees before v7.1 need the clear to be done under sk_callback_lock,
> which the netfilter readers still take there.
> 
> Fixes: 66d1b9263a37 ("tun: don't zeroize sock->file on detach")
> Cc: stable@vger.kernel.org # needs adjustments for <= 7.0
> Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
> Link: https://patch.msgid.link/20261128174844.53113-2-juanagusnicco@gmail.com
> Signed-off-by: Paolo Abeni <pabeni@redhat.com>
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> ---
>   drivers/net/tun.c |    1 +
>   1 file changed, 1 insertion(+)
> 
> --- a/drivers/net/tun.c
> +++ b/drivers/net/tun.c
> @@ -3606,6 +3606,7 @@ static int tun_chr_close(struct inode *i
>   {
>   	struct tun_file *tfile = file->private_data;
>   
> +	WRITE_ONCE(tfile->socket.file, NULL);


I ran an AI-assisted review and the finding looks correct to me.

The 6.12 backport of upstream 14eed1b19c66 ("tun: clear the socket file
pointer on release to fix a struct file UAF") adds an unlocked NULL
transition while the older destination reader relies on the callback
lock.

Both the backport and upstream 14eed1b19c66 use this sequence in
drivers/net/tun.c:tun_chr_close() (whitespace normalized):

     WRITE_ONCE(tfile->socket.file, NULL);
     tun_detach(tfile, true);

But 6.12 still relies on the callback lock in
net/netfilter/nfnetlink_queue.c:nfqnl_put_sk_uidgid():

     read_lock_bh(&sk->sk_callback_lock);
     if (sk->sk_socket && sk->sk_socket->file) {
         cred = sk->sk_socket->file->f_cred;

Upstream 14eed1b19c66 instead snapshots the pointers:

     sock = READ_ONCE(sk->sk_socket);
     file = sock ? READ_ONCE(sock->file) : NULL;
     if (file) {
         cred = file->f_cred;

The new clear does not take the write side of the destination reader's
lock. A concurrent NFQUEUE UID/GID read can pass the non-NULL check,
then reload NULL for the dereference. Detach's later synchronization
cannot protect that interval, leaving a kernel crash risk;

The original stale-file problem predates this patch, but the
unsynchronized NULL transition is new.

We need not drop it but we need to do something about this stable only 
introduced problem.

thanks,
Harshit

>   	tun_detach(tfile, true);
>   
>   	return 0;
> 
> 

