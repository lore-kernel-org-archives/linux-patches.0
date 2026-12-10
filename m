Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910218;
	b=12f8EDxx1VPAMy9xULih9Bw++9/3GG+awU52pzhHjlJn3woM+LZI+VZkWU5Pkiw4lLyh
	 Vh0MQRr6rYEAJYXQOsyUKuQX1wG1p3UN5UKkPA0JQSfKD/qrLT6C4lfbB/BuMuCNBNuw5
	 I8EExJyc9zSatz5wjtWgDEKBDhy8a0wdbRgsT8/dKsoGj8y+eZiP58ISAWUdT+MfA15N2
	 yIHnwJ3j7vVfPF8BryYkB33E+qw02DpIrm245DOcTKakhiS/ry4h42hHx8bQ7tTOAqD9t
	 wWtyiXx40cVQurePCql5soSh+uAJJtU18akukGQ+CeZBaoAvA87qneybSAQlRmDrw7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910218;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qvNgMOzjW9M+0LBBDrUMhmJFFN+RhU2yxY3ses4hJ4k=;
	b=i6xoRJC1vZ/Xhf7DcgvBFHQONEDk5JX3ZxNsvLnYvlc2mDhPDR/ecHAqV3mUCgOE/JmO
	 7y2tC3uZpMpimaJeFEcvZiX/wf+kXBXn2vCm52lmmOxM/+UEQfaBcL9wMty3xvP1CNrPr
	 xGPrXErzFqvVKp+rXukxlwFni4IULqdDLb7aPWqHpbjrYIX0gN/YTNUjUqeeuKK7U6QPk
	 thzc3WrGp5gVEdLHQ7agFwfN1XHoMBoZFNxKhaC7OyFdEimYjBod3/SKCd+mF9w8Coafv
	 k3qESS12fhaZHVcaR7oCkLSx4/KEv/GgwTiqO5ZAIOniwqejXDBeoM83472qQVVecIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fg5Q1dzR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D89606A31A;
	Thu, 10 Dec 2026 13:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fg5Q1dzR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CA351F00A06;
	Thu, 10 Dec 2026 13:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910217;
	bh=qvNgMOzjW9M+0LBBDrUMhmJFFN+RhU2yxY3ses4hJ4k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fg5Q1dzRxqERnkQFj4qHSVguCrzg8pKRmWHTZMZkQiuFmfruuACPuc1dNLmVr8KlT
	 m1r8Iv7QhxUcQoOG8wuo0EFl8l/nC77+BQjBfND0ax0a7uL55+DM7JeuG5btvzPLDi
	 or6Ygly2Wja1+Gw+5lY8MaBj+3Uc8xJzIh+eYTOg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 009/509] RISC-V: KVM: Flush TLBs *before* dropping mmu_lock, e.g. when yielding
Date: Thu, 10 Dec 2026 14:32:36 +0100
Message-ID: <20261210134023.500226677@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Kyle Zeng <kylebot@openai.com>

[ Upstream commit 20bca73f7af4c9eae0e3a0c52a45549c9c910523 ]

When unmapping a GPA range, flush TLBs for the processed GPA range *before*
dropping mmu_lock.  The ENTIRE point of holding mmu_lock is to ensure other
MMU operations will either see the present stage-2 PTEs, or can rely on any
references to the old PTEs being fully zapped.

E.g. if a MMU notifier invalidation event runs while the zapping task has
dropped mmu_lock and yielded, then the MMU notifier task observe the
missing PTE and return without issuing its own TLB flush, resulting in a
use-after-free (if the to-be-invalidated page was freed or moved).

Fixes: 60aa6734f542 ("RISC-V: KVM: Batch stage-2 TLB flushes")
Cc: stable@vger.kernel.org
Signed-off-by: Kyle Zeng <kylebot@openai.com>
[sean: rewrite changelog and drop the comment]
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261119172647.64295-2-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/riscv/kvm/gstage.c | 9 ++++++++-
 arch/riscv/kvm/mmu.c    | 2 +-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index e5002cb9cbef1..30acca91bdbe8 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -449,8 +449,15 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
 		 * If the range is too large, release the kvm->mmu_lock
 		 * to prevent starvation and lockup detector warnings.
 		 */
-		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block && addr < end)
+		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block && addr < end &&
+		    (need_resched() || rwlock_needbreak(&gstage->kvm->mmu_lock))) {
+			if (flush) {
+				kvm_flush_remote_tlbs_range(gstage->kvm, start >> PAGE_SHIFT,
+							    (addr - start) >> PAGE_SHIFT);
+				flush = false;
+			}
 			cond_resched_rwlock_write(&gstage->kvm->mmu_lock);
+		}
 	}
 
 	return flush;
diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index 3e955d808743b..2b6befea5a5ae 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -211,10 +211,10 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
 
 	write_lock(&kvm->mmu_lock);
 	flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
-	write_unlock(&kvm->mmu_lock);
 	if (flush)
 		kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
 					    size >> PAGE_SHIFT);
+	write_unlock(&kvm->mmu_lock);
 }
 
 static void mmu_split_memory_region(struct kvm *kvm, int slot)
-- 
2.53.0



