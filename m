Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910223;
	b=yGGk9tYnRvQ4vdNPWQAsVSX6S//p9twtg2P37UWVRKAuxbixC57hlzOQjck1E7y8BV30
	 5RttOxC5WCDAxj/PSvqJthd5QUgo7KmtEiX8GZ5mxlbzk4zhtwxgNPPRZKSID0N/qkA0z
	 wrM8F/+OdB0k+VonMphO8jVseDDuuFDnR0NWF0v5CSDtq86cvIEUJzNP5ORszRWLq2EyK
	 hGvsBYWIWs/+h7fdmenfyjpaQ2dowz7oHPd7wqCbVhZAw06whEmfl1xCU1BYvtiFshsbm
	 8mognx7MT+zN2OWz0MBh9pOdryBcWJwjjgWs2NVJeM3veFyc2GHihmAS/EmDZ/GZUfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910223;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YLUNnZoWVokHlxzixkKN85N1lRaQLDojfs76+bL9vWw=;
	b=5X+QzXPl1m4mJk6eh1JqKdqlcGWL8wpUjeK4QArzU5B5ap9R1MoJms1Myn+Sz9vy/7Uo
	 3Pr3RnM62q56u0FfQG7x4++hUWRVv78yBi78hazrjpW+zo3/Hjazj0wiMCm5/R1yWTl3g
	 QtsQKommEoWKwjUf55P/wW7SCuKIq6ZiECJoRkTYXkYdihEO058y+aF7MPsbfD1zGgwRK
	 DIO6ilhjShwLvJvoi4nevvrqptu5nbBjfEGL9ldH9ldQgcNISpLNi7/D46dHx6IRxumnA
	 9tsSnU8Qi2QCrn7CbcWdTuCvdUv8Y8HE72/Z6/X7AD6tQaFgpliQq7PKA6rC1sGXAsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pGMOiT6G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81CC606A31A;
	Thu, 10 Dec 2026 13:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pGMOiT6G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1781B1F00936;
	Thu, 10 Dec 2026 13:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910223;
	bh=YLUNnZoWVokHlxzixkKN85N1lRaQLDojfs76+bL9vWw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pGMOiT6GB3DN+hzEe7vCmaz8+gdt+gIVilQoJk/gxaSJPVwpwVt/4HzoJPrJwv0oS
	 Yu6KjSxl1AYnPKlDL6d7GJu/t0rTvJSTTjdBRysCvL1yihzUXmneb2OnzJcIe9ehtn
	 DSiB+lEiEiWLuOuODO5UYGdHoqygDShYXRXTblYI=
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
Subject: [PATCH 7.3 011/509] KVM: x86/mmu: Flush all TLB entries, not a precise range, when yielding
Date: Thu, 10 Dec 2026 14:32:38 +0100
Message-ID: <20261210134023.552840491@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/mmu/mmu.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 8b10417433467..92811a8010b89 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1628,8 +1628,12 @@ static __always_inline bool __walk_slot_rmaps(struct kvm *kvm,
 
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



