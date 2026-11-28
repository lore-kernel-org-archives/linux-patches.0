Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795887165;
	b=vc4Vku8/fqgtEOlXkOABSNWaPU6hEeNbqhBegcPBU66EiIFeiUXx8mYFwa6+jzO3a4Vt
	 sqJ3Mpsw43jl5g4icdLDxagovFZ2Zkdboi35MorSAkpUArt/zkXW0VKPYqgOZwS7X+2pI
	 CWxmy9rit7v6D86OFQjKiIO9IYvihWJty1U+5l7gEvqKFfxojFRxzPQBXSG2OR/JZ9XPO
	 Wu7jYkQybQFb9N4X+IrNh5VVbOzMxkYT4uQ2Yt0QVWuD/R/6WtM7lULFCSQxRZMDTxGnz
	 A0qVxA8Ktev3MCL8RI5LdB6ITVtWUbt2eu2/mMJjPy/AZttSFLYIgcuHbZv5ED5zN4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795887165;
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
	bh=+xWiE7x4WBPYWrnUxVy3hm0BUFRf55fqZ2mUxYWccaA=;
	b=f48dBaHuFgr9E6pALiLm6w5R18d8mX4Dw5NHEMTIXfC+u/SQQkOtXSzUZBnbr/SKIrZ6
	 qVlsrTjrUFzY2hScw4xLzWlJXH9ZL1ayCwAAB4YxQ36Gi0E+QxSSvcCpsX6ul6rkyYa1i
	 9emQ247T96hb9moi9U/laLEqEuUDGWBFNRTuyqU8CuPTHCnW09M9Hgb26Cwpr88tCKzzN
	 P+JHMBGDTOn/rvS28k3FB9qaKb/sFchcujnshvF4ielJcwpxKeotbAahJyoNn5CCAOrUO
	 7gWcnqI3cV1N4M7ANt0ycYwISG7DkYhbkAo6YfhZFdTpSC7Z98h8bsHVEQQ14LQC66A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=glBVb+1B;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ajbbZs8N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2678B606A32E
	for <patches@lists.linux.dev>; Sat, 28 Nov 2026 17:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2678B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=glBVb+1B;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ajbbZs8N
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASHHMqw720341;
	Sat, 28 Nov 2026 17:32:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=+xWiE7x4WBPYWrnUxVy3hm0BUFRf55fqZ2mUxYWccaA=; b=
	glBVb+1B0mP9ELtD0+AWcs0lfISQqNdZUjXmCLsYPgFkBGPoetk0IWn4+vcj/9eK
	PqQe7DrUiDYeONkkQdIdNbfxfHyQu9tviNJOtQRJDMefsg0D/KiV+l9CzfopO2r5
	bYe17Y0v8OK6QMLwk79zE34dtxe/1BNkMTYi4upI/m/SW7ei1c9jif//x/kPbO7z
	UULXoAaQWz86c59TH2xWIU+ltZWe9JigdqqPFjm5600x8oRx3JIQ1bk8ud1qw8kR
	JwKwRaUhaeq2O+UtUNT72drIMcbls6R9ANJrS3DEHFpqdwh4/7XU8J5I2bMS6guT
	3AIU2fwF99e3FLDNSliPdg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7qgrr9we-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 28 Nov 2026 17:32:29 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASBpIq1385936;
	Sat, 28 Nov 2026 17:32:28 GMT
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011005.outbound.protection.outlook.com [40.93.194.5])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4j7xeun2xs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 28 Nov 2026 17:32:28 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y7CczToMfVNVk7AxkC48DcqvZUpJEuu2cDKHT7rhmHg0moNo57m65HMliJMNEbtRMJhN1QufdRegQW0OY5r41TRAkocdn3v7BaLZg4gqqiM5X9S/+wV63aDPR4L/CtbtN7uonYUJuMU8m+WpaOmscFMQmN6IwXj58TF+NmIIj5rU4BN3psxksy48ox3nMHodbsixu5eA34RyVDFmJmLPD0z95Xjys3WfgOhMDjP+LiL/hWM4iBhyYabELjd84ygFiQi9QXEBzsT470ZHZe79hjYVEaLn7BF/T196joLDZhQ2K+HRqXJu9H+iOPPy/UsomagM7IrpHgaFI9q7vnqUTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+xWiE7x4WBPYWrnUxVy3hm0BUFRf55fqZ2mUxYWccaA=;
 b=sa33N0034feQxSvB7qOXL6tDo9ygjnRjT1+3aqeLIStYTNRorekBLxhVSCZ+QqpiA524Kc/oBkF9BJFlBfVbhqUhxBi9WNva5ZQKU5as3y4ok/RQP3qs+vBznvw0zSeIB5nw7Ymqtr9M8WLot6wZJ4eboWfV2x3HIZ1Epw+qbC8HCz1kTSW6Y7U2kwDLU57QeAM9KAOzu2NFQOH3OQvxCf7SWcIoSZl/pYw7rwTnixIoR/1tFG1GlG3eyA7ZfFwQuB+RWyO9niIqKa0aIP3O8fn28wKenHcergaDZQaWCNfrQFxnMAHY/ep2b2ifJDMlgov3IJ040YjmhM7kI9TULg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+xWiE7x4WBPYWrnUxVy3hm0BUFRf55fqZ2mUxYWccaA=;
 b=ajbbZs8Ni2bucFXws+4SRqsImif6DOMBAKfQcw+5gEOvE6Da31IM/w/3IUkZGtnBirOX73jIExV6Jtw9NKv5+Nrk7QsetXiF5eakIgVTkxJ7S/uHJQZ8tSjUwnncRSA/W5Vfp/6KohwueZK3Ia6o3FY7DI0LKXOxkfLtfxab5nQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by SA2PR10MB4714.namprd10.prod.outlook.com (2603:10b6:806:111::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sat, 28 Nov
 2026 17:32:26 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0662.004; Sat, 28 Nov 2026
 17:32:26 +0000
Message-ID: <0211c86e-e273-453c-9ba9-6ed51100b2f1@oracle.com>
Date: Sat, 28 Nov 2026 23:02:19 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 368/816] smb: client: validate NT transaction
 response layout and offsets
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
        Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, Ratnaker Gautam <ratnaker.gautam@kuleuven.be>,
        Namjae Jeon <linkinjeon@kernel.org>,
        Paulo Alcantara <pc@manguebit.org>
References: <20261125143849.205329330@linuxfoundation.org>
 <20261125143857.715603093@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261125143857.715603093@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0679.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:351::12) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 1e939171-d62a-44c1-600b-08df4d7591f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003|5023799004|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	BzDd1I0qAYLryphDcgvfUO12BV/i7K0yfPyaITnhc1ZEGWU5cthgIjfTCbI3vTXZvO33+JTHjjm+sJwaIad0prYq4kfmpC6Tj/dcWnv7TUgp/5s+I+clcjECwc/uzLtQNTUjRKgb0BzBaHqMXiM6PLAIV+qkaYIxFy41vOYiBcngqp1e6pRO+QuBvMuogoFHwRpQqLJrPAIa/FQYxWevd25CGn5NS23gNgJdGRfu67YE9dtsurXrV2I/AJB2isLgpdPkG+VmJTx/mTcJ34e6sPB/NclUqHdkrs044IjWb8v9O3TMLNMI7oaDGppRzNSgMqgN4n9wtTcLG6cVABConlxqInmKUEMEz35OhkjGng+YnzucpeLrFHwQ5xBrDLUjGqXrmQOcFXxhrPU5ICELU8LDGtz5LA4WZLmVpRp2cTJ0cE/ik0OF3z+O0oFmTvE8nYdZ2tp7crO6ZLRukvTsU0dZWxfAofEDrILAZRkEKFB38t1gI2iTVODI3/ojhMw0sTRrAToVz3jVacfxw+Vy6TplUZHXKywEFGtmsgk0J9ByGTnwT87mEgRLOeFbeeAf3TaxpP2OblCM2gJi/bbwUyc0BvVGsULPOHG5uZwP0571hg2vd3rljfxhkuMViBwTzFfYRIH2KkHQlrE+Xf+ay6fyC7B4pDYNjjM5m7VRElQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VERKZ0l4Q1h6Q2xtRVlCd2FTNXZ1cjNSOUdhNlhwSHd0YkpKU1l6cjBLaDBV?=
 =?utf-8?B?Wmc4MGh0S052eU4rRzM1K2FoQnRKVGJSNFpXc1BzVE81aTlNQVBSdmFyZTlC?=
 =?utf-8?B?ZTNJbC9ZMTlQQm1TSTRZdE4yZHVGc08yKzhtakhYTVlBN1FQU3dQWU00NEdk?=
 =?utf-8?B?OTJ5RlFkSy9KS05kVTRwTndjSmNKbnVKT2tvbG94TVRoR2Q2Y3JXOEw4YlpQ?=
 =?utf-8?B?cGM2VkpxczRGbkpVcXFCQW5sNVVHRG5oam1kZHE4bXlPUnM4VERpR1ZtQjdi?=
 =?utf-8?B?cTQwNUFuOHRZeUNDWHlQZkdrb3pMamw4VGhEZk0vUkttOG1lSjdIMVU2TWw0?=
 =?utf-8?B?enlLSXdTeXg3Q05mSXZuYStVNVk1Y25YT3h1enpSOGhobStYbENFRkpqNCtQ?=
 =?utf-8?B?U2lRcnRPVGt6alNaZmpqZ3ZBUUZ4Q29NdFhGMDU1T1JvYWwwZUJwbStDMlZm?=
 =?utf-8?B?WFd0SXpVOUhTNVhvQm1yRXBkYU5IV0ZzT3BHUzh6REh6Ly90aDFEU09HT2I5?=
 =?utf-8?B?bDE2TkRPeDVuSFQ2UDI2MEtmcVhHRzNxSmZZc05uNFZHMVd6MWhOSjBMSXJl?=
 =?utf-8?B?S3kwMStjaEFocU5iQ1hMQ2RqZlUxQWppUkpGYjNnU3NXOW9XRDdpd2RkbXNZ?=
 =?utf-8?B?bzd2UlQxQ1BJU0gvTktjQm1vOWZSbW1TS0ZMZWNGS0wyMHYzODZVejd5ZnRK?=
 =?utf-8?B?R1doRkszOEJ2ZWp4R0xMUHRMN1NzVEMwQ0Jzd1V6OS9adHNMSDRRcnkwa1ZX?=
 =?utf-8?B?VW45eU5oZ28zQzU2N005dEl2OFpnUWpkY2FSa1VTUnYvTDRaeTZ6U3Q5Z1ZR?=
 =?utf-8?B?M2VhbHUwMS9kemNpZ2FFcXc5TS9TVllNQmJBcUpSanVQWUZKRnVzUW1hcFls?=
 =?utf-8?B?ZEtuN0h0bG55czhMcys3MjljQnZ1RzlnTVFtdXdOalpGU0ZQTXRuU0lVanNu?=
 =?utf-8?B?ckdMaHpMa0hnVGdkZmR2cFdDenkwbTd4WjlnMW5tUjQ2L205TGZGZmp0SmRU?=
 =?utf-8?B?d25RdEg0RUFRMXlCQnBjNmh4UHBTUmZPREoxVGl0TEFEYUk3KzI2VUlGME1i?=
 =?utf-8?B?Y0EzRkw0QWdNbHBjcWdzbFlKQmNaZUJUbEIrYXBRc2VDNllIR05pcXhZd2xI?=
 =?utf-8?B?aG1IS3FaRHZaeGo2U2xlamNuOEE5bjJMK2FWdU4rMUJQZmJqdFl3d2ZXdGFi?=
 =?utf-8?B?cExpSzE2SXdVSEpSODduSUlaMnNlVStJZ3lPcnFYMFNOUHhxZHp1TjFBMk9J?=
 =?utf-8?B?b01vQ2RUZ0E2RW1jNEgwT3ZZeVB3SHpvUWtuSVUrV2VyUXJjSk5ybzBZUEI3?=
 =?utf-8?B?Y0Z4UVNWZWtCTTY2bTMxQStqcE1OcU1lUXk3cVpQUm9wREQ0ckpXdmdKUytD?=
 =?utf-8?B?bkpUcTVzT1QvdjdoYXAvS2NXdWhYblpTc3V6MjE1VGV5bS9KRVBtRW5BeEto?=
 =?utf-8?B?dHM2YXJmbE8wS2o5QnB4VWhXUHd5YnBxalFkN01hTkVaR0xYbjhNcG5xR1RF?=
 =?utf-8?B?VUpHQzZyQnJlUTlnQWljNzFsWnpMQ2U3eXpSYmpHcGZXR2psUXk1WndocHVS?=
 =?utf-8?B?MnZJU2pWd2FRK0MzclFIN0lpWnpPbmcreE9UZVczSnQwT2doUlpZV1dmS0Ny?=
 =?utf-8?B?MCsxblNqcmlCdkVZRzhVV2xwc0ZQdFNVbVFEUlRHbUhaUVN2cytLTmp2aFdu?=
 =?utf-8?B?VHp2Y29LeXJiQUxnT2xDNVZ5QWxvOGtvSjByckpCSFNFVmZPRVZRa1drZGlI?=
 =?utf-8?B?T0c3QUxDY0QxREp4UzVHQWp0aDBrbCtMUUZZK1RoVVVHenhNTkYrQ1A3SURa?=
 =?utf-8?B?ZTIvYUdJT21pKzlxb29ZZlkvcmp4ODJoSXhMRy9QaERiVGJTSStlNkRHZG53?=
 =?utf-8?B?MHlieGg3Vm5kS3NNOE1xV0dyRklHUEFwSG5wakZLYWpwbTVCMEg5bFNQVktk?=
 =?utf-8?B?MnE5VTZnbi9yaFN5dUxYVnBBK05odzJRcGVVdm9zTWc4UnJ6Y2doTXd0QVEx?=
 =?utf-8?B?eUpDWm9wanRmcEIxR0IrTTE1anZmVlQ2dTRmaEZpeEl0TVpISndCTVN4QnlZ?=
 =?utf-8?B?Z25IYmFycjBlcU93cUpPSVliWWkrbGRlZDdvdUF2d3JWUXp0Zk56dHpiZC94?=
 =?utf-8?B?TGNNQnFLbnJnUVUvU0JrMjFzRGp6SGFZRWlFRzhCcHVrWFErNzlmSXlEVXo4?=
 =?utf-8?B?djhKQ1BZOHc3KzkvVXdOK3RLTy9Nd256TmdRQzFmUUZsSnhKeGxtbTBJYVhQ?=
 =?utf-8?B?d3pySThwaGpoSUFXOWRaSXRwUU4rZVJQMHNTc2NPZ00yMWZmQThhZEt4SDNh?=
 =?utf-8?B?OUx4RlQ2cnR0N0YzWkt4MjVrTE5QV0tISXEzUUtZaXViMytVcENqTUdrSnUx?=
 =?utf-8?Q?ni+A0xhR4IqRXWWWkZ1ltlt85LZ3FrL/pecT8?=
X-Exchange-RoutingPolicyChecked:
	aIzSdogJnSlGMkzprk2tMtYQpJ69cRH+13ibpUX0pOBThkubGSCvD5PjR8lMHHnuVJfsKP8Snt2KWXvV3dG+yoeMZEr6TYRDBQ5k1vThAiWkGxE6++DFluSMLpW6T+KbbGbaR3Rc+iv8VubXvpQS8XqRzwTYnIr4zQCgiob8EDVaCYdj/g7zjfjZen8igCIIrFfAtr/+hpovr5gKflBlcjbZU+GxeRK9xmsH9Z3eD7dU8yTMUAiXXjep+ft2auVFSlykPT97rtAQlEtI9c4aV+4M3YkDQbvLfD9gCaofD52nzqWndzedV29aEazkYlAcrTsOskRbB3bv12qnS/w4WA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	e5G9OwcWWzp2l5MVYnkgw40jkrtW6Xs7jZXUJd6pJNJGfYeQSVc/ax9SbiZDT3ktbo73btly/uP0wuNfCFsmBygzBqBIS2pDY50N1lE/34JgYPpktv3hkwdP5XzDdRidi8jKGZyEusVde5e6obMAQZWy6nuv4tqQ0oDoFEmgjuV/FqRfrETcUiJWc6O2X/bZh+2ex6xH39lbEYmYhW6F3G1pkeic+RvrP1Xm1G90vYdtchH2wfs5SIQoRSZGAkEsuWKU2AMW7Q/g+mepEYPiMgqG08uVUUvV4mu2/d8qWjE7HnZHNVnHmyrRD6Ru7LNEUOi/N4bOzkJe9DX0V6GHfTzJZ4mEfCdbvzLxxB7LN8ZOYo2ZFbZ87aRAJA+A76XvBJQVlnppHRXP0Yzd+rFGS/iNs8pZdZFnojpwmYd3pFFZnxpqq0C8HUcGEgT8zrOB4Ahlbl4O8/nvFMoHbD24crkpKTJta6mKVWpkwnqKFg3ixI7nZuiZ3srhonEFGAE+CbvOmLOSaCk86B2gYFnGcxhRBuq7ijKAsKGkcCMsRdGiEgs8TCWk8MS81GTNGNxw1aqnTXZJsEG7jwBQ3VbSr5ZbJ69fy97rtr0/o0s5/7g=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e939171-d62a-44c1-600b-08df4d7591f6
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 17:32:26.7243
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UWoIci3xlFb4DttCiDMUx7CVIryq4U++1r2KCFH2lobiFEbdO62J36GSBsykkS+823RoBqaEA2QyEONVqikjM8C4nbgDSeSDzTqhoHgmc9xcr1IDcRIojEiItHA5WjpG
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4714
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-28_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 mlxlogscore=917 bulkscore=0 mlxscore=0 spamscore=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611280069
X-Authority-Analysis: v=2.4 cv=RrtQvymK c=1 sm=1 tr=0 ts=6b0b102e b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=7Gl3-_t3PgB9XO-mQDs3:22 a=VwQbUJbxAAAA:8
 a=tAGQbYHnAAAA:8 a=vxeUAef9YOlrJFBe9WMA:9 a=QEXdDO2ut3YA:10
 a=lXWXidlrYx5KKt6n-8sY:22 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:13532
X-Proofpoint-GUID: 7NYfkWPnXyz05N5gwG40sprjfNMTXkvP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA2OSBTYWx0ZWRfX7XZrmZGDHVqU
 g9O4Uvw2no0B1S2dvXxJVZrY1lLSg247i3OgHxPc1dcg16IbVhHTAD7Bc2WznhtH7rtxaw6UsDR
 4YSc0h8ZtQauLv833uDYgezOgZU/0UUqooGEanZ0XehisjQstB17
X-Proofpoint-ORIG-GUID: 7NYfkWPnXyz05N5gwG40sprjfNMTXkvP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA2OSBTYWx0ZWRfX2Gk1aNGDbrrY
 zFxqpcEhbHQRv3Y7eSyZg1Upfrg3IcO1wZFuqrMhnqMJwFFbu/E3c1YM4FmEAlXhcZtQ08UcmTO
 vXNtV5GicweARLCxG0UXpzT+FImbhUMjy5vY101A+cv/eSJ54Rz7OkpTDxrbTF/thh0umfjKIAS
 syIqvZhpEEPEMouwuxrj0BZr2J7rHi9xPCjk8SjEIAJdffLEmFCFgO006LQKnb59Ba1rErZQ38O
 TZ1skhhHWU00yjY4xabZ7m22ix9ubuE7dskJtSogMATCYAPtj3SjyvB8OYMx72X82eCzYEmR7QD
 Qt4R4/OYOMqhafJJplEA6xdnAmDX1+gZtxZTfwpT2VvvKCSEEcBIxR1BhODKob/2dVkY2jjMXHF
 UgGzcbWG22kXxdc1QYeLh9ncTuDEZ8LN+4nauyLHqyGNjkM5237bQ2dpGzY8vodcYkygVFq1/Tb
 kWwFoZMTalAyjsWXlb+s+dqmMjtxuTlUFGO1tISU=



On 25/11/26 8:01 pm, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Ratnaker Gautam <ratnaker.gautam@kuleuven.be>
> 
> [ Upstream commit 83d0d5e0ca22233c75daf139ec0063b9d2ff1ac7 ]
> 
> validate_ntransact() assumes that the response uses the fixed 18-word NT
> transaction layout. A different WordCount makes get_bcc() locate the byte
> count at a different offset from pSMBr->ByteCount, allowing the subsequent
> bounds checks to use inconsistent response boundaries.
> 
> The function also turns the 32-bit ParameterOffset and DataOffset fields
> into pointers before checking their bounds. On a 32-bit client, a large
> offset can wrap the pointer below end_of_smb and pass the one-sided pointer
> comparison. The caller then dereferences the parameter pointer or copies
> from the data pointer.
> 
> Require the expected WordCount before reading the byte count. Check each
> offset and count against the received SMB length as integers before forming
> either pointer. Use subtraction after validating the offset so that the
> range checks cannot overflow.
> 
> Reported-by: Ratnaker Gautam <ratnaker.gautam@kuleuven.be>
> Fixes: 0a4b92c05ed0 ("[CIFS] Add worker function for Get ACL cifs style")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ratnaker Gautam <ratnaker.gautam@kuleuven.be>
> Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Paulo Alcantara <pc@manguebit.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>   fs/smb/client/cifssmb.c | 32 +++++++++++++++++++-------------
>   1 file changed, 19 insertions(+), 13 deletions(-)
> 
> diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
> index c893b9fed8a02..6f3f707e20810 100644
> --- a/fs/smb/client/cifssmb.c
> +++ b/fs/smb/client/cifssmb.c
> @@ -3408,9 +3408,10 @@ static int
>   validate_ntransact(char *buf, char **ppparm, char **ppdata,
>   		   __u32 *pparmlen, __u32 *pdatalen)
>   {
> -	char *end_of_smb;
>   	__u32 data_count, data_offset, parm_count, parm_offset;
>   	struct smb_com_ntransact_rsp *pSMBr;
> +	size_t buflen;
> +	char *end_buf;
>   	u16 bcc;
>   
>   	*pdatalen = 0;
> @@ -3421,37 +3422,42 @@ validate_ntransact(char *buf, char **ppparm, char **ppdata,
>   
>   	pSMBr = (struct smb_com_ntransact_rsp *)buf;
>   
> +	if (pSMBr->hdr.WordCount != 18) {
> +		cifs_dbg(FYI, "invalid NT transaction WordCount %u\n",
> +			 pSMBr->hdr.WordCount);
> +		return -EINVAL;
> +	}
> +
>   	bcc = get_bcc(&pSMBr->hdr);
> -	end_of_smb = 2 /* sizeof byte count */ + bcc +
> -			(char *)&pSMBr->ByteCount;
> +	end_buf = 2 /* sizeof byte count */ + bcc + (char *)&pSMBr->ByteCount;
> +	buflen = end_buf - buf;
>   
>   	data_offset = le32_to_cpu(pSMBr->DataOffset);
>   	data_count = le32_to_cpu(pSMBr->DataCount);
>   	parm_offset = le32_to_cpu(pSMBr->ParameterOffset);
>   	parm_count = le32_to_cpu(pSMBr->ParameterCount);
>   
> -	*ppparm = (char *)&pSMBr->hdr.Protocol + parm_offset;
> -	*ppdata = (char *)&pSMBr->hdr.Protocol + data_offset;
> -
>   	/* should we also check that parm and data areas do not overlap? */
> -	if (*ppparm > end_of_smb) {
> +	if (parm_offset > buflen) {
>   		cifs_dbg(FYI, "parms start after end of smb\n");
>   		return -EINVAL;
> -	} else if (parm_count + *ppparm > end_of_smb) {
> +	} else if (parm_count > buflen - parm_offset) {
>   		cifs_dbg(FYI, "parm end after end of smb\n");
>   		return -EINVAL;
> -	} else if (*ppdata > end_of_smb) {
> +	} else if (data_offset > buflen) {
>   		cifs_dbg(FYI, "data starts after end of smb\n");
>   		return -EINVAL;
> -	} else if (data_count + *ppdata > end_of_smb) {
> -		cifs_dbg(FYI, "data %p + count %d (%p) past smb end %p start %p\n",
> -			 *ppdata, data_count, (data_count + *ppdata),
> -			 end_of_smb, pSMBr);
> +	} else if (data_count > buflen - data_offset) {
> +		cifs_dbg(FYI, "data offset %u + count %u past smb length %zu\n",
> +			 data_offset, data_count, buflen);
>   		return -EINVAL;
>   	} else if (parm_count + data_count > bcc) {
>   		cifs_dbg(FYI, "parm count and data count larger than SMB\n");
>   		return -EINVAL;
>   	}
> +
> +	*ppparm = buf + parm_offset;
> +	*ppdata = buf + data_offset;

I ran an AI-assisted backport review, and the finding looks correct to me.


The backport uses this in validate_ntransact(), fs/smb/client/cifssmb.c:

     *ppparm = buf + parm_offset;
     *ppdata = buf + data_offset;

Upstream 83d0d5e0ca22 has the same arithmetic, but its header begins at
Protocol in fs/smb/common/smb1pdu.h:

     struct smb_hdr {
         __u8 Protocol[4];
         __u8 Command;

Downstream retains the RFC1002 prefix (field comment omitted):

     struct smb_hdr {
         __be32 smb_buf_length;
         __u8 Protocol[4];
         __u8 Command;

Both returned pointers are four bytes early, and buflen is four bytes
too large. Valid SMB1 ACL replies can be misparsed.

lets drop this ?

thanks,
Harshit

>   	*pdatalen = data_count;
>   	*pparmlen = parm_count;
>   	return 0;

