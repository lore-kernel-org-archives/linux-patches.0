Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386680;
	b=FvkrFgHxtCP6famXg/j74KruQjofXoLH7A34tjJnBr9mUJNQwla0xxh4PT8flYAncLQF
	 FKKdldvo3yIsAdcRwe31WrZW7u1FxOKCWtRkn52c5v5XIP76Hpoy8pclR9qCU2Ygay5x9
	 Jz9S0U+ewtRFy0XvhzbzlkkPeM58AEzgi1MGwEWsZIruH07jZNNY+W/JzDrfr6YSgRlqY
	 /pvOC3491VKodJivrAWwFzTxEXGL8j3IH/gY3UHmDBTM0Bn3myq91YR0KctOCkoQILY5M
	 vpS3Sz9wix7uCi69yahIxVFJlhYyigeRrM8Ro5BxNEvhzMrS98+lPAhs5qWnP5x6zAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386680;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZVXMVipK7S9MnRe0UjbuA0h23UDepTMtK6rnBsv55a8=;
	b=db72cYjBD8skXiAjxeOshLh+5BT+QpLbzvbTDFI9otaKjWhvsIRrLX16KmM2nykty4eE
	 3czoyTwy4k2ALrDbuNK1lMNqwrnVZxzeb68u5HWvjcrGIVbYtFlkK0EqvDY5kesSibL+b
	 wzsjsz9mhzTarH7tePnwWHvzGb23XvB/rRQzoJACkxck4xLohb85W2qVgRBEz+SfNQCW9
	 Nk8zb2nroYV7P7h0yxFE3LShgwrU89oKnVeV1jGjky3JoYDTUxo71vIkrVa8dLbNO0nvp
	 AAcE+q3Aoi1oSopttWOReCriA5eSXDL/vn/yhLfqfouLC4JWXcJgYVF/PBMmn4927FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="elI/Oocd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A211606A322;
	Fri,  4 Dec 2026 12:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=elI/Oocd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0ECF1F000C2;
	Fri,  4 Dec 2026 12:17:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386680;
	bh=ZVXMVipK7S9MnRe0UjbuA0h23UDepTMtK6rnBsv55a8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=elI/Oocdumrnz7xWwFuyqLMY/VxEVovGXgnmvk7Owu6nMJVEsVvUnAOa/lVIxPhGW
	 ger/rVRUmkflsV0L8uslQDB8y7KrYVkJEtjOR29wQT+g+Mz2vCXB7ih99O2Koh9CO4
	 SASWH689H5rwKNykugdPC9T4K7f1AjZEZ7oHATz8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gautam Menghani <gautam@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH 6.6 1065/1167] KVM: PPC: Book3S HV: XICS: Avoid NULL ptr deref in kvmppc_xive_cleanup_vcpu()
Date: Fri,  4 Dec 2026 19:08:12 +0900
Message-ID: <20261204100729.938344291@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
@@ -1820,7 +1820,8 @@ void kvmppc_xive_cleanup_vcpu(struct kvm
 	kvmppc_xive_disable_vcpu_interrupts(vcpu);
 
 	/* Mask the VP IPI */
-	xive_vm_esb_load(&xc->vp_ipi_data, XIVE_ESB_SET_PQ_01);
+	if (xc->vp_ipi_data.eoi_mmio)
+		xive_vm_esb_load(&xc->vp_ipi_data, XIVE_ESB_SET_PQ_01);
 
 	/* Free escalations */
 	for (i = 0; i < KVMPPC_XIVE_Q_COUNT; i++) {


