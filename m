Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796393464;
	b=wT8HQpYUQd0hiukhKfo1mdjE0QTHkUTQ1SqiVTiSA2KeM/eGuv8+bP0yRVRyVMV9riJT
	 MVpmM+qImsIU/Hs56D5V56XRylkd63yUQJ5x12YrGrQNcMwHWYMaseDUqzwe3BlJhXar4
	 nnj1JPzp+XCfRbxOFgqDUWWXxz4NekyWNVsl5oVc/CL5Qex+9ieHHe5reBkGOJIaj+5bn
	 ck74kB1qbM3ullMTSiaBNO1bDhdd/8f4C8Wc9xwYXEp5MQ4OEdmf+U4ju+L1VOxPjNbw8
	 744qRD5f/Z0sbeuL0U9PIlDybzZ8PGkHVumJ5Jflhk9XOuU+0cJpR0dn5gDGQ8rGajg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393464;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=i31nnfv7G7MUlgTzyEb3ytRga74YOt1/Df06VDRASj4=;
	b=QZFIpQ2Als+FvkoroVUptrzxvXG02HcNfuGTtw/gNsc4UzuTNnQ/2txRTB/GXsZWYMbs
	 8NkiHezUxTFL9FqAw8vhUQWK/HTYi0giptBDgGcqg5ZWGelp7pn2Ge9QVqBvzOTZ3sGqZ
	 woBSvqvY3hgbSnPVitiDKGhCtIjn/Mr679Q1XUUMTYiUo1YOtu31ews5Edb5lrFGbFVG1
	 fK4zXObMyBsU4ItgjQXbuKsNLAWevaL9Nn7TJxSBFajp2689pYl6qvYFnWuHVKfFWaf79
	 J1DAUWllzV84Ukz0dNFZlzvq5KLdGj22R+AFnMqAgoLnEILWLUws3ZJaPsdN5Dhj9XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZmEhmr5J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.16
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012016.outbound.protection.outlook.com [52.101.48.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B00606A330;
	Fri,  4 Dec 2026 14:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B00606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZmEhmr5J
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QLXaFqLED598DPgtVXKxXo6/6J5fZlloou/12Ee/lQduSEI0ieZpjCJCemjuwCnpIkKbbLguo930lcxBdWZdr0dhJ8hTVvgqWak33qYBqx5Bni0hjI2md9subopB0L+3yYOS+iXOIvA7MEqjf9I05ll+iDKifi9Z46P/nlkUAC9EMdGUPJlz9nagChFOFZnRnluRUrsXS+/MNPuwqSG12hVU6YDa0vf5kPBEuwwpwxnqEfB0fcdjOliDGqE7S6HPVveTmuS0x8m3FZc9eN3ktiwPzvsGdLD3OJBLKxJKjm1b0n0uFIaBX/6AJa/ek8KpbraObnc+cGjxu0enUAHHuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i31nnfv7G7MUlgTzyEb3ytRga74YOt1/Df06VDRASj4=;
 b=vfow1RKAEg/YiCA2Or9R5V7+JYnsXOi2fL2Fpo5o1I/qhhI4ByRVMfqhgArFoSfuSJGGtgamZoINMZabPyFWGvFzuymxKVtJxsmrNrG+3cUh+S/apK3v39sld4vL5R4vxHXQ7vbMimD4B3FZA/k9HQ+7UbKDcAPjvZ2j9cJwphdpn4FHmO1qDcc9wfZhNjgR0SAJUkXoY8f28iaMSn2vslqRFQ5cfqK1kT9qWFV6gDIjjTr4RtOJvHdYZ5Zbf1mB+rN+to8u93RhaiYITc6TfwvbSFRUCjLZ/9JSM0KjRb0VC7XnmZvTGtHFDdmOj2ZhIQJLW8H5681JXIxOezHqQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i31nnfv7G7MUlgTzyEb3ytRga74YOt1/Df06VDRASj4=;
 b=ZmEhmr5Jl86hpjZWipQYU3yAr3YPHXI9evCb+v5ha8t/AimCeYRCOfUMq+JZYfmdsMlJ3IoRW3lRnImppkYHdAwGd5BdjB/GiyTyCfK98hU3yy6aEffO4hNolYD3yHNSd0FD28lg/c4Kl9t9ZYDMQNcrbKv0N5qjwZ0/Jy0IwLLw2Ms/EajnAc2U1Zg5R0rkF/1cmaHlkw86Z6PmccKe5qKCzftkob2bkKnwF7f3qOe3uT77sELVqbstsxR7tZ6H2LjoJ1BZfK4FCgr2qBkiKq5kW7ng4m+NBDa2Pwi+DgBHVSSFQB+NmfnOqIREWXee3SDUrxMsKUk+B+zZOr7RQg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by MN2PR12MB4079.namprd12.prod.outlook.com
 (2603:10b6:208:1d5::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:11:00 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 14:11:00 +0000
Date: Fri, 4 Dec 2026 10:10:58 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Leon Romanovsky <leon@kernel.org>
Cc: Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Borislav Petkov <bp@alien8.de>, Jonathan Corbet <corbet@lwn.net>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Kiryl Shutsemau <kas@kernel.org>,
	kvm@vger.kernel.org, linux-coco@lists.linux.dev,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	Lukas Wunner <lukas@wunner.de>, Ingo Molnar <mingo@redhat.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
	Jiri Pirko <jiri@resnulli.us>, patches@lists.linux.dev,
	Yeoreum Yun <yeoreum.yun@arm.com>
Subject: Re: [PATCH tsm 1/4] attestation: Start the new subsystem using
 tsm_report and mr
Message-ID: <20261204141058.GC1691862@nvidia.com>
References: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <1-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <20261203110136.GP31440@unreal>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203110136.GP31440@unreal>
X-ClientProxiedBy: YT3PR01CA0115.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:85::26) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|MN2PR12MB4079:EE_
X-MS-Office365-Filtering-Correlation-Id: 337d498e-613b-480e-4a39-08df52106c52
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|11063799006|4143699003|22082099003|18002099003|261022075727099003|10067099003|56012099006|261028144727099003|261026121527099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	HoZAPH8LUCiRQkgkjAWlYJ9vag270uK8Jw+y5VEpnD41xRY693AKjJ3+feCY2m2MYtXsWEyoYKgMZLSf0zIFmP2OcKZrWTrO7e7MPiq/Y4BcbIkaJ4xk0pOM6QNFuQFkZwWR8G2Exedzrall2MwJBq/JognPh+vkBQHIEBkAaoqiAYGTF2cyFg8RPzMziAflnYOGT3x8DbvMjg08r0U2Beg8d6EG1ZyOEhvDVVWhHGyaDaRqEcBKXsvg0gBDkrCxcFack3sMDZAtJlsFl6xCP/oP4qbGoCmZCRVhdpGHbuszwCTFLKRGKB5mtZ2CGXWelvJyXE7wJT/D6qpBxUiBnkiRRHwrF0TJJrJMTbYhglf3LFRjf1Whut5/S9hzTJrVh/+VV1LKkpxTNjkTh6CNYV/HF0UTBAG5Z/i1dxmVlQJ8I8eRYPZrjdkDF7ESv9ThH2Jx3TYKgg4+1yeVciztdVQdbi1MMd4ORljgs5mQwKyyAIf3lHpzhKUl+7ZmRjX34Pgymn+NVHiTMRGH/qGEkxnch4o9dWNsDfMEZqbJVmJ8JgHShBoI6mtdPUk3C3xvoIG/kGv3/lsDunP/KdUbqoyBFExls8BWRHhaoAXS2ou/0iLtid5AtERnfzkVKdhhynh63Yj40EJBrQoChtV3mo741L8o1Le4X2umJq6YxRY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(261022075727099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?eZlkMONZFw3IgKfj1OVEw3q724YaxF68YahOKiqnbIIDeyV35kMfvEjGIGmt?=
 =?us-ascii?Q?xoCdY/perxWBrOEIk5pE2ulJyoJMrET9/DEYhhmG2S3c8eEt7o0ubHEnBPDz?=
 =?us-ascii?Q?SFOYZ76299zRYp3RtqH8NwhMvX0/ExzWOpPR88StrWoVhUm2yVl8m7YMbqU5?=
 =?us-ascii?Q?1qAVHzaWVbPdXcnMZfkj3Ii4EkAoygmgC2DdSvGawZMMo2fos4AVhJ0v8pEl?=
 =?us-ascii?Q?BVahbWzqnPHsJ2RF/llqgor5ubPVozP6ci2Y1mrDSKOhbVyGHXum8oSFjstA?=
 =?us-ascii?Q?KCk0Q2lEEEHWFmK0NThDv4VP6zBOl1bZjdePmrnC5OcEiRkKCO0j9RN3Ej4U?=
 =?us-ascii?Q?8GDCW3W25tZhKXosu/NrEx96a2JDkcm7kFmO3PiW0ZGWA65/VkNt6geYI4yV?=
 =?us-ascii?Q?bT7LxVROgBaVzFFvV6RMtrbG+q4QrcqceE43XFbsw/FRKODaTai3nflVDalG?=
 =?us-ascii?Q?Gvs0iV5bh3HWNWpWVxioYWzXKGXvWCf4vz+a7N9XIctvXShATpA7jQANIUSR?=
 =?us-ascii?Q?d8CM7hXRO78PdnumjIBhuJQWVMbOFFGbVq79uDonSnyW4t5XuMGIOR8pRxS5?=
 =?us-ascii?Q?A/kFhpx711J3FGXFmOjCFpKFm2UZkj20eLYaau1pWNpz95Oqs3Wcz2gZrPc9?=
 =?us-ascii?Q?nu1sN7rYmAUV1svO9bYE2ePkanFzkgj3ETUH6BhUunDfFrpZNvhQCFtLkgkc?=
 =?us-ascii?Q?iE5/TqsdI9Wmqu6CEM8pZoJSx2inpdRIrJNmpmr6+T/C+XhLBLZuWWv9/WcH?=
 =?us-ascii?Q?o3atnUYe8hku1vg2HTDwA1XeYViRMzSPu3rGFBCxbnxsxz6eHtmv0EvxBfN1?=
 =?us-ascii?Q?FLXRpSHRPk/wqG39/6QAbeJpiqdw6vZ8rFbnaCB6wqhNg9ncoojYMmN+WrcW?=
 =?us-ascii?Q?1zCff6pHW08+3AkJwsT8GiQNY4Bd2Dg7ty45GsFwh1lTNbwO1o3LHvUUC95X?=
 =?us-ascii?Q?9WRrUg/L1MrxLPoMyvj3CPVu5DuC/R3e970dVgKWVErzCd+P9epXu5NXPY1O?=
 =?us-ascii?Q?tfoYi5eDpURDAV7qskOFpfNDOPUufdiDDUXFyx7B8ucM5UGEDrgvwRTYv9tY?=
 =?us-ascii?Q?g6hZ7ZCEvGl0ao2DfOUQ5pXrtGq3b+DeSAFXdKwITWc+VUc9VMO49m0rniwX?=
 =?us-ascii?Q?DPkdoIsQ6P7Tov+YiUD/7OzcXtD/AiEE+IDyseUTyNLU4dJDsPKuFB0kuS7+?=
 =?us-ascii?Q?Nl69JG8AF2VcErXby/L4guyHwP9J9h0XK4W64/gMPojJDxGU2IW4VP+NW/XJ?=
 =?us-ascii?Q?Vwr0LKCo54Pm9zfa4jlacVz21WuYoCEG2P5WOfXSngofRopJDWifM7dna0gD?=
 =?us-ascii?Q?xAe4akI4ddrVb4CceQFk7YMnJBBBsyW9Uph9WyfmMUCeOTMD7SHv8U67yZb5?=
 =?us-ascii?Q?O1Y9r661YWGjYyIOpnnoIs9XHRKcIw2F3EsMM1saO2cRL3tOFXJ3vtwTMblG?=
 =?us-ascii?Q?D4ZdcOcaPOHSmUHGve0/Cq0DF//0xmvBvZWVn0hnjDdq7nGbipSbCCHaJ6v5?=
 =?us-ascii?Q?rvVmhW1m4XjTru2JFyT9LwiZroki50nrR1GHq76QdlA5Y8u5UgmNoKIGHaBr?=
 =?us-ascii?Q?6+NdOi2+Ojf58kKk7RxNbSwG+q5/dZ/MJt4RGFA7TdgNDXvKS+nZPAu9/S/y?=
 =?us-ascii?Q?JCAnsVRRxZ3i6Pwnmuo+HVngVNyqVpGKZpDtxrSspjeHGX6CNKSe7NFjqANN?=
 =?us-ascii?Q?PGgEOkqVWX2bGaMXCJ65Fq0rNah7PLiR1ID1l6ijfY9hvEx9?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 337d498e-613b-480e-4a39-08df52106c52
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:11:00.1496
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ixqht6nvSKolzxsyCeLUjB2szhHKftP2SMV23N5SA5gi9neo5f++JB4ldrTjqk4F
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4079

On Thu, Dec 03, 2026 at 01:01:36PM +0200, Leon Romanovsky wrote:
> On Mon, Nov 30, 2026 at 08:52:21PM -0400, Jason Gunthorpe wrote:
> > @@ -0,0 +1,17 @@
> > +# SPDX-License-Identifier: GPL-2.0-only
> > +
> > +menuconfig ATTESTATION
> > +	tristate "Attestation and root of trust devices"
> 
> I wonder if you really want this subsystem to be built as module. Why
> not to declare as bool?

When we get a kapi the in-kernel users can depend on it and then it
can naturally be forced to non-modular. IMA and DRTM will both by
non-modular users.

ATM we don't have that and all the existing is non-modular so this
seems OK.

Jason
