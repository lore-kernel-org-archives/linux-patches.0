Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796147843;
	b=qEHLEDLBtjSUPpk5rGwIcFv/x65tkwvy2FsVTAmVZsdBTTu+NgStQSUiA9kvNQdERyHz
	 eSR2YnWF6ttRttaGP31RiNhuLJmQqDTElUeYawkQsre4K6vrMSI6PIrUAGu2YAaaM9D8c
	 vVFvy8H9kn7jERz1Mwj6LDR8wz7lFeeFuW+CtaU5h4HcJUf5b84gRN5HnGcWjMPHHx6QD
	 YANZEg2jteGqyjbeWLC7kZeJ3sV/0593qWKuDbyD+oS694lFnSlKSbIr2EFhdToMbUwPC
	 tFzA7FC1iD+kBSFhwoLND58l8uaX26NO2UhmcI6LWhWa1JnZX0B73a0holSzH7fVvNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147843;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=R3Xdx/fluhq9ebWkYpN6VY3Xo2sf+fQBP++X3XMW6+M=;
	b=O1NqRhpzB+kALtkvI+Uh1VpvTlzsfK7A31bcamrvKs4urShFGVr0EkyJXbiON3V6mWKM
	 XfS7wZSYreIlMBPoZ7Dap+H3evcqWPpOAGWfHxbYdtdvqesf3nxY7VTdPHEPadNLztmxQ
	 UVgFCDA+lx2+g8yqFpSvDl97qiF0OEQFj9gSNMpJ3Xq8SzUVWItbm8y8RMvMXpoof0r4W
	 3Ccu+C0XFUBW2w4XHQpcUXk98dim8UPfWMiMqpQiBKssyf6J7xYlyI+KoLucEKGXHRkLr
	 mLesZvuJFfUm+zXa8TZU7SI2IVIpKF5d7oVaRqXMYh4f59A9hxswR130Pcf7oiPXNQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ckgV1TCi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.15
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013015.outbound.protection.outlook.com [40.93.201.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A921B606A32A;
	Tue,  1 Dec 2026 17:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A921B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ckgV1TCi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CROh0L4bDsnT5xlZ9wjzUsSkoDzDYzxCBqRCZIuCpGceLrrzite3uyG4QODG6GDu9CL9rjccR9rUdG5KisGBjVi6zzZzEqh+50D+opVCIXfSH5xQ0DpCZMuEEbV3YPq9834sUEJjR0vUADyxmW7yq60Y7KoNedYTaYjO+WMp+xKy/mRHHQLv+d2IgTvtA4c9kVvEAYSG3yOuVe288TU3XdwJ3LH6e/RXIfuAa5FvSDIZY1knZnzJ6F2V2ExfRrvpIHhaklLLbDrTjS+UwiwtyJoQJ3iypYA7HUjd3CmBvDT0EhjQ4Z4GdOh4O1TFyZWzjI57PgIYd+2aFIaJIkLzlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R3Xdx/fluhq9ebWkYpN6VY3Xo2sf+fQBP++X3XMW6+M=;
 b=DZLD+GwV3A0WUgtqiT3qL9KDWUB3T29e/dmLOrmD07U2ESebYzw/PJXD82Sg3Xh8AodNSvyOhYR0Upg+ztl6BivmTvm3Zh4evxMnue5XQySdtj8EIRpYtIPOV6ZsoF0zGIYEJjHR1txFfsXss337WJYuedkRAYFAtLFZANSB1LurhBPnmei1II3d07sWV6srB8m5TRYqhPA52gZenRsnElW3G5y7uR1QPWwnj9Extm0nH6nYZdwzzy+i6jAm1gPBV7lqWphosorM/PCL3UjGuLql9oBI6IKiy37Vx8Qt8Of9z4rNrn2FgTWEZc2FisO9E7/QfuT982KGa8/xZvECDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R3Xdx/fluhq9ebWkYpN6VY3Xo2sf+fQBP++X3XMW6+M=;
 b=ckgV1TCi+xa7JrnQA+KSqU8EHKh/5RqQYOZSjG8QSxxmdmMGUnERZalL27zBA+dhFKNfzhn486DDRIPCr0fQeuiOHyUq3AhOBCRmF5Qd9aDhYAgHhNBtkMD1WaFbNEEgm32KdW+KpGe+J2JLYCkaLTGf0cxA7xEmpcWEcvcN/IWXU5VpJQ1VM8t5dxZtNrEMgPeqZ/iWOkQJF+VN/9PMKf+OBFzn+TIQ5FzFW+d84g7Egb8YMFTmQ+cdsX3UshPhkDbilRlWNu1k+XS8RrfO5rh0EGlEm6iehGDPEZTo+iSu5x23Da0hw3juFInfS6/3sjSPIfte3YXUm7ckKEG71w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by SA1PR12MB8141.namprd12.prod.outlook.com
 (2603:10b6:806:339::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 17:57:12 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:57:12 +0000
Date: Tue, 1 Dec 2026 13:57:11 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
Cc: "corbet@lwn.net" <corbet@lwn.net>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"shuah@kernel.org" <shuah@kernel.org>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"kas@kernel.org" <kas@kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>,
	"rdunlap@infradead.org" <rdunlap@infradead.org>,
	"Jiang, Dave" <dave.jiang@intel.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
	"hpa@zytor.com" <hpa@zytor.com>,
	"lukas@wunner.de" <lukas@wunner.de>,
	"tglx@kernel.org" <tglx@kernel.org>, "bp@alien8.de" <bp@alien8.de>,
	"skhan@linuxfoundation.org" <skhan@linuxfoundation.org>,
	"aik@amd.com" <aik@amd.com>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>,
	"x86@kernel.org" <x86@kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>,
	"jiri@resnulli.us" <jiri@resnulli.us>,
	"yeoreum.yun@arm.com" <yeoreum.yun@arm.com>
Subject: Re: [PATCH tsm 3/4] attestation: Move Intel TDX Guest tsm_report and
 mr driver
Message-ID: <20261201175711.GJ114472@nvidia.com>
References: <3-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <7187409e-becb-4a94-a669-29c39ecd7343@intel.com>
 <3d72a83e7b53ede757c5ac38a6c0a1316f734b51.camel@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <3d72a83e7b53ede757c5ac38a6c0a1316f734b51.camel@intel.com>
X-ClientProxiedBy: YT4PR01CA0249.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10f::16) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|SA1PR12MB8141:EE_
X-MS-Office365-Filtering-Correlation-Id: 6bfc97b4-7771-4b90-ea7a-08df4fd486b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|56012099006|10067099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	IKFjzcI9p0NusejSGzXmuJA5v6n1xjt2iT02Xeud/sgea0PZ2EKqpQPfZqacr8RnKoOlaOYsyKLy6PeT5Qfokpwgp6jxh57mBeqbKi5YKCsg65fwQ2BjcJ7GNfFjJqIZa4+mcmIhn7hmKWTgMnH7765CVz/Ntt6GNSetNVRG1WoAPdtpgAvFzMp94rP8wVgeMjRWZhPpDK2IafHhgfFI+3p9q9RhpItmFwAEx5YekdiTEiYkmX57TtQMPtfsgYxMn6WvwzKZcQmXDDUt7yv8qdwfrlEXpfaYKvI46yXL8P1sWQDL9iK83d9Gl2R3LIys82+UgUAs7khMOd1BIPcTPJbwpSeituFl9LIGchxuot1uYnKY2xAnRIhf3yLVupzTwh/o6e/dqBuQZP5lFZtSJPs4I1URgM1+MTgY9rMEx0c1UN8kuD1LlXaH6PZ2zqGxVYTX9+z+SqNbcsKDDpne3GkUTzFaOXAQNRqhVBpgFESfmx5LbEuq1iFLLQ9tpF9pwBVqNUzg3e1ru566p5VpcuHr0b9IcnJ+BMzI9PKl+QqniayVGU0Ds0F3ZSIxnHwFN9/m8904KGkSDe2bTqHRIlLnjXJFloY1x9/xPR8zz5GG7pEnHJ8EbVp+bHtiAc9ACKi99KbOiS66QVpfdq96PGDsU8wvwX/hVSvRG5WSvF4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eWcyYUxhcmxmSUh0ZW85U1Npby9aL0V0dXprRksvS1hkNUJBbjF2NGlZZHA1?=
 =?utf-8?B?YjFKUnNWdE5paUJRL1plOWtwSE15aEFQSlZZMU41dCtWeHAvc2paOGloQTJX?=
 =?utf-8?B?TU9MV0VpaEVWanJnZE9HMTFpZGhFbGw3ZGR0UzQ5NDhCa0tFRUFTODk4cUJF?=
 =?utf-8?B?ZkpzR25hS2NESjRhTE5vcmJMWTJqU2UrODJtUDk3S0JhT1RId0Y5bjByVmFr?=
 =?utf-8?B?L1hybnlpRDFuRVp2NzdxRGpaOUFDa25VTTJsOGJaN0VvRTZGL3ZEeVFtbWhC?=
 =?utf-8?B?dVB5c3FnZ3ZUc01lUzNMQWJQTlVLUWRYZEVYaUQ4K0VGbVI3QmkyRmFoUjR2?=
 =?utf-8?B?S3BOTHdFaXlleU9PamRORThhZlFwSUxjU21aYWNsVk8wMXlYeU05cHptN3dW?=
 =?utf-8?B?OWFsdmpkVG55VWM4bmljWmJOb0IxVkRwNXVmR1RXd2dkQWJoZUlmUVNyaXJS?=
 =?utf-8?B?a3hxQk42c1gva2wvRktJakRrU0tJQTlYV0p5S3BhNnh6MnBFQ0FHc09WekFu?=
 =?utf-8?B?TUpPc0YrR2IzWjhDaGRKWms5a2JKd0dPRzJwZk4xZDc2TTJEOTc2cGpoRFBK?=
 =?utf-8?B?NWFCVlZhUDhxZEIvVlFYRURkbWtDNmVnNWxUTzVNNE1WVUx5Yk9NWGt3ZHRj?=
 =?utf-8?B?L2RCaGpmVERQdEhuSWs4SDk3dmdGalgxNnN2anlEbkZDNHU5S21MS3NMeno5?=
 =?utf-8?B?MFhpSTFTeVArbk1YV3pNUk53RGtQRnYxWlMzc3pmWi83VVNjZ0lDdVdENEl1?=
 =?utf-8?B?OEQxV3k5MkZZbFpveUtCcGg2YWV1QmVGeVYvd3kxRzBMbmVVeWtRZ1ZKbWpl?=
 =?utf-8?B?dmVOR0lKS1VFdnZ4b0txL1EwOU0xYkhNKzdqakdqNzVIS3hSR0pZYWEzMC91?=
 =?utf-8?B?MDFYK3RNM2ZZTHNGcFRkV2FoVnFkZ001Y01HSGZaSE53UE9tOHdoRmkwc2ll?=
 =?utf-8?B?ck1KK2dPalJWditDSXhlblVXUHlMYkFjdnZjcHduV2pZaU55elpSbzdyOHJz?=
 =?utf-8?B?VFJsZ0FTaEU0QitCYTZKWUZTalNtZk1NNmUvdktBZEhnOEF2cDcwa0xhc3FL?=
 =?utf-8?B?bDVHNzhuYlZnejQvYXRrSkpLalF1aE1rMUJzMGNBbWtBVHJLb3pseTJ1aGdI?=
 =?utf-8?B?RkR5Zjg0azFETU9VSnYzRkhoN3VZZXNjMWVaenQzcEhNN1R2VHFMcGxSckt0?=
 =?utf-8?B?MnpLSm0xS2dXMzU4YVl2N1c2QjkxLzZtTDd1THBGWDlVZko5YlZqQm93aU1w?=
 =?utf-8?B?WGJ2OGVtVGRwYjVYRkVHRHJLNkhFVjVGdk5jeVpZcVNkWWtzZ1RIMmM4R3BX?=
 =?utf-8?B?L0EyM1BHNFVWSG8yMFEvcTB0YW1ROVM5RENJRjdKandxcExtYVpyMzhNaktH?=
 =?utf-8?B?a0h6bkhBQXRxais0bjRvbWtVSVB0dzVNME11V29mbllSSlE0UDIrVTZTWVc4?=
 =?utf-8?B?M2pSVnN3Y3MzZy9Wdk1nZmtEc2dkOExuN2l0RE9IK25LekxxUnM4ZzRLUjhm?=
 =?utf-8?B?YVBhWXV6MzRSeXUraDAvT3hONFk2SG5hTlhldkh0RldmTUlFOTI5NytDaVNv?=
 =?utf-8?B?bmFFNCs2dlVIaGMwellsbU9GNjJ1UHhGWmNKdGVRNXNMa09MLzg3b1JnM2xQ?=
 =?utf-8?B?VTQ4U0Z2TkhOaU1kYUtEazdvTWNhcGRWcTFqcytvbHJRYXpSTTI2NEpIei9X?=
 =?utf-8?B?aHh2YnJCT3MzMFljUUliSXJEVFpKNEZmdE81dnBRb0VvVEZxc3ltVnpYbytO?=
 =?utf-8?B?RnhuRXNEemdRMXZJUlVybXJQNVptaUtOd2NFbDdFSW9PdGc1RWdDV3d1SUpa?=
 =?utf-8?B?bzBrUUQ0VW9BZGNWWlVUTHExaGY3bTc3c0dFaytNVW1UUVdHa1N5ajVBcnB4?=
 =?utf-8?B?NVlwa2JBdkVJZlFYa3dFWlBWOEUvNGgvTE1ZOVhwdEx4R2sxL3ArU2hOaTdn?=
 =?utf-8?B?L0NzRmdFL2k1NG5Xd3B6c0xQckx2djU1VW1zSVZsemZBZTBKeERTMkVBZ3Bt?=
 =?utf-8?B?MWozajNwZDdjNVdaYTRqUFV0U1FKRUNaUzM2b2RFRVRvdXRBN2FWeHlaVWM3?=
 =?utf-8?B?Z3pBTW5YQlYrZksyQWJOL3NxTURPYVJueHc0bCs2L0hPSmg4QVU4SWVrZ0oz?=
 =?utf-8?B?Qlh4aThWTDlGbk1ENGJGNE9tKzNubGJWNzN3RjB6ZGFwcmt1akdjTTF1Y0Rn?=
 =?utf-8?B?QktTaitCeEUvWHBuK2ZZL1NRRzBxSVQyWjVacjE4cTgyUVU3WTdQSHJmZ0pp?=
 =?utf-8?B?QTdoQzA4TG1TZW5JTUU0UFhuRFhFRVF6MkIxclZUK0xmbzBzak9QSWRwWE0y?=
 =?utf-8?Q?sK1YzAlvaO6kPFXZRP?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6bfc97b4-7771-4b90-ea7a-08df4fd486b0
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:57:12.3020
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: erOmuVeLewIw7JCnuJURqE2ubnarm4BkzU/VACY2z1hnMCLCdA8EAB4QrBm3P80h
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8141

On Tue, Dec 01, 2026 at 05:44:57PM +0000, Edgecombe, Rick P wrote:
> > How about something like this?
> > 
> > 	  Driver for TDX guest attestation. The TDX module produces a TD
> > 	  report, and the host's TD Quoting Enclave signs it into a quote
> > 	  through the GetQuote hypercall. The report carries MRTD,
> > 	  RTMR0-RTMR3, MRCONFIGID, MROWNER and MROWNERCONFIG.
> 
> Let's make it more generic. Especially since from the guest perspective, it
> doesn't know what is doing the signing. It is just makes a hypercall to the host
> which can direct the signing to the location of it's choosing. How about
> 
> 	  Driver for the TDX guest signed quote from the Root of Trust of the
> 	  TDX platform for confidential VMs. The quote includes 4 measurement
> 	  registers.

Yeah, that feels about the right level of detail to me. I tweaked it slightly:

config ATTESTATION_INTEL_TDX_GUEST
	tristate "Intel TDX Guest Attestation Driver"
	depends on INTEL_TDX_GUEST
	help
	  Driver for the TDX guest signed evidence from the Root of Trust of the
	  TDX platform for confidential VMs. The quote includes 4 extendable
	  measurement registers.

	  Reports are available in user-created directories under
	  /sys/kernel/config/tsm/report/ with provider "tdx_guest".
	  Measurement registers are exposed under
	  /sys/devices/virtual/misc/tdx_guest/measurements/.

Thanks,
Jason
