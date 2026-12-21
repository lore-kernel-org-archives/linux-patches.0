Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797872734;
	b=x03mHgPPU0RFY5/QZ33FVY+cwiCKIax6VFqsCYUNov2y8srQp9msxWYj131tI2Ubc3uJ
	 Ja0BDZUUK1Dd2Ix4JlMgfc2jGAb5erGTvlPJ4W/7Eo4z6JgWlnMFu5fYLdXUa8zGwgqNF
	 3jtYY/uAUXeMKW728tN5Hd/nIes6ofd3TtdbUP+t/OvMhuJ98i/7R0z1TBOtjZ8HOnSxC
	 SqVWO9v2Mmmc2b2H+e27ecaTPwtaci+DS5CSrnNobgb7i4tq2m+QwnhB2zfNEBpuYdzSO
	 2w6q1EjwQ7Ug/SXOe1udJlcSJrSSHoGPY1iKIur2VlJZOgCVDfc2mWGTISprBYTLx+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872734;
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
	bh=6N+ztGRBziepjuXTFBx53T2dokFPETRVUxqP+oFLlXQ=;
	b=m7QFqn7zzFwkceaiBeK6NV4X7tkXE78ETx9ty4wOggZTz0VCDxBwSwdAM5g/576/DBgC
	 UjAx0RNDAZIETpI4sG5HzgllaHtQMLHpEgdlXJhl2ABrhUgzxVB0femfB7Fa1KVNbJpvz
	 rvTKW+uEze5dMeeMnrv3FgBGF9AgT1o4iKLHjZmDHw2oR7Y2upAUpWLzfUjSnIaP04Q60
	 2gVpk+4KYPKoDYgWUFxBj/vqmRww2Jobm9KyQtkjF5RmizzxAvcd2vAuJxdXXKiTUcrBk
	 NrKrBLaYYTGiKLAKx7iFlO4kr7WPm6L6fXGTJcusZJLVim6i6t2ii0rxFXK4qd6JOcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GVw6nIWL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.17
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011017.outbound.protection.outlook.com [52.101.62.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDA3606A31A;
	Mon, 21 Dec 2026 17:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFDA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GVw6nIWL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eGCmbUFDavw2PqkP5FaP5fayQqG5AqW4yJtHWZrG3lThWRKCKIZTwfMF/QmY7vtqpTN1fY6BwW5QMtwNlAuW9OBovosFDhE60/tAV1NCplKoNRSsFADkJFXoSjbUIX6o8fXhmLxozdkG4tL/gOVJtpWgZhKUcPUZCExo4gxBPLLH669qTnylJXe1IU8DpkkJMm+TcK4kjXDIbSZ5dfqPnrCsI/Gx2DSuOE0mU3QkFkgKmb4uJvqKvoVWZFjF01Wy9ptJ1s9O/H2WWUbcyqLhJ3nteoTME2rk7CQBlEnh0UnH0ncxNcdAydApzKGbgrSstx5fTFCP3JDSCNKJ5Tg1Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6N+ztGRBziepjuXTFBx53T2dokFPETRVUxqP+oFLlXQ=;
 b=NIU9C600K9hf6slDkgwhMnjtssZcO7Vyyw1MEnIqH0c1KuzSQwfPks6Z0Xh1GuuSrNdL//9WwzWrWBdXibJT1F+QWyZ7CkQt3AOnWpfYn5qRgbQ4/hEceNfZAVO1WXtt/8gAgtiQnVZn8lpPbVCyK5Ff62ieFkDEuOEuAbVGF4CYwQuYiPbHwrNj23WrHaFnNQlNNa26o4eZOT2V1CRdUgZn0eu1IXYQxFtb/6hWVDgBYimNfdf9xqXOAV3cRb35bh0a69vMzgBp1HXEVMoQXg61FHDUAKHVP6wuKEXNVKkvNGVzLGe+aG9jVnG1R62PRwMaU85Ai6PuZ9YLsfXvgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6N+ztGRBziepjuXTFBx53T2dokFPETRVUxqP+oFLlXQ=;
 b=GVw6nIWLQZOwswfL2MWloAWtQqes6iFQHPU0zlC5zRo2yoc6McTUG1UVZIJtmL0U1iRD8sPlGGgRL9YNxwFawPoMYC2OEJHFMLFLHtcLmdpAl2aDe0ZzOlxacruRXO3Z5uGae/nwTfEYoSurXpAGP8pl8rAZUfxu0+lu204wPQtQkpQqoLw1gr0bwJuW4LYGxctURMB6vaPt668pGA/8PbC4q+Nk/EsNK5RaEPYWgpKm0mbaHmbT+tGJFqdL3c0cRJLjyHEYLC71CI7oRgFNLFZ6Zu+N+4VkBmlf3BFpYyFJmm34B5ZrUAUTduo1gUwkjpP++NF1gTFS7zs2pJnfJQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CHAPR12MB999250.namprd12.prod.outlook.com
 (2603:10b6:610:300::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 17:05:24 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 17:05:24 +0000
Date: Mon, 21 Dec 2026 13:05:22 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Kohei Enju <enju.kohei@fujitsu.com>
Cc: Alexey Kardashevskiy <aik@amd.com>, catalin.marinas@arm.com,
	will@kernel.org, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Kiryl Shutsemau <kas@kernel.org>, linux-coco@lists.linux.dev,
	Jiri Pirko <jiri@nvidia.com>, patches@lists.linux.dev,
	Yeoreum Yun <yeoreum.yun@arm.com>
Subject: Re: [PATCH tsm v2 0/4] Start building drivers/attestation
Message-ID: <20261221170522.GF130723@nvidia.com>
References: <2-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
 <ayh5eXr_4xWPBQxc@FCCLS0092175.localdomain>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayh5eXr_4xWPBQxc@FCCLS0092175.localdomain>
X-ClientProxiedBy: YT4PR01CA0477.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d6::25) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CHAPR12MB999250:EE_
X-MS-Office365-Filtering-Correlation-Id: 8200f810-b22b-4d63-bf93-08df5f849a56
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|18002099003|22082099003|10067099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	FS95wYqHs5pyiJAcycAZER177T+VJSMwbYBING9ojEs7OmgKYazaRoHNbNfMaIySJTTV18j8ySKMF1I6QRQSOmJlLDgi+se40Nr3Yy8Iw2+kLtsXQdQ52P38qU4BZ5Zzm3DyD/9qEtkEIepSTrbz2Ka3a1DGQ2YJ50kOHH/wPVI3d+8hzd8MT5J4y5rwtsRdc1iaDGvga2aGIWzkhoIiZcAQmNTgz9dB9DS3/FUORET8EE0DpIpaUCofZ5sbi7+2MIFFwJX9fzrbvjZKipKMeaeAOJfwTjYBaf/nX8BjBl6uC/I0bdYBkZAwjjFzROvHE8ZciQ9nXuAwiHZNKWZq4N1GRMBkNhPl3WN05sNCjWYCsvR1+WmZwPrCrETHzuqIavcFuWC5ZJOIqisLraNjparKk2CcplJ1QPuB4FeMAyweVzsJkHCSGb27UVkj72NXBYclsdDceDkUXZCM7/+841fMVgXiKDtYJRkf8VXndbg0KBk+C9HuhbasiRocKumyYZP+RKntN4xQY1TsYR6E8nTT969IMRxtafowSE2vUbc6P5SFDCj9YnCgJg9CL4eDdmrFxeX0lEEWb+Dvuz14rDU/jIt4xgdOTo94TJu4uZmfcVMQYkqBD7msykDOf4SSB8QGIPWyDGc3cmgcc0iqWOvXq2xcZz0qwUTdLnqVdlU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(18002099003)(22082099003)(10067099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+Nqz/B5EHOmR/yPz9CC4WTvj2ZYj2q4nxiuo+SCJtbA7Sex37x+dhp554uaV?=
 =?us-ascii?Q?6c604KrSyQXHjbt9f+3mj8ifD8sFIOtOH4UuY7PW0XZKJFO69lB7Nhxh4HJM?=
 =?us-ascii?Q?i6jTgcMjJdTi4RcsSyqR6UbPBvttli3xpIvKmcqPe5oSsu+N9w9O5zDmlfuc?=
 =?us-ascii?Q?1JGdTdQGt7HIqrLIFpcBNQyXD4hs5F7AzED5335KnKSbiGrteoiezn61Q1/O?=
 =?us-ascii?Q?6wSpwim4w7QP6PWYeGx/HG+pxIj/WspqOQ3EA8slFFcdDIkHmU+btwSoKFXE?=
 =?us-ascii?Q?lDpFwwXMnRcM0ey5ll48bRb5WUc604Q4uZcZH7LDwIw5yyQEg6ejA21nZI86?=
 =?us-ascii?Q?jJJ/C00b65gKFy2wsfvqFOuZOUmQqD4fwZspOHaJyZjEXrJKMbH05v36cDEK?=
 =?us-ascii?Q?mCf9Laf7ib74WAneHGPUMxWATlhUeFJw7Mih8f1YAl/HoF8hGlNfiYAYXsbS?=
 =?us-ascii?Q?Z2+dVooLtvjmZVSEBgC0sP0zSxnfoBfXoBKKFwK3I5ENFSpnSL2ARH+vq+ps?=
 =?us-ascii?Q?fhzxprsZGkAEAIlyep6+gJdREtkAnTt3rNwbtcsNhzkT1jQnCSSrHlIpKrAS?=
 =?us-ascii?Q?H+V2q7dccC9xrW9szfgMIrnyhMJYKFi6iwXlHgLjBZ4MAO15TUyFkhPv9/P5?=
 =?us-ascii?Q?uZGuA8APPMgj0VTqVfPVGfRvltqBd5CV5pe5UTMBz4z2ONdYBKjbmtZCkROI?=
 =?us-ascii?Q?lRTq75SHGwDztERgnriH13G/47hkoMNIr5srwOpLNlMeBuEWVwf4p6EFe2L/?=
 =?us-ascii?Q?E9PuyoHz/P0cFz6fzFH/NDgW0v4E6+ATMyZBYKhRtIESH6FlALOG/Eiu2dgI?=
 =?us-ascii?Q?9SqAvcljrGC99XUMeltdnDev4OhAigTCtLUNFGhAcymH88Zu9mjNlGDSARqP?=
 =?us-ascii?Q?tRG7qKyu5D44p+8s1qKgD/DyShx3ZKsjuUplRhkZR6xUR4IxjxlOXtzjpaLs?=
 =?us-ascii?Q?Q+abRENtbxpcAstQjlvVlfYFJJpowlnkqBcxwvNyhYVAkVD0kD6TJ3wLPl89?=
 =?us-ascii?Q?6VsYy/14t36OiWuKydL58/S6I9FBV6qTMYp00BX5a2I2eHh1HTXYm/7Wvzfy?=
 =?us-ascii?Q?t+OeS+3ae8vz0yQHZ/z52lG3CTUIBg0PKllheN0L2jvqagwCRcDHAGDCYj9C?=
 =?us-ascii?Q?gvn8up65pg295UsiYCf/y5/aS3ByU4AqmvLBZlBV8cgT3l9oZcNgZI/aZM9B?=
 =?us-ascii?Q?GH54fk9tpHu2C+Mim/Ageqb28jPIXxR3GnUnmIdHnQszLzwmpVS08qvP2+Gd?=
 =?us-ascii?Q?AX1KvEKSnlV9Lp8VQ2QlQ88lU67z8uhdDFH6Y7431F6ufdKuzIG+PW0UXYak?=
 =?us-ascii?Q?Ox1t9g5ghMwlwO04Q7jE6Lrn6gMVxkZOg1TC1IOsUXGpU5JmBg8byycJvQWK?=
 =?us-ascii?Q?rCjnNEnpSt+gwxBowvaqBsrFkaKKjalj2DKsx3d/Ry+g2G6drKj8evXS9VCQ?=
 =?us-ascii?Q?yTjs4zjHSliEzcvx9q9ANBLFW2XX/MgRzoWvZCAOBKAZMvhL0BhFyauv5zc+?=
 =?us-ascii?Q?ECHVpdKw5D6qI2cRmmq5DQ/R3jZl0uN70PGAAlDYi89Cx1WSYxBUapoYgx5x?=
 =?us-ascii?Q?GPiwEw0dVDfUlv5fM8qIwiVvGE74H5PPzjkWl5E9dRZmvBtgy+jTA284aTYM?=
 =?us-ascii?Q?aD0paCD7r9iPo0dd+eTcITN4OjgdBp7MuqxWxShNet1Qgi6RTAyvAPq8l2Iv?=
 =?us-ascii?Q?PkG5Zkdn5pe6iKWR00TD7IvjGHHzQWuBJDe4//Vz6bQH5blD?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8200f810-b22b-4d63-bf93-08df5f849a56
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 17:05:24.0598
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: otd87kfExRiNn7Fkx/h6HX/sEnYJgG7I5pyE/kfACMGXXz0QkIAKHzbo8S0/B1Xi
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR12MB999250

On Mon, Dec 21, 2026 at 10:03:02AM +0900, Kohei Enju wrote:
> > index 841e21afde3d82..e1bffcecea65cd 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -4041,7 +4041,6 @@ F:	Documentation/ABI/testing/sysfs-firmware-cca
> >  F:	Documentation/arch/arm64/
> >  F:	arch/arm64/
> >  F:	drivers/firmware/arm_rmm/
> > -F:	drivers/virt/coco/arm-cca-guest/
> 
> Is it intentional not to add the following entry?
> F:      drivers/attestation/arm/

Yes, it is not great practice for the arch entry to refer to
drivers. Drivers should have their own entries and they can include
the proper people, including the arch lists if that is what folks
want.

I encourage people to come with the entries they want for the various
drivers..

Jason
