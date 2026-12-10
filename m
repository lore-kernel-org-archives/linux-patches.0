Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911610;
	b=Js0SMdBb8GzXxXJa4I86iM/fEZm+KltqOQOY++UNUoZ2wTfm827oKwxT/zzTGIn4Ma4X
	 frz7AEQCrmz68uyaIGgGLbMq5qqll5BrSLNc3ghZwEteYOEMP/imsTbMsc6LBVqXOTRvr
	 SUhIwCiX22gDfDuR8MBRK/dYXjlt0xYM9hxTPBAsq1nGgEl/YI+fez/AOW8FLK2cLMhbh
	 jnQxRWearBTYeZwwrBtb5ixW8inbh0WIyjKO81wybXvW6q74nMxg0CDtok69RrbicU8G6
	 LiGCaHZQquBLgynVJgAc8vzqmhIGGL+d8T2hbJIg/HNZC5D0+nRSeOdNSZt9VlxWQZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911610;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DMqGWAI8Fk1Mne/HPuvuXrtZ9OIDOnADtnJTIZ9ME/E=;
	b=AP6kCdcRCQccAlvaNhig5VjItndfAK+F9QJmNWPEnEojcHhZZQgWT26QJG5cCdR+KMju
	 lMshp4M6J6pAJfBtdKfAR7DuAOmUx15O0ml1W5MJLCfoA1L6Je4VxtQI6BxwIAYG+YimD
	 majZZBh8xvZaIfJVvwn76OLkpU5nQoLtdrQLF4ko84ysmSKv2GCjTpdAlZIBbtLTMOyco
	 om8bja+YZzz82VKE+HOHxzCuz+4ewE15y1FlO/0dUDwDoDHGsoDMuhd8TXTkXgzP5gRqk
	 F6HH4Ev779lf7R/IGQ/46yhrSultsv4I0/vALTvuwDq89C/wNbNIviparQSntsqLTRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FWzQWBDg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791C8606A696;
	Thu, 10 Dec 2026 14:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FWzQWBDg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D004A1F00A04;
	Thu, 10 Dec 2026 14:06:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911610;
	bh=DMqGWAI8Fk1Mne/HPuvuXrtZ9OIDOnADtnJTIZ9ME/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FWzQWBDg0Nt0H6KUm2JLnmCt28jIQVpuu30+t+JPcrj2/yd6wt43rbTbQqlEIpXMy
	 adIbEJyE/XQWzhvVIr8IviKMCu2q/0t7PsZnGLbfiJOJwCBfkHRCDHLVvsTe2gcq2y
	 OgdWys9fo31YY3Y1HXJSg0yqitxG9Sq3pxTUFR4w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 011/588] LoongArch: KVM: Flush TLBs *before* dropping mmu_lock
Date: Thu, 10 Dec 2026 14:31:23 +0100
Message-ID: <20261210134032.279361483@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 4ca7c6ea8f088..d2af576802a46 100644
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



