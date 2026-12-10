Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910158;
	b=hhOmwP30x9HhDEkAPVr7Db52BdNrflQmQFpefgjJpAuWGg0ueC9v/gwXnlsM2snOgQgW
	 I6SA8fKFX4hilfj0bdUQhG37X9UKV8jmmuHhoykHPb9kY9u2ybbLOX9/i+lQI99pM+ibS
	 hersaWZsLfZjFAuLTTR/jNl6BCOigjJOE0PAm7tladaIQEgdDKsClW7KbBXJxfjRzIvsd
	 WZZk7tuw2X8YfU5z8AZDMK80GZQZ3DsSRHk3EQ33Z3/ewNOBUOc7CU4xhDX9VMUsH9w1v
	 SRIYQAgwQgZ2WRXwhq4R0SzauG6H5SSFEsWB4innuCce5a1jtVrV1dNKQ8l4/8t5XsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910158;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FHOOJ2Os39ORyqWV7YDFapQktN4UltOYEddzmloPN6E=;
	b=SKs3fmx+8CfZCiFos9ghdGlj1fbi6rGqJNlethaG4MbPI+UNdO1XzwQZ1KU1W+gyjhu5
	 GVJcFjYcB47A1NNVXb/mSqmbO16oZ37EEcRXhfRAYqZVbYKGn0kKZ+unTAJYlp127DVv7
	 8SchWR3eb/OZQcQtI3Qd8zqq++QVdU8SOnTwWhWSQvIuKoHViAfbF40hf4lPiWeoeP7Nv
	 ZWRnSY5JLeJguBXO0BmdVWIG+yvVk/zwpPqdBM1HcIETmf3fbMEdsSl+J9To8IS32AS/x
	 VYCe3meIPy9yDLVL3t+0X4B0b8fn0Js/CpMTI7nWPRM11gUbvehvqVcCuBuMuDb2K6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hf4Q2zA4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40C3606A33F;
	Thu, 10 Dec 2026 13:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hf4Q2zA4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EAB31F00936;
	Thu, 10 Dec 2026 13:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910157;
	bh=FHOOJ2Os39ORyqWV7YDFapQktN4UltOYEddzmloPN6E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hf4Q2zA4UfoKZdC7VCRdLu2CkFFnnlC2dDdizOVMqStC9SiXwLOpXKrakbDyU76DU
	 mBweZ5bCYhLlhcimOe4vEfhHBCc8KGanNI3HfFcczB8n3zA9XuJef/MH2d9yLJZRk7
	 /hyE0VvZKwYgtJfU97vd1a6z61EOO/ui7qUvb9BY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 014/509] KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release()
Date: Thu, 10 Dec 2026 14:32:41 +0100
Message-ID: <20261210134023.637850538@linuxfoundation.org>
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

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit c9c6a91ce0371a7f951c3d2f2bad7bcead6a4840 ]

Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release() now that all
all architectures use the generic mmu_notifier, i.e. all flow through
.release() when the VM and/or process is dying.  This will allow setting
mn_active_invalidate_count and _leaving_ it set when all SPTEs are zapped,
without having to worry about hypothetical scenarios where future KVM could
invoke kvm_flush_shadow_all() prior to the VM/process dying.

No functional change intended.

Cc: stable@vger.kernel.org
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261120195742.55768-3-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 virt/kvm/kvm_main.c | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 6bd1c427fc03a..d9a403d962a1c 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -339,12 +339,6 @@ void kvm_flush_remote_tlbs_memslot(struct kvm *kvm,
 	kvm_flush_remote_tlbs_range(kvm, memslot->base_gfn, memslot->npages);
 }
 
-static void kvm_flush_shadow_all(struct kvm *kvm)
-{
-	kvm_arch_flush_shadow_all(kvm);
-	kvm_arch_guest_memory_reclaimed(kvm);
-}
-
 #ifdef KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE
 static inline void *mmu_memory_cache_alloc_obj(struct kvm_mmu_memory_cache *mc,
 					       gfp_t gfp_flags)
@@ -882,7 +876,8 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
 	int idx;
 
 	idx = srcu_read_lock(&kvm->srcu);
-	kvm_flush_shadow_all(kvm);
+	kvm_arch_flush_shadow_all(kvm);
+	kvm_arch_guest_memory_reclaimed(kvm);
 	srcu_read_unlock(&kvm->srcu, idx);
 }
 
-- 
2.53.0



