Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797537709;
	b=hBvcFfxcb23XXyzZ1hQ6OHl02qDx7yGC/JOS7jih5BSoYDboWIhpe8YA4zw2OkuaeQk1
	 ZqyCl9dLX3Bew84JY+FoGZDf60uR6BiCitkzCXDKgLFv1juO53J6Z145QHtlMNcSqbvjB
	 WJ7nWSt7dqajmKddEgQm/502c+poply+EZQ9o1RANnJ+hOzdqCEs+LR2+DIBPi0JKkBAF
	 Bl+b7+Wtr3vy1R/v+lC7CSdfLbSaNaYI+GGubA3N0+DQ+IPPiV9LY1n9FDLb8BQ8UNHF4
	 8vNZ351wi8BRu/igURhsjg3dsu1BCrSWJMXD2W4mY6QHD4zEKOvUbeIliA7FjlQDlQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537709;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID;
	bh=IwyBOfOYzs8psf11c64iXNgPZTApvsUeBWLMrE1JePI=;
	b=MugxrWqZlYIUtPRbKIGE+kRjbwmy6zY4O5uw3680rKgsRPZeAENqBWp/lWFXnYOL5FHe
	 yyL150uOnWtMVEJtrKMuGRfHvgqrgTEn58oSj1dHYRQGAXoACtJtJ/ASnOVcb0K3nDTRR
	 2ZkhEXeMI1di9DKTMkUGzjN/vgd+QaWEhXwzDqCXa3cX1I+S2ACLyBEA3pWsr+7N5EPhT
	 kp9X/t2LVbw4hqqFw4S+lrtEzAZSbBhxaEdPh09PmDT29+faYmF+yX4gCC+kcdNpAfSp2
	 9qOFwBaA0VzZ6dMEFeBlwo25E6iQZ6Ds8YMqX5erER9bXE4iC15a0/rTDqKvrP1GWKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b="3qp/a4Ok";
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=PTQElF6o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2562F606A31D;
	Thu, 17 Dec 2026 20:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2562F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=3qp/a4Ok;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=PTQElF6o
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHCWgiG2207348;
	Thu, 17 Dec 2026 20:01:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=IwyBOfOYzs8psf11c64iXNgPZTApvsUeBWLMrE1JePI=; b=
	3qp/a4OkO7Zj8vH8bndNhn0WDXO9s7V+l6BVEpbnjnn16/pNNqnoadXo54/OjUOB
	417nnX2UNakY3R5KY6Lf9/GwOuqj+N1FzrOvbxj9byHXPkMPgEvK/eSkAMZFQLu1
	Q/5nU9uIGalXB4q9QEQpcR3VZSMji63FU9cxri23/EMSJh0h2ZcOJDNK8IbS8EyK
	K4AsN9BQxubJNeSyvIDPbVRtMhLVFTiQ8Mv0FUuXeBL5QcV8ewlh21PfBBm1D7Ny
	8TVcxYWhBdRAiYBuXwDeWmrn0Mn5judra6kMyn4FFJloYZhffLNyd1VFDXF+gE6H
	VdospHShWwwr0VS6uJb31Q==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyharrar-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 20:01:45 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJcicg3072883;
	Thu, 17 Dec 2026 20:01:44 GMT
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011006.outbound.protection.outlook.com [40.107.208.6])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jmnk8hrtm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 20:01:44 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=atsD+hRpBWaFUrV1gyn/Kqx/kQW9E5Dc/VNr9pvgc14lWdiPyk0yWhFXz4rsIxwqCHsypCSDUQoEBZT7Tsx8Gh/lwCZWmqkDFnNNRjDNF6T+Ma9BydEgjRmjUNFIXkCEeMmeFRwaXeBR1ZwSDpGmrRFklusKCwNUgjnqlwH/Cj+uv00RE0znKGulKrK1+6xbLogriuE/pc4H1vbZ2hlBqBtbtx+hqETX1vVRF6F64flZGK+ZL3YSlUspA6H+3DhHlrkoFdmJz3CA+9Z2rZGrYSrjNzJA7XtpFxQt7TfSNNYMRHqGYeEEMMQjlgXuDMRmrvO5oMx0M138q2gEVxICgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IwyBOfOYzs8psf11c64iXNgPZTApvsUeBWLMrE1JePI=;
 b=a34O5rpFtlsvUZkKE0sYJrun7xTsx9mD1UrSb9uDY9AS/3DAR8mh7HXJs7MEyAu1Gg0kO9vD4Lcn6WzgPphmQMwc6anu/AtWYl2S4r4z95oAp9ylscyE1ubHNe2LC3By6q4IwcqsnG2/Nqh9weknkWhcHmUcOOUD+9Vz970wS0l5QP65IzJSoci7vV/YpJntLnEsTPA8IvRi+Kuj5S4tcUazf4fDw4wpK9Wtww36cZFMr/I46jgAZxe1LCg56Vg4d7afwLWh0xBeEZqKjQlOjmocblNuAIpH0JbnzwGyhGZf51koHe1wiSf41BfNeWnNMcImKmvdrF/6zdRRH44b9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IwyBOfOYzs8psf11c64iXNgPZTApvsUeBWLMrE1JePI=;
 b=PTQElF6oNnt9QE/nvxkhXQlT72JbKrN85TmsEB67KT7M7vPXu0JupP45eDZHGty9fzhkTLzHy8gQQfCo++PxfhAStkS13OpEwbxeIDfZ0iKq0md9KG/pukv4MCgQbXGFje2vQF1x4Xzm4qM2f56TLlm0RHSygNweqPwn9xW92JA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by CH3PR10MB7985.namprd10.prod.outlook.com (2603:10b6:610:1bf::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 20:01:41 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 20:01:41 +0000
Message-ID: <f7b85d8f-ee5c-4cd5-84c2-f0e784a14866@oracle.com>
Date: Fri, 18 Dec 2026 01:31:35 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 687/747] nvmem: core: validate DT cell bits before
 allocating the name
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
        Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>
References: <20261216145305.510565757@linuxfoundation.org>
 <20261216145323.844379067@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261216145323.844379067@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4PR01CA0052.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:274::13) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|CH3PR10MB7985:EE_
X-MS-Office365-Filtering-Correlation-Id: 51bd07a7-2c77-4a9d-06e5-08df5c78913f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|5023799004|4143699003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	9gYn29FZAF7t8qsl2pAtFURrXPlbuB22S+2mABUK5EvG5c5WTspbPR727lstGNC5LU8LNf/VaNp+hZjAq0QVTqPNZ1KQCQThlG+huks5o8f5nHtLw4tejlJYhcvXnyki/KeJRE84nqZyCbUs7zwA+KxANNqDezkfmn73eEHZxjW/hBwKJJXA+rXliO/aFD9sCxrahnOsOspD+GKolAtvjJTq7UheOBzasGGRfZyB8qpn5pxqXZpsxvLsdc58IYRTNOUiT15uJRnqiJWgotp2FSF9uy0VQD5BK0jVB7vsj47dcoGaXa2vZyc/7hKJJgQ6WJDgEJVd5lpDchIkDirdTz4ecDRo629yaJovwDuMox82BKnLu6ndvEVfLa90N+f10oWnlxW+7PLCQPTCY8JioOGdMsGF7CMZFo3fB6/WL0wtw2t2/wfiJrHSih7BiyMmSNeRB6HyIubUQyHxT7bNN3+/WhsAm1B003bgezNT5BQk4YXZ7YFIFCqpo6RO+26bxY6udjHUH2xk/zMLutI62yY5if8sXbabdu99kp38grU9L9K0zJ40tGVS4kmmwkCEhwqyACpmvDpFty3PrXNSmP42S+3sZ8fbJZBhVZM1kbPigVdqgkKIPQk3lrzvHcFi
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(5023799004)(4143699003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cVBpZEgvVGRNZkl5SmtiNWNGNzFMZ0Q3bm1hbFdtRkVxak1qT3hRc1MrM2xK?=
 =?utf-8?B?enhOYkMvN2NQczVmVk51SFFNdXVnYmczQlN0ZWk4M3c2QUJzSTVsWDdJWGV3?=
 =?utf-8?B?enRrSkE2aTJ2NElTbU5VVi9lNlhDTGhRUERkY1YxR3ltbUdVL2t4QmNZZ3lC?=
 =?utf-8?B?cFpvRmR1SjVFTGNyRzFiL2dRdVdnQnh2cHJpL29FTHpiWmRCN3EraWNXUGpu?=
 =?utf-8?B?bmtNSXk5RW05cis3cmRyQUw0UTdGaGFWRVQ0UHFjZHBIWEt3RHg1Y1BnQytT?=
 =?utf-8?B?M0VyNHp4ZHhwVU0rRlRjZDFqNjVTM2NjRThIR3FzVW9UZDN2RVRjaU5YUUdi?=
 =?utf-8?B?RmdvYmZub0hCWU9RbE1FckM5Z3BqMllWdm01MnBMN2pwN21kWW5vd0NCTW5S?=
 =?utf-8?B?RGlOckRvRzBjbHV0anVBZ0g4dVA2ZWZJempuZ1ZCVGtrRnFRcFlQY2toS1I1?=
 =?utf-8?B?RG9JMWVQS2pvTGdGZ2FTQVBYeFROcEh2djJoS09oeDhFRVRpblo3eVc0TVd1?=
 =?utf-8?B?cGRwQzlxa0tIVFpWb011SUltbU9obDNnb3dMVHdySjk4MTF0WWt6UzhzRWw2?=
 =?utf-8?B?MDMvMG9id1NwNnhGdFNnVC9IOVk3NUtwYkNNck5oUHVWUkpVenQ4bFpWUmE5?=
 =?utf-8?B?T2pJNUZoVE1jSEdEekpZdU5CVE1keGhYODl5RzRTMXUxR2YwVnJwc3NqL3pu?=
 =?utf-8?B?OGxwRVc3YmdqcGp0TElFS1ZRTW4yQWZLRlg5ZWNlQjRKcGhoK2EwVERGNVpS?=
 =?utf-8?B?V1pGbjYweWsvdVI0ajkwNE9FMHZ2TDlERzN2TW1XNHFHL0Z1VFRKWjJFR1p2?=
 =?utf-8?B?Q3JkRXZjTnlrLzAydm1SYkh3V0UrVkYvdkZIbzU5cWNsRTVYcnE1UVFaSkpw?=
 =?utf-8?B?aGhhdVUyYTNxK0xTMlNtOFRqZGZGMDZrNkhxN1dGaGw1VFNMRWZGejZyL1pq?=
 =?utf-8?B?NCtEek1CNkdDUTZGc1NBZGEydlBoM1N5VjQvaEd2cHhnR2UwUXJlSnlSSFda?=
 =?utf-8?B?TWpHWHhUVXhWL1RONkRCazdMb2lkN0hLMDFzVzJ1c0YwU3dVclBqK1RQcE8y?=
 =?utf-8?B?dTlvRXd3NVcxUmRRVVErNHQ4Z2t3amJJeWVXSmFlb3Y1azh5N1NrMy8zNDdJ?=
 =?utf-8?B?Q3NFVHI0UE9GK095K2oyemF3Wm5RKzZuYkcwcUNWcDNnWUpNa2twL0R1d3Bm?=
 =?utf-8?B?cmRjUzFPMW1ubUwxbEc5K3hMTjZyaHVINWtTSTh1NFphUWJzTFZ6N0dQbmlZ?=
 =?utf-8?B?YktYbmNDQnFUNUR6RG5RYWRUY0pTeTV0SjM2VC9Bc1l6RFFNcGE2SkVXNmVi?=
 =?utf-8?B?SlVjYU1sQnFWS2VXcHJnQjdsV3BabnRWV0I3QzlWdWFmazNmaVFua1JOT2dR?=
 =?utf-8?B?blZYWWYzTi9qS3ZyUzR0TUcva3NNeUh1YUtZQ3VsQmJPTVpQVGZjWWd0Wkpt?=
 =?utf-8?B?WktwNm5vWFNiV3dOdjBPcldmUjdibzdjYy9GL1VYSzFvazJTd1grUVlJb1NC?=
 =?utf-8?B?L2RlR3I5OHN5Q0xWOWpXR2RiNklFcTA0L0prdVZHWHlPdUJtZW0yOUNKZXFx?=
 =?utf-8?B?cG5zZjlxbE04YTNiOEFHOXdwR3g3V0RibmhXMWxCOW9HRU5heW4yMmt4YVEv?=
 =?utf-8?B?bHFCZUxKOTFMY2YwalhvV2hvWWpENzlFQTh2YllhV0NMeU5kTkg2MGNjNUdD?=
 =?utf-8?B?WE9GeDhQSVlDajRtMnpDZzdsUEEyQzlFUUh3dFNnYTdsb3IyNFp6MlZTaytJ?=
 =?utf-8?B?QkphanZ6U0d0NEtqSkR2RHpvQkVyZTYwMkMvNkdzNXFGNEpqVGJQa1hwdEd4?=
 =?utf-8?B?VHp1Y2FKdmIxQnk1MGYzUElNQW9OcmtyaFN0TUI1b2FPSlNRbzYwWHIwM3dG?=
 =?utf-8?B?ZVo2UHgxdE5JRjAyamltRjRLaSthN0RtSkJ3L1NtRWR5VDdqbHdhU0UraEJx?=
 =?utf-8?B?Q0dJMjdSTk16MGwwdmNpOWU2SmNvb3hod3hmUG5XSE1kVDZCN2VmUkZ0UXJ2?=
 =?utf-8?B?R0RsdG9ONEpkUlpBZmxxcDZobVlRZDlueS9MTUdnMjFLUVBnMXhNakNhaU4z?=
 =?utf-8?B?Umh3MDJLVzEwdDBJcUJRR0l6UnNiM3d6ZzNnTTZ2UXdNcjF5VENmbFcvN3Bl?=
 =?utf-8?B?c0pERU5oNitRTVN4YU4rZGg1WXkxTVlpYkY2UlN5Umc1QmIvT0ZwL3k2U1RH?=
 =?utf-8?B?ZTl0YWtSdTQxUmxRYzU0UHl3d3ZwL3FIdWJGUnNubUlHaHVCd0V0ZTJURndy?=
 =?utf-8?B?bThHYlE3UXcvOW14Z0hNNGZmUnMzSSs0alByZGIwYk1CZFpINkRVNk9VUGpT?=
 =?utf-8?B?dUZIT21PZW16bUJyK2R2QXNHZU9WTHJZMlpOeFJJQnhWQkVHUWVyTXh2T0ZQ?=
 =?utf-8?Q?cmLShSzMozT/Zl9XkiJyxMJPKp4LEERILG5Oo?=
X-Exchange-RoutingPolicyChecked:
	VeLC4FMrOiIUQLxsHpokbLcV4VM1ARJBZ64hYGNPlTmjhHl9tYDx/TAxvLc9Yaz0V3zzCmvZQgzw3M0W6Jfwnq/8PRlrRBnbAs1Guue1F7z6zs/mfYYWOd+UwcAKVR2yQkKqqyjNSt2qF3Zm531KTUZ93J2gtA4+CIXbY6+UCbWYpA+W9ibphKRKZjaVhlrljNz+oEfEfRdZo+WNURAj2IUZI2p1OE4sFmTVTRJgXUWH5MMwp2SIfyaZixXJ0WcWJ0Ws1ycvv7ggtHicNeD9jHCEClsfyhLYFSGXmMKsiICjB6XyFEokPlc5XVW2F0JWz89xTA2slMjcOxSFFtzMLw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	5DJvT7VpY9LlECnPZCn3lpdKXrsdatsrt07NQxeZjQQnhtxVFUB31xqRUbbVLGa71BVxPJN1tyCaK/bzOL3MxyhE1mLBWjmxN1RxNMRwgD8F4G8rmFqFzq6+Mlit05LodipCKagAlcjzsDUNb+xjkD8T4kXpO0LqVFuXWz11qa1H5zgo+7sPKHUGqcMbrWmRqtGX2pwcK9NV9SjmenICn20D5Jyh3kd+ZGQP4ZFQo/KBW3AoIdh0DbHjshS/fkeQTbkxnMHJ18yYygd2wP1uH6CSUfGTIzDUX0ekdCP5hJgo9EybeMjOO4miieAZWhUssllwPEXDvkkIC1ge12wmPQ8DXxCCHZNBXVo/R3UJMwCm5jNg61oZ6SUYbvX5WK4PGrO31QQCSS5fr0id5+IazJDljpkNJ/47FW5JHWJ9U/ZrNZyvqe/TuMdeVHmxK8NqM+qMUTRTx6ZNtNnO/vcH6E8hPxHciDhvbI2vEVJOPxBwogaxJKA+OVabjFm4Avclg9ZVZwC+sYTUccusUp01Ez1cHytEUu1zHoWAlD3dYggMZfVky/wDzcJ8xfXtQ6tAZLzw8+c8n2Y6g8R2DlY2gPknM9olWRL0qSsJom7/FBQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51bd07a7-2c77-4a9d-06e5-08df5c78913f
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:01:41.4746
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5Y01YHGFKiBaQcX+rtGUsZSCF0t53qqLwPRDvTSnUsIGW5hLF9f2vfRZWyE+56lEzcbopDYKnGDQ6rbXWWMzrzfBe3Ru3GLx0tF/j0Z3CceorF+oAfc8yOtBtw+BdET+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7985
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 spamscore=0 mlxlogscore=999 lowpriorityscore=0 suspectscore=0 malwarescore=0
 mlxscore=0 phishscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612170079
X-Authority-Analysis: v=2.4 cv=cZtHPXDM c=1 sm=1 tr=0 ts=6b243fa9 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=o5oIOnhZENCTenyL_yNV:22 a=VwQbUJbxAAAA:8
 a=bC-a23v3AAAA:8 a=pGLkceISAAAA:8 a=ag1SF4gXAAAA:8 a=1rIXOQd53LS2Ah5-kLgA:9
 a=QEXdDO2ut3YA:10 a=FO4_E8m0qiDe52t0p3_H:22 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OSBTYWx0ZWRfX2DnEhDGPQspM
 B6CxRgSwL8QNpJCBcsvQ0UyEqL49V8Vf/0+c3CNWNX6+zRYMiZaatL+5mZSzi1ute/rHACbJI9j
 xJ+XcOSQD2PHcsPGrcJ6XtbF+OxUT2GQld2tOymli4FVX4QCUnl6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OSBTYWx0ZWRfX6r3mRi/1bglB
 yhVLUYOAtbI7kLXSWAsFlt5MZY8psRbXxsv0RUiMlarb+Re6Q0pCEmKsg282pnkjAATZxmwNxhA
 TqkWgl9u2riDcZhLZPONxAy63LVIP+NSNErqcrguGs1+K89vR6irQhU+UoTYJcDzPxhWR5U9tmE
 dpv/oy7dYDCc9B8Y+zae0Wbeyg4ciu+djFABMoFucjqAZfhgKQ4MxqZtzkOu9pJQTMzb8ybwrz5
 mlJxterczKMheJ1wbSYvabnyeZAogX7vzozM0mPFzHe/qxSNZvJNwScC7xRs5R9/5EyadfDv8+t
 1OVZq3qN7rThJY6sNNT5FNzKpBliLLLJLdOxp4W/Zgf5nKb28SHBwynWZL9wEVrxbmK6oMSJtpP
 R3Cpo4pg893SQXQF6P4Ni3TALF0GPE+bww4Inafh769faivoBtk5FZdTXMbE1+m/bcScsKDzFiS
 L+oVcHjhaQ9t8KZPQpA==
X-Proofpoint-GUID: ZPiQlXoSU_4EeGG1yNIFeBDRh4FYfLiA
X-Proofpoint-ORIG-GUID: ZPiQlXoSU_4EeGG1yNIFeBDRh4FYfLiA

Hi Greg/Sasha,

On 16/12/26 8:22 pm, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: James Hilliard <james.hilliard1@gmail.com>
> 
> commit 93d898d682dd0e514dde9ed3af95b0cd81fa1574 upstream.
> 
> An invalid bits property makes nvmem_add_cells_from_dt() return before
> it frees the cell name. Allocate the name after validating the property,
> and fail before invoking the provider fixup if allocation fails.
> 
> Fixes: def3173d4f17 ("nvmem: core: Print error on wrong bits DT property")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/r/sashiko-outbox-219531@kernel.org/
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
> Link: https://patch.msgid.link/20261201232657.537736-3-srini@kernel.org
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> ---
>   drivers/nvmem/core.c |    4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> --- a/drivers/nvmem/core.c
> +++ b/drivers/nvmem/core.c
> @@ -832,7 +832,6 @@ int nvmem_add_cells_from_dt(struct nvmem
>   
>   		info.offset = be32_to_cpup(addr++);
>   		info.bytes = be32_to_cpup(addr);
> -		info.name = kasprintf(GFP_KERNEL, "%pOFn", child);
>   
>   		addr = of_get_property(child, "bits", &len);
>   		if (addr && len == (2 * sizeof(u32))) {
> @@ -847,6 +846,9 @@ int nvmem_add_cells_from_dt(struct nvmem
>   			}
>   		}
>   
> +		info.name = kasprintf(GFP_KERNEL, "%pOFn", child);
> +		if (!info.name)
> +			return -ENOMEM;


I ran an AI-assisted review and the finding looks correct to me.

The 6.12 backport of upstream 93d898d682dd ("nvmem: core: validate DT
cell bits before allocating the name") leaks a child-node reference when
cell-name allocation fails.

In drivers/nvmem/core.c:nvmem_add_cells_from_dt(), upstream 93d898d682dd
uses scoped cleanup

     for_each_child_of_node_scoped(np, child) {
         /* ... */
         info.name = kasprintf(GFP_KERNEL, "%pOFn", child);
         if (!info.name)
             return -ENOMEM;

The backport retains manual iteration:

     for_each_child_of_node(np, child) {
         /* ... */
         info.name = kasprintf(GFP_KERNEL, "%pOFn", child);
         if (!info.name)
             return -ENOMEM;

The new return skips both loop advancement and an explicit
of_node_put(child), losing the iterator reference with CONFIG_OF_DYNAMIC
enabled. Upstream's scoped iterator releases it automatically.

Lets skip this ?


Thanks,
Harshit

>   		info.np = of_node_get(child);
>   
>   		if (nvmem->fixup_dt_cell_info)
> 
> 

