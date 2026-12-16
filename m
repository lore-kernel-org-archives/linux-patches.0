Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438853;
	b=Hj5wTf2nXoe+PJrOsP29FZPv2JtdaSRc7XFZLVX2ornn18v4fj4ZeAHqC63Ycvf29TA/
	 G5fGugwzkOiRl8dT6Pv/wjP46x6mTEiI2L+LCrnO7bARTnHHUlnTvxwb5cC657yAyk4JP
	 oi1i6SrENN3i0VXGmT1nB14/nPM5NFRC1R+j7j8UbowhAFW7BeadMljeWRvpZUouAZbRL
	 hM8lMy48KgiebY/zyFrum0D2H/+4se7DqkUhbKNCGZTzh2JVoE4DqFwtNBdF3S4tWiZdV
	 bNUx85YvUGQ4vhkCndMtXjYuIDw962ZkCbYqTklH5hEq1na4+kgrYxq7O7iHg6eZExA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438853;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/rKYslEfonC+B611sBSn8LIzVi0TE4zcvEKMhZdoOZI=;
	b=qOwDYIBNcxzHQQDyr5phavbFwtKqVVFSMu4BcECnFlnb3gW4hg4Dox4yFcaco8P9ejEU
	 59TAtd21lwgQnJ758g5UmGT/mji8K2YSGc766vzpZoDHY8wNYSyvZD+BE43o+QATrgByt
	 VcmF/fN2S7UU0KeyYGjf2NPmHM7gEkXi/7B0Cxwuq5DTKelSAIQo25wjf9lBTX89rVjg4
	 WOHHJT7AsXxPvNC8G9vlvh4LLvGf2Tg2v3z96QglmbJ/pian/Y0DyJz8ghngonG8MtBGb
	 ZmjZ6WlhAcBGkwLis4iK3eSbvpnCp3seoQmEmeBJT67BojPVo5s8rvF0ZqD/xG4WTPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QJMUKPTc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A94606A31D;
	Wed, 16 Dec 2026 16:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QJMUKPTc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28FDB1F01565;
	Wed, 16 Dec 2026 16:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438853;
	bh=/rKYslEfonC+B611sBSn8LIzVi0TE4zcvEKMhZdoOZI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QJMUKPTc6ZwX1Gg7dZciroa77Gk5ufNUobH2mJ+hBgRaAvNI9E/LcpyX6hT7CV9zJ
	 6gQLOgAFDHCcjnhey/pDR4c6PVgIAtsdDLxOshkzHDSrtTv8VUAh7NKACrC56h3IaD
	 hcwRBFB/Qr4RbPBMUcjMY5gofVwixCHpxjgOhcJU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Huang Ying <ying.huang@linux.alibaba.com>,
	Yadong Qi <yadong.qi@linux.alibaba.com>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 6.18 473/986] arm64: fixmap: fix missing break-before-make in __set_fixmap()
Date: Wed, 16 Dec 2026 15:45:32 +0100
Message-ID: <20261216145340.394797542@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Yadong Qi <yadong.qi@linux.alibaba.com>

commit 18817028301de963a3a25f6d7d652d1d3b79f570 upstream.

__set_fixmap() installs a new PTE with __set_pte() but never invalidates
the TLB; only the clear path calls flush_tlb_kernel_range(). The
dsb(ishst)/isb that __set_pte() emits makes the new PTE visible to the
table walker but does not invalidate stale TLB entries. Overwriting a
still-valid slot therefore leaves the old translation cached and
violates break-before-make: accesses may keep hitting the old output
address, and changing the attributes of a cached entry can trigger TLB
conflict aborts or CONSTRAINED UNPREDICTABLE behaviour.

Two in-tree callers overwrite a valid FIX_EARLYCON_MEM_BASE slot:

 - earlycon: earlycon_map() maps the UART before match->setup() runs.
   If setup fails, con->write is unset, or the DT reg-io-width is
   unsupported, the slot stays valid but no console is registered. The
   console_is_registered() guard only blocks successful registrations,
   so a later attempt (e.g. a failed DT earlycon followed by earlycon=
   on the command line) remaps the slot to a different UART.

 - samsung_tty: apple_s5l_early_console_setup() overrides the
   just-installed entry from PROT_DEVICE_nGnRE (FIXMAP_PAGE_IO) to
   PROT_DEVICE_nGnRnE on the normal successful boot path.

Both are valid-to-valid changes (different output address or memory
type), which arm64 requires to be break-before-make.

Fix this in __set_fixmap() by invalidating any existing valid mapping
up front: clear the old PTE and flush the TLB, then install the new PTE
only when setting. The old translation is gone before the new one is
created, so the two can never coexist in the TLB. A first-time mapping
(old entry invalid) skips the invalidation and pays no extra cost, and
clearing a slot is handled by the same step.

A clear (!flags) always clears and flushes, even when the PTE is already
invalid. An invalid PTE does not imply an invalid TLB: another CPU may
have cleared the PTE but not yet completed its TLB flush, leaving a stale
entry cached locally. Take KVM arm64 VNCR unmap path as example: in
this_cpu_reset_vncr_fixmap(), a CPU that loses the atomic_xchg_relaxed()
ownership race in unmap_l1_vncr() still calls clear_fixmap() on its own
slot. Gating that flush on pte_valid() would let vcpu_put() return while
the winner's TLB flush is still in flight, so a vCPU from another VM
could remap the slot with the old translation still cached. The
unconditional flush preserves clear_fixmap()'s TLB shootdown guarantee.

This belongs in the callee, as on x86: __set_fixmap() there calls
set_pte_vaddr(), which flushes the TLB unconditionally after writing the
PTE. x86 can flush after the write because it has no break-before-make
requirement; arm64 must invalidate and flush before installing the new
valid entry to avoid TLB conflict aborts.

Fixes: bf4b558eba92 ("arm64: add early_ioremap support")
Cc: stable@vger.kernel.org
Reported-by: Huang Ying <ying.huang@linux.alibaba.com>
Signed-off-by: Yadong Qi <yadong.qi@linux.alibaba.com>
Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/mm/fixmap.c |   13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

--- a/arch/arm64/mm/fixmap.c
+++ b/arch/arm64/mm/fixmap.c
@@ -126,13 +126,20 @@ void __set_fixmap(enum fixed_addresses i
 
 	ptep = fixmap_pte(addr);
 
+	/*
+	 * Break-before-make if the slot holds a valid mapping. Always
+	 * flush on clear since another CPU may have cleared the pte
+	 * without completing its TLBI yet.
+	 */
+	if (pte_valid(__ptep_get(ptep)) || !pgprot_val(flags)) {
+		__pte_clear(&init_mm, addr, ptep);
+		flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
+	}
+
 	if (pgprot_val(flags)) {
 		/* The slot must be usable on return, even in lazy MMU mode. */
 		__set_pte_nosync(ptep, pfn_pte(phys >> PAGE_SHIFT, flags));
 		emit_pte_barriers();
-	} else {
-		__pte_clear(&init_mm, addr, ptep);
-		flush_tlb_kernel_range(addr, addr+PAGE_SIZE);
 	}
 }
 


