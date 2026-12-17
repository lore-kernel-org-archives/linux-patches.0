Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534285;
	b=2sv1gcUO4cGZgU2pWTIfqa4qMUsdLJ67hWD9mJNks5CSYhZM58rc476OnGcrbPgScwn0
	 viSISPb7OBOMqGDn04RX4ynLeuRTa/DMGf/Se/X3kBWnZfDTYiPOiZdjcZHqqjEIu8eGV
	 xIvizgjiJBJfbgFpqm7IRjD8OJ+uTcGX6WKcL/rx0GPiQyQoDt7+IrnucxBPD0oSpc1jQ
	 uarhsq21KA1RrPKkROkt2JO+aQISMf2Z5T6ttkQQqcsyu7zu/EId5/Rm7DwfnuxqjHm5y
	 /AZLA8LhobvIH1XmuMX4cJHLGfo9NTyYvVaYmTOD7HplUXN5xt8YL34GUB/H0q3ytGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534285;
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
	bh=k+CoJmkGG++3XM5rRRBRh0IO13LMJBxIV1ttDduD+Tg=;
	b=xt+ouHdHaRVIzLYdo7PteyHxzl8daf+qYSGocAS4ijAkV65A18OqRbtmYbFIbgJ3sz/A
	 gLpB8AuDW5sUq3FC5ubKHGAKonaSeXr2m9oxEBSLTlE9eMlrLxZuXciDUtNBWSdlW0485
	 LoiMtrJqrvY27SJUY5INAgdZMDkYOIfWDV1xOosLgwvhnbBL1837tDKpUOcMZi70Sua6U
	 lIiBV+oHHmEVujqHTnvykypemo/9aQz9sQd3a3ekNrQrndb0PcFSocZUI31fmaUX/bhQe
	 FlMGywG51BGG4y2Ml+HTXmaI1R7sh8Tfbn4EoWANVDy97SuUYmy1ioUXOrr4jMlP4AA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=TzNG98FT;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=I7+rs424;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89332606A31D
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 19:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89332606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=TzNG98FT;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=I7+rs424
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHCWs7i3623013;
	Thu, 17 Dec 2026 19:04:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=k+CoJmkGG++3XM5rRRBRh0IO13LMJBxIV1ttDduD+Tg=; b=
	TzNG98FTTsUsiA3Cr98A7NBKiSZz51zmZ4Q5yJKQ/iBcmTJaPvM5GpSjMQ9d0Za8
	Nf30qeH9yoBc+hXV+c48tX38Z7vmHj2R5RnOnOlv1KJBYJjTAYc3TGwW1pt7wi4E
	GnJjcb4S+L9LkKu1HYNbqFzG9X9CD30EgFcnCJXuvC3BTiwPZqQMMc/l61wXGVoj
	4iajXHS8UN2TPyMUfUjFqOTFM5YN2ULlui87mD287ahQsZnrP581OezjQKynwpRy
	+hv06i2c+7LdistWwj+ImE8Ed9CcZbkUqDwhE48wv72eGyLqE8SoptFFlIOGnQwh
	ppFZCghw3YPeKOhvJxYHMQ==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgypu8sfh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 19:04:25 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHIqVow3060113;
	Thu, 17 Dec 2026 19:04:24 GMT
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010013.outbound.protection.outlook.com [52.101.56.13])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jmnd5gctg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 19:04:24 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pwcCn6fq0BL8P1mhu5mk0SwUkZ11diyC6pAv9bkZFaJ2brRi7s3NeuV39qbmgHbzdzMx93klq0/pI+Vc496l0GTy7rV5gdU/aKuQzp7ofmb0sIHqVtduzH3f70cFQtwZDDXB5rPuKTGmI+v+JPjG5b2DQjtMIi/rT0GpxUY+h1MTqAvqpwiJv9SJP7unywYrVkjJu1KSpulkPPiHDrJb3BcbXZWWh0sPwXd0Bk+W13CAQydgXlBDypJSBHJPzN9c/+ZeTb6UL2aFwMLSDknMywSEIlfGIdo3b8re/x5owIEkPoDZ21sIKd+bJwuv+g5jkDZFonHP5zdyx9ChmGEXfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k+CoJmkGG++3XM5rRRBRh0IO13LMJBxIV1ttDduD+Tg=;
 b=loEGRd5iRt+1aMUXCu0a7oypkYMg5uX/oq3ElZXCM02RWghcD+5ZcQ8rSOEC1vhFOYEA5tnFASTaLOQ4b5c9hCv3C0CTJUmdGqQ6f8/vv9Hje1tFRHSDjr1aQhg3Re7WcJg3cXkZ1EaPd/8I5hq/LM3bR4m+UL4Gz96uPPuJUG3tz8m0kIcVT83IMJWsgd/LUTS3AqX48gg2f65GlFDm84S7cX0VbfTJGDoFr1Mq0PF4XBoj5aDKLTTX8rYWsDRZDLp5GPkqvmAJuuA7A3v+3XtZOxRMa9wSgVKKm4E/D/2J392qZdMoM+GOypOaNU+7aC+SSlxcworBkgeTIcPhYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k+CoJmkGG++3XM5rRRBRh0IO13LMJBxIV1ttDduD+Tg=;
 b=I7+rs424PgQwez2ct7o2NQ8AJiCfHf8+GOl8UFT+1sFw3p9S14fJuIEOjPUA8QhqBwfwtXE9LI7261LeuxjcpYcj9eH69rou7BASwwa2NLx2zDaS83fxdjHqh6RUytNaKdEKUTw0e60i4yo0yS7N/uv8yq304hEyYFP3yIMMw/4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by DS4PR10MB318684.namprd10.prod.outlook.com (2603:10b6:8:3ec::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 19:04:21 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%6]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 19:04:20 +0000
Message-ID: <6dd2e148-c1cd-4362-9e7a-c55ce0eb766a@oracle.com>
Date: Fri, 18 Dec 2026 00:34:12 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 223/747] tcp_bpf: Fix copied value in tcp_bpf_sendmsg
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
        Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, Levi Zim <rsworktech@outlook.com>,
        Daniel Borkmann <daniel@iogearbox.net>,
        =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=
 <bjorn@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>
References: <20261216145305.510565757@linuxfoundation.org>
 <20261216145311.842069679@linuxfoundation.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <20261216145311.842069679@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN2PR01CA0179.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:26::34) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|DS4PR10MB318684:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ceafc31-a1b9-45d5-a3d2-08df5c708e45
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|4143699003|261022105027099003|5023799004|261026140227099003|261026121527099003|6133799003|261022075727099003|261021121427099003|18002099003|22082099003|261021123027099003|56012099006|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	W7pBsGXhbndTuK/OMKi3W3CdaIZ5XjXZg8QR9E3ctrpK8Y/aF15hklcO308nIXRKu5nZ4McVNFdcYaBUHikmlI6wsrHAhCG1DlevN/ri/e0ZecA3wgZbGaYOg/SvZ5j2egPOHm1XMzZis9/DmLI4n0Y7+cqnzttJBIXoUqBmT9uzfGYkmAGQXH2gVcHZZYNI2Qhetg1aoEHsUTJVjf9thhNowhpRhk5BCUFB/9+T7EQ40SESHZzw3+q6Qg+Xosmjrx6PietRf6oxj8i2pKpOPpfNcxpz1dMy4XnG0eks6hnXlhNILFq2ggyQRlOZrSjFXIfk8y6EB2tTIQI4tXLjeMGmQJYNMHzSZIeCZ29nHmnJdLLMpnk4eFI7jV2nyeyv9s3J/sTdWEIBOlsSi1gzjvZy3vSvKcZFbZ6S+Zts/h0TdRF8RDjZHxJ2CvInRyb9AUXziDnovX5yA0jaCivAwJK4wcyqLSUpcslB8Mp+8riLe2ZCE7poGYsVLlipwNtQnW/XUaOh+tFXTQlZgFpAzom1ZLxn1Q1tbqmtzMykwUNpC3SK1pvIq+2IeVDr1Ijy1TAbz6QOeRAUd4LemY7A9Sx2PXXjmGZtd+XKcYo2vrZgZfR4MYJnMNj8zUGWufny
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(4143699003)(261022105027099003)(5023799004)(261026140227099003)(261026121527099003)(6133799003)(261022075727099003)(261021121427099003)(18002099003)(22082099003)(261021123027099003)(56012099006)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WmxzUTVVajVrSjNWaC9oTUZ6NWZ4WjFOREhNeS9tcmZCZXp4TGRTMks5TlFF?=
 =?utf-8?B?cFVtSE82Zy9MeUxVMnF6TFc3Ymo1UTZCcEN3U1FsMXJ5bi9DV0tyKy9XQnc0?=
 =?utf-8?B?dEhlcWFYVndXTHRORmJVa2Z6eGFoU2dUWGVCTzBtRlgyeVlMSDlkZ3hjOGJh?=
 =?utf-8?B?Q1RSYnZHR3dXb0pQVThMeUo5UGtmdmY3SW85OWVKekNpYTh6czBMZk5haGJI?=
 =?utf-8?B?NlZaSEhBdkc1ckF6Nkk0NUVJV3pFSjBJR1FFMVMvNzduVXg3a0dUZTFSQXll?=
 =?utf-8?B?U29xL2g3a2hNS2NQRVB5dVcvaW9pWm1QSjBWU2hGeTI4VjZNNGtFN3Q2VEhC?=
 =?utf-8?B?NU5tcldtUmx6andZY055ZDlmcmt6eXFDNGdQTXpNZjVSYXRpS3VJYnB0dmN6?=
 =?utf-8?B?U01lQ0xYTUlvRGVvVjFQcGNKb2g3bUo3UFRXS1paeURkZ3hyaDdxeUl3S3BI?=
 =?utf-8?B?ZytnSkQ4TG5aV1NZYWljWWJaVjRZU0FwMWt1NHB6eVZQUkx2aG0zdVA2dFZo?=
 =?utf-8?B?emRHVHdJMGxVL3hLb0FpREJaaWRJdFpNMmJISjRhYnk0OHNoR09qN2hqMHhx?=
 =?utf-8?B?cEJGaFpkNEI0WjJmMXpyUFFWNU5nMkNMY3FlbXdUY2pBNG5FOVBPVW82MFE0?=
 =?utf-8?B?Sk9uSS9Kb3RMU2RydkpNL1hnUVBrc2E1cXJ3MDdSZFhCZE5udnVHOUFxc0Rk?=
 =?utf-8?B?emJvVDRiWldHays5WktYcjBtdllJK3kvR3lFRWRQVE9mU0FFemJ2QytZSkxa?=
 =?utf-8?B?QkJwM2l1TjlPOWdXWXc3WC9Vc1dYcG10dkZtdHlHQ2RjZmFlK08wdjdEb0la?=
 =?utf-8?B?MUNJRFA2MlVaQVY1V1paV3QwL0hhWldNbmVESWx0aEUvUWJLN3ZxM1JjazRp?=
 =?utf-8?B?dDN1UnJ4MDBKeUM0RGdZTnhSb0l5dXkzcmh2aGVnZ01uMmxsOU9Ld005Z0xz?=
 =?utf-8?B?TjluQ3lkNkZWVGZXdjNLNmYwRFRldnRTRll2VkZGTkxyazAranlhY0V3Ukdu?=
 =?utf-8?B?NGF1RVo2ZE00VHVUSlNOM0FNNGdsdnNtVzRVWGdBdm5KR0JEZHYwZVBRWGRD?=
 =?utf-8?B?SnJ1TTBQdk5YRmNFZjJSY3VDRm5JSitldStqT0RCTk1FeDB0NHhzZVo3dkc1?=
 =?utf-8?B?RmlhUzVtYnZoc0FCNzRNT0Y2NnpxSGlBMzBvVWxnSlYxc3FBK05oc0xMQzc4?=
 =?utf-8?B?VTNIdnVXZmJ1eTJKMmErQjAvenY2bUVOUkxWNUc3b3BLNzQ3ckgxbDI4UUZ2?=
 =?utf-8?B?cmlWdjNob2s3djFRU3M2Y1hWNkRXQ21PL2pJc21ualBuQUZneElzYS9vZTBB?=
 =?utf-8?B?WUkwbndOdmRDaWNtYTRLTytvckRrZTZTWkZvWUVEam0zSzQzaVA1VDVzSWh2?=
 =?utf-8?B?K2dWVmR1Z1ZOWE9QRzlidUg0RGp5dVUxSzY4RkhRQXc5WFRQT056eE1ZSi9n?=
 =?utf-8?B?ZU9PQldObi93YW9HN0NIZHZwUGlUZGN3NDhYQzFQd3JMR3RzRytCUjV6UUNL?=
 =?utf-8?B?Yk5JZ2dJb1pLeU12L2dDVVd3WXFMSEZ5d2VJcm1ucGNrWHd6aG0vQklWQ0Jr?=
 =?utf-8?B?OWZ2M1loSWZ5K3htaUdMaWVOM3oxMWN6OXcxN0ZEZTlURVpnZUtINXFzOTdx?=
 =?utf-8?B?bFByYjdBcUM2K2tEdUZPQW1RUUJHOVArMnpBZndKNVBuZkxCL2VvWGRDdTk0?=
 =?utf-8?B?TUFERll0RVFSNW42eGhyOUJEbW5jbzJaTVh6NmVoWjIyWmNLZW5PSUVlQW9D?=
 =?utf-8?B?VjlmVGxGTFZHNzZsdnBFVlMydytLelg3dmpCaVAyYmNmcnFDbkJOa1dTeTI5?=
 =?utf-8?B?Ty81RHZPQ003cVltampEKzNCcXZ5V28wa2hFQnFEYzZFaGdwT25lbkNuWUVZ?=
 =?utf-8?B?Z1RoVjVNMWlMSjNCTDdYd1dzUUdGOGYxQ01QcEk2WjZQWE1HUkZxNnFzTU5Y?=
 =?utf-8?B?cXI3MG45Z01ZSDM3K1BldzVXWXFGQnBrT0FCMEp5T1EzQ3YrbC9rOHJSZ2xl?=
 =?utf-8?B?T0wrQjRDTnlQVHFvWTFZYzY1TXlQb3NLcEdSclBaM1JXS2E1ZzhQaExUL3Vn?=
 =?utf-8?B?bG8vM1NlN0xTYmc3d2lvWUJJUlVIVUNJQktQZjJYMHZWLzF6QURxcjVWMlBz?=
 =?utf-8?B?ZkxjRHpuWSt6QXhkczk4L1FVN1BzWDNNU1BXRVpTWk5GcHIyWFp5eXJnd0lm?=
 =?utf-8?B?QmV5emRReEZBNlZ5OW15dzlEMkxwZWxycFFtaEtiYVZvV3ZzazN4c0dlM1JL?=
 =?utf-8?B?SHF1bzNNRjJEQXBiZUpySVhhQ3JjaU9zS3drRC9GamZxNnFUK1lSYWt4OVdz?=
 =?utf-8?B?c1B1MnFYRTM0dk8vWXE1L2x0RHZLS2F2cWlTdDVJUXR4RllTWEdLMzZ5Z0hN?=
 =?utf-8?Q?sGSu/MfKtf2atHKsJljahj5DUrcS21eNmv/gd?=
X-Exchange-RoutingPolicyChecked:
	ZJi+y4NI5ayg/yxSq7Z3Vdi/ty34pciB8Sv1zfRWLN+aBhff5uLenYPSzPisw3ChpJSotQv5LVFbMYB5x0XhEx4cUy+V0oT7XBucFcQ6tSO0ck4zemw85Tgtve8KJPaPdBzpMmZ1XvdLVfG1dbjuGNu/zW0rkjBfaFuCeXOZGyPFeFE9ii4ic/fzjYtTk0sd8/Fn1wh0lHHisAAFulRlHfRmU0G0agDvD5AcEfvSHldED4OjF/8YqfhshVBL0mOC//LKv09Rh9voQLS8vduQskzKGMU2Wx7DDpCs0MFaMUMJXq+ftpHSmk+Chg/tVocacVWjqpLnS/KO08ZGdP3Xdg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	nPNzDtdSrNYCUtsRBr9mI1syy466hkSk5MX/fJdl1BLPQ0azxuRSKOdexFqLgwWWn1z2krlyEzLfudHErhZz9fefSIXhmdfO5Y+2yRw14gPVIQoq1GrED/QHZkkPdQCjDWMefDnmTBHi+BFlHrhlPrub5Q2y2r0uCygFhF3pM9n4QgufIWvlgBsC2LPIeb/eqTyC4e7KN4hfho7frVagP2hp76gXtgeioQNiRegtV5zivCtq/CEwwTgwoNqTlyTXy25gauBlAkS8PF8dTMlRgDuK3rOnKqYyOUXdx4vx6URx3l2HWED4F/6wRn4QepjDeeQJ0tK1GpMADGoPL8bLwVffaXAjzEqh36ze4rfAnYDbA3W+yUWsfVRkOFvypQFSGfHetJw/3I9WwtE8aMPiXFmyNaaHLqKtjWdP2gn4041izsDpZao3CBx737urdv/Dr+ouT5Powp2qOHdXuKOg3UQT2QYaoxGxPNW/ZcA/nSVETe1bH4+qqHWzGvAcskoILqu7uYzNKv91rBZJ/oT7c0iPaTs9W4HXp/wQQLZZZfUJXaoMaZQwnRMb40J/1s68HLe3vPvwhPx1IRgSDWxRTwVdmJ8zgPPDmPi547invEM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ceafc31-a1b9-45d5-a3d2-08df5c708e45
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:04:20.7565
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VJF1ABPbH2dfJxQo5LlAviYoxJ1hpOjDCwUFQv/c4CCusvN6dm4/e+rQsNlLD295wc3bTQtQBbBXUjf6rVd9LMHL5qHfMts1avTp2yPgjZk/B/DT7ZtVLkqdn2+S/9EI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR10MB318684
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 mlxscore=0
 malwarescore=0 mlxlogscore=999 adultscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170076
X-Proofpoint-ORIG-GUID: rVi7c3c-hlVPkob79Pt-oGbUW3vZzRGn
X-Authority-Analysis: v=2.4 cv=I5fw19gg c=1 sm=1 tr=0 ts=6b243239 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x0eKOSpe3m1H3M0S9YoZ:22 a=VwQbUJbxAAAA:8
 a=UqCG9HQmAAAA:8 a=hWMQpYRtAAAA:8 a=pGLkceISAAAA:8 a=eitOM6D5Z_InLE9QKjIA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=WmVTiCyuxqgg3mnwYu6p:22
 a=KCsI-UfzjElwHeZNREa_:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NSBTYWx0ZWRfX6LTZyjB7Ix+1
 3UnZbsC31bR3/VgIHiy6kSMr72xXX2naMImbd+vNg6OhGncC5e1fiLZLgzVL5bJwJW1QaHbJc+X
 6w7lMtwDhYt3mIpeC9Pd6Dj5BLAhig/IFQ38nh3rxkDrvs3ndmgtl0jCdp5r9HeEbZ0mVJ8T8UG
 JS+gjVx+4BWFfNXi+RjSlTYY87QNIE2WzMXiUBUz1onnRR7cvQ2voj+HLLPA7pojXgJCtoUnoyw
 cubPjpOycN1DvWxU6uqv2KO0NMjNAhDp6A1jEOi4BkwZSMA+Ym2Hr8qz12aKlze/pkyV+3wUAXK
 QTbiKjD99t5wuetItJg4qzI5zGNfbK5t1Ox7C5wMTjwpxWHqPbeFD3dh2hXF166dBf9PAZCoi75
 de62lxjMLzbpCNwJHHh8YRMpUtjy0ZwW6qpG0kDVRsHunLISvZpZPIPqwE+TDY4kuK5fa1BPCKp
 llIUkYHtJTiqll9fiiw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NSBTYWx0ZWRfX7hLtZ6v8MaFm
 Nm+GxIfgpJCjT6kdPG//joyi5jSAR2YqFPj+RD5WLBeOuV3n5Id7r8EBe2XYi7sftGS2KvY8xbG
 U6ptYxXzxk35Mg2WZIfsLHtnVLD5C3isSP1mO2qdCLTpB/nc/n2o
X-Proofpoint-GUID: rVi7c3c-hlVPkob79Pt-oGbUW3vZzRGn

Hi Greg/Sasha,

On 16/12/26 8:14 pm, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Levi Zim <rsworktech@outlook.com>
> 
> [ Upstream commit 5153a75ef34b3f7478ca918044d0f05eed8fb3f9 ]
> 
> bpf kselftest sockhash::test_txmsg_cork_hangs in test_sockmap.c triggers a
> kernel NULL pointer dereference:
> 
> BUG: kernel NULL pointer dereference, address: 0000000000000008
>   ? __die_body+0x6e/0xb0
>   ? __die+0x8b/0xa0
>   ? page_fault_oops+0x358/0x3c0
>   ? local_clock+0x19/0x30
>   ? lock_release+0x11b/0x440
>   ? kernelmode_fixup_or_oops+0x54/0x60
>   ? __bad_area_nosemaphore+0x4f/0x210
>   ? mmap_read_unlock+0x13/0x30
>   ? bad_area_nosemaphore+0x16/0x20
>   ? do_user_addr_fault+0x6fd/0x740
>   ? prb_read_valid+0x1d/0x30
>   ? exc_page_fault+0x55/0xd0
>   ? asm_exc_page_fault+0x2b/0x30
>   ? splice_to_socket+0x52e/0x630
>   ? shmem_file_splice_read+0x2b1/0x310
>   direct_splice_actor+0x47/0x70
>   splice_direct_to_actor+0x133/0x300
>   ? do_splice_direct+0x90/0x90
>   do_splice_direct+0x64/0x90
>   ? __ia32_sys_tee+0x30/0x30
>   do_sendfile+0x214/0x300
>   __se_sys_sendfile64+0x8e/0xb0
>   __x64_sys_sendfile64+0x25/0x30
>   x64_sys_call+0xb82/0x2840
>   do_syscall_64+0x75/0x110
>   entry_SYSCALL_64_after_hwframe+0x4b/0x53
> 
> This is caused by tcp_bpf_sendmsg() returning a larger value(12289) than
> size (8192), which causes the while loop in splice_to_socket() to release
> an uninitialized pipe buf.
> 
> The underlying cause is that this code assumes sk_msg_memcopy_from_iter()
> will copy all bytes upon success but it actually might only copy part of
> it.
> 
> This commit changes it to use the real copied bytes.
> 
> Signed-off-by: Levi Zim <rsworktech@outlook.com>
> Signed-off-by: Daniel Borkmann <daniel@iogearbox.net>
> Tested-by: Björn Töpel <bjorn@kernel.org>
> Reviewed-by: John Fastabend <john.fastabend@gmail.com>
> Link: https://lore.kernel.org/bpf/20241130-tcp-bpf-sendmsg-v1-2-bae583d014f3@outlook.com
> Stable-dep-of: a912358996f8 ("bpf, sockmap: Don't copy 0 bytes into a full cork")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>   net/ipv4/tcp_bpf.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
> index 1af8343feea42..ad6ff1d559d17 100644
> --- a/net/ipv4/tcp_bpf.c
> +++ b/net/ipv4/tcp_bpf.c
> @@ -575,7 +575,7 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
>   static int tcp_bpf_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
>   {
>   	struct sk_msg tmp, *msg_tx = NULL;
> -	int copied = 0, err = 0;
> +	int copied = 0, err = 0, ret = 0;
>   	struct sk_psock *psock;
>   	long timeo;
>   	int flags;
> @@ -618,14 +618,14 @@ static int tcp_bpf_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
>   			copy = msg_tx->sg.size - osize;
>   		}
>   
> -		err = sk_msg_memcopy_from_iter(sk, &msg->msg_iter, msg_tx,
> +		ret = sk_msg_memcopy_from_iter(sk, &msg->msg_iter, msg_tx,
>   					       copy);
> -		if (err < 0) {
> +		if (ret < 0) {
>   			sk_msg_trim(sk, msg_tx, osize);
>   			goto out_err;
>   		}
>   
> -		copied += copy;
> +		copied += ret;


I ran an AI-assisted review and the finding looks correct to me.

The 6.12 backport of upstream 5153a75ef34b ("tcp_bpf: Fix copied value
in tcp_bpf_sendmsg") lacks the helper change that returns the total
copied count. The mismatch remains in the completed queue.

Both upstream 5153a75ef34b and the backport now account the helper's
result in tcp_bpf_sendmsg():

     copied += ret;

But net/core/skmsg.c:sk_msg_memcopy_from_iter() still overwrites ret for
each SG element downstream. Relevant lines in the completed queue:

         ret = copy_from_iter(to, copy, from);
         /* ... */
         bytes -= copy;
         /* ... */
     return ret;

Upstream 5153a75ef34b instead accumulates successful copies:

         bytes -= copy;
         copied += copy;
         /* ... */
     return (ret < 0) ? ret : copied;

A successful copy spanning multiple SG entries can therefore consume and
send all input on SK_PASS but return only the last entry's count. An
application retrying the apparent remainder can duplicate data. This
dependency is supplied upstream by fdf478d236dc ("skmsg: Return copied
bytes in sk_msg_memcopy_from_iter"); its total-copy behavior is absent
downstream.

Should we rethink about this series ?


thanks,
Harshit

>   		if (psock->cork_bytes) {
>   			if (size > psock->cork_bytes)
>   				psock->cork_bytes = 0;

