Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285970;
	b=Nddn4cOcJLzMjvqQZlN4yNIlrQ01DjXta1xrg1JOPGU+wpDmBlXYJOEBvdrCQW95JflT
	 yMKRL267hQPkfmiCemwF57pafLvnCdnxv7iT21MaRDM2OdwcfQBYL05URV/9dCnSIvsN0
	 C5V40siFG2fK1uCs2KzcIua3GfIe0N6KaiYqNCexMCDXlI53g4CEyoDIZTHtpwrLchUCB
	 lcMs+SjcpiuNxrydI0mMiZvcF5apnBwHYheCR6ctNDuCZU6yGPiq3euQLv0W4FlCcF60p
	 OdxIVYQc8HLBDlnBgGz/lWYkxRyVFSPUOM07lC2diT8lvnP0TCfu0RA5OF44grEzmZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285970;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=tZm9wCARE5TVtU4Icek2RrylHUHdNAHbRq/53eY9wm8=;
	b=yNDk5fovEpI7tne0yWKRS9Klfyn0RP25voSQFYJ7XBn+QESXsJpEAJyLdyFXt2umxEuJ
	 +qccqkMik/XeikC987NrOUldFikJMju2T0Cjjp57qJFmGPrRzrUmgH1GL3iNKiJ9r6V09
	 bIiyovgSQxBTJe7SG42qw807RuLECGzu31h7oiNxxjlvBYlJyJE4WwAZWz8Og9Wr5Hfns
	 D07cRl4J1Sk6VP9p7in6p7adWtMWsi/4T8q7e2/It0vdZUHHYccxJM6Syi8ci7j2I8Wbs
	 uNy/BHXZ6iSAmjrxPIQpornZ8ZbeX7+XlLDSEmqoXiGwYE86fabODHzQGIL8oF1mcvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IM/Ppc/m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCC3606A322;
	Thu,  3 Dec 2026 08:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IM/Ppc/m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 768CD1F00893;
	Thu,  3 Dec 2026 08:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796285970;
	bh=tZm9wCARE5TVtU4Icek2RrylHUHdNAHbRq/53eY9wm8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=IM/Ppc/mf40bI+IOfjEveNJVOwfdwJgxgMixkQ6H9xuqEmm10ztd68t5WVKqmBOC5
	 17MURS9kK981CGBUQDDr3SkF8j5FtU6yr7HcTS2EYNBCYEO7D93YgA13JPNdTlstKR
	 PmbgCHRRi476qXCfZdfJbonmEu9178hq6eT6YEfcs25ucXNwAymKJ/KkYMUYnMbf6R
	 X/xagMCyz16Jf+gnv2dwuk3ZBQOzFra0u3bTBJy3Bs3KKy5QAuW9/26Nt//L4xeWEB
	 kP9mBWAoMDfw0Oyo8P3VGyQF6C5NxzqNHZq1xxBYltCHLB/5UnxQhSU7rnkWVvFW/W
	 GZlPZmeR8g/uQ==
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
	"patches@lists.linux.dev" <patches@lists.linux.dev>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Jason Gunthorpe <jgg@nvidia.com>
Subject: RE: [PATCH v10 09/18] PCI/TSM: Remove the legacy guest request
 interface
In-Reply-To: <SA2PR11MB4844593AA0FBB3F61577767F8C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-10-aneesh.kumar@kernel.org>
 <SA2PR11MB4844593AA0FBB3F61577767F8C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
Date: Thu, 03 Dec 2026 13:49:17 +0530
Message-ID: <yq5ay0a63hfe.fsf@kernel.org>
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
>> Guest TSM requests can now be dispatched through the IOMMUFD
>> IOMMU_VDEVICE_OP ioctl. Remove the PCI-device-based guest request entry
>> point, its scope enum and the corresponding PCI/TSM driver callback.
>> 
>> 
>
> IMHO since the legacy interfaces (this and bind/unbind) has no user we should
> simply remove them immediately from upstream kernel.

Are you suggesting that I send this patch separately for immediate
merging? I'm not sure there is enough urgency to justify that. Why not
remove the legacy interfaces as part of merging this series?

-aneesh
