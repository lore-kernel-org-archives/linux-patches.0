Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399525;
	b=GWYbDKH5GAGk4HCKuoFU7angpoYoo2Up4Rs22cSFwOkExdgBjuBw/Q9yKcIbeG5FuI4D
	 1JPkdu5epY4HRkhbjk3/k5pPwSuRHAKmvosCLvpI7PEx8eUYuBJV3m3fQrZs9Vywe8fqU
	 n+YxVfe0tIa4Y2tSPFgUu5fyAcNaBmN9fpG7s0FHMNDEebkSlwEPc8GiMB1qmVTvEwwPp
	 bK5knro/7sBCmGt4KGJ5+abisPo5khlBzZQcNUsoYgv6fGiM1lUDDdimE+Fywa6Gvmo4U
	 TnlA1LSfMMPdbJZZSVZDEx4m0S7VjMI2ZbeBT+tbWEhznC/JiwnfMVyIgJZ+sNUchFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399525;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oXpnvslUJSx0oaLS7vi2ra7axentm2ee3l9Vpff4FmU=;
	b=PO1hNpAsWtoVqkufB/Cgg76cyZx5oof6Z8iL9nLHTkaanTM/hqCSKTtUVpjlAAIXsKI4
	 I8G81aVky85iKTrMUfPl5s2gLp+ln9YsdLC4Nr/cCK48Ykyi/enN7HlUc+tBVK4WFsYnB
	 qqZQq9Pj1ut89W1ratbVlkNDYamOvVOSOpIIw6Kp9OhKUsouNDDLc+zBLcqiePxEEAROF
	 wgDzEQF1JsQrYNqNSX3MtNQz6n+Chi6abeqdClbWqnzX+MkFrK/63Rl5Al+5lnqXbXq0A
	 Tkm1Xlj3DlCYevbzaPvkAeTiHeYmnt/xNnfHs3r6qDJRorLSx+6HWsyYl3I4WhOgj3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D36Mi+zg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D16606A31D;
	Wed, 16 Dec 2026 05:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D36Mi+zg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9E611F01568;
	Wed, 16 Dec 2026 05:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399525;
	bh=oXpnvslUJSx0oaLS7vi2ra7axentm2ee3l9Vpff4FmU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D36Mi+zgT9AL4FUpVgMwbJXQN2I0bSrZvvZiy98V9aYX/xAifDS6ikzwfoeSnSjzH
	 AMYIcXx73Vopq1Qt1N0oKSbDpfTVi9ie/G4RdiSCFx1YsHwheh/MCWuoe9NVq2J0UV
	 +/SU5DgKY3OFVSfAP6sUUa+2iCtGkUfSwSmdZsbjesSKY7S/zf3Ng0e5qxA9y47nVu
	 tnNTd+3ju+WDBUXfajnQnUxjHSJEROUgWyTb6/l7WdqTwV/6hRCMGf6szTBrhWl911
	 jTtpqaU7x1fKAeCediZ4ICRZbKedeAzWK6YNK6QeW/FwPqcSe1V3M5YEVdhe1M0h94
	 rnro8RbkUpuDg==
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
Subject: [PATCH v12 01/37] MAINTAINERS: Add CoCo memory sharing and encryption entry
Date: Wed, 16 Dec 2026 11:07:31 +0530
Message-ID: <20261216053807.127524-2-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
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
index 02ac35ecda70..92d1b3adfb18 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6753,6 +6753,17 @@ S:	Orphan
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

