Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798071315;
	b=ezfjLQmmu3ox5NWKT6hiZqNAcHGGLrnWc2y02y4i0/KkwWE+eiwS9R80lc/DbmTXZg9S
	 QwD07NGW2aYi6NI2s/eO2WK/6PwrmKrg7bFPpxe8lTgdRhm1dElthRzR+JfpbXrLoMVLv
	 jIGgbrobVZ0V10hCY9K94l+AnitGjE482xURsBeogiK0S5pjlHOc7XZF4mlGsRd73dOuv
	 +0HwvHz+620NS2zvVsewCxt+4SRqIAjjKgwiKJQ936FJB2aTbpCo16PTtt1uxWj/tDUlE
	 WIRF5C+ntpoEnhjXmkaaHBj6jnFN3CyV4Vi1V7OvocDez8zmf65sms3W8XBaV3Ni/Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798071315;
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
	bh=m8IRPwzGWvrCpZCpsVP92Xr2cx20Vpbe5jttDh2puNk=;
	b=yAPR2OkZRUnT68IhWfLP+ZfJ18YwijVofXd5SLzA5Nn9jgXX+vs2t6dyxLzMmgdjX2s4
	 U6uscQWkxRZLCG2jVq0FcHR6y0N4Fm9bfMMIncSzopZEOnjrtyY/xRnVtZTz3dWhXKSrn
	 9IjMUk1G0SleJfzIl4eU7p7XO9hkDrofh7LmwOe+9BbRZLyuAAFSJCysybaeqXU/VyHrU
	 dyC+DRqk2v+gCfSog6hD9PK1IXNCImRsXon/NrjKnhaUaEenNVsMF4AEncwZoTYMHkSaI
	 dD3F8jUl4JaZAN1Gb7FN794ZIagZxbIarnJ1CM/+qEm3Xs8bb1QUwt8iCLVGjCBdALw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NOdX37Sg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.4
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012004.outbound.protection.outlook.com [52.101.48.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB649606A31A;
	Thu, 24 Dec 2026 00:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB649606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NOdX37Sg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=coGLXT+zvHhD9203pEf1bGAxYjgF8gCwxNAwPHdy/7Ilyts+KKVtOoficE+P8dSyaLpaZQ+ieaiPjxtSeY/4DqPyYSTysDeDAZfw9BEHqiKcy6xxfhSsIt19t2mpt/4ufRuSIKgsgq6YmjbkLBoD57oSOhxCj8M7UthahAQOsbNuQi/K4OXyWqkBMs6ns9Umrja8DROgGNeTGMSbBgJxH9L6jjbl8Zbhl1oVbq5XbHe2msNvVxhmqHuJ9kuTuWW5QNvDfiNf+QZtPuGazPko6e4Wc+EWcIEr2UbBkf16aW1vdDmIzt39RX7DNAUZScLRXoYldhIMCrIB0i8nkJwecQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m8IRPwzGWvrCpZCpsVP92Xr2cx20Vpbe5jttDh2puNk=;
 b=aiGQAAaFWz8781HycWzqrtjAhoGDF7XqaEXVWtDxpn/1O8NyQBvrDRCAv+9WfiRxGZcEsW7ZnrHv6vNnhnHIkJmajIQ8TDPMyIR3o0A72RlScS9ol8TQdgmhYD61YwnoBitdp6Ig+3hcpyKZnmCvfkuyrSFN6AtFv9TTmCN62Z6+Fc2eNloNs9/nDFbn2NSw9vi0T6vfEu8lk21+QlEJSfgZSrA0tKm9heq3CQTnUnwI1GdA+wmjDCnu9XoNRVC0KqMNhunUwSfFZQv9GqLCRsSHJqM7/JsN665rtm5nrXRuWO9X2TkxyNyj/PzcJn99uvOFmHiZ5nqLwJ3vHRZtDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m8IRPwzGWvrCpZCpsVP92Xr2cx20Vpbe5jttDh2puNk=;
 b=NOdX37SgMkYjedIBm+wL6tyJHLLUWeU8bz3q5Ek1qbFGb/xCeUQ3vxiJmJyJB9ZxMt08T6SG9zy3CuzVLHjB0sdngNsh9Xsvn71vOiA03zBQ5vNgLeBFYUwL54/43i4CNMkmmH/IL7D23nWc7hHu33ThheMPVHQc7vGENIvt0bE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by CHBPR12MB697279.namprd12.prod.outlook.com
 (2603:10b6:610:36b::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 24 Dec
 2026 00:15:11 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 00:15:11 +0000
Message-ID: <7994ee73-84b6-49b2-9ec1-9693dff84dfc@amd.com>
Date: Thu, 24 Dec 2026 11:15:02 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
To: Jason Gunthorpe <jgg@ziepe.ca>,
 "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Dan Williams <djbw@kernel.org>,
 Leon Romanovsky <leon@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Jonathan Cameron <jonathan.cameron@huawei.com>,
 Xu Yilun <yilun.xu@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>, Steven Price
 <steven.price@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>,
 Lukas Wunner <lukas@wunner.de>, Ashish Kalra <ashish.kalra@amd.com>,
 Tom Lendacky <thomas.lendacky@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, driver-core@lists.linux.dev,
 linux-pci@vger.kernel.org, kvm@vger.kernel.org, patches@lists.linux.dev,
 Jiri Pirko <jiri@nvidia.com>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261123152738.GF179082@ziepe.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0172.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:24a::19) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|CHBPR12MB697279:EE_
X-MS-Office365-Filtering-Correlation-Id: 9345af51-7228-4c8f-224a-08df6152f95c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|7416014|366016|1800799024|10067099003|261021121427099003|261021135927099003|261102123227099003|56012099006|261022105027099003|261028144727099003|261026121527099003|11063799006|4143699003|261026140227099003|22082099003|6133799003|18002099003;
X-Microsoft-Antispam-Message-Info:
	tIwWDKLbIIoqwvVTEjEH0rg0I7hRoyGRtBTT/Dnq4GJJmDzM+Aw2o5QvwDdvTWFZ0IQ3z7r8t5Kjr98uZY4Vls30ToI8ZSOMDbzHz/cA1Cjx5ySpktdRAMNJ04T6RzEsbJqFL6l3v1Dxk/MT0qjMDYjcFXhDZfSbybAAVQPloCyXt9nSJzwV+MzK5iHNNly8GfAUgnuhMhpvaAh4zSiCu/OjU1xiu4319tgWf6Ai9lcTTZQD3PCzpD8941GqYZqqnuW+Y+tCp7UHsLm9RF9QZyLbaMVXIWRZR8M3/4UUvTYt7EwRTluRUA0a82AmiC2o8hR5oJVcqlEWySGHA7W0ygwc8iz1iSkhplXRwo2dPBI4dFqx5yrWOwkjKxFR4YnXOPyaYDKOV3Fqy/n8tvQrbZmfjVgT6aeQxVUhP0nD0zZ82L69uDcgMxivR3IErQ2XfcjooHDi7OmIOtVzlY1za1a7ZTtS8Dd2tK4rFUuQuhXMq2C5reC4M1C+dA4XrQ5CIGvWXrieyfuBiUXl4izTw+YJCp0T5Y8/5QA3O2p0ZmvERYrHJ6563c1dCmw10pvT5Z16Gd0/IuSSFbVYOGCl/rIpN+9c3YjlqBMRqbeaE1Z4q0ySPlnhRU/7vFZDp2MhcTxdmTYIit2B+fonigQ4A/nGfb8925FPuvQAbnPIGUA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(366016)(1800799024)(10067099003)(261021121427099003)(261021135927099003)(261102123227099003)(56012099006)(261022105027099003)(261028144727099003)(261026121527099003)(11063799006)(4143699003)(261026140227099003)(22082099003)(6133799003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Vmo1SkU5eGR2Ym1sUmxBQy80c0I4YXQvMjRiMnJnWEQ2ZTRoMzFzUGJVWXM0?=
 =?utf-8?B?NFVvYXRPQTlsYUNrUXdHK0JLNHVmY1NOM3FtekR0aG1zb25pNEkzWW9laHFw?=
 =?utf-8?B?ekN1TUJGVm5FVk5wQ3hJOXhOMEwybWllM1k0cGVOTDFTRDA3YnRpdy9kNEc5?=
 =?utf-8?B?eWpzL1NyaTBZUklYUHVDeWVtUlBna0c3MDhOKzF3cTJtRmNzTjBaMEI5RUdN?=
 =?utf-8?B?RnRxUDJHT1hNUWk5eW1nN01IRnovMlo0MTJreHhLZWRVZnlqRldSZWZ2ZjI5?=
 =?utf-8?B?MGVENGtZOWZlNEhLUkRXWG4rZ1pwYWdBQ3JHdDVmcXNkTFJHRVhkbkRRZjZu?=
 =?utf-8?B?R0Z6Vm9wZ21YTmFpS1VuZFZOQkZadXRyQTJrbi9yNUdjTFRhWDdMVFpaT2ha?=
 =?utf-8?B?NUhoanVTcGtqRTF6WllwR2lXMU5JamhpcEhtM2FaYjNoYlA2eHAzMEJyV1U2?=
 =?utf-8?B?VmQvUTF3SXVJendDNTFGR1lDSzdUUTRmQlpyaGFFcnhTejB1MWFwdEE4UlVw?=
 =?utf-8?B?ODNhUFcxMFIvOWZaMlQ4bWlISldnZURyZjVnK3ZIWmp2bEVwN052cHBRWGQx?=
 =?utf-8?B?RElHeDVnV2VFUm9LN0FITGdpWmtJMXhmWVVoVmlDWjFzTCtqUWVuMXg4aXBs?=
 =?utf-8?B?N0lmZkI3d3ZUVUo0TUkwWUM3U29yZlhnRExodGRIUGhYeCtzRnhZN2dpOXhz?=
 =?utf-8?B?eTQyU3JSeG9ad2VaZThVNmU1bXc2YktYdDhZZm9CZ294L3ZDSFBtS3FjOW1Y?=
 =?utf-8?B?T0dGSWVRc2lsanc5TWp3UDhMbFlWL2hld2VpRWZFV0l0TTYxSjNpYm5ibWJ1?=
 =?utf-8?B?OUZaeUtUTEVHMGhQdnFZQ2syV1p0QzE5QmNYWFdYVXBPU1pROGpIWjdnT01M?=
 =?utf-8?B?WVZya0Q1R1F4M1pLYXI4VGJkM1VOT1JUREV1bGw0QWxYbFdXVHlVWkxFeFJD?=
 =?utf-8?B?RjBaNVN0aTRrMm5DbUsvQUVtL29CSE9YUWMxTWhSTzRHWkJjSHRiMU50cUtF?=
 =?utf-8?B?Q2xMcnplc0xMSEZ3OHFKQmJPcjBlNjkwQUx0MWtVV3hQa3J4cW5LQ21jK3hy?=
 =?utf-8?B?VWVhNU03cWZidTcrZW1yeGowQjRKazF4aVlZV2pNUzJyN3R2dDJlcEpLVzln?=
 =?utf-8?B?OUZVL1ZDZ1hTSW1aazZXSVNwazBTcnlSUHphZjdhN3dNVndqMkRjZGRaTW5m?=
 =?utf-8?B?aUtDTzhpM2RxS2NkUmZQN1R6TndjWisyMTkyNmdaM1lIYVRSR25nMldGc0Y3?=
 =?utf-8?B?akNwT3ZUR3FQaXJrdTFIVjdhR0xRRnlLOXhaYktQa0Q4K0JXem9NeitHVTJG?=
 =?utf-8?B?aW5MWlhMdFFQSWk3Rkg3Y1Y0RFNoQkRST1kzd3BIYWZ4VVk0UFlibmVHQm5T?=
 =?utf-8?B?UjhlZ1pZNnlEZTBtaitkKzU0L0t4aUF5V3F3V0I4NmRRc2dSZzdOZldmSXhx?=
 =?utf-8?B?YVl5cUJVNmxwM1orYmY2Qnd3cFpxT3dUR0pxdDdHV2hQeVh2aERYMkhxK1Qw?=
 =?utf-8?B?dStOeVNmUXRKY1FWNkhrTzgrSE9JNEtKTkhHOGdDT1lCc25RRmw0bndYbnRV?=
 =?utf-8?B?SDdWZmxuUS9vL002aCtHQXF0OEt4MzkycmZHMkdhZVVGa1AvWEpPZEhLd1Qz?=
 =?utf-8?B?K1FENEdLemU5aU42KzllWnFmWGpwV0lRaFZqeGRaOVRjLzFrREtlbk1wSFd0?=
 =?utf-8?B?ZXlUM1VyblpHYXpFaEJGMUx1b2FMNk84dEY0SVZkNkszcjVnTW4wTkZydmNE?=
 =?utf-8?B?Nkt1OG9qL3hzSGt3bWRrc0RzSmRXYllvY1hGMVFEQzZ2bmZ1UWNiRzN3bVhC?=
 =?utf-8?B?bnFCellwcUx6V09JM1ZKdmhMb1VFeU01Yi9xcGVKZi84R0o3UGVSQ1dGQVBL?=
 =?utf-8?B?OHpHUlJIcHFOcEE1QUpCOTdmRXhXSjVOa3lqT3ZVSkNPRnA2T2xlQ0wwWDJL?=
 =?utf-8?B?WmNKWHlLUzd0bXp4SmFwemJQV2dJVGNjb3FZZzJWUWtNRnlVR1NIMEYwNDdn?=
 =?utf-8?B?WlExbndaZ2YrOVc5OVdQRjl6aXF2Z0YxN3dVUGtkYkg1Mit2bWZFVHRpUGxO?=
 =?utf-8?B?VmNvYlhPT1pSd2NlTnZPdFEzZjEyUGZQeE1TRTltRjJUSFlERE9ldW1LT2Mx?=
 =?utf-8?B?amJ0aC9JQmNTTVNrVldaNTF2T09oYlNNZDQvWkJFRGl2Y3BGcDE4VDVSSENN?=
 =?utf-8?B?S202UHB3NWpaOUlLQytGV2lhZmg2bVppMXkzbXBIVXk2NlpwUmFKM3J1Zi9Y?=
 =?utf-8?B?VlFqTWZhVnFIVXN3V2E0MTcrTmNDOHU2bS9JMXR4Q1oxRFRxZ0FoNGdFa0lq?=
 =?utf-8?Q?MrKHV+LMepmTYtu2rD?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9345af51-7228-4c8f-224a-08df6152f95c
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 00:15:11.1258
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O3HmBE0Dq1ycYLT6RDBQYuiwo71wpD1LkaWl+xwFREoeLGHquQ3w4Rjn/eRlx4ZqnPlCIVe6HaNVq5oClMPYWg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB697279

On 24/11/26 02:27, Jason Gunthorpe wrote:
> On Mon, Nov 23, 2026 at 02:03:35PM +0530, Aneesh Kumar K.V (Arm) wrote:
>> A confidential guest needs to lock a PCI device before collecting and
>> verifying evidence about it. Userspace also needs a way to unlock the
>> device after use or when verification fails.
>>
>> Add tsm/lock and tsm/unlock sysfs attributes for TSM drivers
>> implementing devsec_ops. Writing a TSM device name to tsm/lock calls its
>> lock callback. Unlock calls the matching driver's unlock callback
> 
> I thought we agreed not to do this in sysfs as we worked through the
> SPDM stuff?

About this one. I am looking for a place to report the current TDI state, in both host and guest.

sysfs? We are moving away from that.

ctlv? What would the ctlv call look like? Unlike evidence-get, I want that to trigger a request to the device to know the actual status.

debugfs? Then, I wonder how would QEMU communicate it to the guest - on SEV it is not a part of TDI INFO, it is a VMM call which then calls the PSP and QEMU accessing debugfs is just weird.

Some may say it is debug aid but it may be useful for recovery in the guest.

Another thing would be the IOMMU fence status for a device, and optional clear(), from host/guest. Right now I keep both (TDI status and fence) in debugfs on the host only.

Suggestions? thanks,



> 
> LOCKED should be the 'start SPDM' action in the guest
> RUN should be the 'accept SPDM' action in the guest
> 
> And though we didn't talk about it there is likely some 'destroy SPDM'
> action that is UNLOCK and UNRUN.
> 
> Jason

-- 
Alexey

