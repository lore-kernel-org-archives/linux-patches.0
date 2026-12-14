Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261481;
	b=lz0e/sytXo/YOhdGLieXBwUPC7jSjt2evGDphrbKAXSf9CDCMzW/Z9ubnovHwAZ0DSGs
	 sJcxUyXw5k8fK7vdX5ErZ+SpEEPdC/LWDA2oKKGUObbQyhuyK1D/9Gyh2MzrDQKO5pvxf
	 Re3/pmW2CvrzkMvIRqfsupGxJpfRGpirdS0SmyhdeeIzdjyD0biE2/eYAegPIGuUAvqXE
	 PFLSDGi6hV+hf9VQ+gyFX2VNiYzonB7YLnTRn+tUL6Kcap2CNG7LMr1V7mR3u7GoDMqLi
	 b36Y04NhfRe620ZTv1xzgrZbFE7ox3vO/SpWUZMi6uUoz+RszvQsFraH1srJg9Eoa7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UEMlglhpo9nalEpuemmtc6ivDMUVORcwMg46EoLOLK0=;
	b=s3QZZ1btLu+bkKrCr8eaOyNFdd6yIzwLYtQQdlsDNOft22MLxqNN4KX71hxOZ53BDLbm
	 qAAEwVU/OcAvJ0B043Ai/WMRtfsah1+FP9Eu+VHcd6KSFarw49JKanBloejE1yjvqvY2N
	 mkR1sgisQywAonls5e3tw9e5C4s6N+Ehe3gX+u8wphYIe0Vh0lVsMWH4RSNTGqThE/HFM
	 5Oeqz8XNc+c0jiViclwYHKNtJFCzEzVP6neM5qWQ9kEK7hcnZMiodnfEWnyznmW+YJu+I
	 59LXowZ4tbA5fhe15mIq/ql5zW7I+1EgA7lykLnLa+I+rW6wqfy/WpNBobl1KwLotOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGCg6iA6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7107E606A327;
	Mon, 14 Dec 2026 15:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGCg6iA6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA6231F00936;
	Mon, 14 Dec 2026 15:17:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261480;
	bh=UEMlglhpo9nalEpuemmtc6ivDMUVORcwMg46EoLOLK0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aGCg6iA6Xb+w8GCTaD7Iyvk0zCDVmPBSLr9kWiA7juaxQTKqx51kapgTa31s4BV0b
	 ZXSf4jeJOkHQNLuQo45Vp0Gi20X+31CE8ZrwBvoCCJdEmsHQxBP1SxOdGvA42pxFCF
	 EgzFonDasLqC43Nplo1KCsiDV+NmvUQh74m96NvdH8cSGP+AJ0Wx7nW4ASZWsn4yZJ
	 WQwv4IQoumYA60vVqcuGf2m7vfUO1kZIranx+r57kr9WrckzOQEmG2G+nNAzsTKDoI
	 jfKu8RHkOrwC8hizizNZemz8vvXzeWCvXRz9/RDp4sbzcl1lUTfRziviXxh+pY3sB0
	 Vt6Qdt+T4yTkA==
From: Will Deacon <will@kernel.org>
To: iommu@lists.linux.dev,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Robin Murphy <robin.murphy@arm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	David Matlack <dmatlack@google.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	patches@lists.linux.dev,
	Pranjal Shrivastava <praan@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Mostafa Saleh <smostafa@google.com>
Subject: Re: [PATCH v9 0/2] Organize the SMMUv3 invalidation flow so iommupt can use it
Date: Mon, 14 Dec 2026 15:16:58 +0000
Message-ID: <179724879321.266379.16499102502586830541.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <0-v9-e1637b95096d+d83ffe-smmu_tlbi_jgg@nvidia.com>
References: <0-v9-e1637b95096d+d83ffe-smmu_tlbi_jgg@nvidia.com>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Fri, 09 Oct 2026 17:14:16 -0300, Jason Gunthorpe wrote:
> This is the last two patches Will didn't pick up from this series
> 
> See the original cover letter at:
> 
>  https://patch.msgid.link/r/0-v8-1eaaed5e0433+3d3d2d-smmu_tlbi_jgg@nvidia.com
> 
> v9:
>  - Rename arm_smmu_compute_ttl() to arm_smmu_compute_range_ttl() for
>    clarity
>  - Fix the arm_smmu_tlb_inv_walk() to compute
>       tlbi.table_levels_bitmap = GENMASK(level, 1);
>    To be clear what the call contract is
>  - No functional change, rebase on latest smmu/updates
> v8: https://patch.msgid.link/r/0-v8-1eaaed5e0433+3d3d2d-smmu_tlbi_jgg@nvidia.com
>  - Revise some comments/commit messages
>  - Rebase onto smmu/updates and resolve a conflict
> v7: https://patch.msgid.link/r/0-v7-e84261bbe7cd+2ea80b-smmu_tlbi_jgg@nvidia.com
>  - Remove "RIL" in favor of "range inv" or "range invalidate"
>  - No functional change, only renames, reflows, etc.
> v6: https://patch.msgid.link/r/0-v6-9cd17417d355+281836-smmu_tlbi_jgg@nvidia.com
>  - Rebase to v7.3-rc3
>  - Add helpers arm_smmu_pt_level_to_lg2sz(), arm_smmu_pt_lg2sz_to_level(),
>    arm_smmu_range_inv_calc_scale(), arm_smmu_range_inv_calc_num()
>  - Remove unused leaf_only
>  - Combine has_range_inv and range_inv_scale_max
>  - Clarify comment on arm_smmu_iotlb_sync()
> v5: https://patch.msgid.link/r/0-v5-b810cf379bfc+13d738-smmu_tlbi_jgg@nvidia.com
>  - Rebase to v7.3-rc1
>  - Fix the SVA CONT errata interaction
>  - Remove over invalidation, instead use two overlapping range invalidations
>  - Reflow patches around the errata work around
>  - Fix a race when eliding INV_TYPE_S2_VMID_S1_CLEAR
> v4: https://patch.msgid.link/r/0-v4-1802653d8886+492-smmu_tlbi_jgg@nvidia.com
>  - Rebase on latest smmu branch (accomodate already merged IDR5_DS changes)
>  - Fix iopte_size typo in interior patches
>  - Tidy arm_smmu_ttl_addr_align() some more
> v3: https://patch.msgid.link/r/0-v3-4e7f64f4e094+85e-smmu_tlbi_jgg@nvidia.com
>  - Carry the base translation granule in the TLBI description and pass the
>    domain separately
>  - Invalidate the leaves when doing a table invalidation too, corrects a
>    missed invalidation but means we don't do anything about the duplicate
>    invalidations.
>  - Simplify the control flow in a few places
>  - Clarify the TTL derivation and accomodate DS
> v2: https://patch.msgid.link/r/0-v2-43074a57a53a+fb95-smmu_tlbi_jgg@nvidia.com
>  - Rebase to v7.2-rc1
> v1: https://lore.kernel.org/all/0-v1-5b1ac97a5403+6588f-smmu_tlbi_jgg@nvidia.com/
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/2] iommu/arm-smmu-v3: Change how the tlbi describes the invalidation
      https://git.kernel.org/iommu/c/7ee96fdb091f
[2/2] iommu/arm-smmu-v3: Support the DS expansion of range invalidation SCALE
      https://git.kernel.org/iommu/c/241a0b590308

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
