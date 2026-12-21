Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869034;
	b=YOT19QDC/PbfSxJsSjofrU9ueas8GDPjVmLhqOVhVX/CDBvQ/0DYPVPwf74zp9IeOY+c
	 GxI0AFukirOJL4bByn/OoL/6bS64OtdS7sz/R3cuowNC+D8x25+IWvCgo5QdiWnUEm8n7
	 5Utve0ecBilb4Msy04tjtW0H/H1UfMsOlMj91MeHqvsCA3buUCQAk0f6wWeogII022CcJ
	 6hSA7IQJPqugHq5ZtDuSvPT+JcgZgSv/pmyHEvek6yaP3Lh/qgVU88aBUt/IGeq/WCGBf
	 j0x6mgiHD39atJnV9SJYpAkwkdtaVwuW91Gbo5Mjc5fBltpdINWG7+5oyDERTCvfY8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869034;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LSWgbdiQ/5/qRorRSUOfRXXEDaeOlAp5MDEtQQ7axAY=;
	b=AAa/sXddLOB32IHdBr1XV0WE59pL/OV2peVFGUrH1ASMxK07XA+0hewupO75jP3PDM6z
	 Tak50vIb+TSWihoSGfanbN59do+Db/tAP0STvdk+7YnraYXBkNYfJp/Rg/sP7H/IzWABe
	 DCECB931ASBBTFiFqSJkYd6X6iGqx2GPpfymm0vFFIxfksRIe+l4VGVL1Az3QPqL1OTTe
	 tqJOa21YCJ2AEcgtW5kv0rQRHeSAAc4YNqN8jaEAmBpuq+76RGo/AzsxQ0MX9lD2QKPPg
	 MDEAT7nWpkdlmq3FkAdFov/wGqfR2pkoicTWx2gvW6pii0DZtuj7NaUhdZrsYSxP0dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AKYi+tmI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B7A606A31A;
	Mon, 21 Dec 2026 16:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AKYi+tmI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E51A1F000D9;
	Mon, 21 Dec 2026 16:03:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869033;
	bh=LSWgbdiQ/5/qRorRSUOfRXXEDaeOlAp5MDEtQQ7axAY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AKYi+tmIHKDzYzEHbo0c3K5Je3+t5+sUdfOEgEvsfEQDAb2bgrGaxDPPSHKNWEeAv
	 xavBXJRLG0SIkE/vciYe8c+4SzNsCiX0giSQJLKukxoeeKq23ipR+3GiCscfc29pXS
	 uu4Ife8NswVVvmMrDpP8JtcINH5+yMtu/fhYr+WM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 7.3 236/359] KVM: s390: Fix potential leak in kvm_s390_get_io_int()
Date: Mon, 21 Dec 2026 16:52:16 +0100
Message-ID: <20261221155111.540570671@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Claudio Imbrenda <imbrenda@linux.ibm.com>

commit a6cc7c2a5f0a9e0a0e9d584ff5b4b7f760b112f5 upstream.

In case all of the following apply at the same time:

* a higher priority GISA interrupt is pending
* a lower priority classic interrupt is also pending
* the pending interrupt queue is full

then kvm_s390_reinject_io_int() will fail, the classic interrupt is
dropped and its memory is leaked.

Fix by checking whether the reinjection of the interrupt succeeded, and
in case of failure, inject the lower priority interrupt and keep the
higher priority GISA interrupt pending.
While this is technically a violation of the architecture, it's a
smaller violation than dropping an interrupt completely.

This is not expected to happen during normal guest operation, due to
the large maximum size of the pending interrupt queue.

Fixes: 4b35f65e67ee ("KVM: s390: make kvm_s390_get_io_int() aware of GISA")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kvm/s390/interrupt.c |   17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

--- a/arch/s390/kvm/s390/interrupt.c
+++ b/arch/s390/kvm/s390/interrupt.c
@@ -1775,8 +1775,21 @@ gisa_out:
 	if (tmp_inti) {
 		tmp_inti->type = KVM_S390_INT_IO(1, 0, 0, 0);
 		tmp_inti->io.io_int_word = isc_to_int_word(isc);
-		if (inti)
-			kvm_s390_reinject_io_int(kvm, inti);
+		if (inti && kvm_s390_reinject_io_int(kvm, inti)) {
+			/*
+			 * The maximum number of pending interrupts is so
+			 * high that this is impossible in practice during
+			 * normal guest operation.
+			 * If this happens anyway, deliver the lower
+			 * priority interrupt, instead of discarding it. It
+			 * is still technically a violation of the
+			 * architecture, but it's not as bad as dropping an
+			 * interrupt entirely.
+			 */
+			kfree(tmp_inti);
+			gisa_set_ipm_gisc(gi->origin, isc);
+			goto out;
+		}
 		inti = tmp_inti;
 	} else
 		gisa_set_ipm_gisc(gi->origin, isc);


