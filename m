Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399583;
	b=DUzxOwEdey/H/7PeY2V6UMuWT9GCRveF06B146CvmA0EP1NBOy0pyuGGcfPZH+kWokEF
	 THq7jR57Xo58j1422KS1KRvZpz/rEPTuQCP5KQecRoZghwJVWeduqaWcUSqFl5rDI9DQs
	 9pUQXjzGZEmJ+9OtUCrf4s41OFQi04887biIQsvMdT8Av1xVs9ZMTCrlsk5pr0zE+m9u2
	 nsKe/fnkzy0/gpf+ScpXrafcWJE0Q1KF5GDSGJr3zOlFaiaJDcLFKJUvMgKjCCOZYtT1V
	 /1Top8jy74u0VK/39AWAXomHOSbinIR814QBylN4W72Gz2GJQKawZJNo+LGAfDO0OIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399583;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FlkQyuR4+McvuxWLS5Lp5NlWtzDB1aXeUnjIH9C+kwc=;
	b=jcyGt00KCOYC9fSmXNMhP3S+5198lllWLBgjs0wzIK4o9vQC/ZZ4pvh7hak7Cs0taGWr
	 dj9PxTi5zOqoec1cOnXfRTpNj26IEIvPhzGh6c6jkiafZxkzVtPElI+8sfbncEQalhHi4
	 jsPP9eDlGWM+n31WpRuy+oOyhenKYrD4DFEWY9sMHJAEyjxS+/9dOVyQpt/D5Ff37I+Iq
	 foGtlJBCJYWtuObtnY7ag94AKf5gF8Mh0x8ofXi+3mh+TQuUJ5Vw2WSbniXIjs26fPGj/
	 Wg5gyJHdVMgUfrDuyXpuAul+RlXwafDq6xSh+nKV3M2cOCQAYA8j60VIdme60sFUnnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MR8KOH9d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82A4606A31D;
	Wed, 16 Dec 2026 05:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MR8KOH9d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B90741F00936;
	Wed, 16 Dec 2026 05:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399583;
	bh=FlkQyuR4+McvuxWLS5Lp5NlWtzDB1aXeUnjIH9C+kwc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MR8KOH9d3lfRkPEi03UEBNlto0u+Pt+QkfIiRCKaH9djlq89qKW60sm0OH+5FN9WF
	 Xh6rRG5C5laL1ZL0A0hMaopKGG9Xe2trNxS9wWro54/Wy6ZYc5zJwrgMAcVt5ngzip
	 h28gCNpM3AjY4aI/m9Fgpimy4c3kpN9itwf/Alz2sCna7uORbU0Z8s3LWcuvJuQSnq
	 YQgbX3ys+Mvz+tkUhBJ3bF4WBdRlIWRUhCJsOVUNI849S+XGhz1jMUmZWBJprqOj9K
	 Dr+DQnEwXgR5xbbVeqf+wdoSC9opBzE8fFEB39DlhdF67SN1nVPZ7Uw4rcaI/bsP8y
	 rwh6eh9EF/pEQ==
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
Subject: [PATCH v12 05/37] powerpc/pseries: Clear memory after making it shared
Date: Wed, 16 Dec 2026 11:07:35 +0530
Message-ID: <20261216053807.127524-6-aneesh.kumar@kernel.org>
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

Clear the final shared mapping after uv_share_page(). Firmware may scrub
memory with nonzero values during conversion, so clearing before sharing
would not guarantee a zeroed result. Also clear the range when memory
encryption is inactive.

Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/powerpc/platforms/pseries/svm.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/svm.c b/arch/powerpc/platforms/pseries/svm.c
index 7a403dbd35ee..0970f1fb76d7 100644
--- a/arch/powerpc/platforms/pseries/svm.c
+++ b/arch/powerpc/platforms/pseries/svm.c
@@ -9,6 +9,7 @@
 #include <linux/mm.h>
 #include <linux/memblock.h>
 #include <linux/mem_encrypt.h>
+#include <linux/string.h>
 #include <linux/cc_platform.h>
 #include <asm/machdep.h>
 #include <asm/svm.h>
@@ -53,13 +54,17 @@ int set_memory_encrypted(unsigned long addr, int numpages)
 
 int set_memory_decrypted(unsigned long addr, int numpages)
 {
-	if (!cc_platform_has(CC_ATTR_MEM_ENCRYPT))
-		return 0;
-
 	if (!PAGE_ALIGNED(addr))
 		return -EINVAL;
 
-	uv_share_page(PHYS_PFN(__pa(addr)), numpages);
+	if (cc_platform_has(CC_ATTR_MEM_ENCRYPT))
+		uv_share_page(PHYS_PFN(__pa(addr)), numpages);
+	/*
+	 * Firmware may scrub pages with nonzero values during
+	 * private-to-shared conversion. Clear the final shared mapping
+	 * after the transition so that callers receive zeroed memory.
+	 */
+	memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);
 
 	return 0;
 }
-- 
2.43.0

