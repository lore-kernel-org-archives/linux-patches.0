Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382497;
	b=CzWdPmXdHZ8/58IpttVgM9u/v/nzsfV6vZgF0jEMEE305DvsUTUdEv5OyNFtlJ7vxe+i
	 F61BtirpM/s1vI/WuwHVhSC5WWbdN4hxfWOJRG956DBPR8zG0dwMBT18JdYuMFmcDKubW
	 uRs5Nb2hXbzJecPvkJnnfQQDjrUV9tD0DAt6mpZ6j4PNb907Zvct4ZoSirI2alcmJuvC+
	 XU3akdHoPnCqvTWzZlBl81TDXGrBsr7+DpB5tD89vbkFi5eWcxz1iNW5uou0S/ReO/qUz
	 3Qelq6FGI9fpMRmHk372hrje99/nYmseRg1NxZTPz+6smBFm5ZOHOl67cKh9zxKqN3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382497;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XmgBLdT+Z/gcB1Y6RBX6Ld7yFygLGNx60S3uTggr794=;
	b=mxIJOCFvKFKL19t2MSodSi3/u4UHrDTig5efvyFbqHKllS5agWXrD1VAfzOVWIWZK86P
	 guOZFdXjVnyG7lxj9BbfkO3oSVH7mj50TmgHSZ0iBYgYaFmdfqyFXhuQFswAiC9XYYoAM
	 nntds20PoXa1lJO8EkeVlpUX0PR7zKGdiazXBUYjYZWxxMPSUU2dCX656W4rRSghHo+0m
	 MPDi8bogE6LYeowlBFGk0sIemIcOtjW216BAl7TdaI4phAcn528ApFXiqW/UtMbZWzoPu
	 oVXHWQYv3txx+yp9zKSp9PXomq7eP4DcWey2sIsBf/I478Vy285sEpIXfHRitIGq+NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oC9ptG2I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1BF606A33D;
	Fri,  4 Dec 2026 11:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oC9ptG2I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 048161F000C2;
	Fri,  4 Dec 2026 11:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382497;
	bh=XmgBLdT+Z/gcB1Y6RBX6Ld7yFygLGNx60S3uTggr794=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oC9ptG2Iv8xQquxXcEyqk0NRAGD0Ul+dqowCxjxDjRGM4z2yiUiteZKR5l6ofYsaD
	 RiFjynamyazH7BFAtUhtYAJIjhrTtdkjx7tcXv22H8KJqFl87/f4OEQoBjg9mEFakb
	 GZtCbrsIelvHaAFOiSZRAtSe2lArYPR5dnEauxdI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gautam Menghani <gautam@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH 6.18 479/703] KVM: PPC: Book3S HV: XICS: Avoid NULL ptr deref in kvmppc_xive_cleanup_vcpu()
Date: Fri,  4 Dec 2026 19:06:18 +0900
Message-ID: <20261204100640.545971841@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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


