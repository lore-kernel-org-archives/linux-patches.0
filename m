Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653895;
	b=FX77wyPnfYXdGKcP1ltGrIRenus5tW2kO856L9PSjFSdKhJEupiJnEeLx4iMPgNxOaWq
	 RbWD1UoMydH0PdEUYwr9W6Tkj/W/eQ6PzLi+F3FuAQjMZzDNdQssRwLNi+dv1Bjyfqzhe
	 mMSut3uCukZakbzSRkoYbMd78hryQEbPgRoscjHj5jYSJqh2i33Pr/wrYuRiJ/qJ9mwkt
	 mJYXc64CFfYieww92BGjGA+odk7WGHuiBtH1ex25kCFFEvEkfsoBmlXXzaruIlY02EiJC
	 oHFCsSk986yz1ajHPU+0l79jf89MM+4grlRL0QlmTBfLjQKpiEfcTSO9Xlrg3g7C+tA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653895;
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
	bh=aoAZgYhZGACTPxVRQ/cOAbqQdh/jbtT/nRVUlLe33Mg=;
	b=WiPy6wrJ/aJucicHJQ5fV/1RWl2N244DMuhOqNEN5LPPJ+tPlvBJH2m68W66KGfIFwr2
	 QOYBDYUcIWXuIS2Vnk/WHmR5aTXu5nU2azi/Ex+QrEWev2FwIcLrw+weL8R0jmka1DK9u
	 CTh6TZ9a6rXsky7/OZF5C9D8WZJhrBAMbetsTa5WimUlPsghIGssKn1sF78eeb/yrVLA2
	 cgbKut0AnCFmE9lCMjsN9R0Ftd/hi07hEpzhu2foFJPRxxMksqr5G0fFT3G6AQ/2sNQ2m
	 jaZShtkjSk4LbFjhdvYXDjHOtkuKTu+HVzifVgcUS9H8YAZAkiZxRPznxSGc724EaZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jdkldTER;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.67
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013067.outbound.protection.outlook.com [40.107.201.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A6E606A326;
	Mon,  7 Dec 2026 14:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A6E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jdkldTER
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iJXpTaGNEC9vFc5V9Y5sZ4yfDFc71NjWVpLZR+KlEtkqamWT8uWdh2cC6vejenPHFreIjwxSwe5T1MXPSMV17prq0VTJgaUAc0RFUx25QdABU9Pm5R6yzZ95FXTefipe+EmelW406eYWfSdopqU8vFVVR1gsYhIMoakM33kKNuFlSk9qeNgW817L/XVnu//8Klep0KmAlo5Wtmx3usyddoOZcdjLiCG69IxMYuukQl1uMsxCgql0b22QA9725jmU/tEfpn+7v0TTR0+KJ0knh9lEOym3OKwsYZLYHCrLoQTFddKlg7UDIhVDukY3uzlolggPEjlOtzbhMNlaLsJWQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aoAZgYhZGACTPxVRQ/cOAbqQdh/jbtT/nRVUlLe33Mg=;
 b=naJckR1WWKfFOTim9ZXJ/x1uWwZShEtBKVkRV8UWE1N35OzyUasHjq71KzbGYvcbY6mdF/yXJLin/A7S2YH8qMhjAgXaUm/UtZllCjryashmLR+HRAjN3rHGBxlSxxHz/3P44nv507bFNLKzUSZqROS/pudetUraj9HkyLrxW7FLk20wBPoZWRuaG2jCUMdHgC1bUsrIEXqELOWG/gmyDK1u6M9y9sCCteRRMWwa1xbuYN+s7mcXCg/l2aBPGbk7cRmt97TPqMrnPtcROCA2hbBn6p9ENAx3f5yEIa9IQtxYPetLcp5fsiNZ4diVbpLe3DsvW2Y+l8sLhi74kgi4ow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aoAZgYhZGACTPxVRQ/cOAbqQdh/jbtT/nRVUlLe33Mg=;
 b=jdkldTERDZ0Ln+pP109Q1WuPa0ovC2PF66Ca/PV3/C5E8kAnWmQ+zDJ5k7Il9m3fZtGRILYktd2okZMAVP5usDYhxKanfl3yJYzBpaXQ9wyRX6CakI2l1NSU82YfNojpPxRJ4mSO925qnADSHZihKgSi2aE+z/Tn9LhxtBQpevW4P31kZC9tZtWlZBog2hhlJZTGzyTjMmtVaHNahFq+9gsn48Qf5AIPIXC5FmVH/xSGfc1r/MCH8lS88x5AOcCYXfjiRyBK+aMx4mqYwDRmqRjObuPKtU69PgOBKA2mpJca6xHB8+1loME5dqc8YrQe3Mr5n3E3TFeEpuUHOSrdwg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by IA4PR12MB176581.namprd12.prod.outlook.com
 (2603:10b6:207:141::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:31:32 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:31:31 +0000
Date: Mon, 7 Dec 2026 10:31:30 -0400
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
Subject: Re: [PATCH v3 02/11] efi/libstub: Use free_addr/size as the arg to
 handle_kernel_image
Message-ID: <20261207143130.GA17448@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
 <2-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
 <20261202114138.000076af@oss.qualcomm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202114138.000076af@oss.qualcomm.com>
X-ClientProxiedBy: YT1PR01CA0086.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:2d::25) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|IA4PR12MB176581:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a4722fb-852a-40b2-4aed-08df546ec9ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|11063799006|4143699003|261009223027099003|261021135927099003|261021123027099003|261021121427099003|261021133027099003|261021130227099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261026130827099003|261022113327099003|261022115727099003|261026135527099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	fx6x8hKCsVf3qABgwnc3Pxiu1CjS+sKUN1Gr+T/0/YauIFJuupbhM66ul7+nlNYvanRci1y9/2Ba9X1sQ/ybzY2NRer5v+q9weWlefNiDT7E8NHKvUMT0W22hEYktCbY9BHd4MIbHHgzW0H9PDO/Kb2Jgd8IaTGLUt7wK7HV6qq/UaY8XY3L0FJrNsq2qXuoSk6LzGdibKrdaJBzn3UoxiaDdv8gk8HfIrLQ0uB03hir4HCBFCXFTCquAIWeeFiGASIG687kUMhNH6xC/Y4G1fPymntHn46WEQhyCqBOqjqVD6khpr9JucKBAZhhixt9SpAILVBoXbrHv5liYerWK7+i9SJKvfxK581dYTwhEj4YrXO9THD/199pI00TxpQ+buC0IJqGT7rT3l2D7DHof8c+0FeVqluHjx8ivCP1pazpdZYHBANih+80HoJbnqm9w44p/6kMms1bZrywoZ6c2+2r2Cxi9Byz6JjM+WgSPCUyrMXCKsEf/N0G78gPlrONdkgTly5z96EAzV9ouQ8vRgnsYwgZjJgiYSleSzq4xchClv+uG/d1DERvW5ZalZ4jdd1giXP065Ioq55dgjbiRE6rLj6CQ6Bk/GgDoU7Na3SfrJssubnCkaGycJogIJML+QjCzXYIRQQffvsrxb0c6Su+HcBvPxm8GJnWO2g69Yk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021135927099003)(261021123027099003)(261021121427099003)(261021133027099003)(261021130227099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261026130827099003)(261022113327099003)(261022115727099003)(261026135527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?MokxTsbGNnbHqX5jE7zwSYAx0/S7ozyaMjyNed0kGaylZ8XrsZlAgVVOo3un?=
 =?us-ascii?Q?S0IhSk4oubkzS/MZJBSu89JIgXq2fM8+n/KW9tEdPJwkvAZOtUuGwWwXeKE/?=
 =?us-ascii?Q?NRrcsM8GIf2RoLmeo763SYr+LB79ka4t6sh8kk7+b+pWucEXlWiCKBwjoZSO?=
 =?us-ascii?Q?ImxRAqnGJM81s4pMpk9t9tl9BKNuYLLAxG9m9hZkWpu5A3tpEogiE9xOFMgn?=
 =?us-ascii?Q?/gWqHM4I+B6Q+/dq1X9PCwoQtv8Zed0KrSd3usf6C8q0r8G7jGtZKOwlvE+J?=
 =?us-ascii?Q?Zfd9iIquIp9Zkc0awBL4+TIox4cu0j7k+guuF8LghgqxrAMwHp6vKtXAXe6R?=
 =?us-ascii?Q?bjyTE5tpl+HcJ65K+UDsyASzr0jkwNOrjLQlq9SWP/GCSgOVtMKjrJdTY13Q?=
 =?us-ascii?Q?Vu0srXUqku7x5t9j8TLnRglx5uo2cJclUgXBovv4df/QcC43moZv4Z2mKvRY?=
 =?us-ascii?Q?jiGIs2xz7+z9dV89Rh9GvVlAEYAw/stP7MG9AIOb7V0ZcyZ/Oss+yk864vUU?=
 =?us-ascii?Q?kCNjf3/5qQYldIVD0I8mv5pKD0d93FvREBeGBlOoI0S9n+UOPVacBcr1OEZD?=
 =?us-ascii?Q?ujobFMOrmP5hT19uYHmHG7C9N1C+hkIKS+zHXXbZx9AwmkeN9pGXzi4e1FNT?=
 =?us-ascii?Q?Dc28UywPTvPoVw69EI0a91GpOO0Bk/SL9wDNBqG502BdcQNS/eICL3jDSmtR?=
 =?us-ascii?Q?OuuvV5fjLgAeAb0iw4B0b3tTnbM23KHE1ulbQlGzLbeaXeTCX6jkICygREQe?=
 =?us-ascii?Q?HXfPSlf4ZYNzltDiubn+xZQKrOTqrck5Dk+boappLjhV5/yg+ErqTamqSO/S?=
 =?us-ascii?Q?jqYiq5m3dDcelFE6WnlMkQd6/IKjlDBakke2TZ19C3BX6IPqrwbJZVgcMwTH?=
 =?us-ascii?Q?pfXHnZIvBJvD2YKgC56P33tFuOYV4iB00R8MZxYUMpuTQf28XLqTHf3Vm1G2?=
 =?us-ascii?Q?kBqQRJ2oSzPWumXx9iEkw/APGTECxHjTAskUk6cHwSUKy5ei1ecE/HzS16qr?=
 =?us-ascii?Q?VVDGCX15xSbXCGjOnGmwTe2JXt/KPxNe6tkMxjraNjZIvXq8fN+4PRLTnEFb?=
 =?us-ascii?Q?up349v1fhvM604QAeRJZpauBRhkEcCQ1MFpnSR/RW58JhH+itIhKfJlbjPOD?=
 =?us-ascii?Q?UR2JF5Fl2LJjevMOW87L3UEJX+avtIZ7ZgAa6tDow4J3YUL6LzUHQiSdBQa6?=
 =?us-ascii?Q?VsSz6tCLsZufyXSqMKWatAMm61swXHSNQ6M3LDl9qyRukn+ccnLpBz6HibIO?=
 =?us-ascii?Q?JnO7qYCpxWT2OyulMWnAjz9SyUnknLdS2VTJ6jIKliy2ugm7H+FYatn4lKLu?=
 =?us-ascii?Q?w3ijefLHSGASCVN35eyKnhuc77R/g/5x97Q6qdRC6IpHLN5ZrG1WbiSSFieQ?=
 =?us-ascii?Q?EgMvqil2UAJN4qV5Jh+Acx5Om73Pk2MloJ6fG+6i0dGvkwNP646DKkDPUYmP?=
 =?us-ascii?Q?15o6EcPw3mREW6NWugn3vHnLVsH/n/jkNe1XMPLWvYfmlYYAp2sZNJTrmpIP?=
 =?us-ascii?Q?lGtU34E/WXZVOdtEQKf+1OsGN+EcWAs/Tmt98jsfMET523yv2wpRvP1ZQMSR?=
 =?us-ascii?Q?ZB7H3O/RIjfXzhoYcH/ZHmrgQ7kwCVHlIoTkUe2Z3ufTmpI62G9zJint2xCn?=
 =?us-ascii?Q?G5RD9m4EjYKMcc/0yvq8vtludImapngAtLqMx+gk76sofbVH1HIvzZhtfU+h?=
 =?us-ascii?Q?6+aWxLi3u25A2K4YgtGmk7f8tz1XVA27OT3Ubi1ZCUu10lIC?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a4722fb-852a-40b2-4aed-08df546ec9ae
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:31:31.8106
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H/3wGJK6dlkxOyagWCzLj84Bopm1laYiMGix4Iuj0yIRwTMcS4RIna+juwTYPFNB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB176581

On Wed, Dec 02, 2026 at 11:41:38AM -0800, Jonathan Cameron wrote:
> > +static void efi_kaslr_copy_kernel(unsigned long image_addr,
> > +				  unsigned long *free_addr,
> > +				  unsigned long *free_size,
> > +				  const struct efi_image_info **image_info)
> > +{
> > +	unsigned long kernel_base	= efistub_kernel_base(*image_info);
> > +	unsigned long kernel_size	= efistub_kernel_size(*image_info);
> > +	unsigned long kernel_codesize	= efistub_kernel_codesize(*image_info);
> > +	unsigned long kernel_memsize	= efistub_kernel_memsize(*image_info);
> > +
> > +	memcpy((void *)image_addr, (void *)kernel_base, kernel_size);
> > +	*free_addr = image_addr;
> > +	*free_size = kernel_memsize;
> 
> This feels like it's in slightly the wrong place.  The allocation
> was what made these necessary to free not the copy.

I put it here to avoid duplication, the copy is mandatory because of
the allocation, and image_addr/kernel_allocsize is always the size of
the allocation.

Probably the function name is just misleading, I called it copy_kernel
but it is really 'finish full allocation'

> Could we set those two just before calling this copy function?
> Means duplicating these two lines which isn't ideal.

Yes, and yes.

I'd rather leave it than duplicate

Jason
