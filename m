Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399642;
	b=LefkUkh1UVdQP+VjHsns3DZaOqkq5ov2v8MM3NETs6LWtT7S5BKgHTstn1yKRQYrlf9J
	 nl5pikUEFCmYXbXfikqSZUM/WpSOh7BqpEIDzjYDLrQudCRinP7kcd1M3A5Rrhi80CZLL
	 5mSd1OBZxaJ8iOCtbThNwQwxmzU56Pt783LrgE/4Dh1EF607dfX/hqIqQ1svLsjtg7B0E
	 f+Jhmy74FS/KuIB2gVubAfF4w+twMKp+KZVtbpL33KZ+e4yIfKVEsjTv+HeHg13fZv09h
	 jJ9ACcRE/qhybjMa77DmGKDbKzb7gD8MDXloVgh96zr8XUDHlLzyU+Ajtc7jPisu6og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399642;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VHsLTIeZexubb5I2YUP9sK2kOfuoccyfSpY1SAnjt/A=;
	b=OnXnzYF/0TmHVIfnBbmOIg00qIZVvgV8IwLVyyPgUcIH5bgEot3r1jo31BF965gC2NA+
	 wQ3AVdTRhDqy2ZfPRjzknSt219LRp9Z+agP3q3BakxZgbbrP0MpSbeJnU0IJLo9o22mFG
	 HyXrt9NB11Hi3I/v6nV3s6R88ttw1h0X9XHRG1qCazadQvI72alwz3AMqnvFM27cvfqE1
	 QBokJlVv+ioqHGgeEDt4AwZDhy+/hnIhYQxkT1vegvp+KjPjM6CY9iNSe3GifFuFiIK7V
	 k2+MWc3RY4UvV2bQRfs+BIc4xD58qjQdBK7VlR4h9Otun6dJOLs8+PM30UOsY+PNdxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EpkxW/me";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1D6606A31D;
	Wed, 16 Dec 2026 05:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpkxW/me
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B92E1F01562;
	Wed, 16 Dec 2026 05:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399642;
	bh=VHsLTIeZexubb5I2YUP9sK2kOfuoccyfSpY1SAnjt/A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EpkxW/meMcNXtc+yygs59z8//kvv3395zBjLM/Ikglb+ppOWtsFRhIY//IOZLhYws
	 lwgYZ/vB8029udZ7lhq8DRNmza98eNUGhkUJjlTAZQElZcNITTY7a4+FcXsT/BqWJV
	 H4rLDHIW12hk35NmH9YzBbxwmje3h+l/671CqfTaIyM3bxK50LbVXQn0YFTNULVhLK
	 +l3/kuv0rrF+K+I6w7iHF2kRTDxXwLg14OAaoU1QNgDA83sZZFFkgwVbdmDCEc9UHZ
	 UD0Uzr3cOyIMa69lij5XXrrI/CNUZY8jawHdP3++EXB5wkT3myUFkixo78y+mQjm/8
	 RIP9xOIETxEJw==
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
Subject: [PATCH v12 09/37] x86/mm: Clear memory after successful decryption transitions
Date: Wed, 16 Dec 2026 11:07:39 +0530
Message-ID: <20261216053807.127524-10-aneesh.kumar@kernel.org>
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

Clear the final mapping after __set_memory_enc_dec() succeeds.
Conversion may change the contents, so zeroing must follow the
successful transition. This applies to the common x86 wrapper, including
when no encryption change is needed.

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
index 2aea3c72dd75..17379586093e 100644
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

