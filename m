Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796663473;
	b=TagI/Jpt7/O8fTWmy7Kp5Flh4zYgL2ShjdRQSddyngBTy9oMXSTrWpsFbN81Xd1E3OPc
	 I2VPynVNwbt+NoS+OzNYlI18gk/MoXPyhsq9UYsyrHSqeurMrJhj0c1FS1wSW3WORji4g
	 f07anAlclO5UFFh/FHWoZvaNrQdXxZl8Cv9Yq79BGRVk6MhqwWZc2RVVdh52de0PCyaTg
	 L6+Vt2y2LirBbEmXBUsFS+CJp7fboAhV9hf+1gWbsEHMXhV6BZuhVR/M/OACArREt/rSA
	 A2u05i+NbKHH8nZnt1P33hdKB6JDRelsQn8uO7ejd2RnS7qxhaGX9tejk2Y5aQsWBOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663473;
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
	bh=QzAl+Tf8f0UtspNYqUUTEehqecFF76xZN+akP5AQnP4=;
	b=nMgM6C3Lg6CSAdpw8pQoCvd4AEB9/aGgjn0HSs/1VWQr3eVWKDlXw0O40m11GEw1PeS0
	 LwNYHCIsADCxUj7oQnf5gwnL+y4KtE5m8DUcWkb2OZaDp2a/FybLlE7LiDow/18JLugBT
	 npfb6ZKdd3FV60289w6tVYyCQcVQHGlx0m92GapSCwI64Z5kj+eC9Rq4lQ/B2SIzmTZJ2
	 xARuF92uZslzut2aLjWQ/Fik9/3PmGEH8P1mXZKdY+3BKktL8UMVXfc4whJO44rB5EjXP
	 JTH95ArWmkA1FkUlLpFVdK8nLDA0auVOYAVpz3+VuFG9eL01/8RJZLXo1BWEFoENQAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MUmS3Ixi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.14
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010014.outbound.protection.outlook.com [52.101.46.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298CD606A322;
	Mon,  7 Dec 2026 17:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298CD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MUmS3Ixi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UTPDwksqJtdHcocBgKtFgnbfAM7NoQAQtDh/a/bxb6+4ohb9tH/2UssnEmggnUhlG42SNT77YFek7tz8BdCU7flRlo65Tn5XPmsKiPlvXUJlBFtLLj7x4xg2iwylZqVvkRigxifrxwFbmYZx65INO+3d0BlH5Cj9tW7uI44LZRfdHyipBXlu06ihyX2Yj8L7lfSIGguWymw1tpq9o7d8bgDyt1MDUqVZgCPymVxdUZ4BbNhGqOL96b4OPHGoie/Q3GRdD1HLOWqfKoci1PcbNFeGHwtIsT9kNkxOzBnC7mOYTChyKn4viO0NUcRZQozKNjPXxTBq50L4iABbAUm7ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QzAl+Tf8f0UtspNYqUUTEehqecFF76xZN+akP5AQnP4=;
 b=MUR6baUD+A4XJkOBw6uvJlu0Eul6ODkIG7zjR1Ye1SeDzXfGr5fzTSa8tikSp1Isbir4FrhSEmCgMln3VPvhbI9xkiczoTjiJYVHSLa1X7rNFfLbaQGN4DVkVkQs0KdIc6MITGWaYjjiW3NCvMr6BFMyqXKDR+rD+U0V/PhWDtCadh4cCXjjKypsBFCZEIEUBlyJZpweOLcFn1JJ4vexmTU0/P92w6UWtCCAc7G35Xyy6dSsMocWM3xFeZFS0bBrehRYTEuuEUsLQGFU2nQ8toMQGSlz2+ktyAVIgOQhlqpIpOw+LbBwHb59TvYjZkecM5aXSbNRP6g3l7JF/EaXRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QzAl+Tf8f0UtspNYqUUTEehqecFF76xZN+akP5AQnP4=;
 b=MUmS3Ixit2Qg7YdNgcJKWw7Atht1DzKxUG7n29DtWuBP5gISbLjYMGtOX+qVFrVYHW0GY667Gn5ANW9CBGym1YP61Bp6ASjob32bsWjdNjEHOmrQX9bKwp9aVNj3OTadZiUfJwYHrzCtDDaWTDXyTl4z6KtE61nE5+CeoPwUIbx2eOEQHvl1iFfqcAqNcBm54S/Xi4w6Z/ZHmZl/prHm/9viA4Wggt+6XXNcJXZtoCWtlkVmxfDWnoy+nL0JGPVwnBL9hFbF3a7XbIyEcSAPJ8NTl6oR0dr/LOD2CYz1AcSuifyBnzgD16/bAKvOb82Ejdu9/BnrSZfVAYXNOPccTg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by PH0PR12MB999087.namprd12.prod.outlook.com
 (2603:10b6:510:38f::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:11:09 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:11:08 +0000
Date: Mon, 7 Dec 2026 13:11:06 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>,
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
Subject: Re: [PATCH v3 02/11] efi/libstub: Use free_addr/size as the arg to
 handle_kernel_image
Message-ID: <20261207171106.GC4186851@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
 <2-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
 <20261202114138.000076af@oss.qualcomm.com>
 <20261207143130.GA17448@nvidia.com>
 <063dcdd0-8fec-49e6-b466-4b62532fca37@app.fastmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <063dcdd0-8fec-49e6-b466-4b62532fca37@app.fastmail.com>
X-ClientProxiedBy: BYAPR06CA0037.namprd06.prod.outlook.com
 (2603:10b6:a03:d4::30) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|PH0PR12MB999087:EE_
X-MS-Office365-Filtering-Correlation-Id: cdb4319d-0660-4899-5780-08df54851605
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|11063799006|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026140227099003|261026135527099003|261026121527099003|261022113327099003|261028144727099003|261022115727099003|261022105027099003|261026130827099003|261022075727099003|261021133027099003|261021123027099003|261021130227099003|261021121427099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	unkIZjllRxq0XxlJ/CcFpn1MnasC9eflWkjWp0skct4dkB86lfWwWGnoLDxqIwft1VkMVFMQCy10oqOTw65xgRgweT1SZxcW0UAGzGZtCwySY7phuUj3dGUlp/8bAtVSR1qVY+7xgMYR0hFI3J5axm5v/IRkRLkXMeck2UsusabXOb712NdE5jEBX4yjkDreB72IombVQnWSwuVNMfYOSmFrikDY4/zcmB15sH28G+JaI7Jd3WZc1pjYruZjf+aMJ2dPsLTwSBKDrttuZ/HzDnwVsOERycVsu5wxT+IPEZRJlnDgOwmfEElLE4h2QzcXSshT9/gmT+mztxtvnFbCtfGCeuxgsIzQmsSB1YPBAebYeLtKvwRFtuKBFS3z0D0aIB3ZzDWN4IZoaef6uQKXRDh7XhCCX0i/n0NZbEX5oPPqSRx9RB3eBl8ChxRTF1rRp5mLtK8zQ81S4LS21bBE7WNpyB2zxw7PuE/x4GCSPYv5tg5HU4dMFx35lvFVqEe7Q1Vka6brD/ZA1ZU8c9/dvFaLVno9vQhpytp8MlFZfRHNUXl96FdLxuKzs2gw0uTzF0J62I/ZrIUhwrcxjar1MfXRQlzyVr/navneVwI7fx4flslSEtWgeug4kM/CDwS8+k7o4VEp82GO8zBMY8tY1QrtMJd/MfXKlcaPi1ljoOg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026135527099003)(261026121527099003)(261022113327099003)(261028144727099003)(261022115727099003)(261022105027099003)(261026130827099003)(261022075727099003)(261021133027099003)(261021123027099003)(261021130227099003)(261021121427099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?C0UK97JcFO9rrGyK9bgyAHWPDLcsuqkmOhyFyEFSIkH81G5wtHiPAoIZQFq6?=
 =?us-ascii?Q?ZHyPH4tcsRr3RngNxKAruHV0bKcNTjO85zGS771wXYOHm4px29sKcv6OEoIR?=
 =?us-ascii?Q?cvIGJC/aQFmyPd8MP6wLZVc+1aE/OJ+GFkQCnGXKd2jGQzgyfI//JtxxflGs?=
 =?us-ascii?Q?gijRHItlw2SWgUjOtSZsApCaSuFO1r0xV1EjolsewwxuP1Kne9IUp+1NzH2Y?=
 =?us-ascii?Q?FFGVRTHuLJKBcUqAac+Sxp4nVmedy3N5oZ9JnjwauBfTEEdq5YsuojW3k613?=
 =?us-ascii?Q?ULe5rY+MVA6bdedZB4WC6omA9e5HGB1PunFZ160iQEyIQjZY2S3zYz8waEAi?=
 =?us-ascii?Q?WAWHJKWAnTa92Kfy06CNJk01Rf5juQMMXnuVzGwoYd9rhJH2VAuo8cYINnP6?=
 =?us-ascii?Q?CtAge9aitNK6bnam3UEyUJZga+hMMgu/F9s2AIJX6OA9eyQo20VMqyq77Q3R?=
 =?us-ascii?Q?16BD6drRVS2XL2PCAUYZaQA2w0tvbrv2p7an4Ixh15YVUoYc7f/RMGqd68SP?=
 =?us-ascii?Q?lk+qtHDIx8sn2fWHeaDyO3bnKBMj38wjA+WcnopAyQyIuwF4RTNLrkY/2pOt?=
 =?us-ascii?Q?rQGAwWFU56Hk2+9AiHnSNh48mN2nDDS1v6pLGkraMD6B4DXuRJfzsRSamNit?=
 =?us-ascii?Q?wA9GlqTySDuETGHWCvm04CkvmQ4FRJYCFxeOIWkt4y4WmHxobli0ybBqADD5?=
 =?us-ascii?Q?/DiVpnlOh2JYEsge6isMA/opcr7kNGc7c+1ieeyedwyGfXuYP5tnrG9VKO7C?=
 =?us-ascii?Q?jYf4kIO8JgDgFtdhB2hYqeSbjSkaK0r6wDOglGP3yXQuHT5hkCJhPaHMvzjB?=
 =?us-ascii?Q?Jg6tpus+PYhKuOZ6NHTFJjy03h0gBvUIFuieyeWMYathQ8rQyrdKMVpBnPlI?=
 =?us-ascii?Q?X2W5cXUN3cxHHZe9LPCCjRtCDxlQKDkzekb3il+wwPeWmqvYRtOw1X92X5YI?=
 =?us-ascii?Q?ohLwWNfn/FGizXWU1wbXmkw/J/basJ0lCcPu9ldaH7kVA5xv+3CTC1YRWujv?=
 =?us-ascii?Q?SckqPSOXbPDAxJO9HVAfbQco/UChyIjigkCuQ7rMyuxvlM5GQ7Zod8IkRNDp?=
 =?us-ascii?Q?LP+x6m4C/ng166sojPlzl4CZHl6yCRN4iDJLIbBysMrPJdSTw5qaF5zlAoW8?=
 =?us-ascii?Q?RniTwuR+TfPVjr8qGPkVbtTAqkjE9/Yhbg5FVf2PA4PVh5WdvYQB9qpVvT18?=
 =?us-ascii?Q?TMUKSzo7DzVE/VkgYBXo12UKjaIl5+halnWklf+SxHO28gfEy1mszqEpltLm?=
 =?us-ascii?Q?b63xBGxnyWCW1WKzWQ2kT6UIrssY91OJoy3YRFyndjqD6AHAMZWIYnbEZOaW?=
 =?us-ascii?Q?M0PK9kkOyikW+4yUiQ0wgYuXWIvFw109LrfysDMD9mnlibe++3jGO0CfliI0?=
 =?us-ascii?Q?JmRXIqSkv7FRpdCUf1kUiEioqa73XImeX0tH9AtTbM0tkvAaVEgqTmgcBQTS?=
 =?us-ascii?Q?00KEfwDk/EWmpPW2GjJe6g0qWTYJf/NW5iZjmLA7Wn8K8XKplB7KKE9ISgAE?=
 =?us-ascii?Q?bzWYBtC+8seNMRxUE5By9LAwuw04w0KS2l5VPHYfFHugPEXAjK6VlOXv9dNy?=
 =?us-ascii?Q?FMJ7ntvl58UjrW8pMoMZXJGHP1CVnZMAycnoQlCzBPOYhUdqSGgcuPcpwpvL?=
 =?us-ascii?Q?dyu9BkHQlrRMTFJ2fh2Nip+omGD+FJayJvAwynt4ULlxLQi7420dMFtqZT3p?=
 =?us-ascii?Q?7w/Fvil7nYQEkMdAU/Mn8XR75wAvyCLUo3zycS5iIU4354Xo?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cdb4319d-0660-4899-5780-08df54851605
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:11:08.7964
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QwNZOlkR49urZDaGtgdt3Eg1U/sOFuf2IdMYRvCWjUIZALZaFrxLglJEfGdbg+tB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB999087

On Mon, Dec 07, 2026 at 05:24:17PM +0100, Ard Biesheuvel wrote:
> 
> 
> On Mon, 7 Dec 2026, at 15:31, Jason Gunthorpe wrote:
> > On Wed, Dec 02, 2026 at 11:41:38AM -0800, Jonathan Cameron wrote:
> >> > +static void efi_kaslr_copy_kernel(unsigned long image_addr,
> >> > +				  unsigned long *free_addr,
> >> > +				  unsigned long *free_size,
> >> > +				  const struct efi_image_info **image_info)
> >> > +{
> >> > +	unsigned long kernel_base	= efistub_kernel_base(*image_info);
> >> > +	unsigned long kernel_size	= efistub_kernel_size(*image_info);
> >> > +	unsigned long kernel_codesize	= efistub_kernel_codesize(*image_info);
> >> > +	unsigned long kernel_memsize	= efistub_kernel_memsize(*image_info);
> >> > +
> >> > +	memcpy((void *)image_addr, (void *)kernel_base, kernel_size);
> >> > +	*free_addr = image_addr;
> >> > +	*free_size = kernel_memsize;
> >> 
> >> This feels like it's in slightly the wrong place.  The allocation
> >> was what made these necessary to free not the copy.
> >
> > I put it here to avoid duplication, the copy is mandatory because of
> > the allocation, and image_addr/kernel_allocsize is always the size of
> > the allocation.
> >
> > Probably the function name is just misleading, I called it copy_kernel
> > but it is really 'finish full allocation'
> >
> >> Could we set those two just before calling this copy function?
> >> Means duplicating these two lines which isn't ideal.
> >
> > Yes, and yes.
> >
> > I'd rather leave it than duplicate
> >
> 
> For the next round, can we drop the logic that attempts to keep the Image
> in place and allocate adjacent memory, and just relocate it in that case?
> 
> We can always bring it back later, but it is creating a mess in this area
> that I would prefer to avoid if we can.

OK, most of this patch still is there but we'd drop
allocate_image_tail() and its call.

Jason
