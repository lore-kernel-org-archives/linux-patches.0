Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913752;
	b=0bnauYnl+dMJjR7qtNV92D0gyBWkoVXkEjYX8fT2/gyRHhuhN1VELnPGosq6HuPNJG5f
	 tHZ+PuHTmFTiIEAr25iD5Ac1PQAF9V/TtVgSreCQmcelMILhnUxYEBAgOzpzmGi6lUnnC
	 yhJPK1+ykZIBogeQByt1JA5RftB5owG1fC3Cry+LHY2zbZ+6RQKMRumpeNYcE60KE4Hkj
	 6iVcl9QWtadKEh6pK6/sJ+e6USegon+GKV0MgLOxmctf/hz/IFs9gtaLGYJoqLLHx3P49
	 Bux27udA8FuubzFZlawC7qUJ98Qju7Hp+fJXlCGirUlQm9udqI5eNLdGXrmWVezFKzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913752;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ricVMPcToXZrFLOur9pesztc+t4NC2V6zvEfXkXbXhE=;
	b=4Jqucm564wBmhk2PYmgZJenZUr2lG/r4hr+Yy2EEcBa7Rut/0csS3JU+tIYIzA5Jqkmg
	 frdVdySQ8EyzXcJCoD9CNx+/A2O4p/VRSjc3RvMeysjh1EqMeEjI6+z5oXlT2v8pZcDg9
	 oyNsMYdzWInKqU8cwWhsciElcbWLYMdhCKlEgV4jw6Q9WLF2nb2E1Ad0VEOiJCiSVk6iV
	 aG9mvXaq1K+BcJ9rVrOmHgDntsG/XmkRaZkQXh3doi+NJN/IGhOp43Uj28B/1WqvpNK+1
	 X6kt6z/UOQX9ArR7Qkpj2HQC10Cb4ac0BjYIVQaluutaw4f3jHZOfMNzlrrUKApxUeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BEMYWM+d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245F3606A31A;
	Thu, 10 Dec 2026 14:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BEMYWM+d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82FEA1F00936;
	Thu, 10 Dec 2026 14:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913752;
	bh=ricVMPcToXZrFLOur9pesztc+t4NC2V6zvEfXkXbXhE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BEMYWM+dhHitQY8QV0wCV+PXSKcklNuozZcCZ5Hp4tt6sk5SjbBR9sVUY8V6elL9s
	 qtzj1gWXeB+pl/+vIHIay8jMGSat5Zx3dNlLPG2h45uQNVUQjkacAx/RejeER3z9CN
	 d7597lSJpheNHlmOC3NYceM3RG22tTLeeQRZZloo=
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
Subject: [PATCH 6.12 024/592] KVM: x86/mmu: Flush all TLB entries, not a precise range, when yielding
Date: Thu, 10 Dec 2026 14:31:35 +0100
Message-ID: <20261210134032.918675448@linuxfoundation.org>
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
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/mmu/mmu.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index bf72fd6781753..e00e7e64dc2c5 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1501,8 +1501,12 @@ static __always_inline bool __walk_slot_rmaps(struct kvm *kvm,
 
 		if (need_resched() || rwlock_needbreak(&kvm->mmu_lock)) {
 			if (flush && flush_on_yield) {
-				kvm_flush_remote_tlbs_range(kvm, start_gfn,
-							    iterator.gfn - start_gfn + 1);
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



