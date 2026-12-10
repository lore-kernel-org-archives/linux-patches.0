Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910221;
	b=Dv8UrzCLAgS+i7JGcqMfPzaBbTMqajzMJsa2AxL385NKwhU+J+qEihmwby0C4IYSp+sd
	 bLR45SSWM6nfzfFL6blQfSrhkrq9Flsz8RzykmkxxytfEMSuz1P5Ns3ZEv0ilaF6qFyMz
	 8LkIjitQjWRJceuq97yHhteCM40LuFTS86zi+fM2XD8NMwaOOhNdp6NybRkj57bYjs27D
	 VkXki1Hdp5f7yOu9W2jW1WSIz7KeEkYbMnJ3FW/N95of8GcCdKFnQ2rTKk9LXr8r3VfCW
	 ReW5maYOcbQAo4LZtSx1ZPB4Dc7jcBSAkcNuQRjioHcdY7iCO+gj4xMOaWXeOwL/tmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910221;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dUEtokdVuCJy0qOQlFnAq5Xx6GQSrElK4ldc3FNOMlw=;
	b=ptrhywxqv+IHLrvL/MAS31U5uKGqfnUxqmxzvaEA56VF+LMGUjf43eQUrVlO+xkXGOgQ
	 iu31EqzketH17RKuaG9Kc5OVn2eyqiOyD7rYumF8g11qPHXwKc0tcn+3Aa+yKpE5Ox3wU
	 08sm1FcKAwXDcArUo4bbgjOCRSm+JPvVnFQsWT/ypNdLoAZY5k6qQtgxBJ9IDM3yd490q
	 DRJ8XVssGdvzQYJwz5NdjlZ8aRMI1v9Tvb5Cf2osf/nx41/WKiGLBHZskf2nrP/0ogLEy
	 Qma0EIaT49RKHAFhqsoqxZVH1mXiH2woxEcvyF2gEkPHamxIPKVns4npH/zI2mKp/DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E0ZrGq3y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D23606A31A;
	Thu, 10 Dec 2026 13:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E0ZrGq3y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD811F00A04;
	Thu, 10 Dec 2026 13:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910220;
	bh=dUEtokdVuCJy0qOQlFnAq5Xx6GQSrElK4ldc3FNOMlw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E0ZrGq3ygbvrC/G7+/hdzcxoes17jWI5lOwNZ5BRRUVilICrelSotZUph5/7r0Spo
	 iOMGJdFphtEhHaRPQGY4HMpELkyjaDbNcN7LiXG5O+59LKn6tYHnDyel794//cQXpL
	 8O4SJZGnCsN5FFci2eChqt/Hsmrq4kA3YT2lnGz8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 010/509] LoongArch: KVM: Flush TLBs *before* dropping mmu_lock
Date: Thu, 10 Dec 2026 14:32:37 +0100
Message-ID: <20261210134023.527724483@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/loongarch/kvm/mmu.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
index 3e9a0b285fd2d..f465004b8fe0b 100644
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



