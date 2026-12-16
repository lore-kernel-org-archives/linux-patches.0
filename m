Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443054;
	b=HrPlQpcHztLyEGiJQPfIMImg8tVjvjIn7UbrRCs6i2lxDbNUoAPfaaj7P8CXGh3kruy9
	 hbXPBX2GWRTrz19YXlT4VXpPdwDafJaCenNaOqL4WwpRid8kGrKrmGJCh26DUCzgkrpAS
	 QvCOV5CMjx+gcXi4DkpShw3wU70o55lydKcu56OXCgPeCV8PYjqUDnc4bHsq1SjUSq/iF
	 YZV9wuW1duATdfTkcPk+Oo+Y1DnnTwaSVKXBPz/v04hCsOEoYfwsrFWnmEFKmcbE+B//b
	 gByE7d+huxSqhmpurWIaNfeIVyJg4JjCJwTttA5Ml+w83p9ja5xFusbOwrWb/pdSbtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cRsHBVA8pE9SwsQF8XzJegess5ZUW+/pXP0zkMvhnXY=;
	b=1H6MDzgE2w3JtJHNt1xRtOLjzl359snxRTvhGz6PTbW/HuExO8Nmj3Ps1kKPsXIozyQX
	 SR73qzN/MMtnKIYBSD6iwQ0b/xtCstBzZOjB3JpAvDoPSD7dDlZabJls4xtJ9I/kqU0pr
	 yTzGgeM0zijNh0d2nfG7ADANARbUKLoPV7jbI5BgoRBMxqABZjePTRlBH5MclfUrnALrB
	 P4jndhfsEPPejTsVNM1SvlOjQYUH7FMG2CgrZb8bwO927bdpQPVbWysE8tKGD0w0c3dTj
	 Q64imxdbFHOWyuDKqg/nzWRibj9+hCs2rY6yaRzUSI0B3DrXhqdXe3GA4iCVp0gIudw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kBl6ylEl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE020606A31D;
	Wed, 16 Dec 2026 17:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kBl6ylEl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F1251F01562;
	Wed, 16 Dec 2026 17:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443054;
	bh=cRsHBVA8pE9SwsQF8XzJegess5ZUW+/pXP0zkMvhnXY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kBl6ylEl7wqFQf9IIpU8q5qyEenSc9QEbyI311TSeSdpvXL5564opCETqKV31Qmxg
	 JGD5hdFbD5SmP90Cw7rvViEB4tRVf8qKnkdfaxkMMwvVp8nlIVhIJBqyOe41sdwzD5
	 bGF38IDf9wBjPU/TVr/QGb8lRafpEBOhlAtdCW44=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andreas Ziegler <dev@andreas-ziegler.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 257/631] KVM: nSVM: Restore !CONFIG_KVM_HYPERV stub for nested_svm_is_l2_tlb_flush_hcall()
Date: Wed, 16 Dec 2026 15:47:13 +0100
Message-ID: <20261216145300.947231041@linuxfoundation.org>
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

From: Andreas Ziegler <dev@andreas-ziegler.de>

Commit fcef67506c02 ("KVM: nSVM: Raise #UD if unhandled VMMCALL isn't
intercepted by L1") backported upstream commit c36991c6f8d2 ("KVM: nSVM:
Raise #UD if unhandled VMMCALL isn't intercepted by L1") into 6.6.y
before CONFIG_KVM_HYPERV existed there, and therefore omitted the
!CONFIG_KVM_HYPERV hunks in arch/x86/kvm/svm/hyperv.h and
arch/x86/kvm/hyperv.h.

When commit 51383f32fe9e ("KVM: x86: Make Hyper-V emulation optional")
was later backported on top, it wrapped
nested_svm_is_l2_tlb_flush_hcall() inside #ifdef CONFIG_KVM_HYPERV
without providing an #else stub. As a result, building with
CONFIG_KVM_HYPERV=n fails with implicit function declaration errors in
nested_svm_exit_special() (arch/x86/kvm/svm/nested.c:1565) and
vmmcall_interception() (arch/x86/kvm/svm/svm.c:3343).

Restore both !CONFIG_KVM_HYPERV hunks from upstream commit c36991c6f8d2
("KVM: nSVM: Raise #UD if unhandled VMMCALL isn't intercepted by L1"):
provide the inline false stub for nested_svm_is_l2_tlb_flush_hcall() in
arch/x86/kvm/svm/hyperv.h and drop the now-unused !CONFIG_KVM_HYPERV
stubs for kvm_hv_is_tlb_flush_hcall() and
guest_hv_cpuid_has_l2_tlb_flush() in arch/x86/kvm/hyperv.h.

No functional change for CONFIG_KVM_HYPERV=y.

Fixes: 51383f32fe9e ("KVM: x86: Make Hyper-V emulation optional")
Signed-off-by: Andreas Ziegler <dev@andreas-ziegler.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/hyperv.h     | 8 --------
 arch/x86/kvm/svm/hyperv.h | 4 ++++
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/arch/x86/kvm/hyperv.h b/arch/x86/kvm/hyperv.h
index 1dc0b6604526a..cd45b07a60944 100644
--- a/arch/x86/kvm/hyperv.h
+++ b/arch/x86/kvm/hyperv.h
@@ -302,14 +302,6 @@ static inline bool kvm_hv_has_stimer_pending(struct kvm_vcpu *vcpu)
 {
 	return false;
 }
-static inline bool kvm_hv_is_tlb_flush_hcall(struct kvm_vcpu *vcpu)
-{
-	return false;
-}
-static inline bool guest_hv_cpuid_has_l2_tlb_flush(struct kvm_vcpu *vcpu)
-{
-	return false;
-}
 static inline int kvm_hv_verify_vp_assist(struct kvm_vcpu *vcpu)
 {
 	return 0;
diff --git a/arch/x86/kvm/svm/hyperv.h b/arch/x86/kvm/svm/hyperv.h
index ed040b3db9923..9af03970d40c2 100644
--- a/arch/x86/kvm/svm/hyperv.h
+++ b/arch/x86/kvm/svm/hyperv.h
@@ -55,6 +55,10 @@ static inline bool nested_svm_l2_tlb_flush_enabled(struct kvm_vcpu *vcpu)
 {
 	return false;
 }
+static inline bool nested_svm_is_l2_tlb_flush_hcall(struct kvm_vcpu *vcpu)
+{
+	return false;
+}
 static inline void svm_hv_inject_synthetic_vmexit_post_tlb_flush(struct kvm_vcpu *vcpu) {}
 #endif /* CONFIG_KVM_HYPERV */
 
-- 
2.53.0



