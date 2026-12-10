Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911439;
	b=L+5X80z9jW9L0IbJnfJ+jeQevFXBQbeH71VeJe5Cf1IVihoPVBAwjeGRd1I3J/lahtG3
	 kRKBb87eiZDwErKLPE+6aC0cIUjdJiFXyrrdGd29oGD6owf1iZimzsgTzwBvpHgmg5GzX
	 E9ISBgFUFKqWD/CHLqFCpR19QDLB2XsmNtgVmtTgV1A3F5MhniLuisXu0gSqfWfuobcF7
	 QbZ+WkGu8AqwiJpcklLsgDtwrDMVkLcnJWUZoGMZNVh6EVyihIkv85ZWzly8KFMBe5iKO
	 yOq3coaU+KDtdtwBhGHzsn5gdv5HPxu/VGlDrlchCWyQpQXjstGJna8Z3KvQ9e2TVEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4qpBTdourUinJ+56+TZbPZvEafe+JophmlPXNmWqdhw=;
	b=pbJ7lo0G4x3zd6G2M/dtjMRvdVDOcfDjXlwf/w+GeX6Z5dvxI5CBsUTVZbTbMrV/YnxN
	 LtLFf3gLL4aVtFpTMsdokc7S0lNyVrIYOSutyq3C0tePxqPkdc0Kivmr29gHfovM/kSW+
	 mPzHThi2eeAQl0ohc4EXon0anj9HLH7Z/KuEAtXSUgWA96bhFiaxQP6pz/NiDIBCO0cJH
	 XuFMRFkPkm6vUZSbhmsxr52JP3HGRVv27GZZWXyUw59OjAUcj6wSqTfXgBk67GnnxhxzX
	 0e2PPSXZJF4l8mXxE4ElSMepp6t49VI/bQ5xHwTCH0bXJ2nN4LQQxXbD5DGcrnETJQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zdCbhZMI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0376606A31D;
	Thu, 10 Dec 2026 14:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zdCbhZMI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3D771F0092B;
	Thu, 10 Dec 2026 14:03:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911439;
	bh=4qpBTdourUinJ+56+TZbPZvEafe+JophmlPXNmWqdhw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zdCbhZMIEBsJW+34rJChq9AMPRT7u2dVV8y6vM/NdYYNEuOcG9HHI9soYmOtrDnNE
	 1g877YN8qBMQyVyUu4E5Pk1WCm05YqLF/LPiXqteHmVgzhQhLY1Piz1ZEoxQ5GoDXM
	 011aH5dGseuOgYQ3epkpjwMKSIDkbqHNKlMKzkmc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ashish Kalra <ashish.kalra@amd.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>
Subject: [PATCH 7.3 449/509] x86/sev: Handle DR7 accesses in the #VC handler after GHCB teardown
Date: Thu, 10 Dec 2026 14:39:56 +0100
Message-ID: <20261210134035.240605405@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Ashish Kalra <ashish.kalra@amd.com>

commit a7505e93b280feef120376e17e0c7fd2839c2f42 upstream.

machine_kexec() calls hw_breakpoint_disable(), which writes DR7. On
SEV-ES/SNP guests that do not have DebugSwap enabled, DR7 accesses are
intercepted and delivered to the guest as a #VC exception, which is
normally serviced using a GHCB.

By the time machine_kexec() runs, snp_kexec_finish() (called from
native_machine_shutdown()) has already converted the per-CPU GHCBs and
the boot GHCB back to private, set boot_ghcb to NULL and cleared
sev_cfg.ghcbs_initialized. The DR7 write therefore raises a #VC that
dereferences a NULL GHCB pointer and kexec fails.

Before

  3645eb7e3915 ("x86/fred: Fix early boot failures on SEV-ES/SNP guests"),

__sev_get_ghcb() returned the per-CPU GHCB in this window. That page had
already been converted back to private, so the hypervisor could not read
the request nor write a response, and the guest treated its own stale
GHCB contents as a successful reply. The DR7 write was silently dropped
and the kexec only worked by accident. Since that commit, __sev_get_ghcb()
returns the now NULL boot_ghcb instead.

The GHCB MSR protocol cannot help here: apart from CPUID, it has no
request that corresponds to an intercepted instruction, so a DR7 access
cannot be forwarded to the hypervisor without a GHCB.

So, handle the #VC without a GHCB: verify that it is a genuine DR7
access and complete it locally, returning the reset value for reads and
dropping writes.

This is safe because, without DebugSwap, the hypervisor only tracks the
DR7 value and cannot load it into the encrypted VMSA, and the kexec'ed
kernel writes DR7 again in cpu_init(). Only DR7 accesses are currently
handled this way; any other #VC in that window terminates the guest with
a new, specific reason code instead of dereferencing a NULL GHCB.

  [ bp: Massage commit message. ]

Fixes: 3074152e56c9 ("x86/sev: Convert shared memory back to private on kexec")
Signed-off-by: Ashish Kalra <ashish.kalra@amd.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/4f8dc645aafd49c65dfa5456f097b4d3122862e4.1796158168.git.ashish.kalra@amd.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/coco/sev/vc-handle.c     |   35 +++++++++++++++++++++++++++++++++++
 arch/x86/include/asm/sev-common.h |    1 +
 2 files changed, 36 insertions(+)

--- a/arch/x86/coco/sev/vc-handle.c
+++ b/arch/x86/coco/sev/vc-handle.c
@@ -889,6 +889,39 @@ static __always_inline bool vc_from_inva
 	return is_vc2_stack(sp) && !is_vc2_stack(prev_sp);
 }
 
+static bool vc_handle_no_ghcb(struct pt_regs *regs, unsigned long exit_code)
+{
+	struct es_em_ctxt ctxt;
+	long *reg;
+
+	/* Without a GHCB, only DR7 accesses are currently handled */
+	if (exit_code != SVM_EXIT_READ_DR7 && exit_code != SVM_EXIT_WRITE_DR7)
+		goto fail;
+
+	if (sev_status & MSR_AMD64_SNP_DEBUG_SWAP)
+		goto fail;
+
+	if (vc_init_em_ctxt(&ctxt, regs, exit_code) != ES_OK)
+		goto fail;
+
+	if (vc_check_opcode_bytes(&ctxt, exit_code) != ES_OK)
+		goto fail;
+
+	reg = vc_insn_get_rm(&ctxt);
+	if (!reg)
+		goto fail;
+
+	if (exit_code == SVM_EXIT_READ_DR7)
+		*reg = DR7_RESET_VALUE;
+
+	vc_finish_insn(&ctxt);
+
+	return true;
+
+fail:
+	sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_VC_NO_GHCB);
+}
+
 static bool vc_raw_handle_exception(struct pt_regs *regs, unsigned long error_code)
 {
 	struct ghcb_state state;
@@ -898,6 +931,8 @@ static bool vc_raw_handle_exception(stru
 	bool ret = true;
 
 	ghcb = __sev_get_ghcb(&state);
+	if (!ghcb)
+		return vc_handle_no_ghcb(regs, error_code);
 
 	vc_ghcb_invalidate(ghcb);
 	result = vc_init_em_ctxt(&ctxt, regs, error_code);
--- a/arch/x86/include/asm/sev-common.h
+++ b/arch/x86/include/asm/sev-common.h
@@ -209,6 +209,7 @@ struct snp_psc_desc {
 #define GHCB_TERM_SECURE_TSC		10	/* Secure TSC initialization failed */
 #define GHCB_TERM_SVSM_CA_REMAP_FAIL	11	/* SVSM is present but CA could not be remapped */
 #define GHCB_TERM_SAVIC_FAIL		12	/* Secure AVIC-specific failure */
+#define GHCB_TERM_VC_NO_GHCB		13	/* #VC that can't be handled without a GHCB */
 
 #define GHCB_RESP_CODE(v)		((v) & GHCB_MSR_INFO_MASK)
 


