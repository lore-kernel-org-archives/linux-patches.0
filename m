Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445055;
	b=z79Y7kDxlKxt+biyrUAbzq23m3cgAgx4/9oJu7bhhiCHjG2B2kFLHzaJORIArpSwH2Kj
	 Rd2XrwBiFHf0uI9gPUJ3geVMbsG/ldfcHNQ5F2De7mYSkfk7ZilgzD6JAstQIc+DTbjKE
	 nZcuor5o+VYJlyFEyMprI7b+dgyjlt8uZCsQg1PnigzMrw6ton5+pFhEIDqNK4E2Tlx34
	 mr8lZ2VrMkHRGY1NvQyqm/fCRtBeo7/EIDe6EQBVunLX7ODoZ3dYUei6YOwrVWf9lM0jQ
	 8EuGdZQZvdtjIXPTmq0LuJV56KGTZThaLq7ZTdsWBty1xGu7x4wYLzpyueq3ZM/RigQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445055;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=exkkKPuP8wzanxmCXBNxbt1+q7EPKLelX0c7kcgkzzs=;
	b=pjKFSd1Uz18E6YsbfDDyRnPPJ3v2zkLymAkOT3GxZCkN9xZ2huoyNffr+x5QDRgf9fEN
	 LJZrgjiMNoqGYCv6jdZ81c90UxAhKxNwbTJJ1xMHt48z9MbKk4GCHxzpLv3xvD+LlUqS/
	 tZGInrSWt6Za8UOzaTY242NzaFkAZk/jE+pWrWWW8Jx0gbxHy1LbZgr8JOdWCjhZxy2gE
	 EpzS362ePQw5d6U2ROdeRf/nf8YJeFP9GjKtyeJl7zn7Bxh7ZneZJFOlMCO9fxo+vX4x7
	 PvamfDKcwbF8Arxm992lAh3Cubmn5eY0YDbK09+FHDiJ3HRw5LfGWdjvUUpBGOlPGyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QuW69au3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB441606A33E;
	Wed, 16 Dec 2026 18:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QuW69au3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33D511F00936;
	Wed, 16 Dec 2026 18:17:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445055;
	bh=exkkKPuP8wzanxmCXBNxbt1+q7EPKLelX0c7kcgkzzs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QuW69au3te+azorUTVgW6Gk4dv5wDgg2S/JCMrA5e+T/sEBiR6nIOrmlOXqx0yoY2
	 2bzcrvNLocl9qRlhi8ZG+QBjObSgy3BlbrU7470QKqcjPF8AF8JtX9z+bHAHb3Nqdo
	 rZAcqWsQ6HtrnAAM65WttfUFkV6Tdpf+v409QB+U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko Bot <sashiko-bot@kernel.org>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 325/540] KVM: x86/xen: Pin kvm->mm prior to borrowing mm when setting event channel
Date: Wed, 16 Dec 2026 15:49:42 +0100
Message-ID: <20261216145255.273701812@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/xen.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
index 57c4f2ef4b7f0..de697cc687161 100644
--- a/arch/x86/kvm/xen.c
+++ b/arch/x86/kvm/xen.c
@@ -1636,6 +1636,9 @@ static int kvm_xen_set_evtchn(struct kvm_xen_evtchn *xe, struct kvm *kvm)
 		if (WARN_ON_ONCE(current->mm))
 			return -EINVAL;
 
+		if (!mmget_not_zero(kvm->mm))
+			return -EFAULT;
+
 		kthread_use_mm(kvm->mm);
 		mm_borrowed = true;
 	}
@@ -1670,8 +1673,10 @@ static int kvm_xen_set_evtchn(struct kvm_xen_evtchn *xe, struct kvm *kvm)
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



