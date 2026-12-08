Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796745056;
	b=X7Su9bFroLowOQZSk206mev78vILDtJWof9dq0JL22RqJWfbms/q5ZVbAoChWGdysq/X
	 j256kSB3aAv3T5BZ/HHlRVAZyDvY+dS6ckDMJcOfiao33FqtyflrVsSRv6Y315oTI3Mq8
	 Ni6CZyivQdWOhQb30vy2abxsOko9qSoiXuTIxWojv5WgrPU/No+1I//79JSrifgZZO2ch
	 /Lyoa72TCO7JfKufWuFNbooSDazsEpDg0bfPltsO0JiyrXy9zj2panJd5AXOzumMdenGz
	 4ThgkX05xHhFgubC0OpknIyQzLsu81QRP4EO1jzyjA0un1IjCBBYvtXagXE9g4Cgl5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745056;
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
	bh=cNmfON7O5rbN/SgMSdv/l0GQFydLYwD92J/J8xUb7rw=;
	b=1VFD8EEADRVbsCoBj9H9PRWLFipzkD6PzhU4b7Bi0806ONdq6kBZ2Av6dcEPr+6eRFny
	 w4qRHkIHZff/YCkpYa+yO7irVJhJEBMLRuWtAqrONEDSmNsduNKIpN1AWt+x67awhmpc7
	 92BB7/B7E1cbIH/3IdyA7FywpiU+LgaoifsK5MMVn+viv3b93jqgaZphNgeIquYmHUx1Q
	 A7IHnLEpcbG1N10RLgp+rAn0GOCGblx25k/1POZVrTbutdfHURtMbqhh0n1BJaZzRbmYm
	 i0Qtb1/wjgieJxIdYyAvknhf6crk6fsrIPIyRyDeN1+AbBQo03kRk6RmI4YIIWaLA3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hHq4waVs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.48
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012048.outbound.protection.outlook.com [52.101.48.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A897606A333;
	Tue,  8 Dec 2026 15:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A897606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hHq4waVs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FZzLj4cOhWQZxPHOQoDeNADi5lsboj8CkwcL0ILpMYtThjsDoMt2oNNnNvJZW0higznrWFrlXwrRFt7IODoFc/hEpXUkIzjh5dkLLm80oJTx+OWc59jCfMd8q0ezxBgaO93aZ11bcVnHDN7TbAmt8sV6LJ0o2OIkNUByzVo0nr6kOPyMVp+0J7i/Ugp89Lw1yOLugR61Uxm2bAhw6TvCattGJ88yFPuovYQzLHx9+uMzbxQeVb3hUvFVqbNMpZCZ3OHhdcLl2ClSwN0Mk7w5zHcLR/MM8/sCQQqbktkHYYnDF1Sf1M0B8FHKasUsuo9yBlR6TaQyh5PxTy4Z9/alcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cNmfON7O5rbN/SgMSdv/l0GQFydLYwD92J/J8xUb7rw=;
 b=GNI8Ugt2A/wqtLSHEj1CzecvQ/0JAoXIsxf0k07OIu5WpMZJOgkD039tUEXvmZkMvYvwl1MzbRTbzIipZ2EcvadzI10zS0gu98xTmaCoeeQ5hg/71uZIrNVgdfb8XSoEDMgmR0wW3yuiNwN8KT16zl6X8W6/ApHekVUPda890hhpmUSihhipU9NE6zsfw/YEi/MrzBNYRqyxkPMuV2w8H9/rigPT0JPldn/vjDV8H/X5AJU2ueYhZlN7utYEQ6S9tUeAEyLtJmpzt3Rg+l+SsX9FooXRAkP8Q1evY2zYAQWjpgxt4YS+ygLv2UjUeWFu93/BLhGUAXeA/qyUJbdEHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cNmfON7O5rbN/SgMSdv/l0GQFydLYwD92J/J8xUb7rw=;
 b=hHq4waVsZ2LhAruccEvA8sFcT2/qX9C7zNQRu4Y1Z1QiWT0NnuMkHIkcXnc14BwKiqa4+KbMfOHBMfg+REGj4O0EHGbjXt93CHczXxQqypXIkHgk7IirVfqaae8phjxplTMHewQD+25QZ1sHvExNssUIS0pq3l6HYxD8U5OpaUBOyMOY8W+zh04/aI94doLZpskoK0Rici5hCiRS/t6OWP5fG3s5CBXhFk2dz9y8GwtglbkmGZ2WVBcrJ5+aGf9HSEd5LXl09o5KdtmilmhocSFyynkXy87HUhZUOT+WiL+7Kn+vkWea9ufaXzKaMQpnQjvokbN7kQBlUFIsN3I/mA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by MN0PR12MB6317.namprd12.prod.outlook.com
 (2603:10b6:208:3c2::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Tue, 8 Dec
 2026 15:50:31 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:50:30 +0000
Date: Tue, 8 Dec 2026 11:50:29 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Borislav Petkov <bp@alien8.de>
Cc: Tom Lendacky <thomas.lendacky@amd.com>,
	Michael Roth <michael.roth@amd.com>,
	Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Kiryl Shutsemau <kas@kernel.org>,
	kvm@vger.kernel.org, linux-coco@lists.linux.dev,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	Lukas Wunner <lukas@wunner.de>, Ingo Molnar <mingo@redhat.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
	Jiri Pirko <jiri@resnulli.us>, patches@lists.linux.dev,
	Yeoreum Yun <yeoreum.yun@arm.com>
Subject: Re: [PATCH tsm 4/4] attestation: Move AMD SEV Guest tsm_report driver
Message-ID: <20261208155029.GA945960@nvidia.com>
References: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <20261201030553.GIaw45kbbzhKzVJ1gr@fat_crate.local>
 <20261201130704.GE114472@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201130704.GE114472@nvidia.com>
X-ClientProxiedBy: YT4PR01CA0084.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:ff::9) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|MN0PR12MB6317:EE_
X-MS-Office365-Filtering-Correlation-Id: 1283dcbf-e5c3-41ec-5c6d-08df5542fcb0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|366016|11063799006|4143699003|22082099003|18002099003|261026121527099003|56012099006|10067099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	7XDKKQIQ5SqSaTeyxf5+K+SXTuwAJU5wLkvvXUeCQY+c/o2HoRUbEGNIsBox6D9czuyk2xp9Z4aZOCvOFTG0ORSQfBwwYZ6wtIEGE8vHlzhtL8wIO+Kn2b2n6c9tKuRspJEMpaGP8lzqRk1UzvA73KZeKYKh9ii5JyK71pfbFEQ3cycW+f6ueQk3Na7uBLlG51yFvc6dYD8+swDVNnQc8x0GLCCAIvHh0hZKs1vqG4yHJHScnxPHjESfdTBsA5HW6scp+QC4LNu/5Faz2QZQDbK13vDKxkycj7Hl+H7Ml2v6qxGH/yN/2u8hVFaw4NYo75upnuNwEocxzy2os1yrjADqg5MnX6JiCDZuuFSm9q1lIluTCTYBzAyPSwB8rAf/TOavtPnEKY7TL1Q4ACTykjJdVn7qNxzDlij9uTZUcsImWh7h7VQryLcAz+y5ayM7B4FnweGwlN46NJKkHAnbPSP2CJ+S7iAdq1o9l6WOj/3lIeCG5mgtRV+rgrKUfnsUqlM0cuAI2367svtM5o8qhYKmBZXQUrY1sP4kLdciPqbijjOxXKnZnzjJPvvqDBcWwx46TQmb/PDKGwiNqME1qx9f4vC2ZfcWCY1ukPaXBt0IOZPqxa6edrGMFz28NvYp6POosBheiPvC/3ebbaiCU3w4w2jNyEBoPsAII3IM3aI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(11063799006)(4143699003)(22082099003)(18002099003)(261026121527099003)(56012099006)(10067099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oNeqGKD7YypAxh41tyQpCKqCg0hq/+UBhzafge4sAwz5lYm0rzTiUQrVKh6n?=
 =?us-ascii?Q?oS7JuFu0s+kqBd6XvED/gkCVnlk7qo+EzDk2iteqBQZPU+ULTksDVHJCn3Ty?=
 =?us-ascii?Q?/n69UnYpgQFkxLGhiwDvXoAJUWkfQ6xBuBD0/BffxWIELTBbqtpccJopDBWn?=
 =?us-ascii?Q?ftqQS46B2IMZX+dh3G7AMiAaNDPJeGK2QF5BM9vAlyIUc4etT4z4P3IY9BaB?=
 =?us-ascii?Q?AglTxR27Nr5Zfl1pWaPXrCxphGAhueh5EtEu7K89L+sJlcwwUUvbKZR4KRyc?=
 =?us-ascii?Q?t68Usc9ORNkP2yPT77c2ikEwbPWxFD3s9HUzk9lyBf7BDYxsiefTH/pJsFxt?=
 =?us-ascii?Q?OOPKMILMi+7enqs0ZMQNmPLaIUuG3wHblDmr2Mmin540dk59zHbYVweccHNZ?=
 =?us-ascii?Q?tJ2iq+xZoF8EmaBBl+nw9X5wq/u54O2tIw9DRWW83sGFWnDmYoDdT6GjJonm?=
 =?us-ascii?Q?MW5BAhNcx0bxsuTzYiMZeiqgSjnQlSdPX17qZntaMZ8ek4JZIJAPG9WPQtfU?=
 =?us-ascii?Q?3SHekddcmoxO9OocELZaNp0dQDajnIh5GhS39Jy/EySc6UbUAQ10Y/6WOrgp?=
 =?us-ascii?Q?vP0VMWpERyn3yUiB5FfMoS8nSUelG3ljkCPw77voR6+6mN7oKt3GA4B24Kpi?=
 =?us-ascii?Q?sP7As5zAOeyKJv1Zzo2TFGqZ+BPmHnWZNmNdsoUyxJIYJswweZ5KQKLukYzw?=
 =?us-ascii?Q?tzOK9pPUAQC4PsvxSxrt40njAQT03kANfVkgtrutaymYjGVIzkT7efZcrow5?=
 =?us-ascii?Q?czwlbvb285zmwrbIUdqtzi2NWwWzSBWsHzdOt7abJ98XdnYKE55hqayAsW2Y?=
 =?us-ascii?Q?FtiFHR7qKJ036Lmre8ZnJgNZvS1uGUBvJrh0Qdjo7XqoiBY5Oqs75BgeDRnr?=
 =?us-ascii?Q?xHjmCTv9jC9hynZmqiztECgpsRirz5Fxaa6fQquPuxbn/H4VcznxkuuJ0w5K?=
 =?us-ascii?Q?VnvmlZFOYAqTMD+RKHaRcycPbYTFZ5sBkcC4sWXysla4hDlKaYujQrbpifXl?=
 =?us-ascii?Q?Ac8bfmPD54tjDtWCMgauqw2P5NIw7o8PXEvF5Fqk02Q7eJwoqYkEp8eEUs59?=
 =?us-ascii?Q?t08MNofTkzfe245XFG+1u6uBpiILyofGXe6PjFmdngdRn9ktiKYL9AKvUVNf?=
 =?us-ascii?Q?CuuAPHHvWHBJAvJGGiy6FzzfBe932L54H9t3kG2d70XAfZEmbY/r300kPAOH?=
 =?us-ascii?Q?yxk8Y/pS/yAYrcmMfRc/zX5Veatnh5lQMFEter2UeEe1slEwOnwbOTDTTcvc?=
 =?us-ascii?Q?+zEP0w8BeVMAX+6b0+scI2qvCPDwa4I+cs40ecHYc9jd7AC3sLFlvDbUja2C?=
 =?us-ascii?Q?ROBdG/T5pFRVzpSHZD/n0rngKVn9iBk9IyyLpwwP7PgEZxp2sGQzhRxVJK0x?=
 =?us-ascii?Q?Pihxm28moyYF7neasx6A2zb0zFwR7Y14ilmVAaEnc7dfpHHqDkYnVq+YpKLV?=
 =?us-ascii?Q?WzDEijwvbQxLoHN/5CKSE/s11mA+72Hnk7nkvWwz1j8pcizzuWyRYwVwFqDJ?=
 =?us-ascii?Q?XfXhHJTk3Upa+JJuN9oIO+2ISWCSKO1TD+LmGV678UX008QVAZl9SvUU9P6E?=
 =?us-ascii?Q?c9rCM39cXo6jodiYp8/buDy0eVFg6JRma5PYIbqCrsEHvL7vmA+YwcbXdqwt?=
 =?us-ascii?Q?bJ9+wNXd5RIMUw/njxlkze1+FZx7MmDAbedtRljaD3isWJwdoszezyJt1b9a?=
 =?us-ascii?Q?xozadNwXHdgflOGdRSjdLn4mh5ZULieOx8iX55YV9uAX99lr?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1283dcbf-e5c3-41ec-5c6d-08df5542fcb0
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:50:30.7512
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H4qQvkuh4Q1s/xZJQlh9oQ8pw/vGgOTmj6hbUaYokyDiXbIarxaNzy5BTkr226fC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6317

On Tue, Dec 01, 2026 at 09:07:04AM -0400, Jason Gunthorpe wrote:
> On Mon, Nov 30, 2026 at 07:05:53PM -0800, Borislav Petkov wrote:
> > On Mon, Nov 30, 2026 at 08:52:24PM -0400, Jason Gunthorpe wrote:
> > > sev-guest.c is the driver for the Root of Trust inside the PSP accessed
> > > by confidential VMs.
> > 
> > "The driver provides userspace interface to communicate with the PSP to
> > request the attestation report and more."
> > 
> > So "and more" is no more?
> 
> What do you mean? The weird misc device is still there, but other than
> the symmetric key derivation it is already all absorbed into
> tsm_report and should be obsoleted.
> 
> Is there some other "and more" I missed?

Are we good on this now, I'd like to pick up this series.

I think there is a good sketch here on how to do the pTPM items Tom is
working on

Jason
