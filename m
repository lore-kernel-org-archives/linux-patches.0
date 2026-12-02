Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205318;
	b=ixjDjMJIF4Werdi4xOQ4OOsOsUDMXDH1J7R7rh6oXD623/8/bhqJ4lF+616ykuE8Oeno
	 8rRcOcjhBW18/SSSjWRZOm30yOJpXkH23ihwddXmnumFzo5B1UJj+J89LQcDHKZRp/sHw
	 P8eTb2rMT6Ft2f2FOdTe6vFYNLAy69e/A5NbVRt8KfWWr9Et2U7Gw/ofg5FrQecOhX1yL
	 uXsgLJjLbt0ukkK2mjJZiS4dOk8mbfozOBCroHV891xXXFbfqOyzn9g4nNVn1pzI1dUB6
	 cgGCIxRszga/a2jLW54D4nnKWJkFMjQZg1mRNUq7q9Lc+/O7N16N6yJsDk8Ykvle7UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205318;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GihC3SF3CBhQN5zWuujmhjcJNqiatb48rh5wyuyp3zw=;
	b=kZ2g/b89hcnfyoN6Z0dBz5UZMyCFSTWonpuhPqpTsvFzlp19hJ15KOPM5Kg7Nx3dcenm
	 b8I229evW5qDtLKytDvTD4G1HzeaPyD/AwCEDq619QfNJY/fFv8wEFRW/Nt3DRec+KkzP
	 AZZ2kvyuM71YRWrrAuxCYEYB8kfl9FA0smp3UnrndpFrrBdryyUz5j9mteYO40N7lpdiF
	 1L2wAY6MSoVuYeDqh02SU1kzaAPPbBsJcXJMguAFEJNC8GaKUknzSFSmPeoLRBhd8fuuT
	 QOJJdq4VoQkJjrVMl6TX1zopAuPyc37IPdqUt+KUNJSNNBMz2DxnDLyyQx/8HjP4ZgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qy6I/6Wb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A986E606A329;
	Wed,  2 Dec 2026 09:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qy6I/6Wb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2185F1F0092B;
	Wed,  2 Dec 2026 09:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205318;
	bh=GihC3SF3CBhQN5zWuujmhjcJNqiatb48rh5wyuyp3zw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qy6I/6Wb5Xp5I1eQlKaMv77qoQkRyj7+UsnXpbMpy6sthJyZb0JnF8S/duIH3xIRb
	 EReqOhGIeBiXZ3jQ6HrKMPu+xLXPvcUPp34tJ8wXcxX9pQ1EDA0BUNsz6Whb7N54h+
	 x5srZE8N2Loz96mOV3/iM1ox3ku67JuM9u/er+qDpcLVVCuZNRWJ4fTOhbuugEp8+g
	 9U5Zdqfnl2hrUFTjKSVzS8YzOd7rFTAYPk9x83JM6RCQZic9zGH3i0K82f4Ssf+jeY
	 g614bUAPjnfxBQAu4cMAOOyQj3+o3mW/uXbbH5OUj7MyleM+w+3Pv4kfLPUkuA1Ks+
	 Ui1vbNvEd5MyA==
From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
To: linux-coco@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	x86@kernel.org,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	patches@lists.linux.dev
Subject: [PATCH v11 01/23] MAINTAINERS: Add CoCo memory sharing and encryption entry
Date: Wed,  2 Dec 2026 15:24:24 +0530
Message-ID: <20261202095446.2029567-2-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

include/linux/cc_platform.h and include/linux/mem_encrypt.h do not have
a specific MAINTAINERS entry. Add a CoCo memory sharing and encryption
entry and list both linux-coco and linux-mm for these common interfaces.

The following patch introduces the CoCo shared-memory allocator and adds
its files to this entry, keeping the related interfaces together. For
now, use the same maintainers and reviewer as the TSM entry.

Leave include/linux/set_memory.h out because most of that header covers
page permissions and cacheability.

Link: https://lore.kernel.org/r/awQgDYK2Bq0QGpNU@arm.com
Suggested-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 3ed1991cac46..4cadc468d28d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6754,6 +6754,17 @@ S:	Orphan
 W:	http://accessrunner.sourceforge.net/
 F:	drivers/usb/atm/cxacru.c
 
+CONFIDENTIAL COMPUTING MEMORY SHARING AND ENCRYPTION
+M:	Alexey Kardashevskiy <aik@amd.com>
+M:	Aneesh Kumar K.V <aneesh.kumar@kernel.org>
+M:	Jason Gunthorpe <jgg@nvidia.com>
+R:	Lukas Wunner <lukas@wunner.de>
+L:	linux-coco@lists.linux.dev
+L:	linux-mm@kvack.org
+S:	Maintained
+F:	include/linux/cc_platform.h
+F:	include/linux/mem_encrypt.h
+
 CONFIDENTIAL COMPUTING THREAT MODEL FOR X86 VIRTUALIZATION (SNP/TDX)
 M:	Elena Reshetova <elena.reshetova@intel.com>
 M:	Carlos Bilbao <carlos.bilbao@kernel.org>
-- 
2.43.0

