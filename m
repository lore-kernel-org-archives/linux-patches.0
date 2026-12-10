Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913763;
	b=IdW4Nz0ztW+izkoQAh9lizbWneni6cr1riPmu5MpZwwdloG9WoQNqncy4GjKGCmcI99G
	 ssrB1qKHNPDwvQ550/KJimXHpuik0VcaRw/yLaFbt6B/i9kxH5Z2jI1S1W0mXnWCd9aUI
	 HZq68c86Bo/l38yIu3le5YiiK0nx+6riwV669ts7A5NchaKpOhhASxUFM9OrrkrxZrgjf
	 ZYw6hTW8ENV4puwJvD6G59HVgzAsPJqGhJ9Svqf5eOSAlGyfT8ZPb53CW2LmxfSCmxopu
	 A06OUrtvPOfyVFluYYwhzaqERSbGE2ugXBCgZNFEhiXXBMnZzolDyDz6guB6QDnNlkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913763;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IGiAGKNjZcK7ZX51PaMZm2NAWq8PZ2QY9CySZf25zEk=;
	b=Hb0jof7M8IFtArchQN6TY3iSOgBgNOPBna+jQdID6P5zaofppCRX0l/pKoBuRpZ3XGVc
	 jNXilByQ3wl4VoqI2VfaHvDTYDqeWsxfTISuNt5pUSczJ6BS2bcMVP6hBuj9M8xOlNXkW
	 onfcjx+fOyPVY03ktBtHPhuSgdL18L93ipNfg/nmDQGGT7XDIelu38y4lIlaCQRuuiASq
	 o7qThaAtQr8MeQa+gYxCWpfsZLF7ZKSxB48aMpprfFegU/6XTNVWztFEqlog9sbQX0EpG
	 BJJAu2eTlOwc/6KB+2MHNkBKjjjXVQKu2bslscYVU9obmg2lPVxNOwBdfNZJIYZXlGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o1OMo5hb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0428606A31A;
	Thu, 10 Dec 2026 14:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o1OMo5hb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F216A1F0092B;
	Thu, 10 Dec 2026 14:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913763;
	bh=IGiAGKNjZcK7ZX51PaMZm2NAWq8PZ2QY9CySZf25zEk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o1OMo5hbrtOg+AEgrPdRxR516E8d8QVUhak56yRil1rITHRT4X4/xay0/Q2PsJT+C
	 eXkvi/Le4n69M2B6YTey86+BiVCd/3l42CIdR14G28sPz8owo5JzvLwrkym5mjbmRT
	 0rKnL8vCs3sHkMoBM8In5jb3yZOctVb35wcnCUMo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 028/592] KVM: WARN if there are in-flight memslot updates when a VMs process exits
Date: Thu, 10 Dec 2026 14:31:39 +0100
Message-ID: <20261210134033.025026527@linuxfoundation.org>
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
index a83772ea4cf7c..02290261e64bf 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -911,6 +911,14 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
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
@@ -1345,7 +1353,6 @@ static void kvm_destroy_vm(struct kvm *kvm)
 	 * notifier between a start() and end(), then there shouldn't be any
 	 * in-progress invalidations.
 	 */
-	WARN_ON(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
 	if (kvm->mn_active_invalidate_count)
 		kvm->mn_active_invalidate_count = 0;
 	else
-- 
2.53.0



