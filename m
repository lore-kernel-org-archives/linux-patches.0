Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443049;
	b=b1e/7qgl0z/Vy1oxbkk7ONlWNkr41Xsz8MWernd0U9oqVA0kBBfBgG+n4XWqT8gaM2Ab
	 s0kB9v/YfWqn2K3U03yMno3YeT5FUvw1Hm9J5KWp6XPdo3VUcPdxUcUwzSxaH6urUslF3
	 6mW7keap02nVu/pS+cpa/j45PlDzhUUfRiRyBUvu7HZVWlCWG1whNfu5NF8M1x/PJwWj9
	 zZDewZhqceRst2r5o8IAbEbYHKAUtVcDBrNOzXZ92a2DDF9WXEM1Yn9hVA6124P2bpKdx
	 9slOec5uE2j2KSxldNnMsMAgpfobd5NLuJXScWZsNTC/j7IsVyTJtrzmBJ6oPSVVVzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0QQx40ptbdf8BKQrW+jD5FHsqj2BCGrWUvRgPW0OcL8=;
	b=IadmkecjK/QjoZcGfy+dAvHCYfhD9vKQWF3N/yiWrft11J41e8GQY1ccTx//O0LydtS5
	 UhN9kQ+CLzZfuuMTsBCBO8wqzFfmhliB4E/NWv9wpQ7QV+UTd5Few8TQqZEhgwb9Q/rOz
	 3Uw9BR6/Fbk2GUGrr2OpKrGwCZQRDSGWtj85iirK52sctKgK2hWcVO6O3jioMWT+/lbXb
	 u9lq807rKO7nV4atBSRhLQd2CnT+xaBmfEsrs7kJ4rykiYjSwISqf0+josvLR6PbSN3D/
	 LjQzhcEDyDDHyW6g18+T5Co4oeaX8VMDGzKEB98e1VYlz10TMtahFJx5smBdNsQw1rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zDetTFLZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B10B606A32C;
	Wed, 16 Dec 2026 17:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zDetTFLZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB12C1F01567;
	Wed, 16 Dec 2026 17:44:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443049;
	bh=0QQx40ptbdf8BKQrW+jD5FHsqj2BCGrWUvRgPW0OcL8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zDetTFLZXAEIvvS1rRVQt5AtkKbY0JG0ek4KPoD/3Cx6drvh34/+2qws+sXmQFEJ1
	 xkga8LCb6+weTT8Q4u8IHLoNBkdyY8WlZ2ACYWnJ2NPLtsUZmq81YsGBdvgjsp/m3W
	 /vbmvCFPO62sO6TgCcfV+2bguzsl/RO9S3tNy5xA=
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
Subject: [PATCH 6.6 255/631] KVM: x86: Introduce helper to check if vector is set in Hyper-V SynIC
Date: Wed, 16 Dec 2026 15:47:11 +0100
Message-ID: <20261216145300.893917170@linuxfoundation.org>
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

commit 0659262a2625ca3e4061796cd4f4935091220056 upstream.

As a preparation to making Hyper-V emulation optional, create a dedicated
kvm_hv_synic_has_vector() helper to avoid extra ifdefs in lapic.c.

No functional change intended.

Reviewed-by: Maxim Levitsky <mlevitsk@redhat.com>
Tested-by: Jeremi Piotrowski <jpiotrowski@linux.microsoft.com>
Signed-off-by: Vitaly Kuznetsov <vkuznets@redhat.com>
Link: https://lore.kernel.org/r/20231205103630.1391318-6-vkuznets@redhat.com
Signed-off-by: Sean Christopherson <seanjc@google.com>
Signed-off-by: Andreas Ziegler <dev@andreas-ziegler.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/hyperv.h | 5 +++++
 arch/x86/kvm/lapic.c  | 3 +--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/hyperv.h b/arch/x86/kvm/hyperv.h
index bfc21afa738bc..d027b0f9362f1 100644
--- a/arch/x86/kvm/hyperv.h
+++ b/arch/x86/kvm/hyperv.h
@@ -107,6 +107,11 @@ int kvm_hv_synic_set_irq(struct kvm *kvm, u32 vcpu_id, u32 sint);
 void kvm_hv_synic_send_eoi(struct kvm_vcpu *vcpu, int vector);
 int kvm_hv_activate_synic(struct kvm_vcpu *vcpu, bool dont_zero_synic_pages);
 
+static inline bool kvm_hv_synic_has_vector(struct kvm_vcpu *vcpu, int vector)
+{
+	return to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->vec_bitmap);
+}
+
 static inline bool kvm_hv_synic_auto_eoi_set(struct kvm_vcpu *vcpu, int vector)
 {
 	return to_hv_vcpu(vcpu) &&
diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index dbb39edfce4b8..31ee06206cb04 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -1489,8 +1489,7 @@ static int apic_set_eoi(struct kvm_lapic *apic)
 	apic_clear_isr(vector, apic);
 	apic_update_ppr(apic);
 
-	if (to_hv_vcpu(apic->vcpu) &&
-	    test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
+	if (kvm_hv_synic_has_vector(apic->vcpu, vector))
 		kvm_hv_synic_send_eoi(apic->vcpu, vector);
 
 	kvm_ioapic_send_eoi(apic, vector);
-- 
2.53.0



