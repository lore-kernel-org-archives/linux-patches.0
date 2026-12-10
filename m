Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915416;
	b=PzaEk5hWHNbx8mzBKyFa5d+lwvbYaqHgfMAZUlMSf41djS9suXK5BJM9GLcSeStwCdTv
	 l1zduuAHiL+X4kD9ac85n3CoIoZkZ4u9JuklvtjwygwmJrW1Onbw7NJi3Bu+w3xUs8hwv
	 Ylpx5g/EB5ZOkchqSLH6tYgI/Q6vUUhvptG3yH/fb9VqS5snQWJGUSL6Aw5b5BKd+Mavr
	 qdiMQKAtb/1FXJ5904goiEQrqtlt+MYvIDvMjjwAjX4LQiOopbKKSa5RfnPsupZJTuNB6
	 U8yZT07d/ea4qNM9LibE60pyjY6GW5Iy4jKrt3VEuQDI0XPSB77/MAIaK536I/tPViA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915416;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=85WxKW8pddvu1RuzsTVgikjc5fVnTiuLFFkT5HTXTgw=;
	b=hXZtpdqqisMDFyvSnmH8yP0yne7OdTwNPxbLuN8J0HxH8SF7JXgYbO/b6ztX+M52uBTV
	 Sm437VDYQOBpO4zr0bYFKodQamEN69vNGIjISgmSj9XLMguvyh6UAnHWEyJkZmFONdy3v
	 XmqrznskM0fGS47UOOS5p3mD+o2lYmgxjzXigjltkwz6SkPQzbTL8fCtUG1Ce6RkB/S8Z
	 EP8Z38y52D2mZpknvLu1ylt/jM9I6lOZPOcM+ojvGh0s6gQ/aODPI4FK90++yAjK11yU8
	 0u2XsRI5Eib3ElvS7Gvc0cA5uIRZZStBcEZmD7/sns+WBFbvYml8Ws31cOuLrGwyAEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xHalHY6W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3E4606A325;
	Thu, 10 Dec 2026 15:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xHalHY6W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0EDB1F0092B;
	Thu, 10 Dec 2026 15:10:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915416;
	bh=85WxKW8pddvu1RuzsTVgikjc5fVnTiuLFFkT5HTXTgw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xHalHY6WY53Ap6YMqzLAlR64rVPg/cjeaNU9ILM0WWoYb53uk3I/yZnxLky0t/MTA
	 WThPnAr3YsuLqsU5PLDZ6BGjlkxjj0xzLcUKP/qwEOKVkjGZfk3OEX5Z8BDwIY60yc
	 5nKXIocSpqS1vwq4sJcIcDgPuRw4j47DZlBrheMQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 026/502] KVM: WARN if there are in-flight memslot updates when a VMs process exits
Date: Thu, 10 Dec 2026 14:32:54 +0100
Message-ID: <20261210134023.826358109@linuxfoundation.org>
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

[ Upstream commit fd00a80aa395b803832ebaf1c494d721e9483dbb ]

Move the sanity check on there being no outstanding memslot updates from VM
destruction to kvm_mmu_notifier_release(), i.e. WARN if there are
outstanding memslot updates when the VM is dying *or* the owning process is
exiting.  KVM subtly already guarantees (and relies on!) memslot updates to
be mutually exclusive with the mm dying.

If KVM unregistered its mmu_notifier between .invalidate_range_start() and
.invalidate_range_end(), then the invalidate count would be left elevated
until the VM is destroyed, but if there were an outstanding memslot update,
it would be impossible for the VM to be destroyed.

Opportunistically change the WARNs to WARN_ON_ONCE() so that a KVM bug
doesn't unintentionally DoS the host due to spamming dmesg (hanging a task
is bad enough).

Cc: stable@vger.kernel.org
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261120195742.55768-4-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 virt/kvm/kvm_main.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index afbee2c66d3ce..179e494bb2746 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -915,6 +915,14 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
 	struct kvm *kvm = mmu_notifier_to_kvm(mn);
 	int idx;
 
+	/*
+	 * No threads can be waiting in kvm_swap_active_memslots() as KVM only
+	 * allows KVM_SET_USER_MEMORY_REGION{,2} in process context, and only
+	 * from the process that created the VM, i.e. to @mm.  If @mm is dying,
+	 * then there can't possibly be outstanding memslot updates.
+	 */
+	WARN_ON_ONCE(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
+
 	idx = srcu_read_lock(&kvm->srcu);
 	kvm_arch_flush_shadow_all(kvm);
 	kvm_arch_guest_memory_reclaimed(kvm);
@@ -1338,7 +1346,6 @@ static void kvm_destroy_vm(struct kvm *kvm)
 	 * notifier between a start() and end(), then there shouldn't be any
 	 * in-progress invalidations.
 	 */
-	WARN_ON(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
 	if (kvm->mn_active_invalidate_count)
 		kvm->mn_active_invalidate_count = 0;
 	else
-- 
2.53.0



