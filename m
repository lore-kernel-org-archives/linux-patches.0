Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797537053;
	b=JMsppTf2JvUa4htWlhlR8LfTm/mjL05Mb8GndK62j/kSQ0DX3sn0adaIv9tEVOGOjcvp
	 LGVgCH4KpnLCOFGEEaKRsLl6SaJ4I906jwS5IzNepc4U/DvLSWr0f2qvt5WUTbrCDkRgy
	 9YWE5tHXkHkHgZzy40FIk6WatryMbsDRcvsir2TvVPkRNVeq5t7ljFwmqjACPy7D4cb2D
	 TQjBNA7BknfRS3QapJmyABbYtc9/b5pUUCfYS+clMYN3GxCvVdgxphzjSgtI1xNc41MoO
	 0cZu07Yv+VxK6qfMF/r238hx1HbPzR55SvVJMuBOR76ON/Y4f43kN4MiaDuIaXb0LZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537053;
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
	bh=rv8NOXmysV4XBVHoL0DU7niTQ7G5Lc50cAmn58m3v2I=;
	b=OXX4gwK9cW2wyIHK2uj/r4efzbjC1QteSW8z7+C7cvn1pyeZEJIQD6PoOj0nkhl4yjye
	 v//dP4lJ5oPA9WS7XXXKind47A8NXH/xEPd6cN4v+hXbmgMik1bABQWfgq3DZV+gfQtoX
	 PO1ppxbBV/GTfQkvIyuq62duyQ14ZSYDRbn2OjkSPMBskaxJD16V4BP73ZMhdA0ZO+oww
	 9WAU0uPMzjNJbsbBL7U3o0PdWtknpX04QY3OaMOiLItjny8S7VVuGF5N6ej/wNUXbxarl
	 gupJt1jMvmSlLuhB4nuaPjsDhMT+S00m6m6KvSSejdmvIfQ2KEqBSPo5FxoVAXa3fSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=YcJJWRoc;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=J1HT1S7j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA76606A31D;
	Thu, 17 Dec 2026 19:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA76606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=YcJJWRoc;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=J1HT1S7j
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHCWtqL3623031;
	Thu, 17 Dec 2026 19:50:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=rv8NOXmysV4XBVHoL0DU7niTQ7G5Lc50cAmn58m3v2I=; b=
	YcJJWRocelZVIyBYt3m0itqKtdpHKZQ+lz9T5hag0XXWzoAUE2JHnRSWIfXBp7i8
	0+2ugyo1YPYuDbHR+TmI3MoD65R2BR1BV3byxJXoR2Sd+qJUYv39QcPpY8pFgeT/
	O+R8T7/4nA6nJksexnlQ9PKETjSf8dGh5R1vopgsJeJR6uMEsUx8OUmkRDKgpOUY
	dg/aeQzAMlAm1utYfTvlLTHzkvE6rrGjJSTIb+yXVMgdVBWJekxVoX/uUPqzmWmq
	YEacWXaCvZNRKiaga9lqBDZPPUsRJb/p+EeMNDzNkBWENK4nMTpoqnPooge4/gzM
	OOnV7P3lLVY08nA3s1vpWg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgypu8uj1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 19:50:39 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJgUds1907616;
	Thu, 17 Dec 2026 19:50:39 GMT
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010003.outbound.protection.outlook.com [52.101.46.3])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jmp4pg6qt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 19:50:38 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pyl7l5+AhPFIOFPFQF3b2Ro71x3XllOEiL+wj3nqR7CQwkO3kzyfpOlMdiM6ly8agSQcAa1KN0GZ092riqjK1EE9lUKIe97J13/aOcyNgUdzjhI/Tz69jpEH4qhz5Xy2VDnGcNGzIcd6alIHsM0xV1GSiExyG3albZpjqX57Q8H2fYZ6l7y4YlhYtu/YQHhmVfemVjxZC8EiZ0rxug6zFPENTSvuF+ObvsqElUlWW01SsDLNJB4O9O0t+tm+aMP0aZuWlSr6+BcDs6Ml0JI3fB04zDm1eX/m1sUxHNhUYU8WN52Hw1O3w307TF7jQ0vJ4gBoKZd5Exc+LiysWayNrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rv8NOXmysV4XBVHoL0DU7niTQ7G5Lc50cAmn58m3v2I=;
 b=Y5n9XJ7FFZeWcHh2+GpFt7qAl81zHP4JKZnWFnmXjWKpuLPT836iCCLmkG2yZqKpI3tE2ry1kOWFhFjBZ/swRZj+OFE+tcpYkMxmBvrU5ALO7O1DJBqQ4rbJuVL9G0Ywya7rrCXFOR5niwrizDz0E3vd7KL6/7CPAC1RI3JCqRk1r6mJaeYG74SlpqOLFvg3yauX7BXnSJ/bstNix50ax6tnCQI7fpsF900/taLdQfSrdF1E4+PNztaESI+z//ZuSVRQt+ZPsBMOYwb0PByT5WADS0srhM8nJG6sUOOzTH1dUI1FDMM4oUj0ZnMlMIY8q7SBA8V/MZupIxfRX2neww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rv8NOXmysV4XBVHoL0DU7niTQ7G5Lc50cAmn58m3v2I=;
 b=J1HT1S7j7fkvdNHqWF5NWUTpw56o2W7WxH8bRHXn/jmtsVJyyZ/qwnKj8nSuT3q3N1vt4DPclpZproOxC4Z1oS14cDBMsK51Vl6E9Tl4rhsLspWScSFmkD98xCW6n+Eq3YhEYGEgba4o28wxgHR+6HHev0B+QY5ZMKgArcG7xbQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by MW4PR10MB5751.namprd10.prod.outlook.com (2603:10b6:303:18f::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 19:50:35 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 19:50:35 +0000
Message-ID: <2c9acd14-dce8-4405-bc35-38e4dd2f809a@oracle.com>
Date: Fri, 18 Dec 2026 01:20:28 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 422/747] arm64: pi: Add an ISB after mapping the FDT
 in the initial ID map
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
        Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, Fuad Tabba <fuad.tabba@linux.dev>,
        Ryan Roberts <ryan.roberts@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>
References: <20261216145305.510565757@linuxfoundation.org>
 <20261216145317.435118694@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261216145317.435118694@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AU1P273CA0017.AREP273.PROD.OUTLOOK.COM
 (2603:1086:200:65::7) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|MW4PR10MB5751:EE_
X-MS-Office365-Filtering-Correlation-Id: 55cd404f-ca8f-4573-0f44-08df5c77044f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|5023799004|4143699003|261009223027099003|56012099006|18002099003|22082099003|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vEo09DZHAIyi6u6He85mKIZHSlrTlR1kJdk543UVSwjTR4FTSq1f35MdmCOxEsNZOx9HDpWiuPAnn9/H1pGd9bguL2JG0SoA1NOTy/cWzJxwBp0hzwJiWJHoodhMENUpiz6AinZG8csldCZWD90frT4+wUUFqClt5u674VQV/gAXmSXQpZA4UiadVGkxsWU7awe+R5yPX5eQsML+lpM2b72znfImv56RLD0/13SM17kmIn3CnHnPtVWMGqgZA49a0e/EUM8gCa6NJI3lycyd6Wvc523fG6l1enfaVwN11CHcG8Lz8GGTJ1Gr4s/5W7G1LTSjtjt5AEqyG8sGmtZM7kYWeZNgdC37EQ1Wro4ytBDYqKmgAk1sJ+SOWuA4tcxZ4V43CmTbb8ifXV2xnXjhah2EXfpYYqco/l9QzcKiTyM7feWrrVji/djwnHUQnjbpteZRpNmz+yPvBOQDyrTQhT3+M2WbpE/nwANhW8XpBXp0y4ocLNnkiWOmHFu0FCCpxAzt+xPdLh32Bf+61g25tjSwQziPw198EN2yqRERYR2yKik6jo1nvrlW2yYpydgdrUacg1NAMJhxIwIt6+INK58uUXpE4XEjc+bB4QnoQ4eeQQ65nm86t9xN4iToJkMmbuBLms/cm8o130bOWmoXh68Wiw+jZS9NVNkbCh9RRfU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(5023799004)(4143699003)(261009223027099003)(56012099006)(18002099003)(22082099003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MGgxc3l5SWd4UHNyT2dMakhFbUEzN2NFUFRJZENNTUpWREwxeDB0cTR6QTc5?=
 =?utf-8?B?anNwV0t6RSsvcnFjNHVScEhsOW9wTEE1K3ZwQU1weTZUVzRRZGpWd0V4cWlT?=
 =?utf-8?B?NlNGbTcxQlgxeWRkQU5ZWEJTdmdVNXBVNDY5cEdxS213R3lUV3RPMmp5Yk90?=
 =?utf-8?B?NEp0clM0c2tPdXQ0Y0ZUaXNMdWFXOXZqRzJNcmQydjE2ZVFGUEM2dFJyT3BX?=
 =?utf-8?B?ckFianc1NVBkZmxSV1YveE16dVBYMHI4cHdrMXBack5xdlovOHY3cktJWHVJ?=
 =?utf-8?B?YWtXK2Vwd29OdEg1d3dLUkEvd01NVm03WHlaTDJOTzlDdVpiVlBROUF1QWRT?=
 =?utf-8?B?LzBZcFV4bEVVd2ZJZmtjVzgxd0YvQUprZTdFRTNCUThBR1RsRkJDVEdNNzZ5?=
 =?utf-8?B?WkUvKzFvRkhVeDJja09hdGV2SE1KbDlTTHJmS0hFN1VyU2V6ckozMXZRamlU?=
 =?utf-8?B?cWZubkY5Tm9GVU9VRnE4cVJUQzNuTWZjR28vQTNHeFlCT2hwclMyNFZ0NFZ1?=
 =?utf-8?B?REhEWUo4ZndlalR6LzlkZno2QVZDZnpTeTZDbjNxeHBRRHRRcmR0T3NOWXVx?=
 =?utf-8?B?R05sNlVvQ0dBVW9xcXlpeEhKU3ozbjF0SUhLVXlxaUpzZWhDZjlFR3JGOGlu?=
 =?utf-8?B?Yyt1THBwTlozQzk1ck0xc1AvVnNEUjF0aFU3WituaCtVUmhDZW91d2kvNEUz?=
 =?utf-8?B?Snp6eDJyTmtJbGZ0V1d0ZG85MlZaZ25KTjd6WG04QUlVaGlJS3E3a3phSVNN?=
 =?utf-8?B?ODJzUjdBSkF4Q3NlKzcveHpVaVZGRitGSXRoNnZqbzM0RjhVNWg2M2wvY2tq?=
 =?utf-8?B?R2R2bFNnWU1hYWFHc1hpUjVaWldmMCt2Wlhvcm0rUXU1dVpWc1Z5WjdoUElS?=
 =?utf-8?B?V20xc0JTTFZMRDZLU1JMTmY3ZmcyK0x0M28wQzNNbVB5QVpmOStMVmNKUzVP?=
 =?utf-8?B?V1hrVDZXZWlWUWlDWEJwRlYwaWc2Q1FjaXIvM0JFeXo3UlNldHkzbjdFZ05N?=
 =?utf-8?B?MTkrWG9LdjViUnR0OGx1Q3FsMDNPOUFTRjQrczVLMlkwa05LdndxVUcrSGo5?=
 =?utf-8?B?ZWZpZllNQlRuenQwc3J2V3pVV1lvdm9yWWQ4V1Z6YnBRTitpNGMzYW4vcyt1?=
 =?utf-8?B?bkZ6MVJiZEhvbG5OdTVicGRoaC82d3FpZmlYdWpuY3NZSnVxcFhHQnlCWENS?=
 =?utf-8?B?ckpZdXNaZzhDSmV1Q2VCOVUvL054TFdvTUVhenZycXBsNEl5dS9BV01qYlo1?=
 =?utf-8?B?N3FOcUMzajcrQW5FdDltVHBOcmdVbEVqc2ZBQzdlQmRnV0RKT2RUbHB4Z3hR?=
 =?utf-8?B?Rm9NdHAyQnVnamd5Wjd1aEJLS1lPSnZQVVJzYW8xdG9nQXF5R1BTdEdZTnJ0?=
 =?utf-8?B?UkhIZndSZFhqTHlnaHhQckk2WWpJK0c1MlBjdi84MFNLNE5hSXFudlRtMHF3?=
 =?utf-8?B?ZVoxLzBydys5QnBIbVNPVHh3SHAxM3FGNzNzSWVlQ1VkR2dhdGJXU0F0Vmdu?=
 =?utf-8?B?RlJ6YzhiWjFwRWtjWmo5OXRCbHFlb2tkTS9qQ00yRmdma2lBVEVpa2tXY0R5?=
 =?utf-8?B?dTBaZ0FLV1c4aUN0SmhINjJPL2diUG9LL3FDd2VsSmk1cDJwZk9XWGI0UGwr?=
 =?utf-8?B?Z0FlZk5lTlFkUlZoYkt2ZnA2eVk5a2I3Q3hvWnFqaXZSeG9aTUpuYzkrNVla?=
 =?utf-8?B?b0FoUGNWRFVMZk5mRjNnRUhXeW1wNVFQL2h1RlBJc1V2S1lzbUdYZzFlUGJs?=
 =?utf-8?B?ZUR4dnIreGVTR3RpNEhTNGpkZDRjREQ3a0xZc0tjRmduYlFId2JqY0VwNG96?=
 =?utf-8?B?ajFSNUFoRWxXd05CQjdTKzlXbm5GOGloYkx1SnlCd2pFVVZaRituM1MzbUpy?=
 =?utf-8?B?bXljeXRrc2thYVhxMUdEanlGT1E3R2RkcE9KdVBNYlhocC9hcHZQdCtoS2Fa?=
 =?utf-8?B?YVlIZmJTZHVoODQxZzhKcGhadm9xSGJEc3p6b1FMeE8wNEg2Tkl5SHl4V0NW?=
 =?utf-8?B?N3BKSFZLall4bndPekxReGViWm9LWUhjQ1RjNEhnQzJDUS84blN6S0xKaE5M?=
 =?utf-8?B?YkJNbmZ3T2N4ZWt1Y1hoTFowNUNzaXFZdWJTNXRWbG94SUdMekQxMk1xOHpN?=
 =?utf-8?B?VmUzbXFLQ1dPaWQ0MTArby9tblBZbjkxL2RGVXNiOXUyZmJ5RmtzY3IrN1Iw?=
 =?utf-8?B?UmpkU1lIaVVib1RJWUtZVmNRb3NpYUpSVHJseTZ2WjY0MlJ2RnF1UmI0Zi9I?=
 =?utf-8?B?UnVxbHpiV09VZDBnNGJFZTB5aVhQVFptU0tBdTAwTXJsVGptK2RwQ1BxN1Q5?=
 =?utf-8?B?TkwwOEtQWlR0WEVUUGxJbGI2aERtNldjWlN6MlA3VFpMb1ZTc0p2QUp0c2Y0?=
 =?utf-8?Q?0u7kHpdtoNF6P0qazbLCkwYNpBFR+tmZFqZg1?=
X-Exchange-RoutingPolicyChecked:
	oU9/rigon34ibNLhgG8WIbOUZ7la96zUpjfr0JbHgMGRF5GFo8FbiPA8CWjbMCzEcSkmbsNuBN1kyP6YsUPRu6OY1M+u0fVWAUdnEYLxg8z9TvGwc4WmVyIAV9oLRt7wGGkIHwfo1Q9/NniWPJRtHCx41iLhzrHdyRfhDXLUD4vhK8aXi+/gJCyoJdl+u98RovMy+x2kaAHO8q1xZe123XuUaUEDD7QSrd1NVCw7mwMzMCACc9RvDc9NXasemkQT54b+eumboYrhjtiZ/U98D+nHa+6RpmYA+vktNkOYBz3l7i3olnvEn3p999fEW1r4OTiB28Wqgi3W7SUjceNMzQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	loKjzAg1T+iqoTsSybnYnriIrJqdx9uONAqBCUsBUt/ua1vAhO8taerUYJYB+RAMU8xLQXQMXRfmcFDJV+QT45TZmWi0CApGoxpDlqF2EqXVQA7ePI8UBqp2mDKg2k+Co7WfgLmcrAnPCFy8O4Eyx3YPsRfPg0Xu46kPLstzb1urfuZQt00WY6arHkgUhH1uhj5fTHX0Z6aKimD2g8zYaokRXEojAIA4KtAi0ax2ui8jNNKmLi0pGvHH78tiv4z7i+0qccwpx9Uvev284Yt/Yxgp/26F9WC1Cb8cfGsgIah/4BVxaxpJK6wCNhr+bLw36IHuRFUobIDMBypMSkFAiqputHNtA2sm0avswZRXwCFAD/mYsSsfNI96syU5OpVop2ogH03qjHk+uL/CPSd8NQlLj5/VNO5WZI2HCFfItbaDANuqOM9hE9K6RD0d4lPDfoVG8MXI4ZJf74vd5fCW2LPhtNHgMwze7HMLFz+45eMzkx92FzArP5qZd9H12utS+aTWPBv9Ms/n0z7cC6tRUIJeKH6rtJa57obw2bxpqqp35PElqCL9V111ee1f9aWPa8iCaRJLVeu1NoT5aG3WvoL1ki6YJM4Y8V+Jifn44Bk=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55cd404f-ca8f-4573-0f44-08df5c77044f
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:50:35.6020
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9y8ts6/3+E19EguHmpIUjGfR/TMF1QRGOhpfBsOSNze5Hfh6tXqlqL7hT3PLPf677goiFTEg48/d0rDGJnv+2Tr36KDSckRf6unzIBD/UQ5vgVyZZMGSaLAVIPWUG70/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB5751
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 adultscore=0 mlxlogscore=999 malwarescore=0 spamscore=0 lowpriorityscore=0
 bulkscore=0 mlxscore=0 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078
X-Proofpoint-ORIG-GUID: 2idL4JhqH8bdBe6d1HjY1gk_nZDTRX5z
X-Authority-Analysis: v=2.4 cv=I5fw19gg c=1 sm=1 tr=0 ts=6b243d0f b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x0eKOSpe3m1H3M0S9YoZ:22 a=VwQbUJbxAAAA:8
 a=7CQSdrXTAAAA:8 a=ag1SF4gXAAAA:8 a=08yvu3Cntq4kbdQe_yEA:9 a=QEXdDO2ut3YA:10
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=Yupwre4RP9_Eg_Bd0iYG:22 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13529
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OSBTYWx0ZWRfX+pGBzsUjebjO
 uVDLbnLXHuSS/CYpFqyQXLksKxWZv7I9Ktvn6GnXCrQ3P2iKxV+vHhWKy6vTbjsyQA0qIFcVOju
 dHkX/+9DMIH5r50L6ePF7p5OS8WAD0KWqEkiTQ/phr1clXEhlcEcma85/SEFHmJiN7VXgX8lhvF
 L+DKjko7DVXOI6rgIISjRQ6FO6TZKWEqHvZef+fOXD2rf6XIZrdB8D/PfpiS38axkYvMQQV2OmC
 Cb5b1SowzlQVxxa4OcaENh/4niW6iTycW5KU1G0aJVCmxegDE/NdWL7qic9mp6GNDSOzDCgKO8n
 gGpTKLT4/pTGLL5jQeUYCb92g3twXJYHh2dGHWmGo/+TZg9xfBbpXni2IBRhlmiO9yvZLT3B+za
 eIWNGTM4w0u3W8ElPO+hOS/k4LaDxoMnl4+caHIZCltYenzXeLkpp5yhMMgQvNiMAM1PZtk19fT
 OEF7d72h2nVmQ1SLHQ4fkG9GEIlOmoLPo1QkpnQQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OSBTYWx0ZWRfX4zrJxYuQXN6P
 mSPQL1lCiKym1VYvvP9BdNw6h2yFl9uV+kKBYgH2PilBdBnlfPmMy/l73UdXAy3X7vuuxVn42or
 +q4psebDd0OUjH8a8rGnyfOwxz6iDWlh9UKonQ++rm6wCXI9qanS
X-Proofpoint-GUID: 2idL4JhqH8bdBe6d1HjY1gk_nZDTRX5z

Hi Greg/Sasha,

On 16/12/26 8:18 pm, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Fuad Tabba <fuad.tabba@linux.dev>
> 
> commit 98032adcb615473d3948f79f7b251d5be2ee6233 upstream.
> 
> map_fdt() maps the FDT into the live initial ID map with only a DSB
> before the caller reads it, so the read can fault on a translation made
> speculatively before the mapping was written. This early in boot,
> VBAR_EL1 doesn't yet point at the kernel's vectors, and the kernel fails
> to boot.
> 
> Add an ISB after the DSB.
> 
> Fixes: 84b04d3e6bdb ("arm64: kernel: Create initial ID map from C code")
> Cc: stable@vger.kernel.org
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
> Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> ---
>   arch/arm64/kernel/pi/map_kernel.c |    1 +
>   1 file changed, 1 insertion(+)
> 
> --- a/arch/arm64/kernel/pi/map_kernel.c
> +++ b/arch/arm64/kernel/pi/map_kernel.c
> @@ -189,6 +189,7 @@ static void __init remap_idmap_for_lpa2(
>   
>   	create_init_idmap(init_idmap_pg_dir, mask);
>   	dsb(ishst);
> +	isb();

I ran an AI-assisted review and the finding looks correct to me.

The 6.12 backport of upstream 98032adcb615 ("arm64: pi: Add an ISB after
mapping the FDT in the initial ID map") places the ISB in the wrong
function. The intended FDT fix remains ineffective in the completed
queue.

In arch/arm64/kernel/pi/map_kernel.c, upstream 98032adcb615 ends
map_fdt() with:

       (pte_t *)init_idmap_pg_dir, false, 0);
     dsb(ishst);
     isb();

But the backport and queue tip retain:

       (pte_t *)init_idmap_pg_dir, false, 0);
     dsb(ishst);

Instead, this adds the ISB in remap_idmap_for_lpa2():

     create_init_idmap(init_idmap_pg_dir, mask);
     dsb(ishst);
     isb();

early_map_kernel() calls fdt_path_offset() before that optional LPA2
remapping, so the added barrier cannot protect the FDT reads, even when
LPA2 is selected.

Lets drop this.

Thanks
Harshit

>   
>   	/* switch back to the updated initial ID map */
>   	set_ttbr0_for_lpa2((u64)init_idmap_pg_dir);
> 
> 

