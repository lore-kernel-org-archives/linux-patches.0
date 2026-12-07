Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796655574;
	b=DztPik4ZzF3H2v8sX5C9pZ7z23mDdJiabtG+Csy8AyRsy5C16kRVTbFzXiOZfyBs2arE
	 IdlULPyqAPrdLU/7zrERv+lh9FoTE/Drt3UiJ/Gn9MCCbuXpkSh4lGtr1GKwvTc8XVZPP
	 xelOz0L1odP0FFDW6+3BrxGunf8wwJQLzRUlxYcy8smPxzcAGfoHQklyAVkN6PK7c54Cq
	 Uhq4jbMWJTV2mC41Jzs+c1WWTr/C1lusKbmc1meqlI8AtuQ1kX0UUbN/dVCB7+ruRQH0r
	 sG/ubMrrKM+9t4X6h82h9hcBO38sCUH6S53SpkatBMuKZmpeoLGgwOB7CxZaWshK7hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655574;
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
	bh=dzZaNWgN1p/hQqoSojmKU3aN4jkdaOF9ibGMX8Cfrcs=;
	b=d9ninwYegM/yP9di25G8rvFaP+B6m/nJF60LJxK9qX/hEYPCBk7sWyIzzs0wgrtruhJl
	 wxFdI3EID5uPeSurJxmEWJkJ+emkpEL/6KXxgOo22+qFrimeRFi22kLiMS4uukGKMwafQ
	 QiP86dgmxxwr0D0iQv/2AbQiyFWI8ISxHG5CS5iaRCHcQKdV6KnutHzizoFZldLn8mGhf
	 6HWl4bcnu+nnufuCnFRD5cAeQvR921sth3MtWEYTiM+7ht7GpiTqxgeIf3xSfcQra2UVb
	 wKZx3cowjKFItNIdIHw4Uk6aV/5t3266WaTxngKQTlqPbGfOBYoAuh+HEWXasOr6MnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="BJaR/BKk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.29
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010029.outbound.protection.outlook.com [52.101.61.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC06606A335;
	Mon,  7 Dec 2026 14:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC06606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BJaR/BKk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q571/XGx04WBjH5p8wEl5Rk8QY7hzpceMi47cECAOHX1/9SEUKA7jiE21vUftXNIXlndO4Y7Ni5fIWBk24nTd1AxPrbUyxo5pJ+kxGyE0B0IYO4RMbXvpBg5dwQYfcr0IkXrd6w/82rL686dSowibC5oJ2LrdGMQ/wPExZN/Ujxq/T1C4snhUlF4fuiiZMBITIQ3vVZfcR/TwHhnVvCJu8v7bgJwztc9eRopVI5c9w9oh+l5BKWLnvbh7OSFYOZMZOzf07f1480Fl25VTLbiTE4z+t2+rlPChokAcSwGvbzcs8z2YtBL4hNp5ylLqKu2eXZUme3cmU5r7m/hVtySLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dzZaNWgN1p/hQqoSojmKU3aN4jkdaOF9ibGMX8Cfrcs=;
 b=mJ5+HlmDVo7M1l6V8RHvIPhL2BPnsno3+t7rX7VDa+wR/e54xINgKdcEbUG6OuhnatnOmlekEW23scz77d/Jetxtlydl8EYA6GbSJNRu40e21gevumcaBx3K+WNbwer3eS/bRuFCGnaboEgztA8Fdq5XLIBTjsZ+AW8/lyBf//vXpl4CqFuvSv79w5Q3bPRgYskA55k1FdV0XF+Phoi8GaJDLQCQe3Vj8ratPlAMLyOWFrCGGhPpP3ampyANQ8zxOgx9CpcBfE+kswOy7iEgKK8wnFeO/aL6eDXpWra1uDZIfovOXEh8zizmdQ54XvLlCEOS8xNHsNcdPA88u/LVWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dzZaNWgN1p/hQqoSojmKU3aN4jkdaOF9ibGMX8Cfrcs=;
 b=BJaR/BKkpdfDORJ3MYfIilXGtWB5o3jNFpCcNcOTdpH7GMoBye/vfL0i7fn14XPd6He8QWz1X9epNiSQZAwwN33RTCeBEjZUV5KiIzmRifzBGTe9bLkNr3OX98HeII/x5LBeHiWMgZ/GKAm+y11DfL6Ts9LGg1mnbLcJ4rERvokA1HfWDnnmvFrpmoQ50NcZhOd30otIL/pDSW4XjskXDOzv2u4uNVCdWdQvT6J9O+pO6PKS2S0cNO1ZJn8p1S/BD07bdVB/1sL9K/+DX2icDS4WV1fAfG4mbpB3htKTGQx3DEH5cdqz2VFPa58p4MEQeHslAp0mdRu5iBpuPCjg4w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by SA1PR12MB5658.namprd12.prod.outlook.com
 (2603:10b6:806:235::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:59:22 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:59:22 +0000
Date: Mon, 7 Dec 2026 10:59:20 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>,
	Ard Biesheuvel <ardb@kernel.org>,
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
	Will Deacon <will@kernel.org>, linux-integrity@vger.kernel.org,
	patches@lists.linux.dev,
	Piotr =?utf-8?B?S3LDs2w=?= <piotr.krol@3mdeb.com>,
	Ross Philipson <ross.philipson@gmail.com>
Subject: Re: [PATCH v3 10/11] efi/arm64: Add a way to detect if SMCC 1.1 can
 be used
Message-ID: <20261207145920.GB17448@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
 <10-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
 <20261202132126.00003151@oss.qualcomm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202132126.00003151@oss.qualcomm.com>
X-ClientProxiedBy: SJ2P221CA0010.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:a03:5db::19) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|SA1PR12MB5658:EE_
X-MS-Office365-Filtering-Correlation-Id: 8dda59e1-6a50-400b-073d-08df5472ad77
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|10067099003|56012099006|261022105027099003|261021123027099003|261026121527099003|261028144727099003|261026140227099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	tVtjB0B4B3u/e56sYnMRb4PI83JCB7IM3EAeHijZm80uxFSEWMvNHFdrzEJzMxEQdCq0CxiQLL3jv9IK8xwGDlfjJDT1STqPNrdSYmhyR55QVac8FYMu7d/IPjvzdDsb++hb/dgL/54YqsxJ31AgRsB5mfEnd5gh+WBC5lMi5/8azdmDd/DOlLLTFBz9Okzgi1XEchJHy9oEHbVssJZq9cym7hWvI2UqA9f+BRXHyN0hrIvfzzjz51Yy0p5R1WcxQc+CPcC8TNXla8GE5wxMDSdZoSujxB1o8580AbZChvwZn9w3BnVxgPWkUEkyqzggI+TXF+Z3+vrHfLk9xJ7RKvfJ4KT1iCKMPyoQAIyjQFCPTopU7vjLrue/Tg+06xSEuTaN8wLQpFhQ9SIo8pYzebisH8AZkQ6aCrtMcFV1MHtJwP38mEA63ik+q4cXZ0S92jnI44goNbbwyjQ5sqrjM8pOdlDJD2LsQ742WzTwVq4uRpPmYKtcsqsc36Xk/fAZvUofdjnKHI1E6Bl3GJUj7gCujhORAKt6TJzMNlzWTNaWPExrHkGE4Giv5ZtPtHkgRTxGXWeSltbpalrcPDDMwbL+iNZ3Niv4tWuWK7tb0jCB/HdZj1sTc1ZN+Zdq4SlZ5rEF7CLf0RPZZ5mBsgCWV/jXdYYGhxM1z4VFj32tXos=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261026121527099003)(261028144727099003)(261026140227099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SvaVx1jJih+0D6rTXti1QCF2v9A958xsBAFWvwqIqyQNFxccSH+zA+hVu+U7?=
 =?us-ascii?Q?6eV6KBLQbzM1HD9UefoE7n5Zg53mQYMdNzE7gfghFGZRP5JQt6usiBRMVulW?=
 =?us-ascii?Q?uK5+PW23Gx6nScGt+AnIB7yGAIHVklDKIpHZVoLWDotyn2MrLpEhQ2Jkvoae?=
 =?us-ascii?Q?bDF21hJ+yZ1UixbudpmVJbXDYN96Xqrquy9viuC4jgy9J57KTQQa5V9HAR/w?=
 =?us-ascii?Q?b/Ztb8BvfEPeAGZCf04gCURdVPUj9I5okczOWBRgYRMjV+V+3XnDFL2yVdMK?=
 =?us-ascii?Q?QlRcBtGLEZWgvp9oJK1Df7HPDJN7wfNUuOTRV3yC+I4aD0U4HwTXhAgdPonx?=
 =?us-ascii?Q?UXpKO3eDD4vVyQ5av6ZwICFR6Ap7c8ZfcRdxr1Vs1AEzP5WPox6DJZZAspAG?=
 =?us-ascii?Q?2d6PxhFuER4dmpfiSsZkM6psGZCNQifz9R0eA5+xLuGLuy0sYri6HDCXHJde?=
 =?us-ascii?Q?gmx7GVg5ht95shsA9OVzQdMCaf5Cwibck97Zal0/J2C1eNkClGLey1kg20Ei?=
 =?us-ascii?Q?CwneIRt2occx7drMnkzxRN+5DduWsB2ZLpgL76F9ljUlM7q5K+bGfWOTuBYh?=
 =?us-ascii?Q?7ultcY8O0OnaqGcjD46kybOGkjtVIP27tggcAo1betpYR+hxNU2IH2p9kKcz?=
 =?us-ascii?Q?tdHtavq+LBtM0VLpmK//hGhmuWxRK0787Wbp08ACroz65f8fqpkXi03AJNAD?=
 =?us-ascii?Q?71wcJX0fhMnxFSVTpGM8CkmXUZyIhdIXKXm+oEpFJIy5m6D4gjFYzs9xA9ww?=
 =?us-ascii?Q?2eytE95lZlOsrgl3fv0S1LGqOAQxBAc120oiu8BkXJbGzKnlzvOU9RulbMeP?=
 =?us-ascii?Q?ctnFVRhFmnAkZxH+6tDwuciMQ9qa8bTzUIvKpAAuExWLnPTa3NKfDhanMIqi?=
 =?us-ascii?Q?lTHvVet3Kv8ylp3wp0CVGtouAbMONZqF8vsIYIACjCjAiycWov4uCjjPDu+i?=
 =?us-ascii?Q?WDq1juP7PCsSiI7b7B5rNCbYLuh/ViRzxcKWqerliIVSQzIn34UkkiPlxnOT?=
 =?us-ascii?Q?ECQq4f9HGMhVWWywzLUDD5GXLkuPBpfJ9O6yk7l0Q5cqJ2fdM3hie/itgmDt?=
 =?us-ascii?Q?1q5WOpIal2dPyIcbOadowkg7j9YhBg//6f5uKFkIFC21Ib0MSL8RDtFj4Te8?=
 =?us-ascii?Q?QyDYXijUy4UQKQ7Uva0qhzGSC6a29HmYO0vcNelXIfMVg/4RB+uKbnlNPJKr?=
 =?us-ascii?Q?EraWrYgCC/17qFLRWC8yH2h1ZFM320XWtxI2Z3oEyoJ3M2kaQxpF76iwcUHl?=
 =?us-ascii?Q?QJ6th7E2DHOFcXVZhtY0iQNn7l8QfOfvpyjRmePFy2KjAJVVvmpLy+1wUOY/?=
 =?us-ascii?Q?qcDzmg0l9IhZVZHQIesWv33CzabO+MmIYnciK2MFMRs0idJDhl/5HX3KqEmc?=
 =?us-ascii?Q?cRxVxnTJFaR675WzEsRlXJyUNoSLoopIrzqfeZFhsCBBhJS5rz/RYO/kxFuF?=
 =?us-ascii?Q?WNvBOJG5hb0En8eA3TyYbNj8kJjBLRtDWBjTJbr0eJ4Vo9cnEHfnpApYAPv6?=
 =?us-ascii?Q?33UZ5d1pWRPmYecRxbq0rcgOZr6CX36hkTRb/csZnDJwL1YR0NEUkuWvo77k?=
 =?us-ascii?Q?+irXRhWlY910pwxb2gaGyg2PYAXpD0WGrKAxQWBUYyHqbBRCjie/2ClXzluT?=
 =?us-ascii?Q?U4wBa9G0XLmBxKvqRbjkmGA1nZhumZQKX3zVr2FNeV6DV2lY8WwNGjKxtgPR?=
 =?us-ascii?Q?Ori4dJsKIflFHJA29g0lzV04cVJknLcLR0n56AjgsW7KI9Z+?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8dda59e1-6a50-400b-073d-08df5472ad77
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:59:22.4644
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uAze/fogZ13wkhmi8nFXF5PFIcZDNI+EXvy4phAb0eMbIvJOss4B/qsOm1KBDQjv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB5658

On Wed, Dec 02, 2026 at 01:21:26PM -0800, Jonathan Cameron wrote:
> On Fri, 20 Nov 2026 13:52:03 -0400
> > +static const struct acpi_table_fadt *
> > +efi_acpi_find_fadt(const struct acpi_table_xsdt *xsdt)
> > +{
> > +	u32 nr_entries;
> > +	u32 i;
> > +
> > +	nr_entries = (xsdt->header.length -
> > +		      offsetof(struct acpi_table_xsdt, table_offset_entry)) /
> > +		     sizeof(xsdt->table_offset_entry[0]);
> > +	for (i = 0; i < nr_entries; i++) {
> 
> Might as well do
> 
> 	for (u32 i = 0; 

Is it allowed? I can't keep straight what some parts of the kernel
will allow and others will not..

> > +	if (rsdp->revision < 2) {
> > +		efi_err("DRTM: ACPI RSDP revision does not provide an XSDT\n");
> > +		return false;
> > +	}
> > +
> > +	length = rsdp->length;
> > +	if (length < sizeof(*rsdp)) {
> > +		efi_err("DRTM: ACPI RSDP length is invalid\n");
> > +		return false;
> > +	}
> > +	if (!efi_acpi_checksum_valid(rsdp, offsetof(struct acpi_table_rsdp,
> > +						    length))) {
> 
> Could use acpi_rsdp_common instead of offset in the combined structure.
> Not sure it is much clearer though.

Lets just delete the one, it looks pointless to check the 1.0 checksum
when immediately before we check the 2.0 checksum in the next lines
which overlaps it.

Thanks,
Jason
