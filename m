Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443046;
	b=Wb1W9RVMAREX5hAbTbrILuy+ZRPKNJ+wqWy9kz0bhXI48SbB/98Ow5YX/zLU7HNybnNa
	 ag029aG4WukJqE+NwRlm2IvuR3OzRW4ZClSZz4Defj09jClj56zJRh8hVJ4mNmsa3zwwK
	 AUH7XqERB+G9ycp4jQDj2YXW1WF++m0o+0tGoRQcaz9LDy/lK8AEhJCwjidJU1mmJhxKP
	 s4d93Jsz3tVNuxcWSACf1jZjc61GrQGqNk9UHJNQInugLM591VC1qL7tUmoCZmpu6mv9z
	 KoLVSHuSAy/8N8zAIb/qA2IWRROIxYLHUeIVyoV2aRBjsQcuidKCL0RqlJyzZXFIppA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443046;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qzzJNjQDWiZjYs7aSizYKWRrYL1J6ZtyxrsSnH+upew=;
	b=EQ4wRzuVIb+lPvG1iQyU5D1oxZvrckTvR6v4miXLtyZiQs7Wl/is5qgO4U2TzIhsHsgV
	 sYaOUBMW3bu5j8Q/IgtF4jJ03daCmvBnZjZGiFIZtvi92plt5XGmr3PSDTnzGJeCCo9RP
	 OCYLToV6M7sJuYhdDHbnWfy4jJMTtqRmF3pGiiinkMr31B1jN1yoP46/j3Mh/eMxtTNLB
	 OFbDdjS6hIvR4/VbIQ+sLQmg3tOTwo7ZPYPSxYKyWqBku9//oTwWqcWchjjOG8JM9V90h
	 Vfb90ZUVIG3C0QRJY+gCqvl5isTI8OpfkvNCL0yuSTdpTB4L7tvljtqsx9wIAl+vLRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nRg6g+8j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C406606A31D;
	Wed, 16 Dec 2026 17:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nRg6g+8j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04D081F00936;
	Wed, 16 Dec 2026 17:44:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443046;
	bh=qzzJNjQDWiZjYs7aSizYKWRrYL1J6ZtyxrsSnH+upew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nRg6g+8jZiov5oCcD+B/73DDMQGpTKYtFg+E7+U/BVeSQMR0eNaL3RgQIQgHhew6z
	 B7Fu6Sz0WMjXy1RI18ItBZ962GDEP0mF011d19hOWZnQyKx228FpazXu1Zdrfat1RC
	 v3tT1zwBrn/oWiHu00YEXvXNW2Lgq99SLlPt67/A=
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
Subject: [PATCH 6.6 254/631] KVM: x86: Introduce helper to check if auto-EOI is set in Hyper-V SynIC
Date: Wed, 16 Dec 2026 15:47:10 +0100
Message-ID: <20261216145300.868145769@linuxfoundation.org>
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

commit 16e880bfa6377871da233c846ecdf23db2bf1d97 upstream.

As a preparation to making Hyper-V emulation optional, create a dedicated
kvm_hv_synic_auto_eoi_set() helper to avoid extra ifdefs in lapic.c

No functional change intended.

Reviewed-by: Maxim Levitsky <mlevitsk@redhat.com>
Tested-by: Jeremi Piotrowski <jpiotrowski@linux.microsoft.com>
Signed-off-by: Vitaly Kuznetsov <vkuznets@redhat.com>
Link: https://lore.kernel.org/r/20231205103630.1391318-5-vkuznets@redhat.com
Signed-off-by: Sean Christopherson <seanjc@google.com>
Signed-off-by: Andreas Ziegler <dev@andreas-ziegler.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/hyperv.h | 6 ++++++
 arch/x86/kvm/lapic.c  | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/hyperv.h b/arch/x86/kvm/hyperv.h
index 5135fcd1b3a05..bfc21afa738bc 100644
--- a/arch/x86/kvm/hyperv.h
+++ b/arch/x86/kvm/hyperv.h
@@ -107,6 +107,12 @@ int kvm_hv_synic_set_irq(struct kvm *kvm, u32 vcpu_id, u32 sint);
 void kvm_hv_synic_send_eoi(struct kvm_vcpu *vcpu, int vector);
 int kvm_hv_activate_synic(struct kvm_vcpu *vcpu, bool dont_zero_synic_pages);
 
+static inline bool kvm_hv_synic_auto_eoi_set(struct kvm_vcpu *vcpu, int vector)
+{
+	return to_hv_vcpu(vcpu) &&
+	       test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap);
+}
+
 void kvm_hv_vcpu_uninit(struct kvm_vcpu *vcpu);
 
 bool kvm_hv_assist_page_enabled(struct kvm_vcpu *vcpu);
diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index 61d70cf48bf0f..dbb39edfce4b8 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -3006,7 +3006,7 @@ int kvm_get_apic_interrupt(struct kvm_vcpu *vcpu)
 	 */
 
 	apic_clear_irr(vector, apic);
-	if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
+	if (kvm_hv_synic_auto_eoi_set(vcpu, vector)) {
 		/*
 		 * For auto-EOI interrupts, there might be another pending
 		 * interrupt above PPR, so check whether to raise another
-- 
2.53.0



