Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911613;
	b=IZGoYxqv8ab4YyuRBplTh05m4D92R24b6psNCurtXVaIDth2tqg8cGEwXyj28Onb7AKf
	 jHp9RIIhToFp8SeQ7NCnfscXblLBllhdG7p6YOLSxfzAO4RvZZQJrzzXsjkp8L423RIXB
	 lhSVGyvXIJatAIymElnC68M94tH9uAPkiAYrfdY0IFdgWLUxXBZemh5HirAYyMR0jnHog
	 hj6SNxbm4ZPLZxS29TRPmqv8Abs15qICQi97/jJNYqn5SQqBw+JyjZpH10oifVpG+1Vdy
	 89o5hhD9OJ1z6NLolP/iw9J7otobzVpfI6YffguqSp9Tr46lLJPvtcl4YgJwnhWWpiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911613;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oQMU0DiNELFqAPVJqEDEhsvvXTWADCCvgV+W07cdmYU=;
	b=Qk3UD3J+rFzoPSJwBf1lRxGHU+MsnxVRb6CXbdr3YsG/Ma11ks+1evC+HVm8a8eKP7iX
	 +GVVBA3VDiRHw30HhqK2m59SheyJTRkDsSGsczCIe/lZTjvRQZ3UAf2mq0y+Je1xMidQS
	 YmeQachg9gAbC4dMsQvOpGtv0JP7bVP2TjkQrHuC6XhsCibYn/ESL5+tw5gptEaUx+3X8
	 wzXNAdQ1ajK8iUYAsqT1sqUnhK3uJiT9tvaqdCUZD+iXPrch72mnQLIifEkBgzRIX9vv1
	 dGeQWnfjBf93xb5ZExB+eWGAeb48BClx7E82SokR1hezEvYQVPJKKoHBtI7+b+ONEHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VMYQI8WB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A986606A339;
	Thu, 10 Dec 2026 14:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VMYQI8WB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 979721F00A04;
	Thu, 10 Dec 2026 14:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911613;
	bh=oQMU0DiNELFqAPVJqEDEhsvvXTWADCCvgV+W07cdmYU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VMYQI8WBAdTYtrHx8JDN1hQpJh1+quUf0RUPkSr8kFwp4lqqGUowiXiEyQEHb5Pbp
	 SnME8iIMmtYlYGZZlqcWutGH2j276nV/PChCxdxLLy5FoPO/RC5g9l+HJv0oanhPOX
	 kD5/HZRqtxFnY22y0q2v82UK95a+GMFxunbNsEPs=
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
Subject: [PATCH 6.18 012/588] KVM: x86/mmu: Flush all TLB entries, not a precise range, when yielding
Date: Thu, 10 Dec 2026 14:31:24 +0100
Message-ID: <20261210134032.308133925@linuxfoundation.org>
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
index 8c9285779eac7..c976f44f7c46d 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1598,8 +1598,12 @@ static __always_inline bool __walk_slot_rmaps(struct kvm *kvm,
 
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



