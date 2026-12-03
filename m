Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796266161;
	b=jKdaib3Bp2Fdt9OWyB7Iul62WS9SaBH5fFvfDN/l+xjF01/seorncTEm07ms1mJ8wZ/1
	 u/oTSnPvj2RQfnC4omeyCQjjjKXFL/YhFic5CVnXWReDPbDmLgh7Tn7F6skRjNnZqsImz
	 4frKV7H8jtQ0OZeF6xY/ImfkpzusovqmVe9qmw4EuXNfmQ4TVY/E/HamvKTDHQkVuz7h2
	 dVn1wJ9NNaqYo3q6LGL/n0e4s+9XfkPegZODrpukzAzXbUbCP3WNAlsFPp2dY0hjam6js
	 dcImnJl++6kh3EC7Q3EZvlrHnSxRd8b8tSMR0l9uPRbHQTLPoDamyMa8zsGNn+CSr2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796266161;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=l7SzNh44PtZsQ+0ceUZal5J8f8kASFQytejGVdT25Uw=;
	b=LqBxK4gdT44EyREQJVEw1aEojkv7Mq92FZE13ZDl5T5im4HqeIf9/+NPvchoM5HniCR3
	 QL3KePRolJsOOdXgvl5ml+EkAlxIR494OtRYf5fBIi+5VG172EU3EBDORJSS4v7GvM3aB
	 K4/3mge5MdsVyfag2q788HQHFSBZEaRLJgd1ORwFKRK3xuvr8dLLNKBOjaKrnSQDnt9zh
	 j5HT6LpGaM5S+7Iqp8bU9xEnQwAFbbRJhKoXmBAyDGnXWu9nel9xojeFlUsfIW/WEgJLq
	 cPhP3jJ2RDNAhRzGIy7m3f23CIjk1+A6D6A9uClrZq8YfOXyiG+rQ4qmSWmmgNZRqXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b71GFWml;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3165606A32C;
	Thu,  3 Dec 2026 02:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3165606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b71GFWml
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796266160; x=1827802160;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=l7SzNh44PtZsQ+0ceUZal5J8f8kASFQytejGVdT25Uw=;
  b=b71GFWmlwny2DXX9PBW67CD4v8MWHZYg7orEnqziCx3SuUl6y68Ub/oA
   mEXyMk5U1sEtNZumWSMuXtcSRZcnhpraGQf5YfaY/L2ocxVqPuuALHvvq
   yqRnWa98SRy5qW6GEv+J1T9T78M6AJy9Kym2wyhROQaxbKRKwLWm6kxB7
   4JV2MyH4mN8FU8+tdxDDo7cFCmX7kxY/H3mPTQYvUaymg5fS2VjXWEonQ
   bjz8h/3JQ6GtQVHXvehvAVkU+fvmDHFvuy+B78qfvqz7Cqzqw/DIT9GPb
   NZjiIDV4ZJdHj2itrWmuVa6a7bgFBb42an3dc6vPUcje7jPjuCMHtFRqX
   g==;
X-CSE-ConnectionGUID: Z2SBC0YURMyMlTYj1jXImQ==
X-CSE-MsgGUID: 5CUU/HrdSIGWZmQpnUG15g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5106976"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5106976"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:49:20 -0800
X-CSE-ConnectionGUID: rD3fU+baTOmvF76Bj07axw==
X-CSE-MsgGUID: BdnIc+u2RWSun+stYnEvJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13627738"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:49:11 -0800
Message-ID: <a2173358-0a3f-4327-9dfb-89caeaf08440@linux.intel.com>
Date: Thu, 3 Dec 2026 10:49:08 +0800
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
Subject: Re: [PATCH v10 10/18] PCI/TSM: Add helpers to prevent disconnect
 while in use
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-11-aneesh.kumar@kernel.org>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261125081121.379481-11-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/2026 4:11 PM, Aneesh Kumar K.V (Arm) wrote:
> Add PCI TEE Security Manager (TSM) helpers that prevent PF0 disconnect
> while a function is in use. Validate the function's TSM association and
> increment PF0's dsm_context_users count on get. Find PF0 through the
> same function and decrement the count on put. Reject disconnect with
> -EBUSY until all users have released it.
> 
> The caller must prevent removal of the function between get and put, for
> example by keeping its VFIO device open. No per-call allocation is
> needed.
> 
> Cc: Bjorn Helgaas <bhelgaas@google.com>
> Cc: linux-pci@vger.kernel.org
> Cc: Alexey Kardashevskiy <aik@amd.com>
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Lukas Wunner <lukas@wunner.de>
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>   Documentation/ABI/testing/sysfs-bus-pci |  1 +
>   drivers/pci/tsm.c                       | 79 ++++++++++++++++++++++---
>   include/linux/pci-tsm.h                 | 14 +++++
>   3 files changed, 85 insertions(+), 9 deletions(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-pci b/Documentation/ABI/testing/sysfs-bus-pci
> index be9126e56894..2906257eb610 100644
> --- a/Documentation/ABI/testing/sysfs-bus-pci
> +++ b/Documentation/ABI/testing/sysfs-bus-pci
> @@ -660,6 +660,7 @@ Contact:	linux-coco@lists.linux.dev
>   Description:
>   		(WO) Write the name of the TSM device that was specified
>   		to 'connect' to teardown the connection.
> +		The write fails with EBUSY if the TSM is in use.

"In use" is vague for an ABI document. Something like "while any
function managed by this DSM is assigned to a TVM" would tell userspace
what to undo before retrying.

>   
>   What:		/sys/bus/pci/devices/.../tsm/dsm
>   Contact:	linux-coco@lists.linux.dev
> diff --git a/drivers/pci/tsm.c b/drivers/pci/tsm.c
> index 1423c64dc9c8..73f16a9a78ef 100644
> --- a/drivers/pci/tsm.c
> +++ b/drivers/pci/tsm.c
> @@ -292,6 +292,51 @@ static int remove_fn(struct pci_dev *pdev, void *data)
>   	return 0;
>   }
>   
> +/**
> + * pci_tsm_context_get() - Prevent disconnect of a device's PF0 TSM connection
> + * @pdev: PCI function whose PF0 TSM connection must remain active
> + * @tsm_dev: TSM that must manage the device's connection
> + *
> + * Verify that @pdev is connected to @tsm_dev and increment the DSM user count.
> + * Each successful call requires a matching pci_tsm_context_put() for @pdev.
> + * The caller must prevent removal of @pdev until that put, for example by
> + * keeping the VFIO device open.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
> +{
> +	struct pci_tsm_pf0 *pf0;
> +
> +	guard(rwsem_read)(&pci_tsm_rwsem);
> +	if (!pdev->tsm || !is_link_tsm(pdev->tsm->tsm_dev))
> +		return -EOPNOTSUPP;
> +
> +	/* The device must be connected to the TSM requested by the caller. */
> +	if (pdev->tsm->tsm_dev != tsm_dev)
> +		return -EXDEV;
> +
> +	pf0 = to_pci_tsm_pf0(pdev->tsm);
> +	guard(mutex)(&pf0->lock);
> +	pf0->dsm_context_users++;
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(pci_tsm_context_get);
> +
> +void pci_tsm_context_put(struct pci_dev *pdev)
> +{
> +	struct pci_tsm_pf0 *pf0;
> +
> +	down_read(&pci_tsm_rwsem);
> +	pf0 = to_pci_tsm_pf0(pdev->tsm);
> +	mutex_lock(&pf0->lock);
> +	if (!WARN_ON(!pf0->dsm_context_users))
> +		pf0->dsm_context_users--;
> +	mutex_unlock(&pf0->lock);
> +	up_read(&pci_tsm_rwsem);
> +}
> +EXPORT_SYMBOL_GPL(pci_tsm_context_put);
> +
>   /*
>    * Note, this helper only returns an error code and takes an argument for
>    * compatibility with the pci_walk_bus() callback prototype. pci_tsm_unbind()
> @@ -381,7 +426,7 @@ static void pci_tsm_unbind_all(struct pci_dev *pdev)
>   	__pci_tsm_unbind(pdev, NULL);
>   }
>   
> -static void __pci_tsm_disconnect(struct pci_dev *pdev)
> +static int __pci_tsm_disconnect(struct pci_dev *pdev)
>   {
>   	struct pci_tsm_pf0 *tsm_pf0 = to_pci_tsm_pf0(pdev->tsm);
>   	const struct pci_tsm_ops *ops = to_pci_tsm_ops(pdev->tsm);
> @@ -392,18 +437,29 @@ static void __pci_tsm_disconnect(struct pci_dev *pdev)
>   	pci_tsm_unbind_all(pdev);
>   
>   	/*
> -	 * disconnect() is uninterruptible as it may be called for device
> -	 * teardown
> +	 * Refuse to disconnect the link until all contexts have been released.
> +	 *
> +	 * disconnect() is uninterruptible as it may also be called for device
> +	 * teardown.
>   	 */
>   	guard(mutex)(&tsm_pf0->lock);
> +	if (tsm_pf0->dsm_context_users)
> +		return -EBUSY;
> +
>   	pci_tsm_walk_fns_reverse(pdev, remove_fn, NULL);
>   	ops->disconnect(pdev);
> +	return 0;
>   }
>   
> -static void pci_tsm_disconnect(struct pci_dev *pdev)
> +static int pci_tsm_disconnect(struct pci_dev *pdev)
>   {
> -	__pci_tsm_disconnect(pdev);
> +	int ret = __pci_tsm_disconnect(pdev);
> +
> +	if (ret)
> +		return ret;
> +
>   	tsm_remove(pdev->tsm);
> +	return 0;
>   }
>   
>   static ssize_t disconnect_store(struct device *dev,
> @@ -425,7 +481,10 @@ static ssize_t disconnect_store(struct device *dev,
>   	if (!sysfs_streq(buf, dev_name(&tsm_dev->dev)))
>   		return -EINVAL;
>   
> -	pci_tsm_disconnect(pdev);
> +	rc = pci_tsm_disconnect(pdev);
> +	if (rc)
> +		return rc;
> +
>   	return len;
>   }
>   static DEVICE_ATTR_WO(disconnect);
> @@ -768,10 +827,12 @@ static void __pci_tsm_destroy(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
>   	else if (tsm_dev != tsm->tsm_dev)
>   		return;
>   
> -	if (is_link_tsm(tsm_dev) && is_pci_tsm_pf0(pdev))
> -		pci_tsm_disconnect(pdev);
> -	else
> +	if (is_link_tsm(tsm_dev) && is_pci_tsm_pf0(pdev)) {
> +		if (pci_tsm_disconnect(pdev))
> +			pci_warn(pdev, "TSM connection is still in use\n");

This will cause leaks and use-after-free. A warning is not a good
solution for such BUSY case in a cannot-fail path.

> +	} else {
>   		pci_tsm_fn_exit(pdev);
> +	}
>   }
>   
>   void pci_tsm_destroy(struct pci_dev *pdev)
> diff --git a/include/linux/pci-tsm.h b/include/linux/pci-tsm.h
> index 6fe3d0ea875f..38b03d71e3f3 100644
> --- a/include/linux/pci-tsm.h
> +++ b/include/linux/pci-tsm.h
> @@ -110,11 +110,13 @@ struct pci_tsm {
>    * struct pci_tsm_pf0 - Physical Function 0 TDISP link context
>    * @base_tsm: generic core "tsm" context
>    * @lock: mutual exclustion for pci_tsm_ops invocation
> + * @dsm_context_users: users preventing DSM disconnect
>    * @doe_mb: PCIe Data Object Exchange mailbox
>    */
>   struct pci_tsm_pf0 {
>   	struct pci_tsm base_tsm;
>   	struct mutex lock;
> +	unsigned int dsm_context_users;
>   	struct pci_doe_mb *doe_mb;
>   };
>   
> @@ -165,6 +167,8 @@ int pci_tsm_bind(struct pci_dev *pdev, struct kvm *kvm, u32 tdi_id);
>   void pci_tsm_unbind(struct pci_dev *pdev);
>   void pci_tsm_tdi_constructor(struct pci_dev *pdev, struct pci_tdi *tdi,
>   			     struct kvm *kvm, u32 tdi_id);
> +int pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev);
> +void pci_tsm_context_put(struct pci_dev *pdev);
>   #else
>   static inline int pci_tsm_register(struct tsm_dev *tsm_dev)
>   {
> @@ -180,5 +184,15 @@ static inline int pci_tsm_bind(struct pci_dev *pdev, struct kvm *kvm, u64 tdi_id
>   static inline void pci_tsm_unbind(struct pci_dev *pdev)
>   {
>   }
> +static inline int
> +pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
> +{
> +	return -EOPNOTSUPP;
> +}
> +
> +static inline void pci_tsm_context_put(struct pci_dev *pdev)
> +{
> +}
> +
>   #endif
>   #endif /*__PCI_TSM_H */

Thanks,
baolu
