Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796266655;
	b=K/Y93V19jcvCuJqfE6rrdTExYRl7y8VTlCZk22GkhhMjzmbSkFx9OuUywlnzVZQuohid
	 q1hoIXySzk6628mBr2HuG+9iL9b0sotac0Oh0NAOMX/ED5pwyHML8lrCHiM+sUvTK8RYr
	 B1/ZIKGfOlUpGGCc5pryIF7NHimvxg3hGgYef//O3rHSIaK/Xp/y5aavx+5k0mZOUkfob
	 7sSwNodgQpngd/KKz5J8YG2tDuszPJG4di+U56Fo5zT4KKlWxFHo9+3dGwvsoC18PaS3T
	 xZL0NPMYDkdVZLmoawvZzSBwAMZoImHOf5SA/ivCpE+0jq75FFdesSeJswjRajSV46w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796266655;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=EWGb/8efUNMN1xcj1wPKrJj6e4WHXpWyfP+rqLyHfyE=;
	b=atgKfx+YqG8i5/4XikLXdbU47x5oZkTXE1hTETeonB691Bk008VhSnbM+jNYxP3B3UIK
	 g5tYPCha8o7+gj/u6r4ENjNQDwyXz//AgwAc52Tj6oTe1j40ivspK8gx/HcD8dUWgD0Rl
	 zaOqapRRWoeKcQXZEDb3s51Ihr+8QGkpb+VMvlq0bPR2yKECZzlaCHzhrtNdxHJt9AwSD
	 8seRF8KmNFDICuzcN5oECFRBI2G1xCoesbZEOcaumeYoE80kSbEyFZrHQu8G1QEa63Dq8
	 /rV/2IlVK1BdvSA/UVfMX74WhwnX69S3j+WRP/aEOI9MjU9mbqgNwxQNdzTTN3LhEeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cpfuR2um;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C987C606A32C;
	Thu,  3 Dec 2026 02:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C987C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cpfuR2um
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796266654; x=1827802654;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=EWGb/8efUNMN1xcj1wPKrJj6e4WHXpWyfP+rqLyHfyE=;
  b=cpfuR2umxIuPCrg2HiotoxK8Xq36HP7b9Y9dTIG/bCFwXPEhqSX0sW8C
   DRjgIopM8EUiQgwcwiM+7nnSU/7lC6GleHA6oLZPL8EJ250QPRJQSlpoB
   sPf4Iqr+pNwWDJycQxNMiaOsouKCtlwhs4acVvZzGcs7ILTe6y4FNCo7q
   Oqe3Mg+SbSidEobYZMFlMcrlgfOX+7WabbHsmsFSuFJ31UHam9V86QZUs
   7yfsrCpGf+GyrYEJk5KxpO50yIGtlcEBrvzZW7+X9FbWWWqpPOg3Iiv5X
   8F+hIh1RSJBZSutIc3L7TbQl5zNrAJBgZd0BCsfN6IfNWN9FGIRtsyVl+
   Q==;
X-CSE-ConnectionGUID: Dfk3KzJnQ+SuBdHQdY7Atw==
X-CSE-MsgGUID: bUw/lduiS6abDwVJkaRkRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5214907"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5214907"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:57:33 -0800
X-CSE-ConnectionGUID: Dii6s5EMSV6uKGCaFmJCoA==
X-CSE-MsgGUID: CukwQSrQQGmDakeWyuslQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13628549"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:57:25 -0800
Message-ID: <602f368d-6b4f-4502-bd17-124e1cb2ff7a@linux.intel.com>
Date: Thu, 3 Dec 2026 10:57:22 +0800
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
 patches@lists.linux.dev
Subject: Re: [PATCH v10 11/18] PCI/TSM: Remove the legacy bind and unbind
 interface
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-12-aneesh.kumar@kernel.org>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261125081121.379481-12-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/2026 4:11 PM, Aneesh Kumar K.V (Arm) wrote:
> Remove pci_tsm_bind(), pci_tsm_unbind(), their callbacks and the pci_tdi
> structure. Device security state will be managed through vIOMMU
> operations.
> 
> Remove the bound sysfs attribute and its ABI documentation, since they
> report state maintained by the removed interface.
> 
> Signed-off-by: Aneesh Kumar K.V (Arm)<aneesh.kumar@kernel.org>
> ---
>   Documentation/ABI/testing/sysfs-bus-pci |  14 ---
>   drivers/pci/tsm.c                       | 150 +-----------------------
>   include/linux/pci-tsm.h                 |  34 +-----
>   3 files changed, 2 insertions(+), 196 deletions(-)

Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
