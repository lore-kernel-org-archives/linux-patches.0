Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659897;
	b=kbATxsVX5WhA5dhqm9qbZNsCwPrmobwdX38OuLRivFnc1O3BGaPGPXd4eVZUfpfWhyBh
	 rkuxJ57muoXhLo06uicT8JH5rk25H+qsOfZSwWfWov9qyV3kfxfhPJgdNQ+Rg6QBTOBa+
	 Joud/+6apGFO8EOwLFq6Nf5hDe6NP3/RwX0ZgS2sO5D/M5OwEJLOzcLWDL+HJrASdxkaG
	 LrsAAz07a0VLd1lSY7Z2MuFlLw0/IqdW5aTB97dlG6VkPV3ezLbNgcTrj/ubu0ixpKubm
	 6FvidvihHuZzjCK7fYaiu9zbYdSbDeZjCX5wrZQTiL8v8KOe7QPsnH3/9KpuOfJsutA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659897;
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
	bh=YtmhiiR9w2GcnsAB35N/rprJWF6PSIXGzhzwAfbyiOs=;
	b=bh4UxBPIl1fxwfDrueXIqXZTdJLU4dr+gAtld4gIl1R+keVayYZbDkAxHA/1nDYH5LZP
	 EQ+rdEeKEOdClr6Njh1qVxPoz/rYWhlsi8SC5SFKcaC3YkTFwkY0/c5Wx02Cnah0qiDuE
	 El1pR+MnELu9FjuGgLYK3uBIvVofbNw/fNWq+LQ+2rANknn1rtmQFCyXXYmelEto2XJ31
	 HIhHp/equeANcOuAV4Raj5acXpua7GfhmxhumBhNbOQCT6Hk51/KVLBydKCv6KH1cmRsN
	 jGRLmgtcE1McLqggYbgNfFIrM8mRkKOhymA3h6CGTQvmdiienuypLMcPGTBALb7Je6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=X2oTJW5p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.2
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012002.outbound.protection.outlook.com [40.93.195.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AEA6073992;
	Mon,  7 Dec 2026 16:11:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3AEA6073992
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=X2oTJW5p
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bxLMERWmqpQhomWXqLWsGzkXeRITVOJUx1WLGcupjXTCFAKM2e7/AoTP9rVHAgglCAFpwBPPM0byv0HPsa7n/n+oi35thrpWld6oP1pB50eA/DFPUVGY9Mdi7IDz/2BCYsd7QENWajb9ev/l6q47JqP/b6hYUhvkRQ/MQZGKba9STsXIInlYHu18Cq9+fbpDyEUJIOGnc+p+i/6mtwPMiQ4ASI0BgXSbj40WIZX6jzL90euja64nf2HzXtA7ZF2ZnCrTKo2CiK8rGjxhfD1FVvPHWMb+fgxApD523f4ZLB7WvCcmxgtM0vo8EM6aC+va4aJIuiwR9C7q7vEi3w2O1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YtmhiiR9w2GcnsAB35N/rprJWF6PSIXGzhzwAfbyiOs=;
 b=hqu2nQb+cN0D9Bm6ocwO5+pDAmsf3Jk8cG2Kja+Da7X49XT/nvwPSVh4+TvQh9PITwXmOrx4lk0aq85kCUHY0mZWJYeEp9gyCcsDfKN2E8lCawKMUb2CPD8xb3NDAQxV35598lHbNpQklBzvdf6Yl5rlo0q7cCm+c7DytJ45YsT/i2ABZLkBdwSqV/5JI0a7j+gMe91CuhdhPaUVJdO0nzmkgJc4XL66ZXOc8yFdPLxyk6o9B1p7YFnqjOXoFp2Jrt3MWGYt27beDZ12mTSR/4kIipIeooZbJBQyj9qDz9GDzJADQkUvm5fEzK9yIDiCDcwVIat0+ECI0YZmTLQ+JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YtmhiiR9w2GcnsAB35N/rprJWF6PSIXGzhzwAfbyiOs=;
 b=X2oTJW5pY2bV1R2oysO3pnJ9a0A3FQjABLpJ0iZjvK6t1fpCCl/3qc1TvEkHCTlfWviZdJT/DHB9afIj8AuJRTCyT33frXtgsbSoFG3MvbWqJY6bbqi8OyHFDFFNoQP3PDiZ3AgkdkCMvGtPTlPfnR9cv1LsZ5pP46hDcQA0ztL8ef3Piso2LXMdTVL2u84w/sQvrJRznnEyYXoZx1PC5db7Oi9v+HPWkyD/q/7tN0JtrwXJGKgUI76TxOf0rq5pYdoig6FvhXdbWDRNKQqhznekc9jZ+jaGc2TI+nBZ7cLrTlKo76eciYPXXElDkCrw4zDMVF0n/ij4UN5aBUBq+Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CY8PR12MB8194.namprd12.prod.outlook.com
 (2603:10b6:930:76::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 16:08:59 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:08:59 +0000
Date: Mon, 7 Dec 2026 12:08:56 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
	linux-efi@vger.kernel.org, linux-riscv@lists.infradead.org,
	llvm@lists.linux.dev, Mark Rutland <mark.rutland@arm.com>,
	Bill Wendling <morbo@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Will Deacon <will@kernel.org>,
	Leif Lindholm <leif.lindholm@oss.qualcomm.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	linux-integrity@vger.kernel.org, patches@lists.linux.dev,
	Piotr =?utf-8?B?S3LDs2w=?= <piotr.krol@3mdeb.com>,
	Ross Philipson <ross.philipson@gmail.com>
Subject: Re: [PATCH v3 10/11] efi/arm64: Add a way to detect if SMCC 1.1 can
 be used
Message-ID: <20261207160856.GB4186851@nvidia.com>
References: <10-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
 <e1175843-d73d-4fc5-9b13-42008cbefa22@app.fastmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e1175843-d73d-4fc5-9b13-42008cbefa22@app.fastmail.com>
X-ClientProxiedBy: SJ0P220CA0019.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:41b::35) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CY8PR12MB8194:EE_
X-MS-Office365-Filtering-Correlation-Id: 93f09322-96fb-4745-2e4e-08df547c66e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	DnWFnfBsbiv7AGNeVXzM5CRQxJEZcLeTO1jgf0rs8wRgqB8QUO/A7+K5iOgAGh+DAwxRt7WdHQ1UR6wLIkgLfERsB1bmHfbFopTHSe2ypzOusRIjucfGxIZTLUKqvSp3m0Dynnjfh34SI3r/OJHkwpKTdK7m0KGUEBZlVWRcuJYeFXOmomfp7BO+6z5T/lZPaY5iAaslxNsK80D0KcoGUkS3wPbLc+YAZib+mKsCkE8EgkyuZUHSSzghcMX3sKuGueQxdkDb017czwJJvLcvjcZJPB/0ZdeyKVXBZznLci+vfbBhetbhtjYI7YQLzHSr3LQapCtnT5Ux4j5mC4keYpK7I+WHAUC8u5CwoQBZ2n2GBDNt1rBrWqmiUW/+58+Ti8F7xdz/PhL2HTOPG+Wejq1QZxbG8LeXvGAv06e5dLG9mHIcxXij4OmxIIevW2Cl0xOMlredzdnPi5ncdcnWXBeYBgstACYWYpfHhZD3UkcuTqLCYSpE8TtAjOq/iBWNRQd2v+78+p5h2cV+a5GjXhEfHxu1WfUFMbwuBLD9+E782Mi9Q1BkFdVm5vUz55taHHHE6GashEL+iTmicwfTo+RESu6O5UUtOC4odY3QJLiTeYkc5GCpdgvR70sStvUD8gZ+XwXfnjxH/78qxahyseWOheXLJCo+TmmOaUSNZ20=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6oX7oUITichENeJ+6c4WPDAvzw9NC1gmAkItkNj3VHMrDrLrV9sR0J0YBmPO?=
 =?us-ascii?Q?TKGnGvBmaED6+2z1r23o42In8pZkhH4l5HsS7zpjycu8aN+OZjVqpEmwCXgK?=
 =?us-ascii?Q?YbOggp2fpmXDaj4uf41eI6UPGpSGn5aL88e1oiZ1N2CI54uj1cccb6vfvfiv?=
 =?us-ascii?Q?byqyZnf8znj7iwjwYsruAXyGlewGkqdZDYnShdVm6LOEue7poJRO42iLk9yh?=
 =?us-ascii?Q?wT5prbl+UZZV2VfS4/rYPXPDiROAim72jHAhS46LvLUk6Hmjrde6oam8zob+?=
 =?us-ascii?Q?tiQfLtx6vztkaOVD1Cinw2mOybPmMQGSGDDpaIsA8x02DZKuyDyG+gWQAHkj?=
 =?us-ascii?Q?wljCtw3PRGbSnu06wOeRLxgsVKlzcLVP4u8uYdMGqyNq4Pqh3+ElHbLoc4xr?=
 =?us-ascii?Q?3PD0JVPay2FlQP3uSEWfaVRs6tUEyb5act2PFjxux4AFyaWlZ4FpBraprjZR?=
 =?us-ascii?Q?GHqiVh2pVFYlehxiYG/LQ0ufUfIBjexOyFSwJwqRwCmJjcRhAt7CQPHJDWKO?=
 =?us-ascii?Q?Sz4lcW/XeP31c7rJyZvhNHF+A4l6AaNQNCWkwe7+UiMtmnQJvQRvwP+vczI+?=
 =?us-ascii?Q?QnH9wKj7rBFnaoEOY0P1mESdQkoFIguUGsXxWILj8nj1yBcGeaxwSAIhQiS5?=
 =?us-ascii?Q?BNbNBNANPKYnOAJ0k+QCpRn5FdWcAs6D5LjiP0xaX1HIwYLpHdHKKk3nHeAS?=
 =?us-ascii?Q?vm6JinZEQOiPXscJINX64G/6VOb/kehTO/z++gc5tf5QTOJ59QS1v5DKg34c?=
 =?us-ascii?Q?6opfwptJ5XzoYSRFr9MWdT5fimHcFve5stivP53kDs/xOlyQpWgznSz1KLgz?=
 =?us-ascii?Q?Zai/6gjPRCf3KwoGUD6GZXgFz91Q9J37DkAhwmNDm5SspnEiqLz4ZKhXvnQ9?=
 =?us-ascii?Q?m3zx92xbNnS9TDIgcQvXgJ6PAqe9nGYISmdcYH0DxUuevMtPj1PXzvHWLTJy?=
 =?us-ascii?Q?AN47uF8D9xyskgSeAwIaA2Ks67G7CE9kwa8SLvxiyEy71MujsVoMwM0iEi1x?=
 =?us-ascii?Q?m8fwUnfEmb8k1xuE8spOVwq72cZnOmyueK6VAZFKpm0D1GAdZdeSu1mSsL+K?=
 =?us-ascii?Q?A+/cdlrfwvX5awCg+CYYlUIkeSGDsQwhB3fovBtqV9oZGsrIV2K5cOFItIFK?=
 =?us-ascii?Q?FwShEuhAdox4VEHe3Dfq0Dsmn+FepGdmRPeSstdZvsAXdNnARMg3PPS0HYmX?=
 =?us-ascii?Q?lR2cR9NdAzQoQnatXOz5eSjO6Q/9O+qlxXDJbDp2FN6eKw3wXOLhfVDCrZTx?=
 =?us-ascii?Q?dgYsnagqHFbvfLoBgyhDFbYDOL5BbE9I8Rbh2LvKHqBywqH4jAZLCxYJ83pT?=
 =?us-ascii?Q?N0NP3o1TG9nuV4Gn3kktKpNty9QVtqhjwkSw1mbeKMsyyJDPBs0OnjUuSZY5?=
 =?us-ascii?Q?nXgpm1WPjdKCRBlO4HLRk8vFRTAqnBOY7lO97GEGOKzoC9MGsM2oLYssybQY?=
 =?us-ascii?Q?TtFwhhJtpnN0QQIlIgY0mZ2ijslzCdj2qE8CwwuDX5ZaI9kHFOaO9sCeaw0K?=
 =?us-ascii?Q?gqTh0VtigiZA8aDAeiVxhnDUw3V4Swi7ttz7bJh80TrwqAA3PfVtj5XaM58a?=
 =?us-ascii?Q?7aJb1ilBuWX5PTP8nrhcO79xuDk1zgBzguRIjGx3Fptv0CbPyg4Xh2JqZ1ak?=
 =?us-ascii?Q?EvH100SbgDWluaoKQsZmqBRhDJcx2aHJ9wOJP6gmXpmq2Tuggv2huf4aJTQ8?=
 =?us-ascii?Q?I/cHgVmLTovYdUYmht/jCtZxf3f+/kI9Wqqqx4TAgZ3cxDsR?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 93f09322-96fb-4745-2e4e-08df547c66e9
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:08:59.0553
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8zOe7yw3RtFg2gDATB96nXrEQWxU63edlIi+TFEPH54GlddQ/ivmExrMYWmym4AT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8194

On Mon, Dec 07, 2026 at 04:48:52PM +0100, Ard Biesheuvel wrote:
> Hi Jason,
> 
> (cc Leif)
> 
> On Fri, 20 Nov 2026, at 18:52, Jason Gunthorpe wrote:
> > DRTM is defined over SMCs, but if the stub blindly issues an SMC the
> > machine might crash. To do this safely and automatically, the stub has to
> > extract the ACPI_FADT_PSCI_COMPLIANT (without HVC) from the ACPI table,
> > then check with PSCI if SMCC 1.1 is supported
> >
> > Implement a really basic ACPI walk down to the FACP and pull it out.  Be
> > strict about parsing the ACPI. Put it in the drtm file for now as it is
> > the only expected user.
> >
> 
> This is fine as proof of concept code, but not for production.
> 
> We shouldn't have to parse ACPI tables to find out something that the firmware
> should be able to tell us directly. If no protocol exists today that can help
> here, we should define it and make it mandatory for systems that support DRTM.

This is only to support the 'auto' mode, if the user requests "DRTM or
fail to boot" then we don't need to probe anything, we just call the
DRTM SMC.

So lets take out the auto mode from this series and then we don't need
this. We can work to define an EFI based discovery for SMCC support as
a later task.

I did not think this would be well received, it is why I left it out
of the first two postings, but Jonathan asked to include it..

Jason
