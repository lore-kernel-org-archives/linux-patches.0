Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913749;
	b=bijScZJFK7obRwU8saweRTgyy/E4PLmdjtXmrfwV+IYY1J8LHSjmtP/9sbocI1ysgRVx
	 7DqeFeZAz2bsrWHwljiMoEjh2yHHOU9hYvg2/4wSt+O3Z2XED22cZCQ+suP3Al03E8SJy
	 Ja2GaiQ2j85yfqz4d5uRXXoqyU4B0M+hrN5O14pZBOPLI/4924eatTSYsCQ38H8um8uzl
	 jo3EBj+y+T2SyczLbwrq3Q7rUOzu/RDXS36LwXCUaeRTztbZB0wmkQaqjUAmaadrLHvRe
	 gP9V1LZhDWscTJCcEY1eKyr/bHd6x3fnTO5IrCiyxkOlj/gFmf38cAHhC04jXvEiXPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v72ItUAoiexfM/lhqkXGkTw3J1Nnvm0lq8qk5Dz5iiI=;
	b=ZLpCkJwxE7n6rQ7kqMjSvuNzJP+9Wu8/73ItWPRlU59lYlOap+8fri9WmMJ2F0gntC8j
	 wZFpQ5kdFbX/bWbe0gGHGUnvHijiJmv56dYbMcHXUcV0BlRidsWdQZUj3HVc++AvayMwb
	 gW5bpHNqt6yva25vWMN3jI8WRsV8b+IpazilB1RzplPdk06sbVZIaDfLqmXl3HLXVVWuL
	 5WLfKxNNKjzz6y/XDQtXpAL2anFmCQJNav8AP1mXL/3rYIi2JMl7Myx6a0JKCSdHX89ui
	 nekmkoU2qKCZRjGgjQI+sZEAgozIc3AMgZT1BoT+A0ecfeHqnjESMuBWH6+o5ZLDenw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="NM/7Sgmb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1FB606A31A;
	Thu, 10 Dec 2026 14:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NM/7Sgmb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9AEE1F00A04;
	Thu, 10 Dec 2026 14:42:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913749;
	bh=v72ItUAoiexfM/lhqkXGkTw3J1Nnvm0lq8qk5Dz5iiI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NM/7SgmbhdenXmvzBoAkWM8XXU379EaV1omVHiLUKMOWyInr0zw7oIicQFSSoo/Pf
	 COAcG+lpyGinXGJEjmrw7ggYUwLRLABfFwfquiiKESKeJOg6ZV6FQUPFhaaHFv5Hwy
	 06CKiMxPaTKKyPcJA58HMH/11RWWHJsh5LOjJnrk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 023/592] LoongArch: KVM: Flush TLBs *before* dropping mmu_lock
Date: Thu, 10 Dec 2026 14:31:34 +0100
Message-ID: <20261210134032.889303620@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Kyle Zeng <kylebot@openai.com>

[ Upstream commit 42c613825bf235a07d112e50255c14f479814c98 ]

When flushing/unmapping stage-2 mappings in response to a memslot updates
(including the "flush everything" when a VM is being destroyed), flush TLBs
*before* dropping mmu_lock, as KVM relies on the stage-2 mappings being
completely unreachable prior to dropping mmu_lock.

E.g. if a MMU notifier invalidation event runs after mmu_lock is dropped,
but before TLBs are flushed, then the MMU notifier task can observe the
missing PTE and return without issuing its own TLB flush, resulting in a
use-after-free (if the to-be-invalidated page was freed or moved).

Fixes: 752e2cd7b4fb ("LoongArch: KVM: Implement kvm mmu operations")
Cc: stable@vger.kernel.org
Signed-off-by: Kyle Zeng <kylebot@openai.com>
[sean: rewrite changelog]
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261119172647.64295-3-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/loongarch/kvm/mmu.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
index d316cbc6e5e95..1012d392b2929 100644
--- a/arch/loongarch/kvm/mmu.c
+++ b/arch/loongarch/kvm/mmu.c
@@ -300,18 +300,16 @@ static void kvm_flush_range(struct kvm *kvm, gfn_t start_gfn, gfn_t end_gfn, int
 	kvm_ptw_prepare(kvm, &ctx);
 	INIT_LIST_HEAD(&ctx.list);
 
-	if (lock) {
+	if (lock)
 		spin_lock(&kvm->mmu_lock);
-		ret = kvm_ptw_top(kvm->arch.pgd, start_gfn << PAGE_SHIFT,
-					end_gfn << PAGE_SHIFT, &ctx);
-		spin_unlock(&kvm->mmu_lock);
-	} else
-		ret = kvm_ptw_top(kvm->arch.pgd, start_gfn << PAGE_SHIFT,
-					end_gfn << PAGE_SHIFT, &ctx);
+	ret = kvm_ptw_top(kvm->arch.pgd, start_gfn << PAGE_SHIFT,
+			  end_gfn << PAGE_SHIFT, &ctx);
 
 	/* Flush vpid for each vCPU individually */
 	if (ret)
 		kvm_flush_remote_tlbs(kvm);
+	if (lock)
+		spin_unlock(&kvm->mmu_lock);
 
 	/*
 	 * free pte table page after mmu_lock
-- 
2.53.0



