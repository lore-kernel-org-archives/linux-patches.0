Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913760;
	b=BKR+Gz8/mzsEfE2iwtA7ct7m3TICAXKMiA2HlfnbsIuyKenMu4OGBfMTcGfqpwM5mrvp
	 uObNCxUQmFBjDQ7FBG+rDVDxEQI4RCgA6c3LTbdV/btJANUfkC/OwINFvbuyaZ0ecEkmc
	 lihFAa4SPo1/kg+Mdil3vSU7nNLXzn6rpr6vPOXQ8EI04GileHR3ayLRRb0iQzAgEmdQk
	 hz1xxw+dGF2oLuLz0Xnk3eQsN7Y+qKeoVI75dhsGcgT0J1Csc2eyRj7+VuFm5GE5Sygml
	 G7X6K/3sZym5xjUwKMhJAfun5fB8AAiZ4/GeSo3vMGPNDfsc5ddAAFmM3EHUCTglpGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913760;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mlfi0xWb/UAeGHHJ0Ll8Ccqn4Ol1CkiGpObceT7o7EI=;
	b=5duJpaJeThuDnBPwZZnpSOuJiWzuLTUvV+LrGiRI5lJncBlpE0raWX/hl1DCH6Xyg/Eb
	 4jK+2r04VxKlNutAHo/1rojnFOEc1vmXUiqdDCd/Fvu0Jx5JysiYzK7MY0bNG31LLlJs7
	 oxQB5L2/vqyCD4JIEmjybr52owsMCbgjsCB/yygMxvEMFxbGD5Yr8Zr3sLJ69T63JjX0o
	 SU9RUiik60zdY2rvOUdjBIZVN+DnNhiGw/bKKiQPdRETYDvmLmk/NoG1UXv6uHHn980Lc
	 1C95uq4d0wO7xjqzNhyyIw6F27p95Xm9Ag5C0zZZgb0OedLQ4vbtXIB8icH63n/OZ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vw6fGsn4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC084606A31A;
	Thu, 10 Dec 2026 14:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vw6fGsn4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2357F1F0092B;
	Thu, 10 Dec 2026 14:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913760;
	bh=Mlfi0xWb/UAeGHHJ0Ll8Ccqn4Ol1CkiGpObceT7o7EI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vw6fGsn4ldJc/4jHq75Wm4lwEsyUFOlhxPbO2du9QUetlJ4yS45YLu2ylwI3ImnAM
	 UCd7lB2ANG5Ztk6P8cW5N9w4Hc/tZijb6algtXojguc0bIASYyo0roN/PCc9ShHu3t
	 /rr8G9dLMZh7odY+VAbV4ahkdYpQpmbYzDJ07nNg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 027/592] KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release()
Date: Thu, 10 Dec 2026 14:31:38 +0100
Message-ID: <20261210134032.997308819@linuxfoundation.org>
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
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 virt/kvm/kvm_main.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 3fac4fe389ce3..a83772ea4cf7c 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -377,11 +377,13 @@ void kvm_flush_remote_tlbs_memslot(struct kvm *kvm,
 	kvm_flush_remote_tlbs_range(kvm, memslot->base_gfn, memslot->npages);
 }
 
+#ifndef CONFIG_KVM_GENERIC_MMU_NOTIFIER
 static void kvm_flush_shadow_all(struct kvm *kvm)
 {
 	kvm_arch_flush_shadow_all(kvm);
 	kvm_arch_guest_memory_reclaimed(kvm);
 }
+#endif
 
 #ifdef KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE
 static inline void *mmu_memory_cache_alloc_obj(struct kvm_mmu_memory_cache *mc,
@@ -910,7 +912,8 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
 	int idx;
 
 	idx = srcu_read_lock(&kvm->srcu);
-	kvm_flush_shadow_all(kvm);
+	kvm_arch_flush_shadow_all(kvm);
+	kvm_arch_guest_memory_reclaimed(kvm);
 	srcu_read_unlock(&kvm->srcu, idx);
 }
 
-- 
2.53.0



