Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399554;
	b=JAlnFSyL42OVHw0vwqu2q1TIzUiC3sP0kU3Rl7yKNKOb7nbUEl8RmIOZrjhtgtpSuqIK
	 bMyFXmb1jpDaUAAXaaes9BnitchuATEDQXvFl6WSMaLnrkES05Ug6nUmncOwPS8CEv/zP
	 7EKeHa00aqZ172cu20wx5HhGV/t5q8pkMRCpsyoG4gYCn2acTJxBAEN8l5HHz/Jl5pMcT
	 tW/Aeg0PDPjJWjcqmPhHkkW824WvcQVbqZK4VzI7ULZocoRIXfx0pjJJ2fD7OlSa0Bbu/
	 f8T7seVv0SaiVnVB2c7uHwlj5XbYHLa5Fjj1o1BvAwlkAT7+TjTpX59Kg9glVQcqbbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399554;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1+88iWM5YDdYJy8TI8/YKaUDlyFubNetG3zovPqAP7U=;
	b=Fohf9dAtsnCB3ZCIt2F/7CZ34X2IRi4DfkI7n/Xe2eyblSj/7aosw0jq1lzGvjY8f55A
	 Oocvh27zioYTgrW+9yuXvhx6gOBkJPW7hD8wYjNnkQm8y/Rdmwfo70+5YYjG0TtTeN5O8
	 0orkuW1u81vEbUYVgA/IiFyluKFAZslG7sTICAEv9J1r7sbIzrvwG5Nck3YNhxcyjcCBx
	 IJQOf0sw+3W+toaaE8S5ocjhFmsfTAn//i6vp9/GUjLulKam8qXifokuy7jTYxqI5hTku
	 QaLg72Q8jbWHqmxbyRL7M8ZKCIJeHnpeAw3h/Hfb58RHaxTtATi2Llk+pPGl1YEKaZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dl+IXuYW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4716606A31D;
	Wed, 16 Dec 2026 05:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dl+IXuYW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72D621F01562;
	Wed, 16 Dec 2026 05:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399554;
	bh=1+88iWM5YDdYJy8TI8/YKaUDlyFubNetG3zovPqAP7U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dl+IXuYWTgO2HfsFEpRC+6zvKdD+JCEa0jpRJzs03b7twxSa8r7Cb1Y1Rjp5InpOs
	 IuuSVyWYSlUyiGNQdaS/a3zCvIhgE9GogGr8B5XKC8KZiTIxEL3bLfiHXM0RoAjD19
	 nJ7i9oxCeu2BWw/hZ6UWGSKAVl8+pEWCaD5JOqVYSAzhQi2e6YqHTJ4kdFjqWVuCYo
	 NW/vhBc4fxnUVjUBr2FduGiUQvvMfnkiXfelwDQ0tVfJ1NpAWHClPm6gzw1AafPEMq
	 p0XKgQVCLOffAha0D4HTrLvFSc7E08Mt0LGHy/3Y3L86YX0bV4PFC8ZiKO4T914f+O
	 Rt4kUxatF7GPg==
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
Subject: [PATCH v12 03/37] x86/mm: Use the non-zeroing decryption helper for VGA mappings
Date: Wed, 16 Dec 2026 11:07:33 +0530
Message-ID: <20261216053807.127524-4-aneesh.kumar@kernel.org>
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

Add set_memory_decrypted_nozero() with the existing x86 decryption
behavior and use it for VGA_MAP_MEM(). Video memory needs a decrypted
mapping without an explicit memset() of the mapped range.

This prepares set_memory_decrypted() to zero memory by default before
returning.

Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Borislav Petkov <bp@alien8.de>
Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: Andy Lutomirski <luto@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: x86@kernel.org
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/x86/include/asm/set_memory.h | 1 +
 arch/x86/include/asm/vga.h        | 4 ++--
 arch/x86/mm/pat/set_memory.c      | 7 +++++++
 3 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/arch/x86/include/asm/set_memory.h b/arch/x86/include/asm/set_memory.h
index 39271a5ea925..dfac1dde3714 100644
--- a/arch/x86/include/asm/set_memory.h
+++ b/arch/x86/include/asm/set_memory.h
@@ -52,6 +52,7 @@ int set_memory_4k(unsigned long addr, int numpages);
 bool set_memory_enc_stop_conversion(void);
 int set_memory_encrypted(unsigned long addr, int numpages);
 int set_memory_decrypted(unsigned long addr, int numpages);
+int set_memory_decrypted_nozero(unsigned long addr, int numpages);
 
 int set_memory_np_noalias(unsigned long addr, int numpages);
 int set_memory_nonglobal(unsigned long addr, int numpages);
diff --git a/arch/x86/include/asm/vga.h b/arch/x86/include/asm/vga.h
index 46f9b2deab4d..e1e91dfa399d 100644
--- a/arch/x86/include/asm/vga.h
+++ b/arch/x86/include/asm/vga.h
@@ -14,7 +14,7 @@
  *	On the PC, we can just recalculate addresses and then
  *	access the videoram directly without any black magic.
  *	To support memory encryption however, we need to access
- *	the videoram as decrypted memory.
+ *	the videoram as decrypted memory without clearing its contents.
  */
 
 #define VGA_MAP_MEM(x, s)					\
@@ -22,7 +22,7 @@
 	unsigned long start = (unsigned long)phys_to_virt(x);	\
 								\
 	if (IS_ENABLED(CONFIG_AMD_MEM_ENCRYPT))			\
-		set_memory_decrypted(start, (s) >> PAGE_SHIFT);	\
+		set_memory_decrypted_nozero(start, (s) >> PAGE_SHIFT);	\
 								\
 	start;							\
 })
diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
index b1d5c5a0ffb4..2aea3c72dd75 100644
--- a/arch/x86/mm/pat/set_memory.c
+++ b/arch/x86/mm/pat/set_memory.c
@@ -2549,6 +2549,13 @@ int set_memory_decrypted(unsigned long addr, int numpages)
 }
 EXPORT_SYMBOL_GPL(set_memory_decrypted);
 
+/* Change the encryption mapping without explicitly clearing memory. */
+int set_memory_decrypted_nozero(unsigned long addr, int numpages)
+{
+	return __set_memory_enc_dec(addr, numpages, false);
+}
+EXPORT_SYMBOL_GPL(set_memory_decrypted_nozero);
+
 int set_pages_uc(struct page *page, int numpages)
 {
 	unsigned long addr = (unsigned long)page_address(page);
-- 
2.43.0

