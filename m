Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915519;
	b=LAyPLq+KzofvCGtiNgbYxCifCfUh8TcaJwA4GYG158Bii+xUM9qd/UtXnV+DCAdcG95h
	 gKZ2lmsb/D68nMKjRoJwwnIjntUCdBwsVnF44v/TQyP4qLfD+q5yLG4jBPE5F345MtFOf
	 QvyiFPFHRYJhpvuzKihujEZwB21zXiqzFhOS+6vKnnOOpqLox/lcuKyVvDZ7li8U+swFv
	 NLIilax+Uc5uuLSSBrEUg/W9eNsfIPRvACDbf1i0kAwxF+amR6sGUvqhRds59ihOfXnoR
	 /QqXCWBbqNAqE+eTcUjfWGzxQj5bnhGi3ATUyMY3CphsX0KWUdF2PfFeojbVc7CSdFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915519;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3meZc/+SDqL4KkmBYh5blcpzLz7QPRR8vdYD+LM5ewM=;
	b=HeeRoIjxCrYFUp4tOS8F8OxLQWLYpqhjArcgkR5rwFzDkYyGPEMlISPor8kMxvRyB9u8
	 afYUyPQp3GmJZchBf1XQGGRFXAyOT7YosAYXWBB/fZ9bqK5S4ug8ct0UkhxTroUfYOIE5
	 NoNOFHXSACFhAfvtSKTJeyvtKsCh3e7E2hvktNjevIgkHSRB6WpRKymNEWFi3LXXHrZGV
	 EMXGLMlec/L9I8st9kgtAY+oaC0WdM5FB2ZrSn4CgCc0Zq0WA+QhIMbBjxZH8GpgZA0DD
	 Gmiznkx3TVFiVFZRJKu4lQWzUpGprn1d1/g9RnzQPzmlzbYzbkRY231T9dYy8WqBzBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UH4ptBvE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39CB606A31A;
	Thu, 10 Dec 2026 15:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UH4ptBvE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F40EE1F0092B;
	Thu, 10 Dec 2026 15:11:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915519;
	bh=3meZc/+SDqL4KkmBYh5blcpzLz7QPRR8vdYD+LM5ewM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UH4ptBvErgqRCeUL/zYKyP1pjZXjnY5OZOQsek9ZEMXMAnv7WIUfjy+dgyeNDLSwm
	 SvtGmB8jNe5j5J0hzdKlLkDB8S6ULsYTGwL2dgFBy1eWycBeSbXpAzSDo/KmIAyrp3
	 qNZAxwhE+LbEn/+i6kj1934W2d8oO7M9GGeRdqqc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko Bot <sashiko-bot@kernel.org>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 023/502] KVM: x86/xen: Pin kvm->mm prior to borrowing mm when setting event channel
Date: Thu, 10 Dec 2026 14:32:51 +0100
Message-ID: <20261210134023.743749296@linuxfoundation.org>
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

[ Upstream commit d6d94b952ac457d3c34aad172cacf00ef01eef8c ]

When setting a Xen event channel from a kthread, get a reference to the
VM's mm prior to borrowing the mm, and bail with -EFAULT if the mm is dead
or dying.  The VM's irqfds are deactivated only when the VM itself is dying,
i.e. the worker can trigger event channel writes if the VM's process exits
before the VM itself is destroyed.

Note, there's no need to use mmput_async(), as kvm_xen_set_evtchn() borrows
an mm if and only if it's already running in a workqueue.

Fixes: 14243b387137 ("KVM: x86/xen: Add KVM_IRQ_ROUTING_XEN_EVTCHN and event channel delivery")
Cc: stable@vger.kernel.org
Reported-by: Sashiko Bot <sashiko-bot@kernel.org>
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261120195742.55768-2-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/xen.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
index 9dad266350609..e73c547b94aab 100644
--- a/arch/x86/kvm/xen.c
+++ b/arch/x86/kvm/xen.c
@@ -1689,6 +1689,9 @@ static int kvm_xen_set_evtchn(struct kvm_xen_evtchn *xe, struct kvm *kvm)
 		if (WARN_ON_ONCE(current->mm))
 			return -EINVAL;
 
+		if (!mmget_not_zero(kvm->mm))
+			return -EFAULT;
+
 		kthread_use_mm(kvm->mm);
 		mm_borrowed = true;
 	}
@@ -1724,8 +1727,10 @@ static int kvm_xen_set_evtchn(struct kvm_xen_evtchn *xe, struct kvm *kvm)
 
 	mutex_unlock(&kvm->arch.xen.xen_lock);
 
-	if (mm_borrowed)
+	if (mm_borrowed) {
 		kthread_unuse_mm(kvm->mm);
+		mmput(kvm->mm);
+	}
 
 	return rc;
 }
-- 
2.53.0



