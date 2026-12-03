Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278218;
	b=aqNSpBCHaCYpY3h3miZLMhrnXpF64qoRsXp7NfXAwWbFo5l9FDsDQ7UdiWUlZ8g0Drr/
	 DojVL6o4XgKxtqqUEeWs17Zg2N22l3CgH8pKdgRuRYwU8cn/5h/UV7I5JCfb/uUTtXOtj
	 1OgG57VHvbMtqKGznohAfjtuPjgVmvTGfUrs03edDC3Kq2D/7VpJLsxhJKFzlDAfMYxXl
	 dXjYQ4wuzE1+4uLiroPYUf4wtwe5nF3V5StpN8sOgtb6FuqhdAPgc/nLB9Q1vYS4u8Ncn
	 9GBr4Kqx65iVej6unZ96PyBoJv5ztSnsprjjpBhJT4jLEZhjeXiAsWW/zoYnFI7WrzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278218;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wg/HdvlufaQfXcIT5NPa6us7e4zWHkjmsMZR9FCR3Yo=;
	b=RwhbQajOiK3zk5b6044ZaN0YIvGkJDP7INFXB2uKnkc/bEoh/OpDbefD3+QwE/kWJwMg
	 PGUlDOoYfx6eRhsIXD8a++YJr84qdfzCi1jTx2LNmPOQKRVerb8Y1+XbdyvL8j395sPMd
	 FEP5kgrx5etwhla/bTL/lISNYe8VLbysKLVjqwT7IQjNy7RtuslHWO1iqRvPri9BA2AOe
	 h/otwaHJT7NOQn2oPbhyE21ngkSNBWXtch1hnlEDGB5JZjdaFtjoUvA/ir24Cve7rtG3o
	 ByNXdHqdmxkw/YiUdIyiq22HlnF0pFZ4FL7Y16rY6955xNdN+GNNxRPwRc5McXy8keA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B8pojtkt;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE0E606A32C;
	Thu,  3 Dec 2026 06:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DE0E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B8pojtkt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796278217; x=1827814217;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=wg/HdvlufaQfXcIT5NPa6us7e4zWHkjmsMZR9FCR3Yo=;
  b=B8pojtkt0jJFaiWwidZosMn1s0eFje+Jv6rbDpZsTbK3P3USujYD5Kvz
   yMkCimBDzm4AUpvL9xRao7nmEeFGijwoSDMgkNdQGtW0aY1vNXwFqFAnf
   wXIZSGD8RVxh74SzX8womR5g3FJ4g9kddpS+B/qbCNsSnaI2J8WZ4tAug
   I/bAi21rX4ETYA4NDNuBl+FOp1yJ4rVXUkvmk+jbmXnte7HQC8ekI1jX/
   PV/lluqJVYK/V3GHZFo86maaQ0VWcJ0RS854pSbiudopqsQS/c0NExz/l
   WDFsdLEq0xs+dJEObyq4f9nGcoLEHj13j0ljk+oQL+CtwAe4YAvjTo8nr
   Q==;
X-CSE-ConnectionGUID: AY/UnIfgTxKDR4AJaDfulw==
X-CSE-MsgGUID: Hrzs2NHWSVik/a1XfLdFAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5192242"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5192242"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:10:16 -0800
X-CSE-ConnectionGUID: QhzT+9YyQdqZ/Ry2Uypxlg==
X-CSE-MsgGUID: 6Kd0dzRySbWvMxuYup3W2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13863883"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:10:09 -0800
Message-ID: <35260315-ca61-43be-b092-b5f3cef78f5f@linux.intel.com>
Date: Thu, 3 Dec 2026 14:10:06 +0800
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
Subject: Re: [PATCH v10 15/18] iommufd/viommu: Allow PCI TSM backends to
 provide vIOMMU operations
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-16-aneesh.kumar@kernel.org>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261125081121.379481-16-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/2026 4:11 PM, Aneesh Kumar K.V (Arm) wrote:
> Allow VIOMMU_ALLOC to use the TSM lookup helpers and query its vIOMMU
> operations before falling back to the physical IOMMU driver.
> 
> Add the PCI TSM viommu_get_ops callback and tsm_viommu_get_ops() helper
> to query operations for a requested vIOMMU type.
> 
> Add a TSM backing tag and store iommu_dev and tsm_dev in a union.

[...]

> diff --git a/drivers/iommu/iommufd/viommu.c b/drivers/iommu/iommufd/viommu.c
> index dab499d24c45..909ef86f39a9 100644
> --- a/drivers/iommu/iommufd/viommu.c
> +++ b/drivers/iommu/iommufd/viommu.c
> @@ -15,6 +15,10 @@ void iommufd_viommu_destroy(struct iommufd_object *obj)
>   
>   	if (viommu->ops && viommu->ops->destroy)
>   		viommu->ops->destroy(viommu);
> +
> +	if (viommu->backing == IOMMUFD_VIOMMU_BACKING_TSM)
> +		tsm_put_device(viommu->tsm_dev);
> +
>   	refcount_dec(&viommu->hwpt->common.obj.users);
>   	if (viommu->kvm_file)
>   		fput(viommu->kvm_file);
> @@ -32,7 +36,7 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>   	struct iommufd_hwpt_paging *hwpt_paging;
>   	struct iommufd_viommu *viommu;
>   	struct iommufd_device *idev;
> -	struct iommu_device *iommu_dev;
> +	struct iommu_device *iommu_dev = NULL;
>   	const struct iommufd_viommu_ops *ops;
>   	size_t viommu_size;
>   	int rc;
> @@ -44,20 +48,38 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>   	if (IS_ERR(idev))
>   		return PTR_ERR(idev);
>   
> -	iommu_dev = iommufd_device_get_iommu_dev(idev);
> -	if (!iommu_dev) {
> -		rc = -EOPNOTSUPP;
> +	struct tsm_dev *tsm_dev __free(tsm_put_device) = tsm_get_device(idev->dev);

cleanup.h asks that goto-based unwinding and __free() not be mixed in
the same function.

> +	if (IS_ERR(tsm_dev)) {
> +		rc = PTR_ERR(tsm_dev);
>   		goto out_put_idev;
>   	}
> -	if (!iommu_dev->ops->get_viommu_ops) {
> -		rc = -EOPNOTSUPP;
> +
> +	if (tsm_dev)
> +		ops = tsm_viommu_get_ops(tsm_dev, idev->dev, cmd->type);
> +	else
> +		ops = NULL;
> +
> +	if (IS_ERR(ops)) {
> +		rc = PTR_ERR(ops);
>   		goto out_put_idev;
>   	}

tsm_viommu_get_ops() returns ops or NULL, and it never returns an error
pointer itself, but above caller only checks IS_ERR(ops).

> -	ops = iommu_dev->ops->get_viommu_ops(idev->dev, cmd->type);
> +
>   	if (!ops) {
> -		rc = -EOPNOTSUPP;
> -		goto out_put_idev;
> +		tsm_put_device(no_free_ptr(tsm_dev));
> +
> +		iommu_dev = iommufd_device_get_iommu_dev(idev);
> +		if (!iommu_dev || !iommu_dev->ops->get_viommu_ops) {
> +			rc = -EOPNOTSUPP;
> +			goto out_put_idev;
> +		}
> +
> +		ops = iommu_dev->ops->get_viommu_ops(idev->dev, cmd->type);
> +		if (!ops) {
> +			rc = -EOPNOTSUPP;
> +			goto out_put_idev;
> +		}
>   	}
> +
>   	/*
>   	 * It is a driver bug to omit the required operations or provide a size
>   	 * smaller than the core vIOMMU structure.
> @@ -100,13 +122,19 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>   	refcount_inc(&viommu->hwpt->common.obj.users);
>   	INIT_LIST_HEAD(&viommu->veventqs);
>   	init_rwsem(&viommu->veventqs_rwsem);
> -	/*
> -	 * It is the most likely case that a physical IOMMU is unpluggable. A
> -	 * pluggable IOMMU instance (if exists) is responsible for refcounting
> -	 * on its own.
> -	 */
> -	viommu->backing = IOMMUFD_VIOMMU_BACKING_IOMMU;
> -	viommu->iommu_dev = iommu_dev;
> +
> +	if (tsm_dev) {
> +		viommu->backing = IOMMUFD_VIOMMU_BACKING_TSM;
> +		viommu->tsm_dev = no_free_ptr(tsm_dev);
> +	} else {
> +		/*
> +		 * It is the most likely case that a physical IOMMU is unpluggable.
> +		 * A pluggable IOMMU instance (if exists) is responsible for
> +		 * refcounting on its own.
> +		 */
> +		viommu->backing = IOMMUFD_VIOMMU_BACKING_IOMMU;
> +		viommu->iommu_dev = iommu_dev;
> +	}
>   
>   	rc = ops->viommu_init(viommu, idev->dev,
>   			      hwpt_paging->common.domain,

[...]

> diff --git a/include/linux/pci-tsm.h b/include/linux/pci-tsm.h
> index 6e31faa2c36c..44895c585d75 100644
> --- a/include/linux/pci-tsm.h
> +++ b/include/linux/pci-tsm.h
> @@ -3,7 +3,9 @@
>   #define __PCI_TSM_H
>   #include <linux/mutex.h>
>   #include <linux/pci.h>
> +#include <uapi/linux/iommufd.h>
>   
> +struct iommufd_viommu_ops;
>   struct module;
>   struct pci_tsm;
>   struct tsm_dev;
> @@ -16,14 +18,23 @@ struct tsm_dev;
>    * @devsec_ops: Lock, unlock, and interrogate the security state of the
>    *		function via the platform TSM (typically virtual function
>    *		operations).
> + * @viommu_get_ops: Return operations for a supported TSM-owned vIOMMU type,
> + *		  or NULL if unsupported
>    * @owner: Module implementing the PCI TSM operations
>    *
> + * The vIOMMU owner holds a TSM device reference and pins the backend module
> + * before querying @viommu_get_ops, releasing both after vIOMMU destruction.
> + * A backend providing this callback must not unregister its TSM while the
> + * module is pinned.

As mentioned on previous patch, a caller can't enforce this: tsm
unregister happens on driver unbind or device removal, not on module
unload. It appears that only tsm core can enfore this.

> + *
>    * This operations are mutually exclusive either a tsm_dev instance
>    * manages physical link properties or it manages function security
>    * states like TDISP lock/unlock.
>    */
>   struct pci_tsm_ops {
>   	struct module *owner;
> +	const struct iommufd_viommu_ops *(*viommu_get_ops)(
> +		struct device *dev, enum iommu_viommu_type type);

This is a host operation, so it would better sit inside link_ops than at
the top level?

>   
>   	/*
>   	 * struct pci_tsm_link_ops - Manage physical link and the TSM/DSM session

[...]

Thanks,
baolu
