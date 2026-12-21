Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869039;
	b=s/cT9a28XUGSzwav4nHoUeVs6MCVNamTs3vsL4Cj56riAvraqgqS9tAhifKg3KHKKXWB
	 quTpho0s660FI87/rCFW3Dpj09/AUuELD3XOiWHU536r3atYylJfPjUnbEjc7rBT2APsL
	 NL7bn4EOiA8/+BV9aRbvvIcDB6eq0tNAPE9IqhyPyNJlAECVnVtXT0pdDnOWITZVg038u
	 rTX74UjRQu0eDaUgqrmuxhmJJIMLwkX5T+qh6+KYbzrpfgncZCr/j0BwflLXqg0nmq7YN
	 20UvtIAIWvmxt7erDddSdrR6HlYCtz4gnjP7WZyw4LpjGsrI5TEJlKNXA/qWwe/ySrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869039;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WMt9cF1+kx1nUDVkIzQAAQWxu9EmsPpsryi2fSLe5+Q=;
	b=P2/nMP/NhL3jIeFb7OtpzTVEAzNLQB/FOD1XSXA+R4dvY1s6VK74UkO6fosg0dT/BMRP
	 4dG9+85if4riqMdk+FnjS4F1nm94sBw7n0JRWqcIRV2ZXbCyV5DKmgy1QY9Gd0AEYhkgi
	 dEcmYF1r3d4vO/xnt7hYRaj9zszexZoB589WAimiJImbYYa7y8hnSJEvf7ysLRbpF5VlA
	 Hjn3ksH7DX9k0M7+vGEs+Xew1NUZ9yl0Y0xzf1PW6afipFEc9+MB4Q1pWib0e0Lqj6xK8
	 IElMh2MM+IuB3bvYiZaFRlsNvXo7Nk5XW5/dGXgOxj11pKgjnjIwwYp5OdgFW10tT+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OovtVtcb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AE6606A333;
	Mon, 21 Dec 2026 16:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OovtVtcb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 598BD1F000D9;
	Mon, 21 Dec 2026 16:03:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869038;
	bh=WMt9cF1+kx1nUDVkIzQAAQWxu9EmsPpsryi2fSLe5+Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OovtVtcb2mHLpkGHCDxBPvLNZGi0bVC8klQsC6CW9CgCwsjszjmJCmhQuPenHtuJy
	 azwQlhR3/oxHLgwmgM7w7e2SwDX0yKaO+JhOPYITl2SV4bcGa/UWXLWgAyPyyBgbZn
	 vxairTq/vecmsMMU+S8NEZ5cQSI+f/DDrvqHeVqA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ben Avison <bavison@riscosopen.org>,
	Marc Zyngier <maz@kernel.org>
Subject: [PATCH 7.3 220/359] KVM: arm64: Give AArch32 guests CLIDR reads the vCPUs CLIDR_EL1
Date: Mon, 21 Dec 2026 16:52:00 +0100
Message-ID: <20261221155111.174159945@linuxfoundation.org>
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

From: Ben Avison <bavison@riscosopen.org>

commit 1eca9d70e9e04e5cbd3a9efc927013b4e94ad889 upstream.

Since commit 7af0c2534f4c ("KVM: arm64: Normalize cache configuration"),
access_clidr() returns __vcpu_sys_reg(vcpu, r->reg), but the cp15_regs[]
entry for the AArch32 CLIDR (MRC p15, 1, <Rt>, c0, c0, 1) names no
register, so r->reg is 0 (__INVALID_SYSREG__) and a 32-bit EL1 guest
reads 0: no caches, LoC 0. The register is trapped (HCR_EL2.TID2, or
TID4 with FEAT_EVT), so the hardware's value never shows either. The
AArch32 CLIDR is architecturally mapped to CLIDR_EL1[31:0], so it should
read what the vCPU's CLIDR_EL1 holds, as 64-bit guests already do. Name
CLIDR_EL1 in the entry, as its neighbour CSSELR does with CSSELR_EL1.

Seen on a Raspberry Pi 4 (Cortex-A72) with QEMU -cpu host,aarch64=off:
my guest kernel stops in its CPU set-up because CLIDR doesn't report
separate L1 instruction and data caches. With this patch the guest reads
0x09200003 (separate L1 I and D; LoUIS, LoC and LoUU 1), the value KVM
fabricates for CLIDR_EL1 on that machine.

The bug was found, and this patch written, with the help of an AI coding
assistant (Claude, in Claude Code); I have reviewed and tested it.

Fixes: 7af0c2534f4c ("KVM: arm64: Normalize cache configuration")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Avison <bavison@riscosopen.org>
Link: https://patch.msgid.link/20261201225016.62335-1-bavison@riscosopen.org
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/kvm/sys_regs.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -4810,7 +4810,7 @@ static const struct sys_reg_desc cp15_re
 	{ CP15_PMU_SYS_REG(DIRECT, 0, 14, 15, 7), .access = access_pmu_evtyper },
 
 	{ Op1(1), CRn( 0), CRm( 0), Op2(0), access_ccsidr },
-	{ Op1(1), CRn( 0), CRm( 0), Op2(1), access_clidr },
+	{ Op1(1), CRn( 0), CRm( 0), Op2(1), access_clidr, NULL, CLIDR_EL1 },
 
 	/* CCSIDR2 */
 	{ Op1(1), CRn( 0), CRm( 0),  Op2(2), undef_access },


