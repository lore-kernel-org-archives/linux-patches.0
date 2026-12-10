Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915514;
	b=xQqLgfL/t7GpC5f7LLehhLZxf1VP+yf+SbYJP4uQ7tZ3Ogca6MPwf24gOSfB1bmmX59D
	 9Ps4TlfI6AZ6LPdGWJ49PyKEAX8JgrpoyFacilM3b9eszdiaqTUDqvwLZ7xE4FNJLkyge
	 gtOW2bZntsNyb+Wwly+Cgn5sRfKOaKbP0X8mrH8+vRUk1Yhn0qNXheBCoHxt4q+jygGVt
	 ZvO5AYIprqWrBfJtLuXtj6rlvRXQH96qjkfznvnw+D7ZeY9p0Ls/yb8V0vPcI52779kfh
	 VYQQAPSnNYiXy8/Og/SZ/UKrlTeqYWSZ/Qq5+7HTqtXz996/NIt5cFkxBsoNvvblQxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915514;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/LQLqoataXbo1gsRUsOqEuEPU2yKQ1vyP0JnmA5+k8E=;
	b=HGxlW+J3gV1ZLSEbl3qPRAWmnmGWAPQbQukcpvzhWwysdAemASLoySsn/eYNA7k34P56
	 SWZiuWWkW94Uk9STaa5loBTf6I8piujcfJCr7HheFKf521JMuF6lJBT980schWKof99cQ
	 2mWfA4FHPIyUBd25cU0yqDLY+sy49bfKZF3CS+L6MwlPIjfUCvH53lMrtbmNchkEnQxef
	 EMWNa2T9z+/1x838N5J+hFHS2cO6TlbAlrQd7M2ISjdQFU9HcmIvcVMGMKDZ1xAfReEm/
	 DtZqZUsXs91B3y4L7RA2A3oRT+chb/rY+WWFbsYmQSHRfnZU2Lhe0URzUwo+6cUIx7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SWA6tri3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D207606A31D;
	Thu, 10 Dec 2026 15:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SWA6tri3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70EAB1F00936;
	Thu, 10 Dec 2026 15:11:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915514;
	bh=/LQLqoataXbo1gsRUsOqEuEPU2yKQ1vyP0JnmA5+k8E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SWA6tri36L9awELQlQBxTu2W2FNYFHX/EfK86rbZKZXL2VtTMMdWleogG4YQMrmN3
	 8uwDwWA0Q9uxIUFtXHbJUaA8iGMY6jkhMzs/9f1tqC5j6FLwNTGOEZwTUSfyiTWgHM
	 Thqs621EY6fnpWC1AK2Ko+1UqDI5dTZWb/GuaMFk=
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
Subject: [PATCH 6.6 021/502] KVM: x86/mmu: Flush all TLB entries, not a precise range, when yielding
Date: Thu, 10 Dec 2026 14:32:49 +0100
Message-ID: <20261210134023.688174197@linuxfoundation.org>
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
index b79f937dd59ed..b0ed5c2f10864 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -5954,8 +5954,12 @@ static __always_inline bool __walk_slot_rmaps(struct kvm *kvm,
 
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



