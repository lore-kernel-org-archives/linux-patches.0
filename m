Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915522;
	b=1i+dhrY/Vm7jZ1R9e95D79bEryn6M8vAcrABolIJhDr+lvxTfCMcxaS5oHyZ+EzrC1b5
	 Ht9LwPPZB/Fj2fB9PQFXns9/QtMZGvDT9GOTh0BhMrlaftzMkRlEkC2T/sW2qiNwlR5oi
	 YkrXP3KMG3ZTiR71tKhCbLqnAjAPS3MeHDo31TXhCOMQn1+PAQZTIZ8ueCbT3oIQD+Dk1
	 NnRx/9xkKIRM3QJtBM/ekC5+XAcIh5GhU/R5yEoOCzUL5OBRjJwkpkSAQoLKzVjCv3UDb
	 i3r0yVH8Z4jTO1KopwoXe4hLRPdbdwpYSq2XHFZHvxCgtjGjbE0SxZVw2gxwdkollEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915522;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lKjWoR/b7UiCFqfPOFWh9gi67IigTSxExuIMnJMoP+c=;
	b=cBYCPk5VC5z8riI2clJ1yNnkIj2mIRxjHx/ftT023Q0ZL/8HyYm3OQkIrfpb4byiOu4F
	 D37n66e0znlvO+K72FUbXVd+YqLIEMKVaPZMJlBF0S/2QCpK4gf1WjOzJWXEf/1QAA1dA
	 SJS17iB6DU2zi5CSgdogZJAWGjBVAsRLkDFRRKROBQVWrZP7CwpYOsL2J+owzo95rGGu3
	 dtDhFhieA5YhZv8Te8iqSXo5s3jU9kDRWNIJQQPQGKwXB4cP45zOJfNUAk5lbZBY8fhCb
	 aZuMG9VXvd1+UOnJn9wYf/T5kCSB3kIHjS5VS8+8UiIgpoqjnpt+TlQZYtJbanmyf5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kqiaonvr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1E9606A325;
	Thu, 10 Dec 2026 15:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kqiaonvr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7A551F0092B;
	Thu, 10 Dec 2026 15:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915522;
	bh=lKjWoR/b7UiCFqfPOFWh9gi67IigTSxExuIMnJMoP+c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kqiaonvr9KIxqjMsAu9aVkpzR3wcCYdCgrS98JznUy+thZazL/HaXlgZzGt8Qa4c3
	 w93GNaeA0aAuS+OTXBwkJCGEQElZUiRZ0uWQMNpGaBwny8gHZPCazmmQ5aFCnQvU4d
	 INXH7W7lTSSMXKrLWZVY7yCu0qcwJ8Lqe5TlOIhk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 024/502] KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release()
Date: Thu, 10 Dec 2026 14:32:52 +0100
Message-ID: <20261210134023.770598001@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index abbba4f8bf8a4..748b119b34155 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -393,11 +393,13 @@ void kvm_flush_remote_tlbs_memslot(struct kvm *kvm,
 	kvm_flush_remote_tlbs_range(kvm, memslot->base_gfn, memslot->npages);
 }
 
+#if !defined CONFIG_MMU_NOTIFIER || !defined KVM_ARCH_WANT_MMU_NOTIFIER
 static void kvm_flush_shadow_all(struct kvm *kvm)
 {
 	kvm_arch_flush_shadow_all(kvm);
 	kvm_arch_guest_memory_reclaimed(kvm);
 }
+#endif
 
 #ifdef KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE
 static inline void *mmu_memory_cache_alloc_obj(struct kvm_mmu_memory_cache *mc,
@@ -914,7 +916,8 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
 	int idx;
 
 	idx = srcu_read_lock(&kvm->srcu);
-	kvm_flush_shadow_all(kvm);
+	kvm_arch_flush_shadow_all(kvm);
+	kvm_arch_guest_memory_reclaimed(kvm);
 	srcu_read_unlock(&kvm->srcu, idx);
 }
 
-- 
2.53.0



