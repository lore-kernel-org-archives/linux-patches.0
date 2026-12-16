Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445058;
	b=JIwr5Al78uUlJeYtX5ap93VpvLHem32o0FabW6kneEwzffPL0PrtTaVEwI6Bn/pbKwj2
	 u68JWKJBwEWYp29YnGmc6RmFnzaoRhyC9bhCO503wmxpqXaCbqgQHgy+na90iPeS/x9WJ
	 XB0ckdXpCFrqv1DLYxieEjYze2L5CLwRFJCGg6GYTl+l4llXklE8tPlV0jEvT7EgiTJYD
	 aSaFRvCaAvcNdDLzaX8dBx1K2bmyd3CwcWMa6NnLWWch07/aYzWvOzQK0cYhY/ISttXLh
	 FQzIT7TEeG7+YtOMKB3hTt4kex8j55z77VeutBLRNvns/ITpS8KfTcS8xQUGKJuyHDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445058;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I/yQpqv1aAelYB7/ZBcXRJsrTmvXETPGE3jQAVFpF1Q=;
	b=1CMMCwce2KcbnEQuVFNrTKS1Y+y3P5zlVpSHX2GJrWmWJVHueCA3X24bQ5hxjWAXk/Ww
	 HKX9AgEpS3BBNajqtTUV3eVSTiH2+T4/EyLCbAwoPLt8rG+nm7rYJn1T5rE6CgTXvykPQ
	 vqk5u+3Hn0470gMSVT3JlQmaOkuT/FJv0ZVmFEpa5Utze9+ke0iN5kdZDNP2xehDZ7udK
	 JYIJz7VvSlSx5M76Cj4OLkK/1iSZlNKoPMXvhqGdZ3bUBbawKPMzP8NcmM7oeiNEr1otM
	 t6bx5VpvLCyR5euWUE3RYRy5LkB6BD4w/k3F3OErHlYtYFzjs5stxr8mNmg1tIA6g7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OHbbftiO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB91606A322;
	Wed, 16 Dec 2026 18:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OHbbftiO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009A41F00936;
	Wed, 16 Dec 2026 18:17:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445058;
	bh=I/yQpqv1aAelYB7/ZBcXRJsrTmvXETPGE3jQAVFpF1Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OHbbftiOVA1Fy/F8tqkraKSfG/cgTiOPu+K9/F+q3SkBs73QanRbBu09Vmq87bq8l
	 DcIaggosq487XJIXPa2ErbZq82y9Ag/eok37MEtdEBAasno+E0IzDxlar6YW6Wf3mT
	 6ZxBOhF6V8eKAbzzpxkVOB5NNuzntCU5KMKmZwnw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 326/540] KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release()
Date: Wed, 16 Dec 2026 15:49:43 +0100
Message-ID: <20261216145255.311685583@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 9221a006970c1..6af9ba5dcad17 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -378,12 +378,6 @@ void kvm_flush_remote_tlbs(struct kvm *kvm)
 EXPORT_SYMBOL_GPL(kvm_flush_remote_tlbs);
 #endif
 
-static void kvm_flush_shadow_all(struct kvm *kvm)
-{
-	kvm_arch_flush_shadow_all(kvm);
-	kvm_arch_guest_memory_reclaimed(kvm);
-}
-
 #ifdef KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE
 static inline void *mmu_memory_cache_alloc_obj(struct kvm_mmu_memory_cache *mc,
 					       gfp_t gfp_flags)
@@ -910,7 +904,8 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
 	int idx;
 
 	idx = srcu_read_lock(&kvm->srcu);
-	kvm_flush_shadow_all(kvm);
+	kvm_arch_flush_shadow_all(kvm);
+	kvm_arch_guest_memory_reclaimed(kvm);
 	srcu_read_unlock(&kvm->srcu, idx);
 }
 
-- 
2.53.0



