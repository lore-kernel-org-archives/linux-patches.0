Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869867;
	b=TRt+2TtLMPLoNoIa3+SG7kMCkv2LtvLCF3QIJ/5cSb4I29isj9MwIh2gSPO9ByxbpbHJ
	 O9s4t2unUjpPlIDj9JXNqURjokUgPK/E2+TFUSj0mSLrP9CJDl0iUMYybMd0r2nmE3Tmw
	 4JuUMKXco/7aa1mhniTrLRNnNl0LNnqGbOnycSdm1FRx6O1zCMwl4wIs7eSRCMLX5vWQN
	 FP4MYXN/ytZWe95qMDpWoU16WBtvuHJVGGsMbLpckxC2FVuDlvEFIit2HgS8uxRNhdrsA
	 YvPZDjvBVcc2VKvVFjyTibtXDNjqDGvOHtRVUe2hZ74nAZlpP1MhKDc9psE9DptkW/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869867;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KmsfOq5LgZu7+mdiOXpi69FFhE9vHcRxL7IeBCZIFuQ=;
	b=WO0thLWps+NMMHM+OqLHeJLu4hnhMExh8q011Tgxn4I34d/0gre5QLP8UR0P++x5z7n4
	 YIG/pAr6CLLZKStZo1wjfACsz8Mdj/CYpglC3UQ69IpuY9Vemmnk1e/1VVSUGHjwgtSUo
	 gz8cLgdxTEBBRF23IPA9Znz69q0FA5jJrA0vp1qT329hz1jKWAj8o9vWJwzybcqUjAfs+
	 6zTJ29h2CnSTTjjDqco6UOTBjqLbAnS86uzy0md6JRZVOu85PnBBdLwP1Jqhc+QcwWJwH
	 LV4ZO3LtXgtjUO4Q9+2IQWp+tqL2bPGLNTpXvpBju2M1bL5OjrhomEeqWC4FL704xnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cjGa0oMY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F180606A31A;
	Mon, 21 Dec 2026 16:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cjGa0oMY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D24541F000D9;
	Mon, 21 Dec 2026 16:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869867;
	bh=KmsfOq5LgZu7+mdiOXpi69FFhE9vHcRxL7IeBCZIFuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cjGa0oMYXCckGUEzGIHlLr+Yf0mL5iWuZ+7hs0fVlFkaFe8m3YbRGWVVw8YWSciWm
	 6wwxAmsdkk5JSxJ6y0dIFqKq4IIua9J94n4PegmRYE2l7cXYF6bMzQAjW3BaHrdJa5
	 gSi4fLqYi5Pa8HLtzpPDyucnUh4LQBIeoDF/rRSc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ben Avison <bavison@riscosopen.org>,
	Marc Zyngier <maz@kernel.org>
Subject: [PATCH 6.18 207/336] KVM: arm64: Give AArch32 guests CLIDR reads the vCPUs CLIDR_EL1
Date: Mon, 21 Dec 2026 16:52:28 +0100
Message-ID: <20261221155108.185435650@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
@@ -4593,7 +4593,7 @@ static const struct sys_reg_desc cp15_re
 	{ CP15_PMU_SYS_REG(DIRECT, 0, 14, 15, 7), .access = access_pmu_evtyper },
 
 	{ Op1(1), CRn( 0), CRm( 0), Op2(0), access_ccsidr },
-	{ Op1(1), CRn( 0), CRm( 0), Op2(1), access_clidr },
+	{ Op1(1), CRn( 0), CRm( 0), Op2(1), access_clidr, NULL, CLIDR_EL1 },
 
 	/* CCSIDR2 */
 	{ Op1(1), CRn( 0), CRm( 0),  Op2(2), undef_access },


