Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913757;
	b=ZxQtvxr13dn/20T54ruhN/xJXJyZg+e20s+GigDAHYe1pyROtjfyn+Zn74aVyjX9WLTV
	 JYuKv5QTRXFFWjOkj98vdiIZ27J67EogppC/5DQZaq1/OlJoLZrcdvyTS7K+jBojKgnMi
	 lv5q6BHReYCPBrT8m3XiCjc/A49DTVd7GSXwPqbytk4yd6/Fp6SrQNrGb1kSnLp70dGXT
	 jC+48YL18pw1soinj7CPX9711+aYKMQGGZSC+SllJCo6TKrKcObF08q0DV56ZRdG/f2uc
	 BwtMw82aflflFhcJIYcWRgAYGx0X4FS8ElQJ7SoidNSYEJJh5Kv1AIZyKtlGYFhFQig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913757;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mQfzlcD3yZkpcDhO497ydFKD8Qt6l152p5TmAjUqU/o=;
	b=PK2rBqB8FGSxJcwSWWQTHuj5JePbH02Ce7bQc1+tJEHAUgOVXDGSt0NgDcUDowjY74Je
	 8QysISnBC6qrd4C9BCTufaJPyKiUAKkvP+xCwJUmbdHSor77o+vpwXqFF9r6gPqT9Zzs6
	 exQMsyHlShMxaUnFn9dcgwiQ4EZIBufbr++aWiKSVu2ubp+5GOTpZUtcETC4pGn0Ew6qe
	 A5aGycVc0urWIOqNcO85OuuqFHBzGZpIllfFtMrE2bcXq2tQX5Q7NWPgMmdtDu87jd352
	 wvK5zx2chCPo8FLpbzk6fDIXkw1WM52+XNK1debEpzEdJp5xmgxDReIo1l8Klu4H7vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ncDZPVr6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8465606A31D;
	Thu, 10 Dec 2026 14:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ncDZPVr6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EE721F0092B;
	Thu, 10 Dec 2026 14:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913757;
	bh=mQfzlcD3yZkpcDhO497ydFKD8Qt6l152p5TmAjUqU/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ncDZPVr6ELvlNWqiBtRrBXWZM/5M9PP6uBxOImCMlJ+uZy4XnO1LcueDvadreJtTz
	 1d/jHYnbinykgmvMt97sNjIvfgh/xgUbR60+hfowqMK/Y6xZvPGNhg62ho9TfaIJSw
	 WFYgdqfmyrQ9aklAVM4OpuC+b4TlImePUKCnSW00=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko Bot <sashiko-bot@kernel.org>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 026/592] KVM: x86/xen: Pin kvm->mm prior to borrowing mm when setting event channel
Date: Thu, 10 Dec 2026 14:31:37 +0100
Message-ID: <20261210134032.971770116@linuxfoundation.org>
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
index d50db6b54be24..635ece5b184c8 100644
--- a/arch/x86/kvm/xen.c
+++ b/arch/x86/kvm/xen.c
@@ -1876,6 +1876,9 @@ static int kvm_xen_set_evtchn(struct kvm_xen_evtchn *xe, struct kvm *kvm)
 		if (WARN_ON_ONCE(current->mm))
 			return -EINVAL;
 
+		if (!mmget_not_zero(kvm->mm))
+			return -EFAULT;
+
 		kthread_use_mm(kvm->mm);
 		mm_borrowed = true;
 	}
@@ -1907,8 +1910,10 @@ static int kvm_xen_set_evtchn(struct kvm_xen_evtchn *xe, struct kvm *kvm)
 		srcu_read_unlock(&kvm->srcu, idx);
 	} while(!rc);
 
-	if (mm_borrowed)
+	if (mm_borrowed) {
 		kthread_unuse_mm(kvm->mm);
+		mmput(kvm->mm);
+	}
 
 	return rc;
 }
-- 
2.53.0



