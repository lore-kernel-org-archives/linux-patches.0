Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367551;
	b=belyo0QnlrBT1/GRwnrm8K5eo/guzDQj+8g50hri0X1qDwm+40zbOyy0PYp9o+ihZmvi
	 6hCG/KxNaekkLIpwOVVPJjeK8KDKscT3nhEz4ejj9E50mf7exR+Pn3xxqTFLdQcHDsPjE
	 Gz0f7G3bPAa2azi5ff/AMWwqH11TKn8H2RC65ytCwd54ShSu4gPAXHMOjTA4foEYcZfwo
	 3jaUMXJx/eqSCCCKlsltg6aAPHOGo4eTbfarWDrcVJd3MIziaZwKjxK11hlGwkOBaRuag
	 IR/9CtmElgoyuD43ByS934clPM4wxFRlhUIj6PGf7Mxkd/7sRum40g47U3Gsb9RfY9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367551;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=yMAFaiSmKJZoNcrXcbt0TbR8BkQBz7nXnsYno4SNEag=;
	b=vTyrEUyvePpAs0ZMUg/IFxGn2pH89CkGJDMfsQf9K12U2EewyiqxRGbX+gkPDxVxGF8e
	 gitRd6PFVOsTFVZGJhNZQK7UQMkj+ylaN65hO5DAxZnX7lhiaFeOH2/4Igbz6OoZK+S6b
	 OnA/jmIjwpwoZ1K6XF/BDPKdQh3oXhorBO4fduGBGOJIWkV7TMmrK1kI/PDZv4gOInLVh
	 zTu+c3xbPy8Zxjyzd8D+ozDPGGClDpNecMfjzJDLT4NXAVzrWp06nQfOTuXZ3QcdkMmTM
	 TGe0ZV6NrMigDLv0GQ4lzhuwBGwwPIpLPtvwZZf4f3ON3D0EIDRAlhHYEugFgonR/bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZ3TMb+6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D3BA606A322;
	Fri,  4 Dec 2026 06:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZ3TMb+6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61AB01F000C2;
	Fri,  4 Dec 2026 06:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796367550;
	bh=yMAFaiSmKJZoNcrXcbt0TbR8BkQBz7nXnsYno4SNEag=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=DZ3TMb+6pS+U88of+9LRwcjUc+oqirIOHJIXi8lCfglYFqwXOWqJCU3GlhkTZkBg/
	 MkKG2brh5jBjimzEAh1jsL+5AOLbd+VcN7wjc1MO2FtQvdy0Hww4krjC+1xrCRHGKC
	 aQrK42CwFNgO98MTW8puZeXwFrwWU0GytydxGh9qNnUpMaU8MJdm1k++kqdC4D7MWJ
	 R4J/3lIe4palAEzABbhRBFjIzvzmH1hYoEVjOjL/oJiWxo+F/QoBJr5MXbQEBeQjnd
	 iBNKwI8Y7mM9fiT0kGdH3B9q8b7BE+onRkM3V5e/Ddx8oHRqExINk7+xGBJZvB6vUe
	 ymqKwjxsxmxGQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Baolu Lu <baolu.lu@linux.intel.com>, linux-coco@lists.linux.dev
Cc: baolu.lu@linux.intel.com, Alex Williamson <alex@shazbot.org>,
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
	Xu Yilun <yilun.xu@linux.intel.com>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
	patches@lists.linux.dev
Subject: Re: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
In-Reply-To: <yq5a7bhp36gc.fsf@kernel.org>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <9517555a-ca6f-4a6e-afcb-4414729ade5a@linux.intel.com>
 <yq5a7bhp36gc.fsf@kernel.org>
Date: Fri, 04 Dec 2026 12:28:57 +0530
Message-ID: <yq5a4ict351q.fsf@kernel.org>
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

Aneesh Kumar K.V <aneesh.kumar@kernel.org> writes:

> Baolu Lu <baolu.lu@linux.intel.com> writes:
>
>> On 11/25/2026 4:11 PM, Aneesh Kumar K.V (Arm) wrote:
>>> When allocating a vDEVICE or nested HWPT, IOMMUFD checks that the device
>>> and its vIOMMU use the same physical IOMMU.
>>> 
>>> The next patch adds vIOMMUs implemented by a TSM. These store a TSM
>>> pointer instead of a physical IOMMU pointer, so the same comparison
>>> cannot be used.
>>> 
>>> Add a backing field to identify vIOMMUs that use a physical IOMMU, and
>>> perform the comparison only for those vIOMMUs. All existing vIOMMUs
>>> select that value, so their behavior is unchanged.
>>> 
>>> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
>>> ---
>>>   drivers/iommu/iommufd/hw_pagetable.c | 10 ++++++----
>>>   drivers/iommu/iommufd/viommu.c       | 11 +++++++----
>>>   include/linux/iommufd.h              |  5 +++++
>>>   3 files changed, 18 insertions(+), 8 deletions(-)
>>> 
>>> diff --git a/drivers/iommu/iommufd/hw_pagetable.c b/drivers/iommu/iommufd/hw_pagetable.c
>>> index ae62db50885c..859eadf05f1d 100644
>>> --- a/drivers/iommu/iommufd/hw_pagetable.c
>>> +++ b/drivers/iommu/iommufd/hw_pagetable.c
>>> @@ -404,10 +404,12 @@ int iommufd_hwpt_alloc(struct iommufd_ucmd *ucmd)
>>>   		struct iommufd_viommu *viommu;
>>>   
>>>   		viommu = container_of(pt_obj, struct iommufd_viommu, obj);
>>> -		iommu_dev = iommufd_device_get_iommu_dev(idev);
>>> -		if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
>>> -			rc = -EINVAL;
>>> -			goto out_unlock;
>>> +		if (viommu->backing == IOMMUFD_VIOMMU_BACKING_IOMMU) {
>>> +			iommu_dev = iommufd_device_get_iommu_dev(idev);
>>> +			if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
>>> +				rc = -EINVAL;
>>> +				goto out_unlock;
>>> +			}
>>
>> What happens when viommu->backing != IOMMUFD_VIOMMU_BACKING_IOMMU? A
>> nested hwpt is not valid for such a viommu, but this code skips the
>> check and still calls iommufd_viommu_alloc_hwpt_nested(). That function
>> dereferences viommu->iommu_dev->ops, which after the next patch aliases
>> tsm_dev. How about rejecting it explicitly:
>>
>>          if (viommu->backing != IOMMUFD_VIOMMU_BACKING_IOMMU) {
>>                  rc = -EOPNOTSUPP;
>>                  goto out_unlock;
>>          }
>>
>
> I add a similar check in PATCH 16 https://patch.msgid.link/20261125081121.379481-17-aneesh.kumar@kernel.org 
> I can move that check into this patch.
>
>>
>>          iommu_dev = iommufd_device_get_iommu_dev(idev);
>>          if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
>>                  rc = -EINVAL;
>>                  goto out_unlock;
>>          }
>>
>>>   		}
>>>   		hwpt_nested = iommufd_viommu_alloc_hwpt_nested(
>>>   			viommu, cmd->flags, &user_data);
>>> diff --git a/drivers/iommu/iommufd/viommu.c b/drivers/iommu/iommufd/viommu.c
>>> index 472381b96a8e..dab499d24c45 100644
>>> --- a/drivers/iommu/iommufd/viommu.c
>>> +++ b/drivers/iommu/iommufd/viommu.c
>>> @@ -105,6 +105,7 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>>>   	 * pluggable IOMMU instance (if exists) is responsible for refcounting
>>>   	 * on its own.
>>>   	 */
>>> +	viommu->backing = IOMMUFD_VIOMMU_BACKING_IOMMU;
>>>   	viommu->iommu_dev = iommu_dev;
>>>   
>>>   	rc = ops->viommu_init(viommu, idev->dev,
>>> @@ -218,10 +219,12 @@ int iommufd_vdevice_alloc_ioctl(struct iommufd_ucmd *ucmd)
>>>   		goto out_put_idev;
>>>   	}
>>>   
>>> -	iommu_dev = iommufd_device_get_iommu_dev(idev);
>>> -	if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
>>> -		rc = -EINVAL;
>>> -		goto out_put_idev;
>>> +	if (viommu->backing == IOMMUFD_VIOMMU_BACKING_IOMMU) {
>>> +		iommu_dev = iommufd_device_get_iommu_dev(idev);
>>> +		if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
>>> +			rc = -EINVAL;
>>> +			goto out_put_idev;
>>> +		}
>>
>> Similar concern here, although a tsm-backed viommu does need vdevices,
>> so this path can't simply be rejected. Skipping the check means the core
>> accepts any idev for a tsm viommu, without verifying that the device is
>> managed by viommu->tsm_dev.
>>
>
>
> cca_vdevice_init() performs the required check. This keeps the vIOMMU
> backing validation close to where it is used. I can add a comment here
> stating that vdevice_init() must validate the vIOMMU backing tag.
>

something like

modified    drivers/iommu/iommufd/hw_pagetable.c
@@ -306,6 +306,10 @@ iommufd_viommu_alloc_hwpt_nested(struct iommufd_viommu *viommu, u32 flags,
 		return ERR_PTR(-EOPNOTSUPP);
 	if (!user_data->len)
 		return ERR_PTR(-EOPNOTSUPP);
+
+	if (viommu->backing != IOMMUFD_VIOMMU_BACKING_IOMMU)
+		return ERR_PTR(-EOPNOTSUPP);
+
 	if (!viommu->ops || !viommu->ops->alloc_domain_nested)
 		return ERR_PTR(-EOPNOTSUPP);
 

modified    drivers/iommu/iommufd/viommu.c
@@ -227,6 +227,11 @@ int iommufd_vdevice_alloc_ioctl(struct iommufd_ucmd *ucmd)
 		}
 	}
 
+	/*
+	 * vdevice_init() performs any additional device compatibility
+	 * checks required by the vIOMMU backing.
+	 */
+
 	mutex_lock(&idev->igroup->lock);
 	if (idev->destroying) {
 		rc = -ENOENT;

