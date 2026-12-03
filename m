Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286933;
	b=aDpN7HaRQ9REpyJgCIEbv/IlSvBxFlcuYR5EJu+WT74PQ+UJy3G80rx5gqW1idyDK0q3
	 y/9COZf4ltsSuZbzNWddywer+zcCT8ZHWGEGXT04wEkX5OrLpKcz1CDiNFgqL2KAwhUKo
	 fVD0Z11QXIbPdSyxuiCV9WN8SZFiRyFFzOOOHocTV23fzPN1O1dDbQNFdpR0Mr2PapoPw
	 0K4ryLYEa3U7Rkn5+fY0CFR8mlkAPyoMk9vz6kI5kmQh6YFNvuv3EBSaltpfkoa8xn9Ly
	 HLniUc61tDYDACbxQ89KzQ4hb6Ir4fkwpupCjnM3nC7UbttOhGqqRqWsPbMDbpiHgTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286933;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=CYrU5pb9wrUnI4Zlc9WXiiPrmH+d8ekRS5qOCpF70cI=;
	b=AUKZlgtBPP5GO2qN67FqY4fzHX9bfZt67W7Ayxd8euIs1846JxBVi6Rj/GOS2rzR3tkF
	 rIOmYUyv9C/tJ6wSff3ZosUDNg9qtThAklRPqR2nqtP7tT9JQOjzbK+CvJ1BtD7PpHlUP
	 eqxnvlA811Iq602HF1FP6g1znA4tsxITQmmpnTmC0p/yEEa22NMrkxLZn4KdYn3EgSZLi
	 +/c3GvodWeYOfjVGs7wJjfsWJ/D+VFcLLf7IjfUuMM5oRKwgTjx2l/MMkkvua2eLmAM6G
	 Hbqh5z/MoxvL42GQCo5ZiKks2ffOutJRrWRq2rwSx+8v56HE+vFvnwXptypWnlogxLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mLa/TqUD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B56D606A322;
	Thu,  3 Dec 2026 08:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLa/TqUD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A59A1F00899;
	Thu,  3 Dec 2026 08:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286933;
	bh=CYrU5pb9wrUnI4Zlc9WXiiPrmH+d8ekRS5qOCpF70cI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=mLa/TqUDrikC/TvOx7hV4fFp2Bgi+dGuOVaP+twLbBEspnAAIDk45TcdNYnurfyya
	 TqhsTMa6SqZK3onbPz2hlz0bpwzFVx32qDJBToMQPSTH9qAUPsdaoSkj9KIn/pKbrR
	 4dWd9Iu+og0fw7X8nACpsblNTImbJ8yBT/xq3xl1Xef8YnUbnny6aamydl5oCs6iAz
	 JSyzojdjf2ADN1/QFi2xXLpVbDMDY0AVfwWR/Pwp8LgzFdkWAl1wICLdf2q/If4+EQ
	 VWTZCd/aswIY96D09vPQKiTfBAqqRoiv9G7Dtsv1bhYQLTAd9X9yiGGEAh+gHAA/Oh
	 uX3h2X0+QiKyw==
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
Subject: Re: [PATCH v10 15/18] iommufd/viommu: Allow PCI TSM backends to
 provide vIOMMU operations
In-Reply-To: <35260315-ca61-43be-b092-b5f3cef78f5f@linux.intel.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-16-aneesh.kumar@kernel.org>
 <35260315-ca61-43be-b092-b5f3cef78f5f@linux.intel.com>
Date: Thu, 03 Dec 2026 14:05:20 +0530
Message-ID: <yq5amrqm3gon.fsf@kernel.org>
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

Baolu Lu <baolu.lu@linux.intel.com> writes:

> On 11/25/2026 4:11 PM, Aneesh Kumar K.V (Arm) wrote:
>> Allow VIOMMU_ALLOC to use the TSM lookup helpers and query its vIOMMU
>> operations before falling back to the physical IOMMU driver.
>> 
>> Add the PCI TSM viommu_get_ops callback and tsm_viommu_get_ops() helper
>> to query operations for a requested vIOMMU type.
>> 
>> Add a TSM backing tag and store iommu_dev and tsm_dev in a union.
>
> [...]
>
>> diff --git a/drivers/iommu/iommufd/viommu.c b/drivers/iommu/iommufd/viommu.c
>> index dab499d24c45..909ef86f39a9 100644
>> --- a/drivers/iommu/iommufd/viommu.c
>> +++ b/drivers/iommu/iommufd/viommu.c
>> @@ -15,6 +15,10 @@ void iommufd_viommu_destroy(struct iommufd_object *obj)
>>   
>>   	if (viommu->ops && viommu->ops->destroy)
>>   		viommu->ops->destroy(viommu);
>> +
>> +	if (viommu->backing == IOMMUFD_VIOMMU_BACKING_TSM)
>> +		tsm_put_device(viommu->tsm_dev);
>> +
>>   	refcount_dec(&viommu->hwpt->common.obj.users);
>>   	if (viommu->kvm_file)
>>   		fput(viommu->kvm_file);
>> @@ -32,7 +36,7 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>>   	struct iommufd_hwpt_paging *hwpt_paging;
>>   	struct iommufd_viommu *viommu;
>>   	struct iommufd_device *idev;
>> -	struct iommu_device *iommu_dev;
>> +	struct iommu_device *iommu_dev = NULL;
>>   	const struct iommufd_viommu_ops *ops;
>>   	size_t viommu_size;
>>   	int rc;
>> @@ -44,20 +48,38 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>>   	if (IS_ERR(idev))
>>   		return PTR_ERR(idev);
>>   
>> -	iommu_dev = iommufd_device_get_iommu_dev(idev);
>> -	if (!iommu_dev) {
>> -		rc = -EOPNOTSUPP;
>> +	struct tsm_dev *tsm_dev __free(tsm_put_device) = tsm_get_device(idev->dev);
>
> cleanup.h asks that goto-based unwinding and __free() not be mixed in
> the same function.
>

As I mentioned in my reply to sashiko email, a patch was not folded in.
I will fix this in the next revision.

>
>> +	if (IS_ERR(tsm_dev)) {
>> +		rc = PTR_ERR(tsm_dev);
>>   		goto out_put_idev;
>>   	}
>> -	if (!iommu_dev->ops->get_viommu_ops) {
>> -		rc = -EOPNOTSUPP;
>> +
>> +	if (tsm_dev)
>> +		ops = tsm_viommu_get_ops(tsm_dev, idev->dev, cmd->type);
>> +	else
>> +		ops = NULL;
>> +
>> +	if (IS_ERR(ops)) {
>> +		rc = PTR_ERR(ops);
>>   		goto out_put_idev;
>>   	}
>
> tsm_viommu_get_ops() returns ops or NULL, and it never returns an error
> pointer itself, but above caller only checks IS_ERR(ops).
>

But that is expected. The intended flow is:

		ops = tsm_viommu_get_ops(tsm_dev, idev->dev, cmd->type);
                if (IS_ERR(ops))
                        return error;
                if (!ops)
               		ops = iommu_dev->ops->get_viommu_ops(idev->dev, cmd->type);


>
>> -	ops = iommu_dev->ops->get_viommu_ops(idev->dev, cmd->type);
>> +
>>   	if (!ops) {
>> -		rc = -EOPNOTSUPP;
>> -		goto out_put_idev;
>> +		tsm_put_device(no_free_ptr(tsm_dev));
>> +

 [ ... 77 lines skipped ... ] 

>> + *
>>    * This operations are mutually exclusive either a tsm_dev instance
>>    * manages physical link properties or it manages function security
>>    * states like TDISP lock/unlock.
>>    */
>>   struct pci_tsm_ops {
>>   	struct module *owner;
>> +	const struct iommufd_viommu_ops *(*viommu_get_ops)(
>> +		struct device *dev, enum iommu_viommu_type type);
>
> This is a host operation, so it would better sit inside link_ops than at
> the top level?
>

Will move it to link_ops in the next revision.


-aneesh
