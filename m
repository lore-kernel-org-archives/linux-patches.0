Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.90.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814995;
	b=3hhWOw0Dy/PQuwe1tw4ovW32rj2/bTuIccgKiiKyezVzGFPibG54sEZhYGWaeXMZhz39
	 5lOr6EhRc6zt8lXlPvtWoFjagCK05M81sYRFXLBp/l3iXwVJ9IUyutXHClyWIAWpPBzyl
	 TI7NGA3xlERurxMcFfjuvOO6++n1Xz6Zhjpc/u/LNbHu1I3lKnqimDTejYMem3xpjR4sX
	 YqIYwmXEblK05TOYb4b1eZx8y6WG/Wan+V37KXhksZ1k8oVvLMrrjcemp8UF9BvHdUwTh
	 ZIYjWXLPgd19G95YfR7FBYbdehM5bz5uf7naDfOd0D70f9YRMTw98Je1t3STWAYLeHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814995;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/rC04HlCzZXP5eBtNGN2kqvB1FxJovJoBQSX5LDsV7c=;
	b=4P+Ld1YSaX7CVknG0QzWkdu1tg1AXzmwqd43bMGOz8cJIFgynixJWqJ5fqH5W5qJQWsu
	 ufsGaC7TUUpkNXj3QddheSe/RNwCPNWRTefmj6xtD3xnn7zaUsrUCGimxz7p7oIpdjh7X
	 SqxXKnd6JgRwBtC9oBKFeuJVYbTOHGS9bMz4NaqtbgLWou0w6se9ugeilF49yQhoQGvWB
	 S5xTQrEknHUFdYfHuwiD+SWJ6XZ+lkDjdt2SUKttsMMCHnF6rc+a+vTfWElaGoab3KsJt
	 gWOdEXCNzU0heIk1ifZ/g0kTUqfUCAMbjMQv3p6D06h8/AGEUiQd54etvOMtSHHaN7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b="Gik/ZHyE";
	arc=none smtp.remote-ip=207.54.90.49
Received: from esa3.hc1455-7.c3s2.iphmx.com (esa3.hc1455-7.c3s2.iphmx.com [207.54.90.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749F0606A31A;
	Mon, 21 Dec 2026 01:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 749F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=Gik/ZHyE
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797814995; x=1829350995;
  h=date:from:to:cc:subject:message-id:mime-version:
   in-reply-to;
  bh=4DDAkyUpDjNr5m1c7z7EilUN80284PLxaw4VeX/vj9Y=;
  b=Gik/ZHyEq72I0jV2uk7cTMXVPAcUFId06441+uJhGa2qo6o0S3idW4Mt
   c8TKjsx3b9laa7OjTUQfbvm5mUdqD9MIX7kPGZ9Is+KQAcTQcpPQxgg2d
   kabjmk15ateTeWp9toXJSY6AjTbuWIej0fIb1UrD9PxDWAjj/Mh/NCkp6
   56G3hPRlZ74Zi7wnMKiNIOtXACm24vG5wlOeA/AMaG73+3SvYldS5aSx5
   IvGvS7EOuRYy/YLyBLhsjUZTFf+iymLJ9E9sBZ+gSD3dsfOxF8ugHtHr9
   HhCajwU35ptEaiyM4Ny0KDDxuJD7UN+s7udvd3j5SOtkt243yb3CJeB++
   Q==;
X-CSE-ConnectionGUID: LMTd4v4hTQqPCz9Qfp6Lzg==
X-CSE-MsgGUID: YBCzr81GSM6m6dfHhzIb+A==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="266024455"
X-IronPort-AV: E=Sophos;i="6.29,117,1794841200"; 
   d="scan'208";a="266024455"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa3.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 10:03:07 +0900
Received: from az2uksmgm1.o.css.fujitsu.com (unknown [10.151.22.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id C63EA1002B81;
	Mon, 21 Dec 2026 01:03:06 +0000 (UTC)
Received: from az2uksmom4.o.css.fujitsu.com (unknown [10.151.22.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm1.o.css.fujitsu.com (Postfix) with ESMTPS id 861A28D65E4;
	Mon, 21 Dec 2026 01:03:06 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.9.7.119])
	by az2uksmom4.o.css.fujitsu.com (Postfix) with SMTP id 41A30404327;
	Mon, 21 Dec 2026 01:03:01 +0000 (UTC)
Date: Mon, 21 Dec 2026 10:03:02 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Alexey Kardashevskiy <aik@amd.com>, catalin.marinas@arm.com, 
	will@kernel.org, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-coco@lists.linux.dev, Jiri Pirko <jiri@nvidia.com>, 
	patches@lists.linux.dev, Yeoreum Yun <yeoreum.yun@arm.com>
Subject: Re: [PATCH tsm v2 0/4] Start building drivers/attestation
Message-ID: <ayh5eXr_4xWPBQxc@FCCLS0092175.localdomain>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <2-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>

Hi Jason,

On 12/09 16:29, Jason Gunthorpe wrote:
> drivers/virt/coco/arm-cca-guest/main.c is a bit broadly named, but it is
> the driver for the Root of Trust inside the RMM, which the guest accesses
> only through RSI calls.
> 
> This is commonly called the "Realm Token". It also has 4 measurement
> registers, but there is no driver for them in Linux yet.
> 
> Move it into drivers/attestation/arm/cca-guest.c.
> 
> The simple rename takes the arm_smccc_driver for SMC_RSI_ABI_VERSION along
> with it. This isn't going to work long term, but Yeoreum has some good
> ideas on how to split multi-function SMCCC interfaces into
> subsystem-specific drivers that will solve this.
> 
> Cc: Yeoreum Yun <yeoreum.yun@arm.com>
> Reviewed-by: Jiri Pirko <jiri@nvidia.com>
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>
> ---
>  MAINTAINERS                                          |  1 -
>  drivers/attestation/Kconfig                          |  4 ++++
>  drivers/attestation/Makefile                         |  2 ++
>  drivers/attestation/arm/Kconfig                      | 12 ++++++++++++
>  drivers/attestation/arm/Makefile                     |  4 ++++
>  .../main.c => attestation/arm/cca-guest.c}           |  2 +-
>  drivers/virt/coco/Kconfig                            |  2 --
>  drivers/virt/coco/Makefile                           |  1 -
>  drivers/virt/coco/arm-cca-guest/Kconfig              | 11 -----------
>  drivers/virt/coco/arm-cca-guest/Makefile             |  4 ----
>  10 files changed, 23 insertions(+), 20 deletions(-)
>  create mode 100644 drivers/attestation/arm/Kconfig
>  create mode 100644 drivers/attestation/arm/Makefile
>  rename drivers/{virt/coco/arm-cca-guest/main.c => attestation/arm/cca-guest.c} (99%)
>  delete mode 100644 drivers/virt/coco/arm-cca-guest/Kconfig
>  delete mode 100644 drivers/virt/coco/arm-cca-guest/Makefile
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 841e21afde3d82..e1bffcecea65cd 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -4041,7 +4041,6 @@ F:	Documentation/ABI/testing/sysfs-firmware-cca
>  F:	Documentation/arch/arm64/
>  F:	arch/arm64/
>  F:	drivers/firmware/arm_rmm/
> -F:	drivers/virt/coco/arm-cca-guest/

Is it intentional not to add the following entry?
F:      drivers/attestation/arm/

If not, it would be great to add the entry so that changes to the file
would reach the linux-arm-kernel mailing list and arm64 maintainers.

Thanks,
Kohei

>  F:	drivers/virt/coco/pkvm-guest/
>  F:	include/linux/arm-rmi-cmds.h
>  F:	include/linux/arm-rsi-cmds.h
