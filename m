Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870175;
	b=5Vsgf1UoOCEjLoQOSEM6vWzVoKRhjR6WBKOfIraNCwdEo2PQRgqryFt9M3wvBBWLdI4L
	 o2P7SleZNsuC5vFGjYh00VskrMq19x+JlmWbiovKy6XwC+Tpq89IOaIqVOQpDRoSEvwGj
	 me80XLxD5xTiyKtl5f8GILO5ej8dCrU+V0tsUOXBn/JIk6gEDGvO/8GGAs9Y2b+MEGuD9
	 oPOUGTsiDLjo//0zgMrYwC2JDqG2stuIfteJv3ZX4zGeLGvUEGBcV0lCIgCsfPeyg4MwR
	 KnUffEngl/Z/iTk6MtuiONIUFk0iS2j5hHW3pGIc2Eq+usOoL7U19NmYBggP/oAR8yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870175;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cXtMJMAs3TBp01y+TdO42cLnyvF9Xikt63SZRl9ja5Q=;
	b=CAiLLKmmmYwYBNNOQWanesB8OXf6rau/iEteEjCdefLsprWvjJ6+au4nWP1IGJ8FM+Bf
	 /LAs48JMRu3YSTjnn+A1+fALgPJGoao0yme8l5lJFcI07CZVP7xKD2mlLqMoPlDTEiaQU
	 FeeM+4a+MC2aKaDo/nH+oNv+w/E3WeHy48aetghzM8qs4uW2NahYbfiSQLMxU7rqiuI4c
	 9lI+I8R/noekZURuuRlLVhFEaf3l70ZJnplCZc23xeP5uDncUBfsvtNL0DLvn/o8Lbu77
	 BREDkiIoXlB2DeOadXgq/sQHxapoW7STBfqOLy3bAgm1x6/x4Fk3pcIHcuNObym+vRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tAJtxMh4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6504606A31A;
	Mon, 21 Dec 2026 16:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tAJtxMh4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9D701F000D9;
	Mon, 21 Dec 2026 16:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870175;
	bh=cXtMJMAs3TBp01y+TdO42cLnyvF9Xikt63SZRl9ja5Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tAJtxMh41m9ziGR+TBM0oUHQmgmJHKgf3tHtr8UzeEhH4Aa/lZsYvbnXOOBmLBmwD
	 odpRRnD/vI0ZJA0Ngt7qOGzgv08fiwDQERy1kOXbAdj0Xx1p5st/mUJPlN6eSo61gQ
	 kcItL7g6T46zF7mzefgr5zxAOZwC+s8UJu/GkfYE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 332/336] KVM: arm64: Fix THP block mapping when the PMD level is folded
Date: Mon, 21 Dec 2026 16:54:33 +0100
Message-ID: <20261221155111.105569983@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Fuad Tabba <fuad.tabba@linux.dev>

[ Upstream commit fb92b5981ae3c0c2ecea37c234c73d821cfff005 ]

When a THP backs guest memory, transparent_hugepage_adjust() rounds the
faulting gfn and pfn down to the THP's first page, and KVM maps the
whole THP with a PMD_SIZE block. However, the rounding uses a mask of
PTRS_PER_PMD - 1, and PTRS_PER_PMD is 1 when the PMD level is folded
(64K pages with a 42-bit VA, or 16K pages with a 36-bit VA). KVM then
maps PMD_SIZE worth of pages starting at the faulting page, and the
guest gets the host memory that follows the THP. With pKVM, the
hypervisor rejects the unaligned block, so the guest doesn't get that
memory.

Before the conversion to the generic page-table API, the unrounded pfn
went into a block descriptor, where the address bits below the block
size aren't part of the output address, so only the THP was mapped.

Round to PMD_SIZE >> PAGE_SHIFT pages instead.

Fixes: 6f745f1bb5bf2 ("KVM: arm64: Convert user_mem_abort() to generic page-table API")
Cc: stable@vger.kernel.org
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
Link: https://patch.msgid.link/20261123103505.1006067-2-fuad.tabba@linux.dev
Signed-off-by: Marc Zyngier <maz@kernel.org>
[ sashal: Omitted the GFN alignment change because the guest address is already aligned with PMD_MASK. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/kvm/mmu.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1396,7 +1396,7 @@ transparent_hugepage_adjust(struct kvm *
 			return PAGE_SIZE;
 
 		*ipap &= PMD_MASK;
-		pfn &= ~(PTRS_PER_PMD - 1);
+		pfn = ALIGN_DOWN(pfn, PMD_SIZE >> PAGE_SHIFT);
 		*pfnp = pfn;
 
 		return PMD_SIZE;


