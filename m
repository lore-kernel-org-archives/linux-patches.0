Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869872;
	b=qoGZffud9YDByH4z/dVK32XkQtQN+tXt1CD6sNIEBMLd2/6y07xUXGqIlEu5ul+sTIo7
	 PLpHeCZwR4aLAQzunKHQtRLQrsIMmuvgl5Pf2W5aKyH+/2gSQk7JX9dssL0g5CQO1XWY0
	 K5kQa2FaLD46qm6xf32K3duJax/p++fDvFggbqCO1W7ZqENWbgPANKamSNE6yp9VMbeI+
	 T5UzzjZ7QVdXB/LjSaS/nujFI+ckDAzsKcqLUfz29C51W9hTA0afBRVSR+6jGiT9QY+S8
	 gXrAqcrYT08L/VpUvXDklzRVMYggzO+XQA0jK6uuQYkbkuN53x5g/jC2l4B1Xlc0ERQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869872;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=euMgXsFUiB+5MUO1hl3fUX7vm2EKxBnyZtrnxYFkWiM=;
	b=5cDq7UHjUWcgXicH98xdgeHmTS26hAGbAHxfyykeKCi2ufv7Qm5jt/fTavfLuhb1MQur
	 ikXHhh3opfpHhhTlDnO+LPS+j34W2goLYeJuFPeS4Eoizkvp1BYdTRmObmDHYk+G57SoT
	 4nnp4+zuuhDRZwk/Lm0p02077xu3Va/12mAcpO29osLZJjVuRhybu/mwQEY3IegMzqoSX
	 Oyo2bCBBLFYqH2dT54ce8Te02DiXMLbJg6MdUrrM0DrD+v8/0INng6hYRMS+iSE24TXcq
	 /o0dgtJM9A/WRQDEqtbMniau3hbjBJdEkYH1LOxD1UwKcfIfgoKrdBa9Yicl38h1idQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xpfHlxxV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1F1606A333;
	Mon, 21 Dec 2026 16:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xpfHlxxV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DACF51F000D9;
	Mon, 21 Dec 2026 16:17:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869872;
	bh=euMgXsFUiB+5MUO1hl3fUX7vm2EKxBnyZtrnxYFkWiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xpfHlxxVuS4VEjUOvr2ukQFKCy9zoC+645ldBftMJMPBZiyvaZAM0ElWXNqRsTSbB
	 SUj2R2Mxe1JIFiwLnA1rpyH7xOszsOi6iEhKtbIHoxqZfUznrMwRiw2HpwD7Ev9nvn
	 xgq2PRcCDC2GV7YpUKExa18p4tytPR1dVQQQaB3g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mark Brown <broonie@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Marc Zyngier <maz@kernel.org>
Subject: [PATCH 6.18 209/336] KVM: arm64: Handle trapped reads of SCTLR2_EL2
Date: Mon, 21 Dec 2026 16:52:30 +0100
Message-ID: <20261221155108.233729057@linuxfoundation.org>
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

From: Mark Brown <broonie@kernel.org>

commit bafb0d70cc7982aff58fb78c08a5c69bf767c812 upstream.

A read of SCTLR2_EL2 from virtual EL2 can trap to the hypervisor for
local emulation.  The descriptor for it uses access_vm_reg(), which
is intended to handle writes trapped by HCR_EL2.TVM and calls BUG_ON()
for a read.

Use access_rw() for SCTLR2_EL2, as is done for SCTLR_EL2, which provides
a straightforward read path.  For the write path this drops the use of
kvm_toggle_cache() which checks if cache flushes or disabling of
HCR_EL2.TVM are required.  The cache state is not managed in SCTLR2_EL2
so a write to it cannot trigger a flush.  If the caches were already on
we would delay disabling HCR_EL2.TVM.  Since SCTLR2_EL2 should only be
present on systems with FEAT_S2FWB this should not occur, but in any
case it would be a performance rather than correctness issue.

Fixes: 81fbef164766 ("KVM: arm64: Wire up SCTLR2_ELx sysreg descriptors")
Signed-off-by: Mark Brown <broonie@kernel.org>
Cc: stable@vger.kernel.org
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Link: https://patch.msgid.link/20261128-kvm-arm64-sctlr2-read-v1-1-a72a88a86215@kernel.org
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/kvm/sys_regs.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -3623,7 +3623,7 @@ static const struct sys_reg_desc sys_reg
 	EL2_REG_VNCR(VMPIDR_EL2, reset_unknown, 0),
 	EL2_REG(SCTLR_EL2, access_rw, reset_val, SCTLR_EL2_RES1),
 	EL2_REG(ACTLR_EL2, access_rw, reset_val, 0),
-	EL2_REG_FILTERED(SCTLR2_EL2, access_vm_reg, reset_val, 0,
+	EL2_REG_FILTERED(SCTLR2_EL2, access_rw, reset_val, 0,
 			 sctlr2_el2_visibility),
 	EL2_REG_VNCR(HCR_EL2, reset_hcr, 0),
 	EL2_REG(MDCR_EL2, access_mdcr, reset_mdcr, 0),


