Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798100465;
	b=wwVME5Mu+O7fjkk2AMuGOoLsOz3upkShektwqt7jJtRlYHCft2Mt29KRFX8/j3xG33ru
	 iEg+iVgk1pGLHNpj49vHnwNrg84C5XtfFoho2/1YEn+McS4wrnZ56kyXKQJGT3MqdmDwT
	 VQjFy0vQNTOnkaTRMLsLI90MVUKr3gK+WCq9QGaTnfjwqOfeFdQmYYOpJ5scp+KhqJKo3
	 zHF54s2vG7DB2Ht3oLLUQr1C6t7B6Pm44AowZayL2GWBjd7OrvgsP8IPV+BGcpVJbB+r4
	 q5UPq4gnji/9zIHmkGrr1KAuwwHGmEIuJYUnCjxI/XvA32sR1++Sya5bwMtRVomXwvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100465;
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
	bh=EZXLrB955e51Ix81TSW3GgzQgDaAqenw5V6VSOB1aMg=;
	b=G3zK8RUexur6wMqfSASvyurdPt905Ms5Puwlup/V9+XGptjnj6QrtDF4Lr24tAAMxtne
	 Mz4e2bqDihlg7VDKCK/zjmEjmN50g7V54hQIuBeCIgglJb7n/JdAdVZDYLxFuQucpV9IJ
	 3uw9ZQLVqYgi21iP1B6t7BR/WMcsH6g/Voh58wSCIRaQQSsko1sEMvlq3AsvtFGpxR9qC
	 h5MECxKSOQ21qFEk0WzhbnIlfc3fUm9K7s/FF45mk+hYgQcss54lrq2+ujem0w8Bka/7N
	 GeXhIJU9/axvt5QOBUb8JXD64aplaaHyBYkf8y8JCcukhYS8B88ftARipgpfr5MKDkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yscj5Pir;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.14
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010014.outbound.protection.outlook.com [52.101.61.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37902606A321;
	Thu, 24 Dec 2026 08:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37902606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yscj5Pir
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Wf+Vq5RIvEvHyvu90dVbmJpvk4YjuT4YgS6Vxux/4Kw80jCrp+RRhxaRhJ5V7AsTHCAfrFsEreEIc/DSj+7UYYyFPO5/qcjKZ5+5IR7a8eymxLQ33sIktp/FKVYJVg3nKx6um9UiEmFUqkT4uI94Q2n6NWi3uf5a21j+BojYh8IoMScSFY8f/LFoszAak1IOKUyVBHaNOAlQdgXhabhmhncXY7jZrSw/uAPUtoFby2WNX0eFYQsY624hh+vZjwzNklwEREvkur9aLjgxKRT8BHQOHknVfxmIXLIlwDf/9rpRrt7ClFEVlTrhCg2+jXOXS8P7ffHRUOA7ygWFRKbU5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EZXLrB955e51Ix81TSW3GgzQgDaAqenw5V6VSOB1aMg=;
 b=pTQw1tOnnwvKZHdPkzDRDSly5m3OdS7CrAUufjjNHGlwYFnwPIdnHZ3OQZcPyD5DtadPrzSb8RmgJNcJsZ+f3+OVMELqQPdc9JhqeyocJv7QGYwzLwb4Z1cjYLcaACdSyOoH+bEDunlq8p1eT+ayzEAaQLzmE75enuBCs/xfnOZGCJ5yP8BAofYi3Y9e9jxNZMXsTQ64Ey+eoDZrEWzsSDyi6eGNZkO0r6ZZQ1hFb3IL2mBdju3fpElKByb2N2V6G3KB4e6C+m2UUZ3+QbU5uULn+0HBfu/HJCnx7tHwpzNmDkNZzGAZKDKFaLiRTRjvKRiIRYTBUT2MlNkkVWo1jQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EZXLrB955e51Ix81TSW3GgzQgDaAqenw5V6VSOB1aMg=;
 b=yscj5PirYBaMuKRw4Iq7imptK5hgbWBEKcFCANm0k/WNo11RQ2raU5wgZ+SZEGS78BM5sv8iF7+EJAg6hZAJZb+ZNxSya01tpi12KTFW87cTunGniFXsLM7FQeSyKdjhAUIri3SWU+J7Kr6rV4Ur6EyLzSwd2BvUal17lhiPADU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by SN7PR12MB7417.namprd12.prod.outlook.com
 (2603:10b6:806:2a4::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 08:21:01 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 08:21:01 +0000
Message-ID: <cb42aae9-86e5-4b51-9e3f-1dd65dc94f1a@amd.com>
Date: Thu, 24 Dec 2026 19:20:52 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Jason Gunthorpe <jgg@ziepe.ca>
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
 <7994ee73-84b6-49b2-9ec1-9693dff84dfc@amd.com> <yq5amrpv437f.fsf@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <yq5amrpv437f.fsf@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY6PR01CA0086.ausprd01.prod.outlook.com
 (2603:10c6:10:110::19) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|SN7PR12MB7417:EE_
X-MS-Office365-Filtering-Correlation-Id: f9696f54-5732-4bb4-502f-08df6196d859
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|376014|7416014|23010399003|366016|22082099003|18002099003|10067099003|3023799007|261102123227099003|261022105027099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|56012099006|4143699003|11063799006|6133799003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	wzN2K7md4gUJBqv8CJeYAebylOY6NyHNnrXDfoBD4gcDwoavqjMgq4Cc8v3oBDOxOis4uqpFl9/OyU8iwOsUEdt0TS1PYbCnIyeYmWv9Z/b7DfRU4+SkDsr9i/Obr7J/G5vEJkJ+8Djwf6tXc4SWxr6IV3+CIBtKwiWR8iv8MdsKPB61Ibmx/CNdSEI9cq2i5rDMLSVsV3dEagI+PFDCGP3xNrFS/HHRJATXgPrXc4gswusokaKOf0daa3fplLZXjcmCYr0T0AXHkt1+jllCOY67jvAPSNPWwyuHJ3rHK2Zw4ys9gZjQcQOodaNW+sAj0z4LJ/lFCWGzRbcPY/822MBVFL7jW2Fc93l6lVL6kftC9cbKxWDXrlj1PpLBKHp3JIwhGjUGZr/RRoEEHALm/YcaMgqi0+vY/+8ClfbavAZ8LWUzDzHhHH49CaQMFL9tTLQH9lTXExF1kL+TfgE3Zo9OXjbQR5ljX046Kk1TpsYVKHeykEbue7OnHuuQzapS1dVFsfix3qf7DrNthVZ3AUJegsgabLnqgJiGycquThg6dMP0I+n76PrYmbfoz94U+70EK7sOOSA/4MA0ad0TiA99pXMBC/gYXmwCflRkdKqNPrrY20M0W/f4z6GpTEqFSkInpXSWXkgzQp+rlSg8vJ2eH3v065OQocOFV66FpiE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(376014)(7416014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(3023799007)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(56012099006)(4143699003)(11063799006)(6133799003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bWhhYjZXNmhzdUNEOUFZUDBNMG1QVTg1RlVTWi9FU1h4SVRMQjlIUzhhKzZQ?=
 =?utf-8?B?NGN1UU5tRitsRFczc0Z4SERPSzFXZW04bU8zelhCL21PNlVFL0tWUEtlMjBv?=
 =?utf-8?B?amZZV1pSLzJneitvRUswUmtvOXAzdHo1aEZtMStHR25DeTBUbHZDSnlaS01R?=
 =?utf-8?B?cVdlTStmVDJCc1kzTC84b0tvNi92M1dBT2xkcHZzUityNmsxSVRDQ0NxeFli?=
 =?utf-8?B?QWxzNXNBM29HOVAxcEgvVW1MS0xRNzE3eFg1YStqY1g3QzJLc1B1dUN4U1k5?=
 =?utf-8?B?M1NQblQ4S2pGZ0ZTaytieHFaZGh3eEE5eWZIT2hseTJ5MytKZnhEcWFwYlpi?=
 =?utf-8?B?TitDUWVhdkd1NzgyTVA3dzlKYVBtc3JKNndhVzVRNVg0T0Nlb2dLUzl2dVlG?=
 =?utf-8?B?empLUXJXRGZYNWNWWllOWDFyZ0djcTQwRU5XSmNBV1owN29lYVkzWG4zaG1E?=
 =?utf-8?B?dFhYU015SVdWRWhTUncrQzQvbnFsNkdVUm5uQ3o0aGp6SnRYdFdldGJsZHRY?=
 =?utf-8?B?dXlBWkRXdUMreFd0cmJHTE10NmFVNWRJYVRJSGVKN3VGSStPNWg5RElJbW1G?=
 =?utf-8?B?cVV3enhoTDIxdUtlTC9GSi9hOTA3SGFiODJ6N2hPSFVJUUcvTndwL3Z2dHJh?=
 =?utf-8?B?dklQN080RGl1UWtUNWw2blFqNjliUmhXYldOeVBtQjdSdE10eVEzRlpUUkEz?=
 =?utf-8?B?bEFYVEtqNzlyOUlxMUF3MnZzVXJtZEoxYlJmeXp4TEg3N05BTmhJR1NOQTMz?=
 =?utf-8?B?UklpM0FQVEVtM2U0ZnkyYXFFMlMvU2NiZklsMGpqVUVsVS9TTHF1YURjWDRx?=
 =?utf-8?B?bm1BK2kxUThoZmZUNzh1NUc5eitiOHo3ZzdhdTRmNk40dThuVlF1SkgxanBx?=
 =?utf-8?B?NmR4R1dET1hCSU5NeERpSk1ZZktnMDRwMzEwWVVaaGMvb2YxbW84czM0YnlB?=
 =?utf-8?B?aFk2S0NUYVN1ckp1TUhFOXp5anMxTThWNkJ5ZGxBNnZqKys1S0NXeTFkUVFN?=
 =?utf-8?B?bHhzN01qWkpuTFR3ajZwTmlUUmhXZnB1UWJYeHlQN01vR2N6VzVFWVZhT3ow?=
 =?utf-8?B?U2VKNnNIYnhuUVcvZmxMdWZuVlFZNnR0ZlJDWkN6MzRlZjJFcG5NZTRGY3lT?=
 =?utf-8?B?TjAxWSt6cHNNbE5pSzlmRmFLL0ljNnFiQ0FBdWNtNGw3Skx4WTFCWWZvTFZR?=
 =?utf-8?B?TFJqUXRyRFAxVnhkMVp4SjVNUkZ4bkZtZnRwTk5aS0hlcVF5TzRTbmsrdGRL?=
 =?utf-8?B?ZnRrZUd2VlJyN0lzRmNSRXFNN2hPemN4b0QyRkR0ZVc4NityZTBuallzcytR?=
 =?utf-8?B?WFFPbUJleVBEZU9USXZwMTVzQzVuVlIwM2Y1N0prdWo1czlyZk9GLzF6SW8x?=
 =?utf-8?B?U1FKeWhFTGg3YjE0RkxyZkR0bk9zWEZ2Sm03T1k0N3JZd21KbUEvWElKcDZX?=
 =?utf-8?B?cnZPVy9BMGsvUVdkc0diU0FwU1pWZ1FCNjhsYUFLSjlJSmxVNFFXWnVCUG1i?=
 =?utf-8?B?U3NaSTlmOWYrN0dtWVp4NnZyTmp6VUtTbkI4YkxOVWRKUUJmL0dPT1Z2R2RO?=
 =?utf-8?B?UmhTVXpqYVZ6eEViWFYzRk13ckxZUmgvT3VvZFgyU0FpOTM2U2NYc3BYb3NV?=
 =?utf-8?B?TDZQOTdjaUlrLzFSa3ExK0hzSm94anpXRVRZeHlvaFE2cUhWZHN4d2Zzdi8z?=
 =?utf-8?B?V2xUbGNBNXMrLzRTSitWN1Fyc1RmTmJIY1FPZjNKbmk1OEFNRXpkTGliL2hU?=
 =?utf-8?B?RG90T0NPZFJFMXYyK3ZKWk9XMHFNV0RtU094SFQzUEd6Z0Z0WU9Bcks2amxw?=
 =?utf-8?B?dnprclkxaWYyT3ZEYkRRRnJGRERUL2dQdndmWFVDMTJFOVB4OE8rYmJFbnVl?=
 =?utf-8?B?S1pUbk9qMHI1R0NvYnJyN0s0MnAwUkNRVDhLWXc4RjA3QUQrK0UxNG9RVnps?=
 =?utf-8?B?dEVaWEJ5UVg1ZHdsZEpSd1VLTUpzS1FDYmdZNjhDQ3UwUWVrTk9VbXcyOURJ?=
 =?utf-8?B?NWM1ZWFGSUNyYVIyZkVEb1EzRGhpSWVIZmZqYitTNGNhL1ZxbDNLdmwrcUo3?=
 =?utf-8?B?OWRFSWdjL3RVNFA3cmRYSk8wNVhCWTZtOFB2Uk1GQTJ5MVNndmxXdnM0Mm1u?=
 =?utf-8?B?K012ZGtVMjdRd1M2MTlqenNSR0w3QU1sdUlEdVg5dUFCU0NySnVSS0xBUHRh?=
 =?utf-8?B?ZHg1VzdFK1p0UGZyN0dMNWdGR09ETkdkQU90QWZtSHBYZWtJWloweEsyeElD?=
 =?utf-8?B?QWEvdlJnSmRXa1FzZUdJYU0ycFBOdHQ4bnArd2dJSENEZHJBTnVIelMxaFYr?=
 =?utf-8?B?MndPck1zNGJkczE0dEdHT2RNcVV6ZnFpZGErSWxSNzZYbGovS2hMQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f9696f54-5732-4bb4-502f-08df6196d859
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 08:21:01.5282
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ca9UQUtzv8w0sEohqT1VJkkSxJKYiXIBUO/1dOjdd3FgoPk1RCvClH6r4W75t1vJnCixjGfSbpsEa4gEBvN0Tg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7417

On 24/12/26 17:12, Aneesh Kumar K.V wrote:
> Alexey Kardashevskiy <aik@amd.com> writes:
> 
>> On 24/11/26 02:27, Jason Gunthorpe wrote:
>>> On Mon, Nov 23, 2026 at 02:03:35PM +0530, Aneesh Kumar K.V (Arm) wrote:
>>>> A confidential guest needs to lock a PCI device before collecting and
>>>> verifying evidence about it. Userspace also needs a way to unlock the
>>>> device after use or when verification fails.
>>>>
>>>> Add tsm/lock and tsm/unlock sysfs attributes for TSM drivers
>>>> implementing devsec_ops. Writing a TSM device name to tsm/lock calls its
>>>> lock callback. Unlock calls the matching driver's unlock callback
>>>
>>> I thought we agreed not to do this in sysfs as we worked through the
>>> SPDM stuff?
>>
>> About this one. I am looking for a place to report the current TDI state, in both host and guest.
>>
>> sysfs? We are moving away from that.
>>
>> ctlv? What would the ctlv call look like? Unlike evidence-get, I want
>> that to trigger a request to the device to know the actual status.
>>
> 
> 
> Below is the SPDM state changes with my series on the host and guest.
> After each operation, I query the state using:

> 
> ./ctlvctl/ctlvctl --spec-dir=./ctlvctl/specs --output-json exec attestation/attestation0 spdm-get
> 


It is not the live device state from GET_DEVICE_INTERFACE_STATE, it is what ctlv managed to do but a malicious HV could tell the PSP to bind/unbind/whatever, bypassing ctlv. Say, how to make spdm-get notice the device is in the ERROR state right now? Thanks,


-- 
Alexey

