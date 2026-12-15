Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797293491;
	b=JXQiBNcAvWm2nKiBoxwjNdFPAJCqBnGbXfwR5oGf52sWk/h0SBc2dU8NvaGWDci0NUoQ
	 NTKLzWBUWwcuIoP4D8tPmfV8DND/j866k3wzfrDmaSa3MkOMeb8UiX4q93mFho690usQ1
	 34AbkEY9cKB9OyGIJdTTglajcFSR0GmY74w8Xr4yuEKZ9EbEOSfoSKodQVeZ4oaW0OseU
	 YrhY2jLHeg5kOhU2dopoK4CDYIhAGaKSv4umnTxLgGSIbYtmZdE9VGTUwrPabvLGmzhSi
	 hSCr31Ub3uvBeujnQsK1ycVx3VVhJ+30tOUVEreNfHCJrMtBu7+wBKqUzFOxHb34QHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293491;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=2RyEW10jT8EJdjfRjb2g0A/iD4fXZXLh/pQSbi3LbNw=;
	b=MPc3ZdQmv3OZZM7w2D5Mdja9jdu8yAC5QwYIoiJ8OafyYxWGvZ+J0MMO/muc1D7X9mhX
	 ysMbomEyaWuJbOmLDVE6K1IuEY/97qLFvrEKhRqGHvy1ahb/QTjxETugd6ttcDL1cZ4kZ
	 fZwA1fkGpCCm5SHOjIA4SnSy2wbQHf/ouuA5iFYAK5807c0xjTrRd5SXs4yBBdkjCTKJh
	 XRYxTGjdZUry+aChzY4zVvrKRQXeeftOonjns2UYbUQwEIlNsIG75VLTdi+cOhX7urEfz
	 wV77B+r6yinp5n8HST5klUuGbzhvdQqa0QLeMftrNCrHdEhFyBV0JlV7lHHCHbNeaoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GVONgpOQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.57
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010057.outbound.protection.outlook.com [52.101.46.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885EE606A327;
	Tue, 15 Dec 2026 00:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 885EE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GVONgpOQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qopmuh3NNXj65Sjjq1KVsngsT3FdNT1SCrZB2bpvohSebvtZUSbZWTicMVBKIQdNDJc+KTgfI0YbtLL1mExcqoI5wgEUay2lshCYPpmvCs8uLSPmw91T9AJ7Xlk8Dz03xMZbw82P5dC9QO77fTYF+o/IunF6N2zkkNZ3mgw6GnebdsDKE7g8ueYgFTQpbnJPNWLfMG6l9p38WTTz9qAX0tlYbXZ193O+NHs+xWZ6pUJ4ZBhXDOfBCD+pZMGLuLBJucEd1yhJfi7sAQ9ksCTnQsyExK7rEaRnRORHXHZnCGe721LWWZPIfmM/NgkyC+GM1f9D6mPSawa79u29e1Ocag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2RyEW10jT8EJdjfRjb2g0A/iD4fXZXLh/pQSbi3LbNw=;
 b=T8HXhIXz9acL/MOxXOKiM1L8soiUxM6TEXRa/Es+lk7WWNIfLqi7k5Orz53x1UcATrMUCsQ1r+g2UN+f5KPpXWLWVvT2akE55S6RNLOwDgjTnOoGTlP5eQ5qT/23UrtO57ri9Gcao5io9GjZUOVND3VhTVJy5NJ/0n4bFGG5fHI3Pjd1zB8rk5q8ByMJwcEDnOO8GKFtkD9ROrtrjnu4Of5c8zp0Q6tE/0THOU4H24yDxXkBqpy393hx9BfACwEtEJR/V0bVhDI4iABiSsbqDZ6ZBZesyO9057MzEJSRJ7kuri7fF1+bXetfUm8/DMXpVdq4D2x9rrac25dYlFtKKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2RyEW10jT8EJdjfRjb2g0A/iD4fXZXLh/pQSbi3LbNw=;
 b=GVONgpOQaQn174Cu/i1wtXk+EzSNyvZ6WOsDOWqLsZqIxXBdBQpRxSzrZXmJy7gZQDKOqfJowSM+2XiujfWneK7ce0KEz3QEeQ0kjrRSQ44PMNsdnWFMwZQRymRcb8UNKiw52TETdXv/pJ4JsMcrfUKyKMKZT+j8ZD325MT1b+M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by PH9PR12MB731475.namprd12.prod.outlook.com
 (2603:10b6:510:414::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 00:11:24 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 00:11:24 +0000
Message-ID: <5baec8d5-4527-4ba1-b1aa-11948e6b649a@amd.com>
Date: Tue, 15 Dec 2026 11:11:13 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 10/18] PCI/TSM: Add helpers to prevent disconnect
 while in use
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
Cc: Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, Kevin Tian <kevin.tian@intel.com>,
 Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
 Nicolin Chen <nicolinc@nvidia.com>, Robin Murphy <robin.murphy@arm.com>,
 Samuel Ortiz <sameo@rivosinc.com>,
 Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
 Steven Price <steven.price@arm.com>,
 Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>,
 Thierry Reding <thierry.reding@kernel.org>,
 Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
 Xu Yilun <yilun.xu@linux.intel.com>, Ashish Kalra <ashish.kalra@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 Jonathan Cameron <jonathan.cameron@huawei.com>,
 Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
 iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
 patches@lists.linux.dev
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-11-aneesh.kumar@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261125081121.379481-11-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5PR01CA0001.ausprd01.prod.outlook.com
 (2603:10c6:10:1fa::14) To SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10)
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|PH9PR12MB731475:EE_
X-MS-Office365-Filtering-Correlation-Id: 02298a6c-5d7d-4025-3e09-08df5a3ff456
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|4143699003|11063799006|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261022115727099003|18002099003|22082099003|56012099006|261028144727099003|261102130727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	BprTl8VXmZ5RlNzbPFfSjAr3nB4jltq737V/Axf2XHUXuA7Y/rjC6LxxB2Iv4LhSFBrygPXzoSMSqiSldmVDvQUohnWRF4Il/asGTCcoeFZCVneFIS+5ik8BAdu+X7VZKkda+yO28UJ0KlpDDSYyTpJc9ZfPy5BipuHfk9M1kCfIAwwj5HTUl06FN5mV8PLQQj5hpADR4MK3AS6RT67XJarFEob0k9+3JQA15AWgX6Whd0eHiiecrQoMjNP9R2idSey8Am0H0ytyCJZcendOyplGaN2Bg2m+gO4OkQ7hKlWUyFek23iP6Lyd0khZfB3bTFmIUpJmdEzE5PIPBUsfOjEfn1xQG60uwYYYqQ3wtBY8NzDCbXU6GUc85WIzVCVYXA/ly+CmguXTtwwZRSCKqQpAtNcW2iGIbF7JH6HtsjAsC81PUNbOAMU7OrixDzytYN8PVDoviJpuY8WdgjM58gbBiSrbi7iTVytYPFD9KuqKZZlpc/Am0mJxJh7ZcLyzdHNrEnbUKqKryfsp4jLAQWODvDnY30CYIY6Moj5qqzK/P8l/LAoiOrg6Ru1aLCpLZoLL6KZwdv/J3zaScLX7Wdi0J7aptmgDspYaXr8fSDeI/w6KHAE4Glw42DeEnUd/
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261022115727099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(261102130727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c0ZTTkV4K09zQUw2Tk12WGM0aitsenArZ0RzQSt1MWxFQlZRNm1RMWYyRnR6?=
 =?utf-8?B?alFvbFBTOVdPVXFSbjhLQjVHMm42d0M5Qno4cUdJclRNblJBUE5OQlV0d2gx?=
 =?utf-8?B?VW9qbkV1b2VLNlVqSllZT0xnQjlEVk9FZStLSlZZY0lJeDRGSUpLa3lPK1RY?=
 =?utf-8?B?THhXOGpOVDBia24wMm93RE4zZkxNNGpDVEpnMXZ1V25XSkNDeU1QazFJWWpu?=
 =?utf-8?B?d3lkQ0t6Z0w1VVBwVmhkNXJybDlaNmRpL21YRlUya3NrWkV2YnVQWllxdGxV?=
 =?utf-8?B?OW1VWnpwKzhDUHpQSkxEYmpEVklIdDNERWF4ZFZwSkZsd1lkeVZoTmFLT3Zr?=
 =?utf-8?B?RXI1SUlzQ0V6cTR6Rk1JdjQ0ZEdTYjhDdnlqQnFXS01uNUdua0lRbHFNZ2pS?=
 =?utf-8?B?cU5DWm54Y2hPWTF6TmlzS3hrT0FCTFJoK29KUXUvYXhmYkdhTzdCa2dXV1BH?=
 =?utf-8?B?eWdSMit4Zi9oQWVTYkY4QllxRktkd3Q5UkhhZFAwNHZUVUdvUDdmdU9ESWhP?=
 =?utf-8?B?YXgycWhyQmF2aU9OVnRiL25SbTlaSVFOUEtqRytKT0FBMTg1bnFaTkljZTdF?=
 =?utf-8?B?TkVNdFVSTlNDL2g0SHEzeEVnR0JoQ0RpdEw1M093OFdRMklMZkdwV1BKWVF3?=
 =?utf-8?B?c0M3QXo1bzZ4WW1IZnZ0MzJUYkZYSE1Yd0Vjdkk5R2RGVHZkdjZYUkZ6L1ZP?=
 =?utf-8?B?MFRtRmx6cjBHUjJQUnBNK0VRREw5bmhhRjg1YVpqSm1sQUg2bGJ0VEVnTnRy?=
 =?utf-8?B?VWYwVXFxZ2podk13K0paNzNteWgxY0hYMUhUUXQ5U0NXVVlIY0pMWjRkbE8x?=
 =?utf-8?B?YlJsTHFiRUwvTjBGZTFjYjNYS0p0RW5GN1BsSVJCdlJrZ1FzT0ZURjdNZjZ6?=
 =?utf-8?B?WHFqTHlpSlNCUytoL2R6WktPRHM0K1luMkRKNmlVWC9wVFdpdUd6OTI5QUcr?=
 =?utf-8?B?Z0VOTHMyMHI4TVpGUzZpb0VXZFJodVpHRHljYzhpR1I1SXp6b0RsSVlqS2FQ?=
 =?utf-8?B?MjdwbjFRTk9mRU1oTlJPUUZEZHh1MmtyYmMycCsxb0M4V1IzRlVpMk9MWVg0?=
 =?utf-8?B?RkQ3bEVZeEkzeitnOTVzRlRPL1JWaVU2QjBJejVpTDNaWE1IOGF0NU1xeE1Q?=
 =?utf-8?B?YlBHMnhjL0lNSEdxNXY1V3BFbGJMZmRTaG9IRzMwcjZ1Wm9kbDZ0V0pGTTdD?=
 =?utf-8?B?dG1tQ0J2eVlQWHBDa0VleWlBNU5pS2lCdlM3bjd5cG1tZi9GSk5aVW1nMTlR?=
 =?utf-8?B?RzdRL3U0ZWorZWFScHpJNU5XR04wVHNMY1hSU3dFZGl0cmU5cWYxVDM1RGFV?=
 =?utf-8?B?UGE5Z0Zhdk1rSjBwRHh6RkJkQ2hRQTlmSDg3U0IwYThFWjVaVnk3a085NUhT?=
 =?utf-8?B?ZXJHUEFpN0JpTkhVQVhVeHlrOUJDV3dDUG85V3BhczYvSTdUbW80bUNsSEh5?=
 =?utf-8?B?SUh3NFlMejB6UHBYWWM2ZmdQL2R0NlY5VElXSWRmM1p0TXlXYzNHVmpCbmUv?=
 =?utf-8?B?SmQzZ0ZjRG9aNU16N2pGUmViSGNIMU9oNW5KMEtCd0g5cFpXMmUvcG1vYWN6?=
 =?utf-8?B?UEo4ei8xaFlwYUVFb2E5M1FPN3BLY1FLa0w4NzErcExxWG45eVFwRGJTTTd1?=
 =?utf-8?B?KzZZZWY3b2Q2Tk9rd2dFNm43QmhBbzRlL2VUSTN2UFNHMjY3SlArVDB5eTla?=
 =?utf-8?B?NG93aVRnVXVJcGZHSzRRMW1QVEFQN3VLQkxld1lpM0ZqNng4Z0k1V3BhVlZp?=
 =?utf-8?B?ajBicmFwcDlXSEVST21KelVqSGxYcjkzVFQzMkpjNllZdE1vUmIvSmYrWFdj?=
 =?utf-8?B?L1FvcUdlOU4zV1RNTW92UnRVU1QrYVdCLzRSL2Z0V2hJZzl6bkhXNHhzYjdQ?=
 =?utf-8?B?YU9FY3B6eFB2ZHlSS3QyZ2ZBV2RBRGtBUGVlMzdVc1FJaEk5dnpWeFd4dExO?=
 =?utf-8?B?dG9nUHdNWnY3TVp4dWRHYWNHdVBlM21Oa0dhZlFCZEVIeWpDWDU5bGFtWEtL?=
 =?utf-8?B?ZDN6NDhnU0ZDNFUrakNWNDFjM25jVjFsWnlGSTNSemJUTGJ2aFJTNFM3d1lR?=
 =?utf-8?B?bmxZVVZGdzUvNDFDZElYaGttYTRvZ3MrMjZjaUJVTnNaeEZESWp3aktsbTlp?=
 =?utf-8?B?VkxhUVlidzE0T0J5MkdoSVhWTVdNUXlPK3JTRmlyK3FxYXNxZ0FVZnZwbmgy?=
 =?utf-8?B?blIrcm9KUkwwUmZZNm9JeEFuSlB1Ty8ybTh0aXNRTWdEUVhWaFNYOWw1Zmx1?=
 =?utf-8?B?b3l2U1lWQlFMM1U5RE1HazhMQXk0MlBtTXFkSEpBV3VOVDVybVQ3Y1VtM05o?=
 =?utf-8?B?dkRRUDd1YklXckNyYVpYNnRrcDNXQTNuSkd3Vy9NYnNvNU1qWEtRQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02298a6c-5d7d-4025-3e09-08df5a3ff456
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 00:11:23.9832
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DVYfCU/jlkB41W/b6V0q3c9CuzpM14mc7sPbMI5ygD5Rqq2eQc6uTgwFNKs2EBO90YvKQoBaiA8W8toz/Zzk2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR12MB731475

On 25/11/26 19:11, Aneesh Kumar K.V (Arm) wrote:
> Add PCI TEE Security Manager (TSM) helpers that prevent PF0 disconnect
> while a function is in use. Validate the function's TSM association and
> increment PF0's dsm_context_users count on get. Find PF0 through the
> same function and decrement the count on put. Reject disconnect with
> -EBUSY until all users have released it.
>> The caller must prevent removal of the function between get and put, for
> example by keeping its VFIO device open. No per-call allocation is
> needed.


Why not pci_tsm_unbind_all() instead as in https://lore.kernel.org/r/20251105040055.2832866-5-dan.j.williams@intel.com  ?

We do not prevent removing VFs on a PF with running VMs, for example, how is this case different?
> 
> Cc: Bjorn Helgaas <bhelgaas@google.com>
> Cc: linux-pci@vger.kernel.org
> Cc: Alexey Kardashevskiy <aik@amd.com>
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Lukas Wunner <lukas@wunner.de>
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>   Documentation/ABI/testing/sysfs-bus-pci |  1 +
>   drivers/pci/tsm.c                       | 79 ++++++++++++++++++++++---
>   include/linux/pci-tsm.h                 | 14 +++++
>   3 files changed, 85 insertions(+), 9 deletions(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-pci b/Documentation/ABI/testing/sysfs-bus-pci
> index be9126e56894..2906257eb610 100644
> --- a/Documentation/ABI/testing/sysfs-bus-pci
> +++ b/Documentation/ABI/testing/sysfs-bus-pci
> @@ -660,6 +660,7 @@ Contact:	linux-coco@lists.linux.dev
>   Description:
>   		(WO) Write the name of the TSM device that was specified
>   		to 'connect' to teardown the connection.
> +		The write fails with EBUSY if the TSM is in use.
>   
>   What:		/sys/bus/pci/devices/.../tsm/dsm
>   Contact:	linux-coco@lists.linux.dev
> diff --git a/drivers/pci/tsm.c b/drivers/pci/tsm.c
> index 1423c64dc9c8..73f16a9a78ef 100644
> --- a/drivers/pci/tsm.c
> +++ b/drivers/pci/tsm.c
> @@ -292,6 +292,51 @@ static int remove_fn(struct pci_dev *pdev, void *data)
>   	return 0;
>   }
>   
> +/**
> + * pci_tsm_context_get() - Prevent disconnect of a device's PF0 TSM connection
> + * @pdev: PCI function whose PF0 TSM connection must remain active
> + * @tsm_dev: TSM that must manage the device's connection
> + *
> + * Verify that @pdev is connected to @tsm_dev and increment the DSM user count.
> + * Each successful call requires a matching pci_tsm_context_put() for @pdev.
> + * The caller must prevent removal of @pdev until that put, for example by
> + * keeping the VFIO device open.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
> +{
> +	struct pci_tsm_pf0 *pf0;
> +
> +	guard(rwsem_read)(&pci_tsm_rwsem);
> +	if (!pdev->tsm || !is_link_tsm(pdev->tsm->tsm_dev))
> +		return -EOPNOTSUPP;
> +
> +	/* The device must be connected to the TSM requested by the caller. */
> +	if (pdev->tsm->tsm_dev != tsm_dev)
> +		return -EXDEV;
> +
> +	pf0 = to_pci_tsm_pf0(pdev->tsm);
> +	guard(mutex)(&pf0->lock);
> +	pf0->dsm_context_users++;
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(pci_tsm_context_get);
> +
> +void pci_tsm_context_put(struct pci_dev *pdev)
> +{
> +	struct pci_tsm_pf0 *pf0;
> +
> +	down_read(&pci_tsm_rwsem);
> +	pf0 = to_pci_tsm_pf0(pdev->tsm);
> +	mutex_lock(&pf0->lock);
> +	if (!WARN_ON(!pf0->dsm_context_users))
> +		pf0->dsm_context_users--;
> +	mutex_unlock(&pf0->lock);
> +	up_read(&pci_tsm_rwsem);
> +}
> +EXPORT_SYMBOL_GPL(pci_tsm_context_put);
> +
>   /*
>    * Note, this helper only returns an error code and takes an argument for
>    * compatibility with the pci_walk_bus() callback prototype. pci_tsm_unbind()
> @@ -381,7 +426,7 @@ static void pci_tsm_unbind_all(struct pci_dev *pdev)
>   	__pci_tsm_unbind(pdev, NULL);
>   }
>   
> -static void __pci_tsm_disconnect(struct pci_dev *pdev)
> +static int __pci_tsm_disconnect(struct pci_dev *pdev)
>   {
>   	struct pci_tsm_pf0 *tsm_pf0 = to_pci_tsm_pf0(pdev->tsm);
>   	const struct pci_tsm_ops *ops = to_pci_tsm_ops(pdev->tsm);
> @@ -392,18 +437,29 @@ static void __pci_tsm_disconnect(struct pci_dev *pdev)
>   	pci_tsm_unbind_all(pdev);
>   
>   	/*
> -	 * disconnect() is uninterruptible as it may be called for device
> -	 * teardown
> +	 * Refuse to disconnect the link until all contexts have been released.
> +	 *
> +	 * disconnect() is uninterruptible as it may also be called for device
> +	 * teardown.
>   	 */
>   	guard(mutex)(&tsm_pf0->lock);
> +	if (tsm_pf0->dsm_context_users)
> +		return -EBUSY;
> +
>   	pci_tsm_walk_fns_reverse(pdev, remove_fn, NULL);
>   	ops->disconnect(pdev);
> +	return 0;
>   }
>   
> -static void pci_tsm_disconnect(struct pci_dev *pdev)
> +static int pci_tsm_disconnect(struct pci_dev *pdev)
>   {
> -	__pci_tsm_disconnect(pdev);
> +	int ret = __pci_tsm_disconnect(pdev);
> +
> +	if (ret)
> +		return ret;
> +
>   	tsm_remove(pdev->tsm);
> +	return 0;
>   }
>   
>   static ssize_t disconnect_store(struct device *dev,
> @@ -425,7 +481,10 @@ static ssize_t disconnect_store(struct device *dev,
>   	if (!sysfs_streq(buf, dev_name(&tsm_dev->dev)))
>   		return -EINVAL;
>   
> -	pci_tsm_disconnect(pdev);
> +	rc = pci_tsm_disconnect(pdev);
> +	if (rc)
> +		return rc;
> +
>   	return len;
>   }
>   static DEVICE_ATTR_WO(disconnect);
> @@ -768,10 +827,12 @@ static void __pci_tsm_destroy(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
>   	else if (tsm_dev != tsm->tsm_dev)
>   		return;
>   
> -	if (is_link_tsm(tsm_dev) && is_pci_tsm_pf0(pdev))
> -		pci_tsm_disconnect(pdev);
> -	else
> +	if (is_link_tsm(tsm_dev) && is_pci_tsm_pf0(pdev)) {
> +		if (pci_tsm_disconnect(pdev))
> +			pci_warn(pdev, "TSM connection is still in use\n");

so it refused to disconnect and yet we proceed with destroying of the tsm_dev? imho this is +1 for pci_tsm_unbind_all() (and I struggle to imagine a situation when this pci_warn is possible). Thanks,


> +	} else {
>   		pci_tsm_fn_exit(pdev);
> +	}
>   }
>   
>   void pci_tsm_destroy(struct pci_dev *pdev)
> diff --git a/include/linux/pci-tsm.h b/include/linux/pci-tsm.h
> index 6fe3d0ea875f..38b03d71e3f3 100644
> --- a/include/linux/pci-tsm.h
> +++ b/include/linux/pci-tsm.h
> @@ -110,11 +110,13 @@ struct pci_tsm {
>    * struct pci_tsm_pf0 - Physical Function 0 TDISP link context
>    * @base_tsm: generic core "tsm" context
>    * @lock: mutual exclustion for pci_tsm_ops invocation
> + * @dsm_context_users: users preventing DSM disconnect
>    * @doe_mb: PCIe Data Object Exchange mailbox
>    */
>   struct pci_tsm_pf0 {
>   	struct pci_tsm base_tsm;
>   	struct mutex lock;
> +	unsigned int dsm_context_users;
>   	struct pci_doe_mb *doe_mb;
>   };
>   
> @@ -165,6 +167,8 @@ int pci_tsm_bind(struct pci_dev *pdev, struct kvm *kvm, u32 tdi_id);
>   void pci_tsm_unbind(struct pci_dev *pdev);
>   void pci_tsm_tdi_constructor(struct pci_dev *pdev, struct pci_tdi *tdi,
>   			     struct kvm *kvm, u32 tdi_id);
> +int pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev);
> +void pci_tsm_context_put(struct pci_dev *pdev);
>   #else
>   static inline int pci_tsm_register(struct tsm_dev *tsm_dev)
>   {
> @@ -180,5 +184,15 @@ static inline int pci_tsm_bind(struct pci_dev *pdev, struct kvm *kvm, u64 tdi_id
>   static inline void pci_tsm_unbind(struct pci_dev *pdev)
>   {
>   }
> +static inline int
> +pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
> +{
> +	return -EOPNOTSUPP;
> +}
> +
> +static inline void pci_tsm_context_put(struct pci_dev *pdev)
> +{
> +}
> +
>   #endif
>   #endif /*__PCI_TSM_H */

-- 
Alexey

