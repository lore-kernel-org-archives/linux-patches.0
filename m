Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796665307;
	b=LpZjn93PA6UJwqlPBqBgyJawIdo193OzmVt7iahdPMjCp53i7dLkIEjq5m9ZOPUYwFQX
	 sC5VS0p6lYacyyebRDyj20u1hpxjf7NoOEExdRyA1hM0hOG3Y+oUk3h3Tg6MfwlLAQs/j
	 waV6452mUD1gzN9LQBOaBdpJnLBwC8sI6rEUA6Ja/TdN7L665tN++W8BaCD2e0jqV89Sa
	 jynzzbOy0xFQVh/GTnI/rXYEllwrXDAEy02nLRRdl8fbl8//x5FLsOtYx1aBRoHA+cewW
	 Yyl05nQI4pTxzqxZSiCHpP2121T+rG7RR/+FJ8brJwDBzKEkwBLdsePhcQcSntZM4oA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665307;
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
	bh=u1kegi1E4n0Xa1orw69tVSi/tMTgdB1WzkDyb3dUFEI=;
	b=Ov4AnJEYap514cNL9F40uD4ZGzzaFkSEAXnidCPbnnRCNZfemT5nJR2LtR068LfgBI/d
	 ilpMG0mtBdqvqP99aZVUl/CO0O5GNpyALY6t+k7xMhPuDZ727NokRqu/TgwkXUQmA2FwW
	 7TRTYgb7PnNH1U4Gvx9TLJIkRL4YzN7q/cdlFLDu/3axotN0kPbljDp2Q9gnXsdtaw+UE
	 xw00uOkEluFa3dFr0sB8A2t5H108FAPJWHuy+6NRZiWrgSTC0kF52WopiKPWiS+ezNO87
	 9wYSpDfoRap4zF3GN016Bx7/OxbVSe2TuyIuJlDbw5qh65zFor2tLTx3ImMl/WERXPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EHu6HzhU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.66
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011066.outbound.protection.outlook.com [52.101.57.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14AB606A32D;
	Mon,  7 Dec 2026 17:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C14AB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EHu6HzhU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g2VwovIAWxwduerwv11nxNBSnANbipW9AS+bTSLBss9XaedHLwEBPC5ZyIOWluvQ2mstH5CTm0L0lMyHt1rV7lWUuoBw97mYRmfrIIDz49kwnT03uc2DiFt7wDHJVGNhDvoID1nVvaldivJammXVPzjsqrxgw4QZEiIziBdYkVKW9RhE1GceYjGbGsIi62J7zck805aASJxW7u8HecBWPtfuiKyHdsMIU6Lka20D/zMqt4aVBVjO9k5VqZdd1WHmMBGh2H4trm6KoBm1HVpXvPLgap5zmrySuwrhAdphxciga2yY+2UL+LQd4+CjteptlQLYEU4G8s+ao14Jr1+6dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u1kegi1E4n0Xa1orw69tVSi/tMTgdB1WzkDyb3dUFEI=;
 b=sczl2EhhoPzvR6yCn41ytKXXJEoeHBI4M17MNP4zr0btIsyr5K0saaueZDf3RjnIJOBIdBuS3HHs9WiSBrT39b3u13PgPZ4dFXlC20HG8rYbSO9QOn/vW4QjiB3ZFBTqEhuVeyphYR/nwyqv6zf/IW9WiVnFG7XqaHFeOVnQdxPs76PZSPlghfWNfDtKbTIQ9MMUFUVsd7DWYk9mHh/7XdWAxugZiE9XL97q4njqERmc0VyuBTWmSSZn02ka68C+T8hRS05nj5wvYDLkxeuA6ykg5H9gfUGWUqpea4AtZZYkOEKf89qUI79/KJGa/p7+3luYP+YtO9y8fQDutJleaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u1kegi1E4n0Xa1orw69tVSi/tMTgdB1WzkDyb3dUFEI=;
 b=EHu6HzhUCdSPE06Z5ffWC87nEOslBeIz0Kw9vF0e1Rv9OmVRWV4GQ/CptsCP8XOp3y6IJRS4+Owck1cPsPbTlDAA5tGvrKPY1xnP6gVzQ1uKba1gYS2GfAkiKYj8eYeHvuRwKI3ketUDII8IfZtLXkVlchsmbjGA2Z1d21kHovEJA2vwBWfb4Qg1hD9XqTtY8/hucODF9v1zyqZ/hAs6Tuaz4vrXa6wuD+2BrWreUlgzlK3LHjx+3y7XyjOfnEvdB1qq4eS+nFe0mzS+SC2RQ5BDvjFu0jIxCJ2kcIZm5cvLov3xAlZZnzkVQqd8bxye2ZtfnvkEjohy8SZ9aRefcg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by MW4PR12MB6876.namprd12.prod.outlook.com
 (2603:10b6:303:208::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:41:41 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:41:41 +0000
Date: Mon, 7 Dec 2026 13:41:40 -0400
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
Message-ID: <20261207174140.GD4186851@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
 <2-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
 <20261202114138.000076af@oss.qualcomm.com>
 <20261207143130.GA17448@nvidia.com>
 <063dcdd0-8fec-49e6-b466-4b62532fca37@app.fastmail.com>
 <20261207171106.GC4186851@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207171106.GC4186851@nvidia.com>
X-ClientProxiedBy: BL6PEPF0006F23D.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc02::71a) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|MW4PR12MB6876:EE_
X-MS-Office365-Filtering-Correlation-Id: c4b0bd0e-296d-4cc5-45d3-08df54895a87
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|1800799024|23010399003|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261022115727099003|261021123027099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	1sOZQ1xGcceBj0tXApxschkn4X3cQ8CKZVeiHPcmY1+MgXQdMKWpzhHoka9sGwFOVyN4956IAXtZbCxmZeDaQ32ThXUYjQuaN7HTBKFn5ta4BL44mSuUtqZ1mm3MkeRoOzp7sjs9ZQn3wfxo9k6lE3m7qIvkS6nGPZJRyI1PpNBHj0m4ZnAuGtNZfmeSIgViPd4UMwfNEvcNRzKPOAnBInJ7Qry2cf3oZfORABa20XABDeSb2IjRhRuLtCxnBxX8D+2mHI3e4c/qiCl9paJWiDb3IedOx+OiYAYS/YWtF+n4i0l8M1wcmzx+KD56MC6EM9+dYGGQEbdnkoKeJRDZQbrg+3aHP8eMpk8j0aS55tT2Izr2f9cvLUhUwyYlq+9MGnFZxPBkj+4bXYU+d9utWR5kATqQ0plo6wN3UivE4CYNPOXx35jN+uy9+wrvRb9OevusCHHZmqTomT1ZVbqfPaZVqxciOHxUm4wIccXruUUTGbLOyYQbRrtdCRFY39syPk6oYZYQ5xDowC7TgZOg+m7EqEXJJyRGdIWuEzCXqkgHPNitsUR1Adu8y64po0lxHH/v+UT4mBz3F5PDd9pT4meki6XtrPux1MuUwwQIWhGs5si0zxtrWSoW2Am+oHCq3MFJU00Y9oP3BEtMH3Tk6+Kv8VSOp5HpMmOSzLxxZuw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261022115727099003)(261021123027099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wdCGr406aV1a3vimMu5jDBNFL11sWLcmMvXM+TcEjDKsiF8Rr0TzZE2VSSrj?=
 =?us-ascii?Q?iUrufe8sl6/HMPbEEbgDnmlevZBel6X8abJuj697adrwxFm98EQP+NHIk749?=
 =?us-ascii?Q?YKD/qGClaYHEfT3gF0lUJ/9kMLt0P9G0hteUcFkVMJ/d8rVcAv8FYHzcu9yK?=
 =?us-ascii?Q?DATUh/hdkQM90Y+Cnjr27f8C4bixxfXpl4STH3LBzVYKXNNa/Ndhcry2Kq8Q?=
 =?us-ascii?Q?D6mPsQWNoDqPLTh8TIaUsw7utQsYYlOvGE6Z6cdZ2Rng2TprjwBSBJhaWXHT?=
 =?us-ascii?Q?ySdN2lp60jFruc0p2smNrOz1c6imZodIDgaDZqE5tP5xP8opbE4mVZLf5QUt?=
 =?us-ascii?Q?wPa3Ccs1ryPLmUPFsfcTx+Q2SZNytANQt4LARDsOYMsIDctj7nIg0KE+IYTm?=
 =?us-ascii?Q?4Gdfi9tgDnP5WCgQBQHwdnNtoo9pNS4iZCk36o+E17/K8+BeKumZr3cMdpxp?=
 =?us-ascii?Q?ioZZG3Z21C7G6B8DCcJyWzwnAvL03DgSOubCKhJJbhlN32KDyK/AZR1+03gl?=
 =?us-ascii?Q?aDmVuEDN8WUxaXoRxaS8M+nNcUPAJgiYihXczKeYtQNdJiz9iCqUQ7c6tYdy?=
 =?us-ascii?Q?Tb4IlFWA4fVVqH26F4he3KxVP6Lne3aksDw/HglRzMbUG6cU1MsTOIKaiWyu?=
 =?us-ascii?Q?iT7OkCJHHi6EpNMQAk1iBn5/L0dDXdN17tsyKim4BYA6qIIcS8UbyDs67BI3?=
 =?us-ascii?Q?ygIB6rQ/fmm3ST1moJ0q+viXSbOj53oz7Zt7PuZAc0/u1638/syWFIXbOcmS?=
 =?us-ascii?Q?vfUnjgHCwwKpgodVTv4BojAyop/Pt90XGxLUVuMt8VdV7chhrE130AQEPgp/?=
 =?us-ascii?Q?YQpcZNYn0X3fAm6yy3YN7w6/9uwXa6E63BeuTLExA/00RTJeXqonvlrw2tD4?=
 =?us-ascii?Q?sxGbDRsECmMi1vJT4P2l6m3O40lv8oDLrBuMmNl4FuRv5168mKMXdRazf41t?=
 =?us-ascii?Q?Lw8FSHNZVReIEFzZ0if8ZE1GsNWtsK5X5BQNHHyAlzdL1SAwyzlXYSuNijH7?=
 =?us-ascii?Q?yZhAEgmigpv3latd0Vuykab24i7pjjIYbdfOqOW9tALWGGTXfOLO/+ElakrK?=
 =?us-ascii?Q?qQ/enFC3iYxJCQEVr3ifqXirLx73BkgInobn6olQjzh8t2jg+hlULJPvQWQi?=
 =?us-ascii?Q?OxqweM1Y7AkL/kSAEdVWdS7Xe8z7+SavuEcQe0zpvtvfvQZOsbxGG7MYqNEY?=
 =?us-ascii?Q?Xat1bOm0DYYjwY6JFJaAsYDkRTJx8iDiXaCECbl3ii3mADsAZzrh5R75kiwL?=
 =?us-ascii?Q?XIpl6qfkmk9A5OlOhLuZSfvWGUmmWYTOE6inatProL/qWofXnLDPH49ADUYx?=
 =?us-ascii?Q?nkBEpTUgf92FBa+AMsJ3/4Rywf5tsAHSC8Bd7Mej5hEw2bP7bLxgGmsm3M4B?=
 =?us-ascii?Q?P9vorqDTD1pzM1SNO1OqXNV/NHugcIsgRkjIAhopxWTNZo+bNh78kuk0KYuk?=
 =?us-ascii?Q?NuyAZ2LNsMTbZviyMnJ8GDPAh5y3/pbOG5y3iK3eVh7hO09HJAXP+SQDnjEx?=
 =?us-ascii?Q?wmY7+TBva/ehp+cz1zEsYKPH3GZl9P6Z57zS8u7acw6IGOjc3+iH0F1jVb+Z?=
 =?us-ascii?Q?i/VTR2Nrgg/9qVsjKm7+YyEDX/KfuCQzJh4cHq3UdSIhRrGTo+kyhGjsGIv/?=
 =?us-ascii?Q?bRqUpCQmuCx1pcpCVEGN0jW3bhH3Oxus6nJuL0MKKbj5C4NGDYmvjU1QUMGG?=
 =?us-ascii?Q?EUY2xH2BSFp+vS7rX0AG65cFgM9Tix8M8KeYmOEHa3HMHQdD?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4b0bd0e-296d-4cc5-45d3-08df54895a87
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:41:41.6836
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B/ULTm5ue84w6zMJunJz868/2lmBb4VdIvScx5cqvcu5C1bEIUmrNMCpu9NarGDI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6876

On Mon, Dec 07, 2026 at 01:11:06PM -0400, Jason Gunthorpe wrote:
> > For the next round, can we drop the logic that attempts to keep the Image
> > in place and allocate adjacent memory, and just relocate it in that case?
> > 
> > We can always bring it back later, but it is creating a mess in this area
> > that I would prefer to avoid if we can.
> 
> OK, most of this patch still is there but we'd drop
> allocate_image_tail() and its call.

I assumed you ment to drop the patch before "efi/libstub: Use
free_addr/size as the arg to handle_kernel_image", and I spent a
little extra effort to make this a slim as possible.

 1 file changed, 11 insertions(+), 6 deletions(-)

After removing allocate_image_tail()

Jason
