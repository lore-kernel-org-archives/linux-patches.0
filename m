Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006986;
	b=GYKxYw9qo/vT6e2fjpL/RZnWeSt7zJiyZfZHUfiKgu2rXFwPzYgM4FpHIHdatiXY9wsM
	 GKI6tXqz6RROPB4qjBXeYEyw/3OYPIGINaiVEdnX4hYXq8sFEzTaw/Weho7zZ1sQ7dn+N
	 j6WVpyaEPwgYIAt4U3po0TiU4fqRftdoV7Q5LnyV+YXy11drU6d/B2odK4MqyxK8toUah
	 LlgAAh3HBbuHTKVE8mDqMFODAlrsnItPAYta2Ltxf5rg+5JbBJxSn3b95I+8j1VWcDnDk
	 +5qZ+HzZQ95Ruj/7rHPhul/kmqX+/thZowd4K2raSRli8OE0fhxsrdgPvEiCnc9zEiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006986;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=XnngYehMGIeJsI5iTBqcfdTBu2DIXWr5LGkGhufoVv4=;
	b=FsnGfs0buVI2kmslbOyORKkbPdWR3uSGeyKG981DKCQN6GmpGX7rC4mnT4YFLpia11/u
	 d6h7iC+WhilX8WP0SPhiKYgOopaEvwCQ+tFf34A9hW21kcLA3xkunXSnwPInFgsG3bPG5
	 HVDOsfzNLhKiImXedDSzhAphwa9Uuf7ZF+rsOgW8JdLM3sCC25N1CrebWtkr/tnlo6YvX
	 h88pq+nWU5oSqiFpatQHfGO3fDrOMy6YfqF+TGxetUMoZM4JD5tqdy2Vai33AyKIWV8OI
	 uL874rqFPwhleXTC256ZSHppKUo1m+MmI4SfmtUR5osdsfoJVYRVqVzfaOzMSH4icuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KFimlM5z;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998C6606A327;
	Mon, 30 Nov 2026 02:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998C6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KFimlM5z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796006986; x=1827542986;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=aSpXU3lybEnS3Avc0kizjMar+Ev6TqYZM7qXhNN6bMA=;
  b=KFimlM5z4RlCvHPy3kSKlC+B7B7hVk66EZTbhZHjxJajSfyJPSAu9lcb
   SntP4OBP13rDxuYggF7/YzP9936PYaAqyASKGJjKAg9IcIC77xSgQ+gBD
   Aung2//jnRQAEP1sQpDuyo5gAz/D4MIdvxg503C4wSM4934kNGIYoZpy+
   7vS6C0ah2j3Kwfih05BObaBEA/KgTALd7Ndz8a43V0C1+vlrdlmCxrKpN
   UIifMsgV0wImZEyjh1AUot036ty0+c2etRTkYEIk8f3dcC6lT7A1nXQYo
   ydlF4oxrBycUztYipQnAsjTtd/lzsfqMxh9W48jX8WbJrQIPV7Y4u6vtQ
   w==;
X-CSE-ConnectionGUID: LbWBOQ/0QceUtc22cLJbag==
X-CSE-MsgGUID: 9iJOxEIATdybUVclSN3V5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4731092"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4731092"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:49:45 -0800
X-CSE-ConnectionGUID: d0codUC5SPqpBKgx2EcAQg==
X-CSE-MsgGUID: z33Gwwu5RQ2/k6sqp19l6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12691421"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa004.jf.intel.com with ESMTP; 29 Nov 2026 18:49:38 -0800
Date: Mon, 30 Nov 2026 10:39:03 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Samuel Ortiz <sameo@rivosinc.com>,
	Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
	Steven Price <steven.price@arm.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
	patches@lists.linux.dev, Lu Baolu <baolu.lu@linux.intel.com>
Subject: Re: [PATCH v10 02/18] virt: coco: tsm: Require PCI operations when
 registering a TSM
Message-ID: <awzhx5VvnK/HZyuv@yilunxu-OptiPlex-7050>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-3-aneesh.kumar@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125081121.379481-3-aneesh.kumar@kernel.org>

On Wed, Nov 25, 2026 at 01:41:05PM +0530, Aneesh Kumar K.V (Arm) wrote:
> Reject a NULL pci_ops argument in tsm_register(). Every registered TSM
> now has PCI operations, so registration no longer needs separate paths
> for TSMs without them.
> 
> Registration guarantees pci_ops is set, so call pci_tsm_unregister()
> without testing that pointer again.
> 
> Cc: Alexey Kardashevskiy <aik@amd.com>
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Lukas Wunner <lukas@wunner.de>
> Cc: linux-coco@lists.linux.dev
> Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

Reviewed-by: Xu Yilun <yilun.xu@intel.com>
