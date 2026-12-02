Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214554;
	b=ECWqP9z2NVS/GhWwC9bRf96bBCWanLfuh99DrVpRON5/0hb6LDw/OZkrvCiemFf28Fch
	 0cieXe9Fd2DWV8Mopa5KFMAGFzKU3NVUeV/k0iNfekyF3SPivstDQiujuLzZP+TfflGmZ
	 Vyr9bxt6RIgRmyUwcFwJXnB4ZC6+s2LuCpdYJxv5MQAwnFssUHpPoLcJJ7m2fgj+KO1VN
	 q/XL7J+V4drngFIN8Jv4yOevTG9hJX7jXEOh0A60FbqK+DLWqEVUztT2WHPMQpO1koW29
	 +/IxMatOsUKY5gl68wVYXGWh3f/zy+ZYi1EP4Eqn2zTH6Q918AvSESX6OfKFD2+qzpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214554;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=R/VOeYQxYCJazqzdQMM+3t4n0Uovc8cZEIfIkDkVB7M=;
	b=zlfYQSdJc8hNzXzaEs0CYvC7VfoNC/9b7S+U1LSnG4YPlmrEBdu15Uumrcy16JaWXFIY
	 WSsd8J9J/UxKX6fEjfENij2Z7XQW49Y7ViHQfQg59T07PT/Xgmjo2XYROfBoLsF2t051I
	 oDyH4MadVWD7Yn9cSxOIAnqU+QycsjXAlYmWDku5DVZJxeAR2WEC1k514EHIQMd3B/1Mm
	 eD3QCM4Yn5rwwS2Exn+e57yHEB1viVkSkzc8h1pvTDJN8zUf3mEWdlkX/7sjpLPeNK4os
	 9/5MynVs/K3l71RCYnxSLJspqnzxzXsWF/Z5vW/LA3nrq2wvS0fWxBiL9ywh3OJEP/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AnQMf+dr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A92606A31A;
	Wed,  2 Dec 2026 12:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AnQMf+dr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD9EA1F000C1;
	Wed,  2 Dec 2026 12:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796214553;
	bh=R/VOeYQxYCJazqzdQMM+3t4n0Uovc8cZEIfIkDkVB7M=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=AnQMf+dr9lmBhK79r+xO/7joVcgjyjqQEAoeWOue4X40ZMcEIq3K77fFW7lJikjOJ
	 caKELHxHMmaUYwxvWxwwmgfIKIgRDw/rr++aaIZVIdjHvolntL7+pauark8PV5r6Ld
	 NhSkwmZORVHl7WeDyUD9qEXAuwEGkf+u6PG1/rnZiNCvE3UKvlVFjiNKs6QCCcXdwa
	 uwzPn2mw2Buxv8k8Db33fta/CzKl+/mig5co6anMXgYBlYcNaP0kTSq1M14htyi58E
	 3rX0SIJHDq/LwaRpha1bG6hm9LsnFdyFwr4g9ZT4cCcgOCIuzkqvSp220X3gct73CE
	 2LmikxXQ+lTsw==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: linux-coco@lists.linux.dev, Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Krishna Reddy <vdumpa@nvidia.com>,
	Lukas Wunner <lukas@wunner.de>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Samuel Ortiz <sameo@rivosinc.com>,
	Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
	Steven Price <steven.price@arm.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Vasant Hegde <vasant.hegde@amd.com>,
	Will Deacon <will@kernel.org>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
	patches@lists.linux.dev
Subject: Re: [PATCH v10 03/18] virt: coco: tsm: Remove the device from
 lookup before PCI teardown
In-Reply-To: <awztUJSERsGu9P9M@yilunxu-OptiPlex-7050>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-4-aneesh.kumar@kernel.org>
 <awztUJSERsGu9P9M@yilunxu-OptiPlex-7050>
Date: Wed, 02 Dec 2026 17:58:59 +0530
Message-ID: <yq5a7bhr50j8.fsf@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Xu Yilun <yilun.xu@linux.intel.com> writes:

> On Wed, Nov 25, 2026 at 01:41:06PM +0530, Aneesh Kumar K.V (Arm) wrote:
>> PCI connect looks up a TSM by ID under pci_tsm_rwsem. Previously,
>> pci_tsm_unregister() released that lock after tearing down PCI state
>> while the TSM was still in the class lookup. A racing connect could then
>> attach a new PCI context that the teardown would never see.
>> 
>> Remove the device from the class lookup before pci_tsm_unregister() that
>> destroy their contexts. Drop the device reference only after PCI
>> teardown completes.
>> 
>> Reviewed-by: Kevin Tian <kevin.tian@intel.com>
>> Cc: Alexey Kardashevskiy <aik@amd.com>
>> Cc: Jason Gunthorpe <jgg@ziepe.ca>
>> Cc: Lukas Wunner <lukas@wunner.de>
>> Cc: linux-coco@lists.linux.dev
>> Fixes: 3225f52cde56 ("PCI/TSM: Establish Secure Sessions and Link Encryption")
>> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
>> ---
>>  drivers/virt/coco/tsm-core.c | 20 +++++++++++++-------
>>  1 file changed, 13 insertions(+), 7 deletions(-)
>> 
>> diff --git a/drivers/virt/coco/tsm-core.c b/drivers/virt/coco/tsm-core.c
>> index 3e45b58183e2..863e2f5bb166 100644
>> --- a/drivers/virt/coco/tsm-core.c
>> +++ b/drivers/virt/coco/tsm-core.c
>> @@ -56,8 +56,8 @@ static struct tsm_dev *alloc_tsm_dev(struct device *parent)
>>  	return no_free_ptr(tsm_dev);
>>  }
>>  
>> -static struct tsm_dev *tsm_register_pci_or_reset(struct tsm_dev *tsm_dev,
>> -						 struct pci_tsm_ops *pci_ops)
>> +static int tsm_register_pci_or_reset(struct tsm_dev *tsm_dev,
>> +				     struct pci_tsm_ops *pci_ops)
>>  {
>>  	int rc;
>>  
>> @@ -66,13 +66,12 @@ static struct tsm_dev *tsm_register_pci_or_reset(struct tsm_dev *tsm_dev,
>>  	if (rc) {
>>  		dev_err(tsm_dev->dev.parent,
>>  			"PCI/TSM registration failure: %d\n", rc);
>> -		device_unregister(&tsm_dev->dev);
>> -		return ERR_PTR(rc);
>> +		return rc;
>>  	}
>>  
>>  	/* Notify TSM userspace that PCI/TSM operations are now possible */
>>  	kobject_uevent(&tsm_dev->dev.kobj, KOBJ_CHANGE);
>> -	return tsm_dev;
>> +	return 0;
>>  }
>>  
>>  struct tsm_dev *tsm_register(struct device *parent, struct pci_tsm_ops *pci_ops)
>> @@ -96,14 +95,21 @@ struct tsm_dev *tsm_register(struct device *parent, struct pci_tsm_ops *pci_ops)
>>  	if (rc)
>>  		return ERR_PTR(rc);
>>  
>> -	return tsm_register_pci_or_reset(no_free_ptr(tsm_dev), pci_ops);
>> +	rc = tsm_register_pci_or_reset(tsm_dev, pci_ops);
>> +	if (rc) {
>> +		device_del(dev);
>> +		return ERR_PTR(rc);
>> +	}
>> +	return no_free_ptr(tsm_dev);
>
> These changes don't make functional difference, it is just trying to
> use the same function calls as the tsm_unregister(). I still don't
> think they are needed:
>

OK, I will move the tsm_register() changes to the next patch.

-aneesh
