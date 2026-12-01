Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136553;
	b=1wbbO7sO6gxZ96uJ//fbQ8wRwHioQstmd6Cg2X167+X7Gkr0iwu0k0RB2P6QXvDicipB
	 V23iYgfPX50BAgSEXCylbqOpUE1tSLOA6u4C95vQ2xINTayvslU1wZEf3kzusMhqRKhhC
	 H8W6sn1fTmoVoXCHPbdWSJRoeUFv/nuDCW6rLs9qvX5MoTUP1EzsZyborC7SFLXqfMS10
	 6f4X3oQ2WBQ0W5Ej78dPnvvujkztjnBtZS5f6NmB1pV796xs4J/PyAijkIAt94n3utPDi
	 oJmEwTZ44m34m09HYbEEAFJhWaXxtPvpHLbPO6R5awR8dTWPzwgqwqRh6A9b9Hl+0Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136553;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=TGCdvg/zM7ptnhYGjVcpouOFtxRvoHJuBrak4Bpskbk=;
	b=vp8coDHAI8Z4ZjYuE+DKKvz1bDHm/LjTK5+KsGSNFJHKe8jnwmTubld6PylFhMuVLxB6
	 jIroNs0ZBFF6Y4ZyiQuG51icnQjyBIPPZ56PW9fsHLY1QX5RvNBjx56Jc1iS0EbUyiVmh
	 P1YO47KJd87IXnjZlv6Bznf67jNuALwOeT5wWyga93ZVYCLgFpNIFxMI7M7XelBuT7nqx
	 NvnusefJjjkN7kF94GyWBLutSIGB4Omu3doVpx2muM24FIpOtAU+m9Uv6drPZDX4O0dxn
	 EQJmY4fdk1p5vClP83+ZxHZdWQnO4aJ+wM6Vb3tUU5KKZCGRbap6X3NnuRljdbkZQdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W98WPPCd;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234E8606A322
	for <patches@lists.linux.dev>; Tue,  1 Dec 2026 14:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 234E8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W98WPPCd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796136553; x=1827672553;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=TGCdvg/zM7ptnhYGjVcpouOFtxRvoHJuBrak4Bpskbk=;
  b=W98WPPCdFSGEAEhVcFBz/P6xYE8H7q8Qj+NRvadeBJiptz5n1cGynLsc
   sLoeSWiLdiNXFsR1PKZ2I3C5pFbf0Eu7us35uLAznxw3/7zB+1BoMUDJz
   0h7W0XiHVOSwVLiuCNa6pKxEPWTqxnFXuDPSf4WuDNMyEWQg9WhiZuVP/
   /+/HcF2wvUJ24EWlhj32drSeHp2VVHKKLFcBStAdhs/keAmCEw9TzLJ5F
   1pZgjwai1k3iiIeMqIzhON+lcfk+SAA77vGSh2BRgr+wmDnSl06xIHoA2
   1fwCaoyLcAaVfrOpJCDQQuIaWyfriMBtMjPUdQd/4VjHO1t6ZD5kMjebT
   Q==;
X-CSE-ConnectionGUID: b3q/cvnKTa2gbsz5X4PxdQ==
X-CSE-MsgGUID: 40t6FfDlTJ+lfmaEMTWOBA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4920889"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4920889"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:49:12 -0800
X-CSE-ConnectionGUID: MphNVJYLR4GaErk5lMAjZQ==
X-CSE-MsgGUID: Gc8m2PUNQ4WlAaX70LKpKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13495106"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:49:11 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: patches@lists.linux.dev, Randy Dunlap <rdunlap@infradead.org>
Cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org
In-Reply-To: <20261201062655.633588-1-rdunlap@infradead.org>
References: <20261201062655.633588-1-rdunlap@infradead.org>
Subject: Re: [PATCH] platform/x86: int1092: intel_sar.h: fix kernel-doc
 warnings
Message-Id: <179613654486.15932.10350226795609926694.b4-ty@b4>
Date: Tue, 01 Dec 2026 16:49:04 +0200
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Mon, 30 Nov 2026 22:26:53 -0800, Randy Dunlap wrote:

> Convert 4 structures to kernel-doc format and remove one excess struct
> member comment.
> 
> Fixes these warnings:
> Warning: drivers/platform/x86/intel/int1092/intel_sar.h:18 This comment
>  starts with '/**', but isn't a kernel-doc comment.
>  * Structure wwan_device_mode_info - device mode information
> Warning: drivers/platform/x86/intel/int1092/intel_sar.h:34 This comment
>  starts with '/**', but isn't a kernel-doc comment.
>  * Structure wwan_device_mode_configuration - device configuration
> Warning: drivers/platform/x86/intel/int1092/intel_sar.h:48 This comment
>  starts with '/**', but isn't a kernel-doc comment.
>  * Structure wwan_supported_info - userspace datastore
> Warning: drivers/platform/x86/intel/int1092/intel_sar.h:63 This comment
>  starts with '/**', but isn't a kernel-doc comment.
>  * Structure wwan_sar_context - context of SAR
> Warning: drivers/platform/x86/intel/int1092/intel_sar.h:84 Excess struct
>  member 'sar_kobject' description in 'wwan_sar_context'
> 
> [...]

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/1] platform/x86: int1092: intel_sar.h: fix kernel-doc warnings
      commit: 64a199418869a556d202cf573ed8dd9b24bc1229

--
 i.

