Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796776531;
	b=kPfJCzbsaqYsahRxEphQRx2NvYf0J6LmMgSapWiTUp7rCDnE6/xh5Bq44XvN2Kitmu1E
	 +Ng4iIobpo7dXlPX7jfmZWSfdHCqWBd4zkEmJDleE1AMN+0/a89BP9YiQmpZvomDnC0L6
	 hMbpr3kvu3PmV6w4tLL1goSwCzgPYh80ja7SNig8rNGq+4Fq7KIsviP4zVKa915opRNiF
	 CHz8BzEPq6GDapzbFKJbBPYD2wqi+SlYsrbzMPUmQaSFqXBTcJ9DlZA6+OZCt0JPyQV50
	 5rZtKvbEMsKY3LzaTwt69lzkpOvvL85LkS0GMPMF3Aj4c3R2D8erBxHI/uRw4bmMofQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776531;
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
	bh=x91w9AbMM4mnrrjvlMQKocUJTHTEc+3S8xDR6ac831s=;
	b=0XJpUPa4kELAuBao2HIQfGD7aBerSFp/tqc+GgccawnaOLTKddpPCVIOObqDgXqMS1t7
	 KWlSPE+DNG9mEgjdnDRvoemy7UOFYMWFmpz5SGk6w+F0Fx/jGtjSe4fu2RCT0P2I7kUUp
	 N0lbMwzInv9SnFV3fRusN6Z/1K+eCK8nj4u9ySN8SjjgymuwQ5gEnShn9qX6Le6UoOskg
	 VbSQ6lTGxBMCROMuY1GI8y/ZFAZHiqif2yPCacuPk1bYNLo2m8f+zBHYfl7512DNVe1eo
	 tw16LFBCCgt1xMLiJu9maYyfFGerIrwM42d7SJxFVCUVwnLA/4SJkLp/dUH6Kq7ssvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HFFsc7No;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.34
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013034.outbound.protection.outlook.com [40.93.201.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F66606A32F;
	Wed,  9 Dec 2026 00:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F66606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HFFsc7No
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hg6E/Be2pbEV3/VJ9QDjm7oKQJFtPwFzn9w50X2zBZT1A3H2g4ZUL9EU/w/Ss+HIKBBCxod1ltZav54quKP02redWpSWz6qteLTIAqByt1hvME3A1th1B6ivczVeVb2Eqj4y7SbpR7MJFsR0kRDLLacanE3YeP17AwcZdstrgf12EdcYO9IPB4ZTnMLz1oMkkoIZOBG06bPIIKo7okLGa97o9HNo97v1O/yUHArcAuwyQuLcruXjor1vCkwNSWJD5E76WaanzmNRqfGfRY+8lWCtEZnOYXl5KkSin4eB2WrzRxS0AffXCE3uJ/Q0IJYR8cjWr+m78ITAXeqGPwIgGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x91w9AbMM4mnrrjvlMQKocUJTHTEc+3S8xDR6ac831s=;
 b=C6VbU7hoAFdNFg26/gkEHUX5OsWKV7hGqs4y3QZqygN3Ng2e25cKN8WdJIjqgmW/zqGXmiT70tdt3qx8r36Q0IU7ghogfA6I8CGoKuxDZb6lEdFt5QybfaE3APfEmehldQJc2d3nmdhC7Ynmzow3bsyiDSWO2RgU6gbUHyXqYeeQ4qUhGPnD9xjAN+whayFW7oS+GtLuACuKZ9n5xTsXTum412EgVi27jD1ROEvwoT68gSn+GpeIyiQ5RrZNhSwahrIf1Bfkbp40zBlp1uUadnkAA5Df1DiUNziR8wTvmBIdC7LR6iDszww6yzoeq1/c/DW3WTrJdc7pGiGIYpuu6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x91w9AbMM4mnrrjvlMQKocUJTHTEc+3S8xDR6ac831s=;
 b=HFFsc7NouE01bd4WJ8ueOESJNjiirlCEeawHJXWC3Hkvig5l8Drf1Z39WtTeVstTCxxz5igtLfHnQHHG6IZTln6+vsoEevPgK/gOpyS3etkOu19J5O/70tG7n31UNwCqD4Ua1PIY2XqwMBFPCtg9E1YLNXkKNFbDuV+PENE50Vg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by CH2PR12MB4117.namprd12.prod.outlook.com
 (2603:10b6:610:ae::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 00:35:27 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:35:26 +0000
Message-ID: <8ee00526-4c45-40aa-9b36-c3282d4bcc6d@amd.com>
Date: Wed, 9 Dec 2026 11:35:18 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: "Reshetova, Elena" <elena.reshetova@intel.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 Dan Williams <djbw@kernel.org>, Leon Romanovsky <leon@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Jonathan Cameron <jonathan.cameron@huawei.com>,
 Xu Yilun <yilun.xu@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>, Steven Price
 <steven.price@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>,
 Lukas Wunner <lukas@wunner.de>, Ashish Kalra <ashish.kalra@amd.com>,
 Tom Lendacky <thomas.lendacky@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "driver-core@lists.linux.dev" <driver-core@lists.linux.dev>,
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "patches@lists.linux.dev" <patches@lists.linux.dev>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca> <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>
 <20261208133412.GV1074888@ziepe.ca>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261208133412.GV1074888@ziepe.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P300CA0075.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:247::28) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|CH2PR12MB4117:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a3c3e0a-e1b4-43fb-ce32-08df558c51e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261021121427099003|10067099003|261022105027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	3TB/DD1abdOWK7U82T4TcsERD7HpykOCuDME2XMaQtd0YPpSOKZ2C7S9KDVlZUtebowyGZ2op0fwK/N0Cb3yt2HyQtP5SkZIDEPEIK6J633SSxPF3AbmnLWYqE7GtMI0EfTRLaoi6LHzIr6gEmfw7fvnaT+vS0B9ipdgfKn9E/gQcARE2jT/u+tWhYSdwRzd6uvENCDl2NGrNtWgc/DXdG0nFzk3Sks53t3eHJQKFmHLE8qUorjA9SrsAFwYs0bQx1PhSKloOBiOvufTbC/+0Awh7ye+78lyFapZMyoBjgTuKtlBXHA8RmgR6kjOTcJffhskvS7lzAfEPDrol32+TlfwO/Z2AXI8+P0MaeDvWV92/TN6sFv1nsGDUXu3PxNrdm1kwgUXlbsnbrv8DDgFhDdK8CDaMBQb+clg05A3T7PW6fFmq7siTsUk4Ei3yyOM/jjHHGby6LPxhhpvlycZ23PegdACJgaL82VTG5BoCSTj1QRFwmqcQbL91DNepGLu0LgJP/zsj1evk0RS4VjKZ17/wq+L/q976SGwAiakHaXvvRet09EgTHtYW118FAXt8kX3rexyg5QpaRFz11vc2clwME9KqeYsjxjbcCvPf3qGxAcWLMWCPdKyG0eQPuAWQmUdmNguC20tuiwpSthJh8DE7mspL56bJWtO+in/3h4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(10067099003)(261022105027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b0MxWGVZb1p5UzFXdmRQbjJGY0YzUXBTR1ZqU1V0b2sweXJrU1FsbEI3bEF5?=
 =?utf-8?B?V3l4UDN3TEt5KzRtdEdyTERQOVA2RnFkSGJIbXBDbWNINTVNbWh0SFdJRURV?=
 =?utf-8?B?SFF2SytONXp4REVFeE1HM01aL1YzTS9Td1BwMWZFdURKM2ttRHJPR2pkWjdQ?=
 =?utf-8?B?UlVNWUtKTDI2bnVpeEhpSjFuNy9SNTBveUYvdVBmTnkrOUt5dlBmNk5MT21z?=
 =?utf-8?B?cDNDS0FVRHJwcXFKV09XWUkrODNEQzc0all0WDNkeDhiYVkwcURqWEI5SHo5?=
 =?utf-8?B?UEFsQ1NuTzFKLzBWV1p1NXVZNzd1ZVlHbEhYakhQb085TEdQMldDakd4bUlr?=
 =?utf-8?B?Q2JEdEovQzlKcUhrZGpXZElGcmI5dUR0cFVvcGYvSVdFK2FwaWlPQmFKRzJt?=
 =?utf-8?B?bjhuWVhhZ2FjaldGZXBmSmFwU1FTOEZ4Z3cyT2thVUJTWUZpK0NFWEdnM1hm?=
 =?utf-8?B?V0o0eFFJWUpMaXVVa3BuUEp6M0t4eHlhdHcrWFpvTkRBdlZxK3ZLUWhRay9O?=
 =?utf-8?B?R3RFUzZ2SWd0bmRBUVdScmRjMjBtbWN3d1ZDSXFaNElyZWVDOUdoZEZTK1d6?=
 =?utf-8?B?VXJoR2N4cDA1cms3ZElmWmhYVDQyTVovYWVyNVowSVdlTlQzeE1jZVA0L1Nn?=
 =?utf-8?B?dlBiUnlzR0pSWE10bjRvclNmTTduMVVwbVA2Q0w5eXZTdm5LUXVLbkJ2dytE?=
 =?utf-8?B?NHUzeFZJS2xEVjNDbDZZaElhUGhocEhmeVJPRmxkWjRoNWV0K3JXRHFrcHRK?=
 =?utf-8?B?dFVCS1JETmZibFJBdEhlczQ4cStyazU1b2tXd0xSREVQWjIyTEJORFVCM0xv?=
 =?utf-8?B?cEJNeDRyRUZwL3BxcmJjYXI1eno0Q1FpKzRwUnE4RmpmQS9nN0FheVVibk5Y?=
 =?utf-8?B?TnBEUU5kSXBzWlhGeEpzOE83OWd1RWloZXlOekY0OUhHdEJQN2NIVWZObTJj?=
 =?utf-8?B?dVp3MlZ1Z0kxYmVjTXc1Yk1kUmlKZ09iMkpDaUZYc2d4SzFuM2Z1d21hTy9y?=
 =?utf-8?B?eFJJYndmak1YK1VXNWx0WTdndVI3TVorZVNzNFlRb3AyL1hXME1rZ1FvaGE3?=
 =?utf-8?B?akdxcDdDZFVCc3dVTzN0ZnJLdytTdko5Wk1lcWpjb3I2cEsxT0JsbEwzTUFS?=
 =?utf-8?B?bXdrRDE5VmFxMFpBczlmamhTc2x5MHQrQXNrelk1LzBGaGdCcGxUR0RRU2dY?=
 =?utf-8?B?eEx5U3FhN3NtYXVwaXpwd1VQQ0ZYbVYxMGxxSDBYaGF6K21uY1BhQmFxbmh6?=
 =?utf-8?B?M1BhSkcyUDhVRzdXSTVLeFNLVkVqSHR2T0JFT21IYldhTmxBTFN6UkNIa2lC?=
 =?utf-8?B?ZWdpSW5yY2lucU5iUmpSRjJpQ1NldUNKYjFsYnJmQWh3dGxmYmVHbVVsd1VB?=
 =?utf-8?B?cGZSd3JCK3A0aS9jKytGRENEUURyOGoyKzdUUWZUQkZOWjEzOThrMk1DZ1p6?=
 =?utf-8?B?cm0rSXVHRkVlc0gxeEMvcHZLQVhMMXNqVURtNDdsWkR0ZmV2anRoc1JCUTFl?=
 =?utf-8?B?OXRwWWNMSVE5OEV6Y054aXZtSFZFTFoyTUpVQWJvblJpY0ljSjRIUTdwR1hq?=
 =?utf-8?B?ZkExeXZjaHRVQkR4NUhuTnUyTFpGS2ZIUFFjR1BGQmFsOHhXTWRsUDdnMVA2?=
 =?utf-8?B?WC9ndUdPSVdlWFdEV2RPdlJuVXVmbHd0c3FBNldJSmE2RGZyY0RhUVNZZTdk?=
 =?utf-8?B?aUxPNXpFMCtjTTY0UVF5dTE2VUo5ejk3d3c4ODVGeS9mMGFReDVoYzVRdDBq?=
 =?utf-8?B?eHNJK1lpN2xuNGVyTHZUNE5CZVJrNERSbG5udUlnd040RGpHQ2FweVp6QWtN?=
 =?utf-8?B?YVFoY2VIRzUyVGZPUm1nTWpTakU0SFFmU0x2a0RvamhYN3NFc056RXJ0ZEJT?=
 =?utf-8?B?ckVMdDVITnBBSW1YMGFHZE9QTHhvcUgybWtkaWJDKzlsY1djNlJKTmo4NDZG?=
 =?utf-8?B?Nkt0b21uWWcvSm1yZjU2TlpzR3Nmc1dxK05HMGF5M2IxTUNxbXBUYVc0N2wr?=
 =?utf-8?B?MnB1L043M3RXM1R2ZXA4cUp1VXdIdkxXU0lTVGhsRW1WUVA1Q2RpTWdhb0E3?=
 =?utf-8?B?VHpBMEU2eS9HN0h5akpuVE1xNnk4czVpbnNzK1BUVkxXR3RzbisrSTNiR1JM?=
 =?utf-8?B?N2NMejVBdEl0cC9VdkRLMUg2Um1oVHFEdElzU055QTdKNkxjaEJpcS82UlBH?=
 =?utf-8?B?Y1U3cFJpNWZwcTcxcEhra3lIK2ZyRVhCaG9VK0dHa0RyWjB6clUrcFFQWG1P?=
 =?utf-8?B?RUdxOXI5bUtKY3p6TFBUSkJMdityN2VqUUdBODRrRFJHWjlKN3hSeWU1RHJ2?=
 =?utf-8?Q?kwCXU1WhSUo4f+LnUA?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a3c3e0a-e1b4-43fb-ce32-08df558c51e4
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:35:26.8802
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9At+dPp8OGCsnln92ixKex+mlYj7RFTsl5E2s24FxYVgZ8RKeUCfUC1p+boFDFIlT1moRL5ER+526ZuD6956Zw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4117

On 9/12/26 00:34, Jason Gunthorpe wrote:
> On Tue, Dec 08, 2026 at 01:52:02PM +1100, Alexey Kardashevskiy wrote:
>>> AMD has two messages to transfer the information.
>>>
>>> The decrypted 'guest to host' operation to read the interface report
>>> bytes itself.
>>
>> Right. Which the host handles by asking the psp for the blob.
>>
>>> The encrypted TIO_MSG_TDI_INFO which carries CERTS_DIGEST,
>>> MEAS_DIGEST, INTERFACE_REPORT_DIGEST
>>>
>>> You cannot allow any host operation under /dev/attestationX to modify
>>> the three digests in TIO_MSG_TDI_INFO. It is the exact same issue TDX
>>> has.>
>>> Given the guest can legally issue TIO_MSG_TDI_INFO at any time, there
>>> is no locking way to fix this.
>>
>> It is multiple guests talking to the PSP with their own measurements
>> nonces => multiple vdevices => the HV will have to do some
>> locking. And if it does so, then it can lock itself out of
>> get_measurements if a guest request is in flight.
> 
> It is not multiple devices, nor is it locking "in flight" it is you
> cannot disturb the VM's context from the host.
> 
> The host cannot fetch measurements while a VM is running if that fetch
> will cause the VM state to be mutated. Very simple statement.

I get the statement. And the state is "digests". What I miss is how the host can mutate the state to corrupt the guest. I am missing some assumptions here or I badly misunderstand the specs.

The SPDM Measurements are collected for a PF, not a VF/TDI. The PSP remembers the last measurements + digest per a PF, not a TDI. The nonce is a part of the SPDM measurements transcript.

The guest's TIO_MSG_TDI_INFO goes via the host anyway, the host sees the guest's nonce. The host sees the nonce from the guest and figures out that it is not the nonce which it used for the last measurements fetch (for another guest or for itself) from the PF via the PSP. So the host fetches the measurements again, with the guest nonce, this operation updates the digests in the PSP and the TIO_MSG_TDI_INFO response.

What do I miss?

> 
> Jason

-- 
Alexey

