Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911590;
	b=lyyK0qE/AiOUEH9darAo3Xe4AiXmIFBAQ6PfpISRrWEC39tRg6AHSqXX8pZ12z0m4rRg
	 OZSzq/v0F55mH0Ub0in3ZyINYXBXJ+vEXU/RXudlHHtR/yNeAMwPLjjVf00xl5QZduvP1
	 rqW36pd+YGg7+Bmrb5VRm4xDYArEXNdLxcmk/BSup49OHuCP3XS8EWGXUKz67MQwBrqzA
	 7gt8JAGZEhMZcWWuKtL+tbknXu17fRFrvsjwCfzPfETRMDibiiaUnvFw4IF8hG2eUage9
	 wOJq7TQSYLmxxOOVbCBw7ywV2cnItm+uC1XEJhNJWhznHEw2D+O9q+dvnHWuHwWsivA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911590;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZPB/FCKi7nBratheZztCLxKCa2WGS8q5W/nCJj5JnVk=;
	b=J+DYgz2PwcTjE+QHquy1rh3vn46bZ1/Avgk6D2Sqr5Kn5RpI0Pp4ct10o4qGGj6VsUKi
	 x3bX6AIxD5w5FLE0wuQ3LXDxiqTUAmR58yElkOWJs1zyJi7qxvEgk01JxRExjX46hdeO5
	 On3RT89xLspIeMSYg5fZUebjg5kl+uufiT3I+lbgvbSliePt1cEV8S3E6gUDBomHZvJEN
	 yLRCb+KUlssBFwrh7bL5g4wQpe1KvDnwLlIM815/EB3XOdkyItUCTFD1rrutjCInhiKPk
	 mxkhq6mSl09l8kc3tJ1K/NPdxqnbuUSBM9qjRQdn52Fn7Jdfs9s1oRbmNk66f+bycqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z5TtuPPw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5878606A31D;
	Thu, 10 Dec 2026 14:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z5TtuPPw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22DBC1F00936;
	Thu, 10 Dec 2026 14:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911590;
	bh=ZPB/FCKi7nBratheZztCLxKCa2WGS8q5W/nCJj5JnVk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z5TtuPPwOkJ7YrHj+RjEvu+bhy40kZRCZUGuMfH39BKKXoMG7flA3905PFTYBdWjb
	 GhWHkW+E15OGMFIcDu3ksvb/o+qmdpc5wJpoa9oMnKLELQUPVp2cNwIps/0FHO0IjD
	 wxvDk7I0XlCLnds0mmkfBs13wC1ApCD1uiZJtJQs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko Bot <sashiko-bot@kernel.org>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 014/588] KVM: x86/xen: Pin kvm->mm prior to borrowing mm when setting event channel
Date: Thu, 10 Dec 2026 14:31:26 +0100
Message-ID: <20261210134032.364879094@linuxfoundation.org>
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
index 19148bd3327e4..8c1cdbae6e12e 100644
--- a/arch/x86/kvm/xen.c
+++ b/arch/x86/kvm/xen.c
@@ -1931,6 +1931,9 @@ static int kvm_xen_set_evtchn(struct kvm_xen_evtchn *xe, struct kvm *kvm)
 		if (WARN_ON_ONCE(current->mm))
 			return -EINVAL;
 
+		if (!mmget_not_zero(kvm->mm))
+			return -EFAULT;
+
 		kthread_use_mm(kvm->mm);
 		mm_borrowed = true;
 	}
@@ -1962,8 +1965,10 @@ static int kvm_xen_set_evtchn(struct kvm_xen_evtchn *xe, struct kvm *kvm)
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



