Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263657;
	b=YEEPxTbIqg61VumEvWrJq5UEtObQVB9X2gpOjRfDSatDgB0gZ1y0QmQfFR1eN7CZEK0B
	 iLt5bFkAR7hso3UcOqNPCIQb3tkbzLMIb2VBKlgdc3TUrZbbQ9QqL1ZW0P+sImR4WJ0M1
	 Fhp+px8FeZWIe6cEwRhTlELl0Oc2gNDlHHFKiQKoDF+v6QEIYg64hajZVtRssKAt8f+RS
	 tT4n6XXuzyszGvtM7AnRn8JFGuOWO8bsi2tYrruAdUWnFl12AtjXxWYXD2nr6YoYi9ITa
	 niC6j9vY28hNeCSYlo21KWEAf6magV0k4ONbfxXXgxpSU06JYWJwvXB6lxPl05K21Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263657;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=l7C77yGlBckIhUOPwKufQu+i+nlAYlkUzwhWcDT9LAU=;
	b=erGkUoRwbxzBM26YpD3HxCulna+RhTPlEmxQnDv/WD3CgX+xqjtYVRQA2Hzge5rwFwCH
	 vXx6EMMBHRZxCNMgnlDOdCOgpNeWm7lZqI05di3ZH0zfBHxm63LNIgpSEooLJO3P+zaQ+
	 uVVujbdh3MTlHM/F0hKNrN6TOdpa2u+2cYOZtqFpe5DowfPwyGYZw6/NnSDz895oBA7Bc
	 pf4gfgPeefFXqVPZVRv5hEZYyS43yD0ObYfXASmXeLxsQuuWm48YR+9YA9wy3xa6W8tUc
	 49wJkmEQaUwdLuiMK7Ec55lr4OyeOUg0QWv+w6lQZ+pgGzMe+FDfgasFbGwyRYlkpiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="g/PbjkhY";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E019606A32C;
	Thu,  3 Dec 2026 02:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E019606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g/PbjkhY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796263656; x=1827799656;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=l7C77yGlBckIhUOPwKufQu+i+nlAYlkUzwhWcDT9LAU=;
  b=g/PbjkhYxqPwG5m5W9xhxcQtfbvAXuEV3+Qe/Gxh8kOraBM2bU+Ia8im
   t5NI0t0HEb9CkjFlSU1N/lm/XU2nG+7y4UJtbocLSfpBp+aMfKv75l0Kt
   RH/8aj9mauKZ0X4tEYwcFxiiXmpGIhXDJi1YH534amTDBPozfYMwqu/Wf
   dn3nHeiwQFmbDAajsy/zl8k1eluq5cFLUL6oMlp0NS0z2v4xczg9nd2Gw
   z1JuUEBA/8RKkZ8PO394fL2GnSOatMcJwr9ehlO5BZjdji0/Zx05QDZUD
   9Tb8zWP8BI76IMa8e7KW8L9fvuUlLQNdqw/p3uUycbYFYIK9CLpd3TZcr
   A==;
X-CSE-ConnectionGUID: 4Hc/STLsT42xEGtwlE4hSA==
X-CSE-MsgGUID: QxkvdgdfSFS1aH01zqSFDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5177138"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5177138"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:07:35 -0800
X-CSE-ConnectionGUID: d/uWn6prRmWg67abXhtIVA==
X-CSE-MsgGUID: 7dcHHSZOT6a84aiO5OHssQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13557596"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:07:28 -0800
Message-ID: <c34ebe28-ce75-4948-bacc-3b715d34fbac@linux.intel.com>
Date: Thu, 3 Dec 2026 10:07:26 +0800
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: baolu.lu@linux.intel.com, Alex Williamson <alex@shazbot.org>,
 Alexey Kardashevskiy <aik@amd.com>, Bjorn Helgaas <bhelgaas@google.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, Kevin Tian <kevin.tian@intel.com>,
 Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
 Nicolin Chen <nicolinc@nvidia.com>, Robin Murphy <robin.murphy@arm.com>,
 Samuel Ortiz <sameo@rivosinc.com>,
 Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
 Steven Price <steven.price@arm.com>,
 Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>,
 Thierry Reding <thierry.reding@kernel.org>,
 Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
 Xu Yilun <yilun.xu@linux.intel.com>, Ashish Kalra <ashish.kalra@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 Jonathan Cameron <jonathan.cameron@huawei.com>,
 Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
 iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
 patches@lists.linux.dev, Jason Gunthorpe <jgg@nvidia.com>
Subject: Re: [PATCH v10 06/18] iommufd/device: Associate KVM file pointer with
 iommufd_device
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-7-aneesh.kumar@kernel.org>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261125081121.379481-7-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/2026 4:11 PM, Aneesh Kumar K.V (Arm) wrote:
> From: Shameer Kolothum<shameerali.kolothum.thodi@huawei.com>
> 
> TSM vDevice support needs access to the KVM associated with a VFIO device
> after the device has been bound to iommufd.
> 
> Extend iommufd_device_bind() to accept the device's KVM file and store it
> in the iommufd_device. The KVM file reference is owned by VFIO and is
> already held for the duration of the device open path.
> 
> Reviewed-by: Kevin Tian<kevin.tian@intel.com>
> Reviewed-by: Jason Gunthorpe<jgg@nvidia.com>
> Signed-off-by: Shameer Kolothum<shameerali.kolothum.thodi@huawei.com>
> [nicolinc: fix build error in iommufd_test_mock_domain()]
> Signed-off-by: Nicolin Chen<nicolinc@nvidia.com>
> [aneesh.kumar: Switch to use kvm_file]
> Cc: Jason Gunthorpe<jgg@ziepe.ca>
> Cc: Kevin Tian<kevin.tian@intel.com>
> Cc: Joerg Roedel<joro@8bytes.org>
> Cc: Will Deacon<will@kernel.org>
> Cc: Robin Murphy<robin.murphy@arm.com>
> Cc: Alex Williamson<alex@shazbot.org>
> Cc:iommu@lists.linux.dev
> Signed-off-by: Aneesh Kumar K.V (Arm)<aneesh.kumar@kernel.org>
> ---
>   drivers/iommu/iommufd/device.c          | 7 ++++++-
>   drivers/iommu/iommufd/iommufd_private.h | 2 ++
>   drivers/iommu/iommufd/selftest.c        | 2 +-
>   drivers/vfio/iommufd.c                  | 3 ++-
>   include/linux/iommufd.h                 | 4 +++-
>   5 files changed, 14 insertions(+), 4 deletions(-)

Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
