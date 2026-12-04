Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386669;
	b=yESJIMUNF7Ea8Wta0NDdjIzF9yh4VqKhBQXSKvk80Em15o2viLZip4Ekc5Br5RuGS65d
	 wTqoJlTb2p+ZulM5XiY6uaMyJranMU/rp6ZJ5XtT/FTPFwHXtqjXFobKVv+gI4Np/4uJA
	 xSneUsOST/ANoYN6/jN3V6La5rMGpAZd0wDojvC+lQOVL19Azy5oHlN91zKdZNJ3DfZZe
	 aJpqYN2IbVOiYKLGl3q1j8biprfLAcVa/r77heNUX/2I0ruaOiwtlk1rMYmW9f1HaRMA1
	 cI6FViX5gViamIwQ+k+0bwaRWJzH7L/wu8YHO+903a2vbMNClnLZkenAm92phWN9HqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386669;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gncc0MU19aHr+wLLlTdO2Gko1mpAJuavB8aS0Mibu9I=;
	b=waH2kwVj+7clj1vqsj8Jy17Dxsi5P/AHqN1GJJx73U9HCcikb4pz+o9VgUpUx+lWhooS
	 Lmimh/Siu7Vzh4/evAm/ZiTXD8slWbe+DIk26ys4Gp9p7ic1kZsmFRDlttbvLG6vh2Pxj
	 DdKM2EjTE7i4ZpzEGmKnPpg186yT0YUOT9PDs8GI9gQNjMCEKAZ0RWkZTHM8SIPttWq2W
	 XQpFcYET926t/5p3hDZQDs9xnNDv4cLJWOYqIGHU7LE0CBIxoUCSnF+b4E7LMf93NUvaG
	 mWE2zmM/nDuxQ7fsGTkb6mMKCShMw3UJLB6+NPi8kMYo5XcJfXmSsLVkw82ZSRkUxyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="GYkqdU/V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DB5606A32C;
	Fri,  4 Dec 2026 12:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GYkqdU/V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DDEB1F000C2;
	Fri,  4 Dec 2026 12:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386668;
	bh=Gncc0MU19aHr+wLLlTdO2Gko1mpAJuavB8aS0Mibu9I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GYkqdU/VsvlQMEpcobygWPMod+OSCgW9KBWw1OqdbvtcT2UaPTOpYHYmmGOrrBiDY
	 Gh4lkjXFeB+TBI5CnUG57lJV0yeAswwf+9C8LSbj992PZ4iCk/+vlXP0zM1TGTapJp
	 8VzMq6BKKHdwcVG34PFwreKJDmUNc7JwuDIS7uDI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Timothy Pearson <tpearson@raptorengineering.com>,
	Gautam Menghani <gautam@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH 6.6 1061/1167] KVM: PPC: Book3S HV: Avoid spurious interrupts caused by LPCR_MER bit
Date: Fri,  4 Dec 2026 19:08:08 +0900
Message-ID: <20261204100729.831341031@linuxfoundation.org>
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

commit 9751c361cb234f000261879b1b5015bf08f6a428 upstream.

A huge number of spurious interrupts can be seen immediately after a KVM
on PowerNV guest boots up in XIVE mode.

$ cat /proc/interrupts  | grep SPU
SPU:     223705     192439     273526     147623   Spurious interrupts

This bug was introduced by commit ecd10702baae5 ("KVM: PPC: Book3S HV:
Handle pending exceptions on guest entry with MSR_EE"). The root cause
is that once LPCR_MER bit is set, it is supposed to be reset by
software. But when a vCPU starts running with LPCR_MER set, the vCPU does
not exit back to the host until the decrementer expires or there is an
hcall, etc. This is because KVM on PowerNV guests have support for
native XIVE, so they are not dependent on host for interrupt emulation.
Due to this behaviour, a huge number of spurious interrupts are seen
since LPCR_MER continues to be set and LPCR_MER cannot be reset until the
vCPU exits to the host.

Fix this behaviour by not using the LPCR_MER bit whenever native XIVE is
available (currently in case of KVM on PowerNV only), as the XIVE hardware
can present interrupts to the KVM guest vCPU directly. So the LPCR_MER
functionality is not required. This reduces the number of spurious
interrupts drastically.

Fixes: ecd10702baae5 ("KVM: PPC: Book3S HV: Handle pending exceptions on guest entry with MSR_EE")
Cc: stable@vger.kernel.org # 6.8+
Reported-by: Timothy Pearson <tpearson@raptorengineering.com>
Closes: https://lore.kernel.org/linuxppc-dev/582904882.11159.1786719390349.JavaMail.zimbra@raptorengineeringinc.com
Signed-off-by: Gautam Menghani <gautam@linux.ibm.com>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Signed-off-by: Madhavan Srinivasan <maddy@linux.ibm.com>
Link: https://patch.msgid.link/20261102091700.253381-1-gautam@linux.ibm.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/powerpc/kvm/book3s_hv.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/powerpc/kvm/book3s_hv.c
+++ b/arch/powerpc/kvm/book3s_hv.c
@@ -4689,7 +4689,7 @@ int kvmhv_run_single_vcpu(struct kvm_vcp
 			if (!kvmhv_on_pseries() && (__kvmppc_get_msr_hv(vcpu) & MSR_EE))
 				kvmppc_inject_interrupt_hv(vcpu,
 							   BOOK3S_INTERRUPT_EXTERNAL, 0);
-			else
+			else if (!kvmppc_xive_enabled(vcpu))
 				lpcr |= LPCR_MER;
 		}
 	} else if (vcpu->arch.pending_exceptions ||


