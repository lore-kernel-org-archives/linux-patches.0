Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143092;
	b=PM3WsrYfTXjCZUZHxpyjN3iMAl8VWQGPwraRsZ9FH5KkINOrYtD9gvqfZo8VYIoQsxla
	 7QZ4GU1R2P4k9E6rOv8bJ2GizhIp1z71R6A8m5kKI3TMsqb7n92qrqtdUn4yE7yrfHdu/
	 Zqi5wQ6LRErwao/ru2E/rOO5KQ/ccAzma8fbYS0hk/J7EiK9CsG3GsYdf3zwBfTg37A3G
	 1XrivYljFFgSry8wNrzz6BfOKzAE4c7UK8x/5A9r0SsKfGazDTedaYz6A5dCW2viTMmKy
	 lEJXAbAzQiMNjo91XMBPTHZ+GQfOBBOKBFerTkEhfOt/eKQkn90D9LnzWTBgg4Z9t0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143092;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=Cq9Dd1iRn8aTRbWx8S8Arr3rZUAkKhV1MhDyUWz6UeA=;
	b=PSf2XaKKNE6QE3Hp7zqsfNywqD9mJkuiLOuuhLTaegMtBKD+GgTCKeWeavO9jPXOWlig
	 ZUOHEOFD6MK19nl6O1XADpMAGHxdDCZqUpjof9eJ9G9XJFdJN37yKaKnAnVhZRSs77qBw
	 PkkKGcMAqgRmEPBTNH74mZemFa/reYDOjLEq1eHIOstxG1K3UG77T71ec7rRmhfvRvMM3
	 2wns7Sw/1A/IvaeMlbAk5j0ROGNSOP1bgkxETBqB13bWlvapM9lC5SXJz1RzyiA3NEMQr
	 C2uPniJBk4GU+/fBnl5U6JSDpC78Uol0VrDhiqy3L8wj250yvzCKTSnVyqLjvbxWctg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VRGYyd6s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.59
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012059.outbound.protection.outlook.com [40.107.209.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2EA606A320;
	Tue,  1 Dec 2026 16:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C2EA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VRGYyd6s
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FooinynLNchgg932Pj1m1n/Yv2+K50sVRDpu2+cipVdeIhbjCgaJ2nlJOryA5DS77MArn1MgkErHr5Jge7yxhxJ2JdpYaau9Mgskk6AuyJEJzCk8Pm4XdZvCFtHK84N/rpeTw/bohy+d5BWWzo+n4tH5u8TW/tF1iLJKC3/xnKXkL+zgGnuPSubLaZQNr9iPXQhOvK4Q6N64u5/v9sCnF/VbMNgf8q4w8+2IG6tpQL5XJnXbGz6o2f1NNKd/nBx002vKRV9+uumIfS8rKIZD0mPF/yUKToT3My2LlTXrS6BGJnUUmhP1zky1U31c65bOvCzyKiRDkNTlSqUbS4LjTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cq9Dd1iRn8aTRbWx8S8Arr3rZUAkKhV1MhDyUWz6UeA=;
 b=IazwrA4729dzh5ZIuWSsx5222Ke0MDa5znVIh4dvsOahnCgMG8Nkge8jSSCNMBowQSCehiMW9DjtRsLtqDvP6SkUy9/P35Jcxpe084G2fbQ5wTPyOtwo15Gi3KsLw6mXrEtdovvDg9I0quZNOFflxKzSOwYxFvsZCsPKjQFQf1SJSNijw0bojE2lMNgoXZx5fDKZFz4kLY60NYXFnXV/LOrGI0o0if8DYXXU2jcloDWm1Tz6nWIQwl81xj2ZROvgdoWoXIMh6H5zTq6u3l+IM0h1jwCCTB/9z6gK2lH2ITLUZAnQx9E/h1TKYccrT0GEFzPH278ombNw8LEQVCf8MQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cq9Dd1iRn8aTRbWx8S8Arr3rZUAkKhV1MhDyUWz6UeA=;
 b=VRGYyd6sw5REwXTqMVKnyG+M5AACjNa8H3LyQS+kBDY+813/6AYeBZtGB5Ff86iF9kedfSJLMZhif19vxgQt4MgbWXUviJFsJPSezxM11E2M1YLSlMPewgnrUGdAsTU/3vRhjh4EXE9BYzPDsR/O6ANtpfmgWScHnKMyZiygnys=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 by DS6PR12MB519164.namprd12.prod.outlook.com (2603:10b6:8:52b::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:38:08 +0000
Received: from SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46]) by SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:38:08 +0000
Message-ID: <cf199d40-69c8-4c73-9e6b-26c507b8fe9d@amd.com>
Date: Tue, 1 Dec 2026 10:38:03 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH tsm 4/4] attestation: Move AMD SEV Guest tsm_report driver
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Borislav Petkov <bp@alien8.de>, Michael Roth <michael.roth@amd.com>,
 Alexey Kardashevskiy <aik@amd.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Kiryl Shutsemau <kas@kernel.org>,
 kvm@vger.kernel.org, linux-coco@lists.linux.dev, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, Lukas Wunner <lukas@wunner.de>,
 Ingo Molnar <mingo@redhat.com>, Randy Dunlap <rdunlap@infradead.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>, Shuah Khan <shuah@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, Jiri Pirko <jiri@resnulli.us>, patches@lists.linux.dev,
 Yeoreum Yun <yeoreum.yun@arm.com>
References: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <20261201030553.GIaw45kbbzhKzVJ1gr@fat_crate.local>
 <20261201130704.GE114472@nvidia.com>
 <b319c17c-e439-4eb5-a3ba-caef5f7b5c04@amd.com>
 <20261201162018.GF114472@nvidia.com>
Content-Language: en-US
From: Tom Lendacky <thomas.lendacky@amd.com>
Autocrypt: addr=thomas.lendacky@amd.com; keydata=
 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
 WiyqywZI5g==
In-Reply-To: <20261201162018.GF114472@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0PR04CA0012.namprd04.prod.outlook.com
 (2603:10b6:610:76::17) To SN7PR12MB8131.namprd12.prod.outlook.com
 (2603:10b6:806:32d::12)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8131:EE_|DS6PR12MB519164:EE_
X-MS-Office365-Filtering-Correlation-Id: f9b2b91f-0a02-4891-4abb-08df4fc97acf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|5023799004|11063799006|4143699003|18002099003|6133799003|261009223027099003|22082099003|10067099003|56012099006|261102123227099003|261021135927099003|261021130227099003|261021123027099003|261021121427099003|261026121527099003|261028144727099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261026140227099003|261026130827099003;
X-Microsoft-Antispam-Message-Info:
	tIQSl4RYN49uqj/A3o2Oo3jwTLjb/equsiwsUNW4bxVVN0rl028opuKH1EJbh3pQSA9//ZCX4jo7r1eYmLpbk4hinIBee8xIcqeBJJNxV9IpWYK7Dq27tdiD/7ijj1+NJ4mfOKvWVDBiUCy6OwjBjGJTgFKhhEzfEblKt499pmflx2Z8Uy7JWCXpCyrsUu5D+9riovUBOHzfl4f5I2GYtrcpxeCuEPK2HC1ZC4vte7iiZWhDM8gxGOe2fe9bCWZWEJrBeeqH0z6bzOavOKWOBKVAXFB/WCON5uVbxNojhYJdc323LD44LpeKfMzo0ZAVNOWkFdodYpQFGjEzEllKWzDdEpy/bIZ/Na71Fb6Wl/o6CAepqexP04iWyi/zA3k/zdHQaa6mmEFC6ZXCxg1H1c4z8jQiC2ZmF75FFYqHZBBcLo8xMcGXfEqdJ72yT6tNLjL4eMROd2Hsqw6jyYUr0vxyWVGb4LO9458zpTjIEQ1GffDYLPDnQ2xDkJXGVC3T/oskwAGHtRJ2e15qpIMNtPTeKDlFA16+ysL4H279GroN5xeojF9huASGVRODlV3YQyxfvKPbQeS+nY+ChQZOS9HzbIDGPuzhzm4bGZWXgheOe+7ZB6Jw0GsoH27QvA7dRRyxJEe1QM4t898DpOT60zsO4gBXAZZuknk8jbuA6CY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8131.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(5023799004)(11063799006)(4143699003)(18002099003)(6133799003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021135927099003)(261021130227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026130827099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bEFrOW1SbXU5aGtOdDM3czZUZnJ1WGRBR3BjbGVDTWZWSFRrRHVnSnNVOHdF?=
 =?utf-8?B?Z1c2NkxwL011Ty8zZ01ibjBmS2hqVGtDRndBT2RXZ1JTZnY2VkNrMnNYWFFq?=
 =?utf-8?B?UHBndzNIRmZmbFRFcVExSnBQdzdmTTRPVy9qTDJzVkdBSDg0SWlXNGV0OW4v?=
 =?utf-8?B?U29oSVpUSm1FaVRoMWhCNWVmNUo3R2VKNlZLTnpraU42R2hTd1ZiYytCY3Rp?=
 =?utf-8?B?MTJVeWg5ZitCYVFxS0s5azd3dVNnZFZDZWtNMHlVZVNGcXRFVUMyanpncDhB?=
 =?utf-8?B?S3pGRkMwdHVObFZrYVM4aXFBc01BcEZWYXNDd3gyZkpTQVBhUjVSSGVEdHR5?=
 =?utf-8?B?a1ZTNEZiWGV1UUlPZ2hBM0tiQkl6ekVuY25SSU9ZQlRkN1hwVVRZL2daQ2Jm?=
 =?utf-8?B?OW8zQnZqRE50eVFjWXFaNXJtKy9jeSsrWU9qVzlyL2RuTzhEY1VlcXdQWlU1?=
 =?utf-8?B?S3FwV3RLdGtyU004VDREU2dHVVlHaTkyTmVhRUU3b0p2VlVJL1JITjNYalR2?=
 =?utf-8?B?azVwbDBaOFRteHJsWW9aaG5zQ0c2OXpiSmVtNkpKWlZxS3dzdUNMQ05mckJW?=
 =?utf-8?B?NWhoVm9yTzBMS2pJb04vWEpsMVk5RGhZR3VmN24wRjJxOUg2MkkwK3RsRGdr?=
 =?utf-8?B?NzNaSC9wVlc1VmxwS2pPZXNNT29RUWNlblVMUkE5UDIvdXpjdXNPSC9Cdmgx?=
 =?utf-8?B?VFNEaWQ5cXJkNlFDL3pzY09xSzJtTWF3dHZFdHRIdkJDN2tmQ2pORXN1Si9t?=
 =?utf-8?B?ZGkyZTdOWWNYOHpQeTg5YzBrU2NJVnVCLzZyTm90OFRCMzh1elk0VENSQjBz?=
 =?utf-8?B?dDVUMEl2N3lTNnpveFFKSFFoa1FwNHRpMlgwT3NCYSsvWnlBa1ZtTlYxc2Ro?=
 =?utf-8?B?RWJJTXJBMUtNSU8zb0VrY011UzhUZWgySmRZdGlRbnNDekdBbktxYjNySUZr?=
 =?utf-8?B?dVJrcXhyS21QTFovVE52QXZDOFpnVXlIaHpsY3JZZ3k2M0RZTCtWUzg1anJu?=
 =?utf-8?B?Qjd3V0YyaExjUlRmejdNUXZaa0I2OU5uNlVrdUNMUU9TVVdpU1Z2bXVvQmdW?=
 =?utf-8?B?cVhLZGdJTWUvcnk0SzRmK1BkZ1Y0a29FTENmMWlwWVJIRUY4NWtqUEVaNnps?=
 =?utf-8?B?ejRoVUdtaS9OMHd1TVRoUmpCUm41TlVpK1lJOFFxdU50VHp1VEJBVTQwdHNj?=
 =?utf-8?B?RHE2WWNBbjUrOXYxOEFCaVYwV2VEbEdHRTJZMEJFdjlPVGczVUZqWlZWTm9n?=
 =?utf-8?B?SmovMGVpVnIyUGNZV1UrTzcweDVDbU9CNUFUdks5Q3JpcWl3SkVxR1ltNGtz?=
 =?utf-8?B?NW03UkJmV0s3TVZsS3Y0RVAzazhwZ2c1WU1QcndGNU5lWWttMWhOc3ZtVDBm?=
 =?utf-8?B?YmRaNmtvRGpIeVNNeU9nbGttbk1YUEJBTVpCOUlEQjRzYzBFQnRMTGdHUVUx?=
 =?utf-8?B?Vnl4UWExdHNYeDRRTHEvb0tVRldWUVVveEdiL0RsWDUxUVFFcjh1UEkwTUFS?=
 =?utf-8?B?KzNJUzdNYW1DYXk1OXZMSnkzR0dyUGVwVnlJeTI1T3M3K2ZXNnFPa0ZJaDZk?=
 =?utf-8?B?OW51SjdKYlVxaWp5SUtBbWZJOUpOQndQK2lxM2hFeHpjUkk4VklXS2FXaEZG?=
 =?utf-8?B?NkJrRUxNMklCek9sYWNwNVhuWHBpS3ZvL0RYZUNzNHUranRPSzFkeTlzbnFL?=
 =?utf-8?B?dEJZeURmQ0trR2tWK3VFajVpdTRkQ1RYbWlOZnZCcmVkS0RIMjJUUHpmYjVq?=
 =?utf-8?B?d2gxQVFkWEhhWUwrNFlmb1RCQzhxdEhwQTVUUWEyMk5XOUZJT3dOdmtqM24w?=
 =?utf-8?B?OUg2ajhDMmwxWXFtTldVOE1vTTRnUWp3d0VJUitrRkNZZ09MdmxYMmVoa1lH?=
 =?utf-8?B?S3BmcmxFb0t5Tk5qOGQ1NDAzV1BHUVppRHVmQXB6cEcvQk5EVEhPTnJ3ZHRz?=
 =?utf-8?B?Q0ZyY3NZeGkzNm1DRXJmV3cydWYrd0xzQmd3cTdGQ0s0Um9UN0p6VXZYckRY?=
 =?utf-8?B?bHkzWnVTNTJyempOdDVTYW5vZWRHclZWYXN6bkxpVCtjRUhtUmY5Q1RndHI3?=
 =?utf-8?B?M3JZY29sVVhCdml2MVhQZTZUZlMvcGFDeFYraXA1eFBrcG1pWU96eXZyYk12?=
 =?utf-8?B?R0U0M1F0TWVzU3AzL1d2eHR6WTFBdnBJWGkrZXllVGt5bXl2V1RnbEtVNmtT?=
 =?utf-8?B?MzF4S0hGa002SlUrczBjaU9wOWw4NUxYVUtobE92SXVqOEJJU09tcmhrS2N6?=
 =?utf-8?B?SkRxeStoaGZPVzJGU3RFM1lidFA3ZFhvcEtTWG5JRlgwK2FrZ3grSmRmQWR5?=
 =?utf-8?Q?vY+mzAjQu7IvlWjMrF?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f9b2b91f-0a02-4891-4abb-08df4fc97acf
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8131.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:38:07.9301
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6WvkSi46BIher/WHeJHLO7aKC/SC7IIVmQgJqkmKcyW3dNrcYuP/kfYmShOoQZN9nca/TMJA4azBJBISPn/LoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB519164

On 12/1/26 10:20, Jason Gunthorpe wrote:
> On Tue, Dec 01, 2026 at 09:46:18AM -0600, Tom Lendacky wrote:
>> On 12/1/26 07:07, Jason Gunthorpe wrote:
>>> On Mon, Nov 30, 2026 at 07:05:53PM -0800, Borislav Petkov wrote:
>>>> On Mon, Nov 30, 2026 at 08:52:24PM -0400, Jason Gunthorpe wrote:
>>>>> sev-guest.c is the driver for the Root of Trust inside the PSP accessed
>>>>> by confidential VMs.
>>>>
>>>> "The driver provides userspace interface to communicate with the PSP to
>>>> request the attestation report and more."
>>>>
>>>> So "and more" is no more?
>>>
>>> What do you mean? The weird misc device is still there, but other than
>>> the symmetric key derivation it is already all absorbed into
>>> tsm_report and should be obsoleted.
>>>
>>> Is there some other "and more" I missed?
>>
>> I'm about to submit a patch series to support the new SNP_GET_TPM_INFO
>> guest request, which would be obtained via the SEV guest driver. So, yes,
>> there is more.
> 
> From the docs this looks like perfectly fine attestation evidence. It
> is a blob signed by the ROT after all.
> 
> Returning it to userspace should definately flow through attestation
> subsystem (even tsm_report can do it, I think?) not AMD private
> ioctls.. It is exactly why we are investing so much to build a common
> cross-vendor framework that works for everything.

So something like /sys/kernel/config/tsm/report/tpmblob? Both outblob and
tpmblob take a nonce, so would we want to use the same inblob or a
different file?

Or would it be better to be a separate configfs directory, e.g.
/sys/kernel/config/tsm/tpm-report, with inblob and outblob for consistency?

Does TDX or CCA having anything similar for a pTPM binding?

Thanks,
Tom

> 
> It will eventually work better because your pTPM binding information
> can just be transparently discovered, picked up by systemd-report and
> delivered to the verifier, without any userspace hassles.
> 
>> Maybe just move the attestation support from the SEV guest driver into the
>> new file and make the SEV guest driver dependent on that code.
> 
> There are probably module ordering issues with that kind of split :(
> 
> My expecation was the misc device is only used for attestation and ROT
> related topics. That is what the current state is, is that wrong?
> 
> More broadly AMD should not be having its own private misc device with
> no common APIs with anyone. Dan and Greg both told everyone that same
> message a long time ago, go build more common APIs.
> 
> My expectation, based on what is in there now, that the misc device
> will eventually be kconfig'd away as a legacy interface since the new
> interfaces will fully encompass it. The existing AMD implementation of
> tsm_report is already very close to obsoleting it.
> 
> Do you see it differently?
> 
> Jason
> 

