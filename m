Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282133;
	b=jlQ2Yvul1/AGvIod1DSsWAByFP2Nq4UXtuYvPFAseNkzotwtxQr6PW72/HcBpgxOdDcL
	 0SsJZf69pCSe7nvzZFJp4rrUuzyTXEaxwAw3P+iuCjM/42AOWN4Cyr72NtgPfMJDIGc9X
	 wICWx2OTR7a2p5LvWAUX1BlhpPPQ6Mx+kn95Huy5kjulalSlWOzOmAulkr+WyY3IR3RzQ
	 WF/c0W/jx655d3o5RkADmIFpp4Bro9tGcohQ/2357w578bxRTGlBIEzihyHQLuc7Ppt9M
	 tEhB8b+mvJXFdK81Nyvk8fB/NwMh8WC43ATtUYCwU2f/cqvGVtlz7LHAbUP4rkE38rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282133;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=fBzxVtXznoV5vEcynZXukC69DEl2Lp1TfDv8bs9/EFc=;
	b=oljA6LlvE3j3/P9OfwlS677LLbpqmVPO6jKxnArymr1824r+1NiLUOlwFj2z8r7WK4uq
	 Ovjjyq6AE8f7h6LF9p0gNEg3KtrmqG98RDA794Uy1g1ctLVWSsCkKzKIhzojCOM22EJh/
	 A64dU3tVOT/CBI013QAWMOLZieywvfl0ZgDd39GdJilT5adXfufN1JRCEBATwN3SfRt9s
	 qVybLdQiFCoXJ+wbk506byAzcqoVp+x22LzPDrsZHnb5OhwhbNVWiAIsKS4o2a4rBX9cT
	 ZOhFQGSxQY4UWLOMf6bDRY+BkHKolGjBsViyZVnfvAaGSB1GC/lOxjDnIIrcSKIF6RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FX0SsAcX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED9E606A332;
	Thu,  3 Dec 2026 07:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FX0SsAcX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B8921F00893;
	Thu,  3 Dec 2026 07:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796282133;
	bh=fBzxVtXznoV5vEcynZXukC69DEl2Lp1TfDv8bs9/EFc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=FX0SsAcXQX6z65s9WvBOrRqoqV7TM+j1Q84dKfZ/4RSnn2hkFk60WYXDwRmyNToV/
	 ByIBJn558rVLx6Zp9mVWVAfEFevOjH+Y5wlwpD4Do8K+otRQoiw+hqD0860k7Zb1am
	 M9VoBM0nDYDmdUqyOBmI0ku+1Wc17KL0bsozh7NnqD+UQYqC4mALXNpAfXlWfcUM3W
	 /XY71eUuHHgcXiH2GpiL/nReapi3e/xlZAD09oyufFG6MgZJF/45yelZ+ox7J3vwUW
	 6xDHPDlmpXiaBQkzavfanK40/wrg97wT+YvWZcl8dUxb52fEx93Dqvnuqn7+kCtENQ
	 ImqImKRlqxGIQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: "Tian, Kevin" <kevin.tian@intel.com>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>
Cc: Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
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
	Tom Lendacky <thomas.lendacky@amd.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: RE: [PATCH v10 00/18] iommufd: TSM-backed virtual IOMMUs for
 confidential guests
In-Reply-To: <CO1PR11MB48358B0901B2AC99625A48038C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <CO1PR11MB48358B0901B2AC99625A48038C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
Date: Thu, 03 Dec 2026 12:45:15 +0530
Message-ID: <yq5a4icu4yyk.fsf@kernel.org>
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

"Tian, Kevin" <kevin.tian@intel.com> writes:

>> From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
>> Sent: Wednesday, November 25, 2026 4:11 PM
>> 
>> This series adds IOMMUFD and PCI/TSM infrastructure for assigning PCI
>> devices to confidential guests. A TEE Security Manager (TSM) can provide a
>> virtual IOMMU (vIOMMU), and an IOMMUFD vDEVICE object represents a
>> physical
>> device within that virtual IOMMU.
>> 
>> The series adds a common framework for operations on vDEVICE objects and
>> updates lifetime management to keep the VM and device-security resources
>> available while those objects are in use.
>> 
>> The Arm CCA backend is provided in a separate series, together with
>> operations for TEE Device Interface Security Protocol (TDISP) state changes
>> and access to cached device-attestation objects.
>> 
>> The full series, including the Arm CCA backend, is available at:
>> 
>>   https://git.gitlab.arm.com/linux-arm/linux-cca.git
>>   branch: cca/topics/7.4/cca-da-integration-v2
>> 
>> Notes:
>> * Codex was used to assist with commit message formatting and code
>>   rearrangement.
>> 
>> Changes from v9:
>> https://lore.kernel.org/all/20261116081935.85372-1-
>> aneesh.kumar@kernel.org
>> * Split the PCI/TSM get/put helpers from removal of the legacy bind/unbind
>>   interface.
>> * Split the TSM lookup/reference helpers from their IOMMUFD
>>   callers
>> * Replace allocated PCI/TSM contexts with get/put helpers that update the
>>   DSM user count on PF0. Remove unused context accessors and
>>   pci_tsm_is_configured().
>> * Add a tagged union for the physical IOMMU and TSM pointers in a
>> vIOMMU.
>> 
>
> I think this is respun too quickly. As Jason pointed out there are many dependencies
> here, so it's still far from landing. It would be better to allow more time between
> versions to ensure receiving as much feedback as possible from key stakeholders
>  (Jason, Alexey, etc.)
>

One reason for the quick respin was to accommodate feedback from related
discussions in other threads. The last two patches and their locking
will be simplified further based on:

https://patch.msgid.link/20261123083337.2731019-9-aneesh.kumar@kernel.org

So you can skip reviewing those patches for now.

-aneesh
