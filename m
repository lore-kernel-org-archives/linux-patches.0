Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381132;
	b=oEaYo49c84DAJmIXRqpnRChUhgDVtmRGG9uhS04hFFtbDHGpo8SsKjakCe5wa2AFFlbr
	 VmOA+R6iq37m7RY+VmwH5l676yBw/9ws7AtD4Y9y4H10hB4TBK5F7vGfWXnO8aSOD7imr
	 rcgfW7UwR/mLgC6PONnw4FkmagkRt2eFCVti6Tk09nW+glrtUnkkmoYXGmhEeXsfXmMss
	 2q96m6s0QuagbxIAzALvoc/ZRZmmthB24SJXvw8VH0ChwLI7JxfEJry/zWem7/HEECXVr
	 6w3Qp6pMPYgw2yVeIwGKbzzotHyaUEm6A4PEr35YGcQ+UBPbkO7lCmMbRuczDDHK+DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381132;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rl2565Kxf276umz2kF97uC8y2E8ioj1eYVBMS0zxwbs=;
	b=RW9DO3cA5MYi7EQW58voDPYWPF8IpCy5bQ+Cr+9GkyXeyWogXwuuh9f7FtOFadR7aMaw
	 pvjgrHaLpWlqYix+C0FdVRtqMfvCv7d2hqEzi+J8hcMdCO9kZhzNJeCgfGsCrIhKvHK9c
	 XBBpLltTSGJba0Nc11TcmHGSF7A+5FueCnlHiaI8ELGKfvMFCaN+3m+Hrf/iS3+IqGGb4
	 BXD8QiOpMJjqJBJfdMFjuYkkfpZ726vFkhHjMgkgl28pGEpBgGswLx9/MRwmsngRRmjns
	 YQHnZV2+CqpZPvLBumPfar2rMXeLdWcz9dyBDwHJmYi0Z/UMFCGt+7CT2XXNwgIuZDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1xd2daMO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBBB606A32F;
	Fri,  4 Dec 2026 10:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1xd2daMO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67FAB1F000CE;
	Fri,  4 Dec 2026 10:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381131;
	bh=rl2565Kxf276umz2kF97uC8y2E8ioj1eYVBMS0zxwbs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1xd2daMOwFDjdJFWatzYdizFujsDnzn7yfIbhJJlaB+g382QqV1d1x99Xty5Vz/3e
	 tCWf6Ma99FzuuuMulZGMIR7iVIulCqfupHTgKU/kMCwmMgi8EUIqPrX+zKMiw7401T
	 apbt2h3PXeQKHBfUwIddo8eLJTsS1Gho4ATlUc98=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gautam Menghani <gautam@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH 7.3 532/742] KVM: PPC: Book3S HV: XICS: Avoid NULL ptr deref in kvmppc_xive_cleanup_vcpu()
Date: Fri,  4 Dec 2026 19:06:36 +0900
Message-ID: <20261204100649.308782723@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
@@ -1818,7 +1818,8 @@ void kvmppc_xive_cleanup_vcpu(struct kvm
 	kvmppc_xive_disable_vcpu_interrupts(vcpu);
 
 	/* Mask the VP IPI */
-	xive_vm_esb_load(&xc->vp_ipi_data, XIVE_ESB_SET_PQ_01);
+	if (xc->vp_ipi_data.eoi_mmio)
+		xive_vm_esb_load(&xc->vp_ipi_data, XIVE_ESB_SET_PQ_01);
 
 	/* Free escalations */
 	for (i = 0; i < KVMPPC_XIVE_Q_COUNT; i++) {


