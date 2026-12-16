Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445044;
	b=wlYV+R97qX2X5F1/JSqvfW5gAfH3Tdxllpug6chboj19n1uWBaDxaivqpymMst7rJ3O3
	 H0FLx1jl5YUIamQq4m4wHsDkuUYLEJ+0GALip/zKWtA8EDvN4uV7NiGNrlW74QX19yyQM
	 Err5n8MjPZrlPaiD6SDKYMFuXsj02DVloqg/6VI5ll+WcdN69qm91vx0KtkBlIMb/zFzy
	 dKDx/svlePKuWv0wOzAorBhjvE/3yIhRdnlkRMvzenJs+TfZU4DWnvqNI7Ruc/g0YXfBq
	 kmJ2n7jVkWjl5yYNQRx/P//AS2lOBAC2e+SdCXujZvwIBIpjmrZe64N19aDP8mpQyCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445044;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/ngXeC9uu6AczcmM5styIBMfcptjI8+VP+w0OlddX24=;
	b=Ba+vUdwE/6o4zE2pD7pXZ6jW7SdCweuoxFWlk8xDyYiKD7I84krnMmlOyKKpwqyhBJin
	 Ne5Iw/0ce7z+2EQiV3lH+Ds5Js8WC9qmrL6mb/Nin9XpUUoKYtP0KGK0oZisWxz3PFZ6x
	 oCm0rXDYoBSA5RJkEBEe6nvtjkpgypqsRmhBhGG4LqMyWdQkcqiMLF6pExfJi3+8VBUug
	 9aHJIz5SPJa+TyDhmtO301W5gxwXkboYMilqTY8BYxQtJ59Mn6VW0IdKMXvtc0onNKbuh
	 yeQt5HF2KkMu56NQihbbHJuORm2Z7CIcLn9YRKpBraunDCs1h48oQFpxkB5kD94FEuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d37To6Mt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95707606A31D;
	Wed, 16 Dec 2026 18:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d37To6Mt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E45801F00936;
	Wed, 16 Dec 2026 18:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445044;
	bh=/ngXeC9uu6AczcmM5styIBMfcptjI8+VP+w0OlddX24=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d37To6MtChTEiUGItGtNxDLnfHL/xEoH8+jicPPNKQtw4KpNx4MpvOgu8spD4efja
	 AIyz/anUxv8glyfcYTw0T5BNxz8gkcyWkn81CmB+CB0gIMzlNn8Z3JKwE9/fc0UX9N
	 MVDC2i6jS6FCN2WVolsZpxCFjZP/D8EFXlkb9cSk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kevin Liu <kevin.liu@openai.com>,
	Stefan Teodorescu <fane@google.com>,
	Ulfar Erlingsson <ulfar@google.com>,
	Kyle Zeng <kylebot@openai.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 321/540] KVM: x86/mmu: Flush all TLB entries, not a precise range, when yielding
Date: Wed, 16 Dec 2026 15:49:38 +0100
Message-ID: <20261216145255.164596735@linuxfoundation.org>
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

From: Kyle Zeng <kylebot@openai.com>

[ Upstream commit dc3709f44c9617c9fa6d5d0e71dc5b82f47a57b7 ]

Flush *all* TLB entries, not just the currently visible range of GFNs, when
yielding and dropping mmu_lock the shadow MMU, as a pending flush may cover
a bigger range than what is currently in scope, e.g. from a different
memslot or from a different page-table level.  Flushing only the range of
GFNs that are directly relevant to the current slot+level result in KVM
failing to TLB flush entries for previously-zapped SPTEs when running on
Hyper-V (the only time the range-based flushing is used).

Fixes: f285c633cb6d ("kvm: mmu: Used range based flushing in slot_handle_level_range")
Cc: stable@vger.kernel.org
Reported-by: Kevin Liu <kevin.liu@openai.com>
Reported-by: Stefan Teodorescu <fane@google.com>
Reported-by: Ulfar Erlingsson <ulfar@google.com>
Signed-off-by: Kyle Zeng <kylebot@openai.com>
[sean: split to separate patch, write changelog, rewrite comment, add more reporters]
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261119172647.64295-4-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
[ sashal: Adjusted context for the older slot_handle_level_range() walker and its kvm_flush_remote_tlbs_with_address() helper. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/mmu/mmu.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 9a85d762226e5..aa0c0777b2e3f 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -5766,9 +5766,12 @@ slot_handle_level_range(struct kvm *kvm, const struct kvm_memory_slot *memslot,
 
 		if (need_resched() || rwlock_needbreak(&kvm->mmu_lock)) {
 			if (flush && flush_on_yield) {
-				kvm_flush_remote_tlbs_with_address(kvm,
-						start_gfn,
-						iterator.gfn - start_gfn + 1);
+				/*
+				 * DO NOT do a range-based flush, as the caller
+				 * may be zapping a range greater than what is
+				 * visible here!
+				 */
+				kvm_flush_remote_tlbs(kvm);
 				flush = false;
 			}
 			cond_resched_rwlock_write(&kvm->mmu_lock);
-- 
2.53.0



