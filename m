Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443052;
	b=Ppre9Hf5FLupbv0+UzJBLxABppmoKWjd+alBBk7klxl7VkmHtCBNgN9tLHwTSoYRmeE8
	 DWBT08WIDwDb5B61pmWt5R04vLi6pTzYgyo7oGXBptzhfMNslfH+kt7HS2LOUgrEl5CrK
	 NFKfmodGvcQXDoOLTgmfeiXf6LnlewnlgludrUpR7WyI0LphG31v5IMZC+G8B1Fo4ydG5
	 4YVYbVf+DZJBIePCD3RS8zqCTfqjnuKocMpb1Y4ppETY2SLe9BxHOU53rq5ezfQwYCEla
	 Rqt/lRamwd+K8K87Xfo0OJ5rQ+k3hXky6ssGGIdt3D2EgO6lisgvVlXdwpYUws2qpug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443052;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J14c9Focr7sHYRQTSvk3pVe/sAQ+feuBzcJjkm0zpdM=;
	b=mNO8qg0jKSSSMRK0EPqfYbClrIgpo8itdxNA06XELwxwrMoE8orlbTAkoswn8iul36mC
	 MBUl8Lzj0eMF9ZjLldF9dIv7SxtlbqyNBGJijhe4+pQklDiz2QY7Bu5/Odsv3GrQvuNjC
	 ChecpkBKEHxkgQZEaoEo5UOQpL9J2ErT29fzl91Au2ala1SrXUjqtB/urMxggnAseYzC7
	 oygNMaRDEWSxL+0WlaPKq1mnd10JD0kjRVwc8iThggpUkS+lUL9uRZG9+yOXZcn01HVXr
	 p9YmyWP706mvcDdY4DoRvog8CWx6BVzTPXhRmpznBHAqAlHbQTt8Yh8xra/MSBLMbUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AfC0OA2m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EA2606A31D;
	Wed, 16 Dec 2026 17:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AfC0OA2m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7554B1F01562;
	Wed, 16 Dec 2026 17:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443052;
	bh=J14c9Focr7sHYRQTSvk3pVe/sAQ+feuBzcJjkm0zpdM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AfC0OA2m8cIMDtxD733dTEHktKf68jGYNW7ntlfvMJTMcP39jaG5duJkwdH9p8aFa
	 nbHJ7DscgS/pN6BreBpXpR8T3HCVaOjInccgcb2bccuZL0+T2esqc4vnfgSh8D3SYb
	 n86s4ATiCoUaFEqh6SpdcGsoVK4mSTR9w/FQjk0g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maxim Levitsky <mlevitsk@redhat.com>,
	Jeremi Piotrowski <jpiotrowski@linux.microsoft.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Andreas Ziegler <dev@andreas-ziegler.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 256/631] KVM: x86: Introduce helper to handle Hyper-V paravirt TLB flush requests
Date: Wed, 16 Dec 2026 15:47:12 +0100
Message-ID: <20261216145300.922040892@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Vitaly Kuznetsov <vkuznets@redhat.com>

commit af9d544a452114eb54638015544b884e1befd0fb upstream.

As a preparation to making Hyper-V emulation optional, introduce a helper
to handle pending KVM_REQ_HV_TLB_FLUSH requests.

No functional change intended.

Reviewed-by: Maxim Levitsky <mlevitsk@redhat.com>
Tested-by: Jeremi Piotrowski <jpiotrowski@linux.microsoft.com>
Signed-off-by: Vitaly Kuznetsov <vkuznets@redhat.com>
Link: https://lore.kernel.org/r/20231205103630.1391318-8-vkuznets@redhat.com
Signed-off-by: Sean Christopherson <seanjc@google.com>
[ Context adjustment in arch/x86/kvm/hyperv.h: commit 51383f32fe9e
  ("KVM: x86: Make Hyper-V emulation optional") is already applied in
  6.6.y, so the #else branch follows kvm_hv_vcpu_flush_tlb() and already
  provides the !CONFIG_KVM_HYPERV stub. ]
Signed-off-by: Andreas Ziegler <dev@andreas-ziegler.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/hyperv.h     | 13 +++++++++++++
 arch/x86/kvm/svm/nested.c | 10 ++--------
 arch/x86/kvm/vmx/nested.c | 10 ++--------
 3 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/arch/x86/kvm/hyperv.h b/arch/x86/kvm/hyperv.h
index d027b0f9362f1..1dc0b6604526a 100644
--- a/arch/x86/kvm/hyperv.h
+++ b/arch/x86/kvm/hyperv.h
@@ -249,6 +249,19 @@ static inline int kvm_hv_verify_vp_assist(struct kvm_vcpu *vcpu)
 	return kvm_hv_get_assist_page(vcpu);
 }
 
+static inline void kvm_hv_nested_transtion_tlb_flush(struct kvm_vcpu *vcpu,
+						     bool tdp_enabled)
+{
+	/*
+	 * KVM_REQ_HV_TLB_FLUSH flushes entries from either L1's VP_ID or
+	 * L2's VP_ID upon request from the guest. Make sure we check for
+	 * pending entries in the right FIFO upon L1/L2 transition as these
+	 * requests are put by other vCPUs asynchronously.
+	 */
+	if (to_hv_vcpu(vcpu) && tdp_enabled)
+		kvm_make_request(KVM_REQ_HV_TLB_FLUSH, vcpu);
+}
+
 int kvm_hv_vcpu_flush_tlb(struct kvm_vcpu *vcpu);
 #else /* CONFIG_KVM_HYPERV */
 static inline void kvm_hv_setup_tsc_page(struct kvm *kvm,
diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 3838bd506763c..79c9bebb47c81 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -498,14 +498,8 @@ static void nested_save_pending_event_to_vmcb12(struct vcpu_svm *svm,
 
 static void nested_svm_transition_tlb_flush(struct kvm_vcpu *vcpu)
 {
-	/*
-	 * KVM_REQ_HV_TLB_FLUSH flushes entries from either L1's VP_ID or
-	 * L2's VP_ID upon request from the guest. Make sure we check for
-	 * pending entries in the right FIFO upon L1/L2 transition as these
-	 * requests are put by other vCPUs asynchronously.
-	 */
-	if (to_hv_vcpu(vcpu) && npt_enabled)
-		kvm_make_request(KVM_REQ_HV_TLB_FLUSH, vcpu);
+	/* Handle pending Hyper-V TLB flush requests */
+	kvm_hv_nested_transtion_tlb_flush(vcpu, npt_enabled);
 
 	/*
 	 * TODO: optimize unconditional TLB flush/MMU sync.  A partial list of
diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index afff667c8ad9f..a2109f4864f30 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -1176,14 +1176,8 @@ static void nested_vmx_transition_tlb_flush(struct kvm_vcpu *vcpu,
 {
 	struct vcpu_vmx *vmx = to_vmx(vcpu);
 
-	/*
-	 * KVM_REQ_HV_TLB_FLUSH flushes entries from either L1's VP_ID or
-	 * L2's VP_ID upon request from the guest. Make sure we check for
-	 * pending entries in the right FIFO upon L1/L2 transition as these
-	 * requests are put by other vCPUs asynchronously.
-	 */
-	if (to_hv_vcpu(vcpu) && enable_ept)
-		kvm_make_request(KVM_REQ_HV_TLB_FLUSH, vcpu);
+	/* Handle pending Hyper-V TLB flush requests */
+	kvm_hv_nested_transtion_tlb_flush(vcpu, enable_ept);
 
 	/*
 	 * If VPID is disabled, then guest TLB accesses use VPID=0, i.e. the
-- 
2.53.0



