Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911735;
	b=zwAXEPHnc0LnJ0fKhVQPTELuL6/nRFmYYZSFmEc5HeNZZqulV2TgbNuWuLHPT765/J35
	 CatcCLT6eXU0y0Ng/xiJxN+cFAScpngvNXr38la2YbWHDi7gNSwdPPypxBxAJlUf+RQUc
	 bar56oKkHf0TNfdgucSafWsJxnpkyC3ZzyejwnaORXWvO4AmiFR8W+uHfaII9Mv69C6mK
	 Y8Z7fkMccQJ3Soo00eUiVsnjVRIkK/I6u9Sb1NS8W0reOKHebu+ikUQihWPBXC2VW5UjV
	 RcYL5K7LNE4KOSMMdZ0SCUEIi7TzLKspAkfsI0A4fvDKMT5OdKKXT1d69kZda62mW9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F8+HWZvhpvtWSmBJx7vpCLVIgc99db+XrkrvfzCIYjk=;
	b=piaIu2eWg83e+ekRUBW4NVihSNsxW6nRz5PCyDSsQO6ahW8uTlOqA/DKsHKwlTQL9tK0
	 aL/aS8wQGZDZKCz0EO0g1y3/G1ml/NjuaZUTwofVgB0qr78QiYm7wcGgL0pV+cQ0f5sur
	 nV3fQ++mpkZMGqyZ6hRVVptffuhN5SpkK95bZ76TR821ET+c3aVFym0dJmYcNn+ouleuD
	 rfRN9u6OamVosHJhTvsUYuz6/KuKHVAj7seu/IWWY8b/8sWUGdj3i7g9Jmwp/lEQrFRDt
	 0NpemctnnbJvxbINZPdYDoMLo37gNpaflUJnVxxQptchhl2kG4l2sZpBG6FoelSqlTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PgGlEc+L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6A6606A327;
	Thu, 10 Dec 2026 14:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PgGlEc+L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A2CD1F00936;
	Thu, 10 Dec 2026 14:08:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911735;
	bh=F8+HWZvhpvtWSmBJx7vpCLVIgc99db+XrkrvfzCIYjk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PgGlEc+LtyGChcv6NfUlBXffCVyv/74ifCmJ8Hf2Jr7HL5ufgxIstSfAHHN8TipSx
	 qiInIHLzAgePANMm2QjBb+unXFCi1xEJW8ce7WG+OqyAaPC4yvSLGIRfsUgkMlfWTL
	 ZAC3dN4ZpAT13ItqOKpR8Fj8vuFtavRvbwCEG94o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 015/588] KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release()
Date: Thu, 10 Dec 2026 14:31:27 +0100
Message-ID: <20261210134032.394214483@linuxfoundation.org>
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
index 723463fe60380..eadd20efad5fd 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -338,11 +338,13 @@ void kvm_flush_remote_tlbs_memslot(struct kvm *kvm,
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
@@ -881,7 +883,8 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
 	int idx;
 
 	idx = srcu_read_lock(&kvm->srcu);
-	kvm_flush_shadow_all(kvm);
+	kvm_arch_flush_shadow_all(kvm);
+	kvm_arch_guest_memory_reclaimed(kvm);
 	srcu_read_unlock(&kvm->srcu, idx);
 }
 
-- 
2.53.0



