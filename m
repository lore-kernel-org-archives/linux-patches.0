Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795886606;
	b=19/l0jmlnbTBUA10m7gjDEBg8iMtCneDdEGzFFVzHumlD10Cfyru3gQJ6iw152pihRpY
	 L7gOiGbebNSrlPAigHJlzr2HrolUhD6rJMgPv4DD6QBn9TZWyA0KnZtWKo5P4rlgZp3i7
	 yMFKgarZX7WvtTe8WzeG5TZww5QWgQzLX3EknxKbSWCSi0zf6OtP1P7rxw/HzgIJ8gUdp
	 lADjEI6BBMCVoQ2PkWry6rOycBxj2+uSmI+uHrWK28YiGcPKYPaXl1TKwfgv4qmo6sX9N
	 OOoIe0GdkSlC7+Apr//Fw/jBIil66zwbYJxSRBh0TDOsKL3Pkj+DasKnCtv5379NTGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795886606;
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
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID;
	bh=Fb5hr3aVQFyVG3sK1Zp1p44CZbbLwkn1K7L74+qEYqc=;
	b=2hUICOC/ccPi5OSkKgzlG+O7KaRYDLEC5oRYdwocwLHBK8abV1Ulz76mEc6MQBbnwHzF
	 cbcvO0zLFxiKIAQcgU2AuCcGpD7kbxFt6vQAwVjZ/PEFIwP96eVvs/Ytl5yCUqsyQWYC2
	 jOadL0nnxXKSaq+ltogu31ttoDGtEKs+KjO5njsBryDQ41n6CIMYwpIT2E9DxqAygOEzh
	 yHl8gr+CFsckhgmyiWb3P2gDL6/lLnMCYvlzVsZKEXKd0ni3HEzhC96QLLR6SZ9wo0AUm
	 WGkIeLtabbjtVqJo17K7DjuBWrUbGta8l4A3RiDe5REK14X2Ab02RRjyT6HvfpTXIfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=rK1GXWsD;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=L0HEkpYy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8AF3606A321
	for <patches@lists.linux.dev>; Sat, 28 Nov 2026 17:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8AF3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=rK1GXWsD;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=L0HEkpYy
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASGaUsn856641;
	Sat, 28 Nov 2026 17:23:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=Fb5hr3aVQFyVG3sK1Zp1p44CZbbLwkn1K7L74+qEYqc=; b=
	rK1GXWsDfthUnw4ftLkPsS984Z/eOLzpWdbuvAoBYf82e0DYTXQpD5wWerg+PWgf
	0WctkwPVxI4VAhHSn3vQVgqqV0DFIGw3714qcM3bq1y8L8GHud7MRXTBnTx5zdG2
	Jsaz0j20LX32aCK7f5P+u9QQ+492s/5b56F1v4535Hj/ytxN16LZ7tBV5Tc8Conh
	JBhW7FeegDzOsIEyrPU6rdwLKFJovIDMdblB3Kz7xXS9iRyH363d5gUQbG5kB6mx
	CeyIUJfw0xueTsI/1yLmLcMkfW2+ihy8WH5933WEIpWkoKkTKN1nr+p64DKI+i4V
	tEtL7lVq2trRU2Y8V9pPqA==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7nhy0b7d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 28 Nov 2026 17:23:11 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASBbJZD1638399;
	Sat, 28 Nov 2026 17:23:10 GMT
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012050.outbound.protection.outlook.com [52.101.48.50])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4j7x85d6ja-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 28 Nov 2026 17:23:10 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SGTsVAOURPBaXpTMUFVDbAPj5qIgssqgRoVXK8S0iZG3C2bB/TjZW4p4xoSNW+wSt2obc1ectPbyK3TjVK/+E6fG9kh/MouFK/tvG9AkQSCeLs8hA1IeQE3W0x1O0Va9L9FeFloN+zwMVjQn+mA1kAG6RLo+vs7rSxlq2XPOJViXDpyNsLcUigCmmDIUc9pai2fp47cAr89vKxeIpcuNZq9KpjgygUF7GiQ1U7pavETBOhM5ZlQFVhGJnsVufIu3nUaOmkdvNs1Kh5hvZbMWzZs/jzklxRGNkbCGya2THhImNxu87d4jdHfAJyFT29nvL6vEcoroVWOoAhANVPqfvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fb5hr3aVQFyVG3sK1Zp1p44CZbbLwkn1K7L74+qEYqc=;
 b=l1Tes6m/GnGqnuDKJ3VSYG9pcqvtFaYDd+gP58dbIZ8nPrMaAmPw9Q/ks7b76tK01ecrsXWFW4I239mydeVb9AZKcZXqr8lS7wHmxh6ZJTrGND3l39GCFr5gX8/Lco3q+TuEopAE6GkolUkqFuGk9DbYC9CrO0NK6i3XoKmJp+flPnu/eche1SP9Rv1dU4NljRptaLyk9VhesmNVZN3KKFiT4b8JwZPIQffvLyEUusZ+djLhyd2Xus17qPu0Hem0/M5VayIjsoxb3pfiDsz4Fn0xybFRZEFCrr/6y7dETIQIY8+25ZHv183QV15CxMw9t0DwbV9qRbHsd9XaGlt+uQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fb5hr3aVQFyVG3sK1Zp1p44CZbbLwkn1K7L74+qEYqc=;
 b=L0HEkpYyu91fRkwdLPUZ7FBWldy9cZGZCZyUi5m14sQMKjBJ0gNmRlXtza43LRcKOI576NmWsN2j1h2Otde7+pouvN+ZWl69Q4U03tlfY+Kstjv1/oFSZggfs3XHQGzCvdfIPQiw7N8wSCW/yNQm6iHgiCGyJsYHb+uvkq62LfE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by DM3PPF3D2127785.namprd10.prod.outlook.com (2603:10b6:f:fc00::c20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sat, 28 Nov
 2026 17:23:08 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0662.004; Sat, 28 Nov 2026
 17:23:08 +0000
Message-ID: <2def57fb-2b81-4208-be31-efafe2e78734@oracle.com>
Date: Sat, 28 Nov 2026 22:53:01 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 205/816] ipv6: Flush exception route while replacing
 nexthop.
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
        Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, Jason Zhang <jdz@google.com>,
        Kuniyuki Iwashima <kuniyu@google.com>,
        Ido Schimmel <idosch@nvidia.com>, Paolo Abeni <pabeni@redhat.com>
References: <20261125143849.205329330@linuxfoundation.org>
 <20261125143853.940033836@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261125143853.940033836@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0086.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::13) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 51e2cf52-9c5f-4d16-597d-08df4d744505
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|5023799004|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	+GPnZtJpLjDg5MXGG/r8eXnAR8ByKMcA6YBgw3hfBb0xLMjFDGrCrnILtee/jhO7DoCSdPfJAye0YS4COTcNoFXI88S6M5Icea5vKCbplr6U/bYI07YX0RvzrAMKNrkD19Arf6m+mJg9WF35WqBAyOd4yR7b3XpCL1tPjhwjJlFsOoMfgTUsfu2lM2FBHhb7BlnjPJ4dFV9eNPP8j/EFUhCZOyTkFY9ToPy+n60CE7CMB4+B8XkOU7LNlj2xzKD6xtBhdQJxO6wDZ9mlqdbqnHaX2dOjRlJYaC+7luCESQdz+2Xhqtbl+MeTJORFuc3eqL5dEqJIernSFD74fWFzAWDm6QAARBhEt7Cz+k5SVoH7oTvGYoQxrO81DyWm4ATJtHKSZB5eXvY40RRJlz9+FoyfAl8T7QjB5b5KgdBH6TT06XRsh+7kG4iHccWjNVTIshQLppzO9nHWwq0++xuUubJT9GSusj5m/T/RC+JtXMqvtYpwgHjHzsxQVVWRBjgfhtVYU75a9jYkUas8Ov7r7LoZCZNCS9G2KLQ4HyP0gDdUGfGCFVtX4t5SGMWIuO42JtWYOnR/UoH2xWP+pIy+XExCgQyzdBUF+afK547TQ7uLNb6nQF8znHtKzcZwvYGH
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(5023799004)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NUFaSlRRekNSMVpkQmhoVHQ2dTFHdUpMMUQ1Nk84dTVBOWNWSElaWUkvT1Jk?=
 =?utf-8?B?L0ZtcUN3V2lVQTM1SG15Y3JUWUkyTUtLTFNrOGp0ai9CNjBrVDhoMS9xZFVi?=
 =?utf-8?B?aTZzZHBkeVFUWDYveFFqMEhVNVJPU3VrWSs2b3RFS1B1bStwL0d1VlJpNC9I?=
 =?utf-8?B?R2VyeVR0Q1dIcjdDR1lpY1ZCWHNyZGxWZVpKek41R3h2ZUc0VytGY0hVeWpy?=
 =?utf-8?B?NlZBTms5dEJoS2srdEFKb1RudGJud0cyWEpyWHhaZUdZcXFzRndlTG1XRlJy?=
 =?utf-8?B?cjFmVWkyU3VEZ1Q2WEoxMTN5d3pKaE5INnpsRnhSaXpWakRub1RmMmxBN2pj?=
 =?utf-8?B?ZXV5UmZwM1VwSmxVclgxaEFOOUFhRlRhQjRvN0VYbWQ5WEo3M09GRDd0bDhZ?=
 =?utf-8?B?Q29PeWJQbVlKQUExMVhjd3RrUlgxQnlpeHNONzlHQUwwMm1TaFlDZWR2dU5C?=
 =?utf-8?B?UlNHWmtKaC9UR2E3SmhMZ1J6amhsL0NLQWMxS1RMaHZva3lUdy9KZW82NzdD?=
 =?utf-8?B?bkVoVk9WdWkxNWFDR1FoNlVFQXNnc3VLenFoNndENHJDWTBTOU5XbE9Ddkww?=
 =?utf-8?B?UUpaaW5XZGxDU0RLYWJ0TFloMXJqSm44c0FhWllBVi96ZVdSSGpoK0FBSjhm?=
 =?utf-8?B?bGxmdnNaUnIwWnV5UmdacFB5cEtING5sR2tGL3Z0aHNha0Q0ajFhZzlHLzZX?=
 =?utf-8?B?NE9hOG00Nis1Yzc4OXplWnNCTnQxRWxwR2NLUFVlZWRYM3NQTzNlckxMSGJr?=
 =?utf-8?B?TkVFNFZyY2Y4VWFuVDdSYy9oT3FBeTBwUDJHTVJiUzV5dVlBWHZHMFRiRE8r?=
 =?utf-8?B?K25TSERKREtnK1Z2NjZSQzBRR0NidHRENU1VUzNHNVpvNlFkWkU1UzVnTU1p?=
 =?utf-8?B?LzZWRmx6NGdibWwrVUtzeW5VTnlES1V0VEx4ZXlES21VNlNqZElGVGZ6Sk9C?=
 =?utf-8?B?QmNzNUUvMlYxY2pLZWQzVWVSVXhhWC9TOHhBczRyM0xLR2Z6RzEwVmlSdWRP?=
 =?utf-8?B?amZqdjRRR29ib0ZQVGwvQ08rWnltNFZCSEFEcGoxSDY1MWwyRnI5dFFCK2E1?=
 =?utf-8?B?U1E4VmVEeko2RDJyMTA2dUNVRS9mZkxMVkJRQUFrdXlId3NPSHloSTluZ3Za?=
 =?utf-8?B?MXZIYlhvOXpzUENvZVZjb1JKYitkeGlEZmFYWFkrRHVnV0pHd2xLYmlZSVlH?=
 =?utf-8?B?ZzVIZFNtUmVaVmRJSFl1eWtVVkJhSXhoWG1maWcyNEdEbFJmT3F5cElPWkg2?=
 =?utf-8?B?SVoxZFpqY1VlenUyZzdVbmUzVHlITFlkVTZueGdOcmREYjBXcUJmYTQ4VWRi?=
 =?utf-8?B?OFgzcjNRRGZQUDdzaWFUYk9sM1pvdjl0WXFmNXBRa09YbXc5eFozV2pNVXNO?=
 =?utf-8?B?Z3dmamIwTnUyYWFBeFhqU2NvRzlWU3dZOVl4NDhTT0JJZkdQeU12a1dZd2JE?=
 =?utf-8?B?eHRBeXJIL1Mxb3lYb0UvQ1MyWVgyRytlbWYwcUNMcnZ5bGhucTJQbXRrUW9L?=
 =?utf-8?B?QzBlZHkvMUdDZUFVdlhtWnNybzRIcUFCSkJiOXgvZTM2NGFiYWRnZnBOajN4?=
 =?utf-8?B?N2hEN001bXE1c2tkczRBKy9hSlJjRUNySENsYkdQczVoOEc5OUZaVW5hSHFF?=
 =?utf-8?B?RHluY2grY251V3hrZEdQVkJOd3I4bHE2UVpHS0k2dE1sK0t6S0VaakV0ZUR6?=
 =?utf-8?B?NUd0cmFkaXRuSkZ2UGpiWmRacmpYNVBYck8yazNUN2tHcEFqQnd2VUs2dnZu?=
 =?utf-8?B?a0NzSHJkQ0EyTWJnUnBzK3Y1cVdFT21UOUNWTldXMlNMTGVHcTVOb0wyYWFi?=
 =?utf-8?B?dUZsVldLUXJNeCtpOWFmZGRCSnl2S0VmV1l6cEJFaW5xbm1MQnd5TExpSkl3?=
 =?utf-8?B?cHRCVG5SK29RL2JNWVVzYXJSVDkwTjhTTmV4UEpsbUt6QXhrRjBWRldma1Nq?=
 =?utf-8?B?N09uTEg3SWFRWkNxVDZ2eXdhcklMNnppdDB3T2xodUdIMnlJZGVYQUxrRnRa?=
 =?utf-8?B?RjRmSHdpa05yOGZacEt5anJESkJMbk5rYWtkT0FMU0hJelQyNTRGN3d4akhW?=
 =?utf-8?B?cnZhWmpFMlNsZWEyc25uTUlENHpwdWZvUDhrRWNDdHRsY0ZjbXg5aFF3emdG?=
 =?utf-8?B?b2lka3RjSi9JSDRreWlSRnAvVjIrcUZ5VEZRVnZJK2t1Y0NNTmIrcXo3RjBa?=
 =?utf-8?B?RjNZVHZwVjMyYlVMYk1NbkdGK08wZjNjRy9scnZOWDZQbXA5WkphMjB0YjlE?=
 =?utf-8?B?dzhlMUI3eGxtYjhVWHNySDdNNWxneE13VzZKeWUrYU04akEyQWdzNS9qdXpm?=
 =?utf-8?B?cUhZNDFBdmlsc1pOelV3aEtZYmU4UEdvVkpBU1JGc2s0alY5U2JpQlA2L2h2?=
 =?utf-8?Q?/d5wiR4auHj7Xiq19LNefObceaZdMrNYSqBuT?=
X-Exchange-RoutingPolicyChecked:
	hbgwzn4LUPrU216Sr7fnFlsHGnaK3d0m9y/MQ4syE9z6Le5T6m8NVM03UBiEF28rgDii4wXXeZW0X83LXNFIN92HrDxCv+K3nt8oHyxhxrIf8XfeuXhUJfaOmYKMcfHTmRyVvuRp/xMurJ/Rr1iqOlexZhaIluZY3MhF0bbqGAwkVg5TmAXlKdojCTMpWeJzF/rCIANRLcio9GFhvf8v5qMLr6TZK2rt9Unipnj0O4h8DVxm5+E+4f48yuDp2GYNx50Mb8KELxX2xqiPA9pydVYu/9cysXYTeUy2AYGIaD0y5IdithuwYuDzZSY4JVwxTAPFM1BlfFYtUIyt3s7Yjg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	ZCOd5mxKtYDIDq8AcVjWh94SBaRnVQj2iSbwvKdZY4x5wxhD0TUMWJkwgKi+JXYNT6dZJVbEtUIgB6JyFKK5cB/ZDmOmQK+72Ou9z5xOD9CPJe2AYe1xLQ0xB2t1pJ9EOcYYaLbQiaMj+LWy5rovA63FgSoeEzVCIDkXdq7nMwCvvMJda/ekKXKNN+1bUTgGB7ywLgxsKSp1sugBVXwXq5mAC4SnG5EBnxC7bNbMFm7aDDelRFMxEAiCQN3C1pBHL+eenfjKmpKg/dETckdu4vT5JSbAgG7nbxwkLdymOcf6jiEMNqNjSWje3fb79JGmmxvDlUmYtbcHmwbfS4CjfU7zO49IJGoGI6ntpxOTO2k2462XbiSWVn9QJzXGZOzhIh3JCnVLcoir04EuWHgukgic33fveLFUEAjGT0ZkX2m0u8CTlJIkhDkEl7EevKtETZiiIP0CpVmXY9g+YK8VM86rvvSNGmHXUC6oZkqY/TZR93ug2HQFaFljE7gd/tiiWvfni685WV0MS0AHY8UMmFTD4CwRUOQ8odEt+AgyCh/AemNsVbRa/EOu+DIrfl3Mu3mF9O7c+2aCrGZsvvpWvUyR88oX6dYxoQgVw5UeawI=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51e2cf52-9c5f-4d16-597d-08df4d744505
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 17:23:08.3399
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JFeY+xQLkxfEq5e8HxkCGvz7r1biMld/G5weB036EWuw28C+2ZkYaEvwVrB825zlGhEkyVYM+S8Siln8rWBMcFKcs6LsXiktJKm2Q4mO+wU7u+olmZdVzI9z2gA6bkI7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF3D2127785
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-28_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 bulkscore=0 malwarescore=0 lowpriorityscore=0 mlxscore=0 phishscore=0
 suspectscore=0 mlxlogscore=999 spamscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611280069
X-Proofpoint-GUID: g-GpD1YFqCWJLWo3FHMoe5G70LLSUwH3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA2OSBTYWx0ZWRfX3xP83yX3ZuIV
 lz5KZRsoZBTlabD4HRhACpspe4XgGdxm4m5eVqWJXDqwZLvYZ8qtQ2AUIzJUvVs2DghJeU6H/W7
 SdEs0pyYlt1a/AkNLO+ZxbpBNI/js8vGry5xoknrQZ73+UtXigzG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA2OSBTYWx0ZWRfX4E77RHjbGuUG
 Jsy39Qg2xkCBneAhmTaUk8KOCj9kUND42vVB2Y53bNKxgumlR0fbfKRsUXQFPgnbMf6PR86Q7Eb
 Cof01AA0Xw0KwKYXnq58QflW27U8j2yOFOO5f6jYa7jUlYP5ZxyTaS10ClTsqNLlnlUgXJlwRK2
 WfZv+mH1BnG1ThsgbGAGxDpxfCu23CxhvsY76WOD2WJ/Ip+JhYr0sNdELnAcAYRQ2WGqnghB1FG
 BqWVpOxuetuJcZZQ3iq0aSmfh583uPuWqoSNoBMFcIoOaZ4Nk9GiN4h9iGgKH42xbVUt+kuLQJX
 j1O1Sb27257iMx7wsQ1o7egxC5f9Y79w6NAa2j6kjaa2+Hd0lPGMUX/EGbbiHo9HgEX6chc4dqZ
 iyiXmYpGq1jjxbWureG+9ewgs6QDmfoRbFX8wPO86UsYgtCqITFA12v8jfX+PkYlp6H6R4jKdnU
 5XDCmmAeVu8ST8HaAIw==
X-Authority-Analysis: v=2.4 cv=RZ0FmFtv c=1 sm=1 tr=0 ts=6b0b0dff cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=RD47p0oAkeU5bO7t-o6f:22 a=bC-a23v3AAAA:8
 a=1XWaLZrsAAAA:8 a=Ikd4Dj_1AAAA:8 a=20KFwNOVAAAA:8 a=VwQbUJbxAAAA:8
 a=LDUav4NAUiQGNvPV1wMA:9 a=QEXdDO2ut3YA:10 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: g-GpD1YFqCWJLWo3FHMoe5G70LLSUwH3

Hi Greg/Sasha,

On 25/11/26 7:59 pm, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Kuniyuki Iwashima <kuniyu@google.com>
> 
> [ Upstream commit 9401b428b5d4dfe1fd5752973fd02b4e9cd05536 ]
> 
...
>       rawv6_push_pending_frames+0x503/0x6f0
>       rawv6_sendmsg+0xdf0/0x1310
>       sock_sendmsg_nosec+0xde/0x130
>       __sys_sendto+0x27f/0x320
>       __x64_sys_sendto+0xd9/0xf0
> 
> Fixes: 7bf4796dd099 ("nexthops: add support for replace")
> Reported-by: Jason Zhang <jdz@google.com>
> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> Link: https://patch.msgid.link/20261101064418.2055158-2-kuniyu@google.com
> Reviewed-by: Ido Schimmel <idosch@nvidia.com>
> Signed-off-by: Paolo Abeni <pabeni@redhat.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>   net/ipv6/route.c | 6 ++++--
>   1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index 3af35b9728459..ced56c191dd73 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -3721,9 +3721,10 @@ void fib6_nh_release(struct fib6_nh *fib6_nh)
>   {
>   	struct rt6_exception_bucket *bucket;
>   
> +	fib6_nh_release_dsts(fib6_nh);
> +
>   	rcu_read_lock();
>   
> -	fib6_nh_flush_exceptions(fib6_nh, NULL);
>   	bucket = fib6_nh_get_excptn_bucket(fib6_nh, NULL);
>   	if (bucket) {
>   		rcu_assign_pointer(fib6_nh->rt6i_exception_bucket, NULL);
> @@ -3732,7 +3733,6 @@ void fib6_nh_release(struct fib6_nh *fib6_nh)
>   
>   	rcu_read_unlock();
>   
> -	fib6_nh_release_dsts(fib6_nh);
>   	free_percpu(fib6_nh->rt6i_pcpu);
>   
>   	fib_nh_common_release(&fib6_nh->nh_common);
> @@ -3742,6 +3742,8 @@ void fib6_nh_release_dsts(struct fib6_nh *fib6_nh)
>   {
>   	int cpu;
>   
> +	fib6_nh_flush_exceptions(fib6_nh, NULL);
> +

I ran an AI-assisted backport review, and the finding looks correct to me.

In 6.12.120-rc2, this backport newly flushes exceptions during nexthop 
group replacement, permanently disabling an existing live member's bucket.


In net/ipv6/route.c, fib6_nh_release_dsts() now calls:

     fib6_nh_flush_exceptions(fib6_nh, NULL);

On this branch, the flush also marks the bucket permanently:

     if (!from)
         fib6_nh_excptn_bucket_set_flushed(nh, &rt6_exception_lock);

Upstream 9401b428b5d4 only removes existing entries here:

     for (i = 0; i < FIB6_EXCEPTION_BUCKET_SIZE; i++) {
         hlist_for_each_entry_safe(rt6_ex, tmp, &bucket->chain, hlist) {
             if (!from ||
                 rcu_access_pointer(rt6_ex->rt6i->from) == from)
                 rt6_remove_exception(bucket, rt6_ex);
         }

Group replacement flushes members that can remain live. If a bucket
exists, later PMTU/redirect insertion fails with -EINVAL.

I think the needed prerequisites are 0346ec2f080b ("ipv6: Prevent 
rt6_insert_exception() for dying fib6_info.") and then c66d93e68728 
("ipv6: Remove FIB6_EXCEPTION_BUCKET_FLUSHED.") before this change.

Should we drop this for now ?

Thanks,
Harshit
>   	if (!fib6_nh->rt6i_pcpu)
>   		return;
>   

