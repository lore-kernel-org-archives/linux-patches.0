Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205400;
	b=poKQmkxRQp6KE8e3pffasQ88qYZA+hGTDm69m3xL7Gv4Zmig7v28wkZI7HBJ7ABBaAPi
	 lGHk2zF1Wbo3gpCfFOXRWTEvQEPKwbagoSvGtkTnjKQh9elsRR1o0KoQOjibz+fC25RRu
	 gmhqP49ndQYb5IsNhR/Y8Epca/3fYCGFaVMTy3JCNktRsYPrJ/CRtQX2/r+oS1Yv9sT3Q
	 V7gqnDuLlaOjoOT/L0JzIopwetv/OC+AFRsfu5nrqAU1iokzOyTMYxzdlv6Gi/rsGgB0R
	 1nod/m6F7EB4F9dW0HxcQFl0JIDv+o5Mi24cBOc0ijAy6oT4YeeJfEFCKB5qsjFOk3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205400;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UFtG7fruVku5t17JOPkBgjD6VuSRXekdSnWbQIh15j0=;
	b=n/Y5oNkhMd0jW/Jbabpb1JneikWakHuRSW0vsPjejtATnw7asilspk5xOpzEdeizh65T
	 Il1dEwtww43rep+H5pJCer/2NgZF7tCv9ZC78uIH21FdQvOHbXvWhj8hN8KouBWwUMhyl
	 i2PA9QNIDW8SOovz6D5+vcVggfU60D0NTx2U+UVyenBVOHUk8cHSBVMG3iMpbfjndiW3d
	 ue4CFrSZu/YY3fAYGA+5+y1YvoW4oik0A8k7E11eLHLqMoF5tO5iEIm8nuAbjrwzU8kqu
	 6qj1QHkvAgAz200q8lJBR2v4pww5BEABoEP8q4LyrTWFCHqPoGhzaO2KffbVefM7V/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XttGUX0x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54829606A31A;
	Wed,  2 Dec 2026 09:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XttGUX0x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 658221F00932;
	Wed,  2 Dec 2026 09:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205399;
	bh=UFtG7fruVku5t17JOPkBgjD6VuSRXekdSnWbQIh15j0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XttGUX0xvdfYxrda1tH0CFxUQfMJgI7pKO2EdvRnttQoWvf/diQLq1Yaz4yBq5nY5
	 fyZmZQ6AqLc976KvgHlJoQtoPc0RkHPXq/qPqJ1vMRMdrGan9lwXJEFDhmpVMO21P4
	 99QDS6yLwNJdtO+094nNL8EpWnf5t2lsJ9ZM0F8tE38L/UuM2ZtMP5PvErT5T6UGKm
	 U/YNRVf8r0mIvFn6V4KtAs2ObbrQj4xMBhzCpggME/8TeV7IqSmw5drR55VaGh8Iz3
	 AeEzhNb8RzmSeGWFcKsKwDxAwX9ymhcGLQsE7DGY2AChF4Ax57NEWPWdWC5TN9k4Vj
	 wfb3cIz938Ucg==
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
Subject: [PATCH v11 07/23] x86/mm: Clear memory after successful decryption transitions
Date: Wed,  2 Dec 2026 15:24:30 +0530
Message-ID: <20261202095446.2029567-8-aneesh.kumar@kernel.org>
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

Clear the final mapping after __set_memory_enc_dec() succeeds.
Conversion may change the contents, so zeroing must follow the
successful transition. This applies to the common x86 wrapper, including
when no encryption change is needed.

The VGA caller already uses set_memory_decrypted_nozero() and therefore
does not acquire this new explicit clear. Leave existing caller clears
in place until the subsequent cleanup patches.

Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: Andy Lutomirski <luto@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Borislav Petkov <bp@alien8.de>
Cc: x86@kernel.org
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/x86/mm/pat/set_memory.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
index 16f3f57f973b..bf4466ef1220 100644
--- a/arch/x86/mm/pat/set_memory.c
+++ b/arch/x86/mm/pat/set_memory.c
@@ -2545,7 +2545,17 @@ EXPORT_SYMBOL_GPL(set_memory_encrypted);
 
 int set_memory_decrypted(unsigned long addr, int numpages)
 {
-	return __set_memory_enc_dec(addr, numpages, false);
+	int ret = __set_memory_enc_dec(addr, numpages, false);
+
+	/*
+	 * Firmware may scrub pages with nonzero values during private-to-shared
+	 * conversion. Clear the final shared mapping after the transition so
+	 * that callers receive zeroed memory.
+	 */
+	if (!ret)
+		memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);
+
+	return ret;
 }
 EXPORT_SYMBOL_GPL(set_memory_decrypted);
 
-- 
2.43.0

