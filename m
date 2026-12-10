Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910155;
	b=2puPQXQIalgunIz5GIf+qwU/6punZUUfM3JOjhteJHPVbfrcPcYAhbksHVQbObE7PPbf
	 7VPMieJxZm98+kohh6TjfvMqvwOIedWp4JXsLvK2OYVicIhVbe2DoZ8M+L16WWzXbjpFx
	 0ZEMaC1KZXNcnpVSvTjZ5cswI1opqRe0FAGRnfn15dOG8dMVm4AySIGJXsxgZR8hSkMWZ
	 dyNMnfN1LitCASWhYerDbaIlOqsoOBJb49T5h3Nyi3wC+sOyqkRfjsz+7VNDs0vM99u2O
	 3Pw/Tp28t5+mPAyfgKRwIhDB/vQZ+ZHTW7wEIbnQ7vipgHrHKmVdMLaxPPfNiBrhzTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910155;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7F03YvId1KckiRy0SKHFk8cGUwe6HKnZr1yv0RotGAM=;
	b=u66X8ujL2aLHQEr/FQ1d+d6E5Ilq2ehId85DkzQxl86TyN5ejdqRc5MHtdT4rwy1ZZzb
	 PcuRf5thWsh5GUk05KVV1hmsIU/Zc8o4LW6gNsF4tKGlnwOg7iwO5/ZacDCSasWzhdGbM
	 KIYXgNQmahrCX2M1OySOuCUYK94s5rYpCN/jEYCP8G6KOOOO2LYQBhSVKhRhOxZoIDzvY
	 pGuLUZbFDGBrNUoeaFWmOyFBYtGracrH2LgaU7pldtnkd1PqQCnDML/iTkrtQDOQDo+XD
	 HWTW0xiSPJW+uREc3Q64SxITfUD5Oc7F2jdW8syLK8Nu07wEMPVU4VtAl5kMUQXnu1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FElK2so3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33696606A31A;
	Thu, 10 Dec 2026 13:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FElK2so3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 682681F0092B;
	Thu, 10 Dec 2026 13:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910154;
	bh=7F03YvId1KckiRy0SKHFk8cGUwe6HKnZr1yv0RotGAM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FElK2so3ZkdtOaDNSmesfxo5eZxpL6mnUdIDpxmdc/CVBtGxqEBjvrrf20Xa/m0Li
	 zjnIxGHPLWIBlMpLnjizHkiuV/tkHvJSdC7rYEw7tXzaWcEHE1GdA094DPpb7mf90A
	 nUqzzAZJiQBqOCcsJ0m+EEpdx12geGIP6NqxWXK4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko Bot <sashiko-bot@kernel.org>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 013/509] KVM: x86/xen: Pin kvm->mm prior to borrowing mm when setting event channel
Date: Thu, 10 Dec 2026 14:32:40 +0100
Message-ID: <20261210134023.610839287@linuxfoundation.org>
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
index 6d142813dda8a..4c31da3247c8a 100644
--- a/arch/x86/kvm/xen.c
+++ b/arch/x86/kvm/xen.c
@@ -1954,6 +1954,9 @@ static int kvm_xen_set_evtchn(struct kvm_xen_evtchn *xe, struct kvm *kvm)
 		if (WARN_ON_ONCE(current->mm))
 			return -EINVAL;
 
+		if (!mmget_not_zero(kvm->mm))
+			return -EFAULT;
+
 		kthread_use_mm(kvm->mm);
 		mm_borrowed = true;
 	}
@@ -1985,8 +1988,10 @@ static int kvm_xen_set_evtchn(struct kvm_xen_evtchn *xe, struct kvm *kvm)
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



