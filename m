Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389366;
	b=U25LO2aVy+SwnXmVZg20eZXxIEZPsSHxYuQ9bctjsw89FqlRlmKnXjjJssRD1YoseX8a
	 qu77XE6tHWrzqn8qw6CKS9TNMtK4DBP0u5P9T8cMksFCgKx4QaJx9eNOnPRa2RSjUpsdy
	 KbXsQeRLqM05UYm8f3jaVpZhBMSx20OqFoU/DJ4l2mxLuVoEffRmROMOGLVoGVAA3jTG1
	 O2sBs8QQgebnRzL9vMXL2gkg2PL7DmUITHKiJDsmccLBd7cICN5ded8A6bmjivfqKx3NC
	 cechgpw/QZuqNF50k0My4gDjHVLlBvTzYPadk2KhqYmm6tfa7/UxvNQcVaeBuNeRp6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KLO97hiFpKvpj3zWdxTK7WUERkvYQfnvbiU1WPX4fgk=;
	b=PYgHRsO/w+t51i7G7GQlErcRNIXnLTYq9pf09NtgQOfqXvTwQQ4jH0IFHwN4cHLDugEE
	 CkHzNiQcqDksxNlEetzuA9mqjf6MwlG6FQjCt5E95TUUuGvG3QU+RwIxfnoBDkF3zEApe
	 TCmXSMgdvHHb0idSoWtLnBxY3WfBuJW2IDgoj07usi5WElfO5SuDb6B/6d14vzYdRVbfm
	 ArltSxmCp4Fujj98UgYI2Lv9j4i1di8Mk8a299WoSQAxzyxmeJA0d8252BpMi0EyjI8Mf
	 VuZ2ag/AOwPfVx6qsD8qZfyi9N3sAUIlzE5SiuA71cfrEqyeYMwHm13Wvn8dOdDKyYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yPf1JDYQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E10606A32F;
	Fri,  4 Dec 2026 13:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yPf1JDYQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F5691F00A0B;
	Fri,  4 Dec 2026 13:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389365;
	bh=KLO97hiFpKvpj3zWdxTK7WUERkvYQfnvbiU1WPX4fgk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yPf1JDYQym9dCe2eDR807fiQusk3AJJGEoLYhPRqjG3MLzOHNX/wA6QBDJKMmKXWI
	 tZcqglYR5Oe1YZYRodNsUbsRC+oKp99vrtcUedULSIFQoW32hwdQFPyv5Rk8tX3TyN
	 KAOiBqwoWVwilBkzDY6ISH6h/wmQoigUcbdtkjAE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gautam Menghani <gautam@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH 6.1 0964/1059] KVM: PPC: Book3S HV: XICS: Avoid NULL ptr deref in kvmppc_xive_cleanup_vcpu()
Date: Fri,  4 Dec 2026 19:08:15 +0900
Message-ID: <20261204100708.989438775@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Gautam Menghani <gautam@linux.ibm.com>

commit 7279692d70f3e399b3dd2d07ffa365e9f533761f upstream.

In kvmppc_xive_connect_vcpu() if there is a failure before
xc->vp_ipi_data is setup, it can result in a NULL pointer dereference in
kvmppc_xive_cleanup_vcpu() when accessing the MMIO page in
xive_vm_esb_load(). Fix this by adding a check before masking
the VP IPI before accessing the MMIO pages.

Fixes: 5af50993850a ("KVM: PPC: Book3S HV: Native usage of the XIVE interrupt controller")
Cc: stable@vger.kernel.org # 4.12+
Signed-off-by: Gautam Menghani <gautam@linux.ibm.com>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Signed-off-by: Madhavan Srinivasan <maddy@linux.ibm.com>
Link: https://patch.msgid.link/20261012082922.218799-4-gautam@linux.ibm.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/powerpc/kvm/book3s_xive.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/arch/powerpc/kvm/book3s_xive.c
+++ b/arch/powerpc/kvm/book3s_xive.c
@@ -1821,7 +1821,8 @@ void kvmppc_xive_cleanup_vcpu(struct kvm
 	kvmppc_xive_disable_vcpu_interrupts(vcpu);
 
 	/* Mask the VP IPI */
-	xive_vm_esb_load(&xc->vp_ipi_data, XIVE_ESB_SET_PQ_01);
+	if (xc->vp_ipi_data.eoi_mmio)
+		xive_vm_esb_load(&xc->vp_ipi_data, XIVE_ESB_SET_PQ_01);
 
 	/* Free escalations */
 	for (i = 0; i < KVMPPC_XIVE_Q_COUNT; i++) {


