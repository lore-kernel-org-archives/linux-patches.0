Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869094;
	b=NazxIHDZrWrzOZ4gVwSbfIK+p5FR/qGD7U/mjLyfx0MIX4ABOs3K96rzlrtyqmhR8zUa
	 E4XcS3qVcsmwb8fGJlRl2H5lZc81+o5b+45ScWkDqzQwPy/odWwI6BmMuZudx7nEaQvGw
	 l7nD6rGCyim7zrkPWCkFnj1YRevEGMQETBm7kj7ON6ZvTFx8kbIWcKVG8pWX/FWp9dgTZ
	 LH1PCaOWxrjyvmNGUfIr9Yb2Wqsc/bSuEZ3jKoFjvXV7uTpI6n4LxgH3z94iYGUf6svvw
	 +fqYlAkDzM0oOdkKffiKrkGsn5e0hDd4RF6Mrsdc56LaXWMtCJLXPJGVx4qsnarVXSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869094;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gkbXnV6TZXVo0kgGbUQTXpLoQJGnAlZXX7cKaxWKz2I=;
	b=FiJ7T6U5roGVaLLpN8/B5YjX13sKq3th8ovSGwX4JxKJxq3ad2deC1rQEu1T6nyh0fH2
	 vO18NR0OmkSoup5t/zBua3YzMNtZh+0FSPFfNj/vPti2fC6hm3QIfUd41g3UfQIwEjY3m
	 QE2/AbioY5fSSP6cSEPoTmqplN+AoI2ktmjp5yFO958uz5BLbcJRXY3dPcmv6Dp/CFeU5
	 EPVjTx6CPCzQLc5uB3QoK/Wzk2xmHZPHJEAjFuR9dYG0FP+CrN/qMTdSgzlpbcDEwMT+h
	 6iAQB+GwsV1LVkzc7N8/VVItAGPHw/3xvgzOYr+h3CvGZhoe7rXiE839Lt3ceFUyVSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="bH1SbJ/T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5C4606A333;
	Mon, 21 Dec 2026 16:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bH1SbJ/T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76E8F1F000D9;
	Mon, 21 Dec 2026 16:04:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869093;
	bh=gkbXnV6TZXVo0kgGbUQTXpLoQJGnAlZXX7cKaxWKz2I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bH1SbJ/T7baCWqm/X6X+WPnTnYzFWtxBq5WFSwHv18i3/UJZCuQZUHDUp7I4/l6ak
	 5tTaM9cB0xq3cGhnYWZvmOIHpNIqRm3yGRff8Iqze7G4072lFIAvcvOa58tSfuFZp6
	 IlpEhKgw5JBd+RIVQOgSZ3iz7P0oh9hBILpjt+iw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mark Brown <broonie@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Marc Zyngier <maz@kernel.org>
Subject: [PATCH 7.3 222/359] KVM: arm64: Handle trapped reads of SCTLR2_EL2
Date: Mon, 21 Dec 2026 16:52:02 +0100
Message-ID: <20261221155111.218189995@linuxfoundation.org>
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
@@ -3834,7 +3834,7 @@ static const struct sys_reg_desc sys_reg
 	EL2_REG_VNCR(VMPIDR_EL2, reset_unknown, 0),
 	EL2_REG(SCTLR_EL2, access_rw, reset_val, SCTLR_EL2_RES1),
 	EL2_REG(ACTLR_EL2, access_rw, reset_val, 0),
-	EL2_REG_FILTERED(SCTLR2_EL2, access_vm_reg, reset_val, 0,
+	EL2_REG_FILTERED(SCTLR2_EL2, access_rw, reset_val, 0,
 			 sctlr2_el2_visibility),
 	EL2_REG_VNCR(HCR_EL2, reset_hcr, 0),
 	EL2_REG(MDCR_EL2, access_mdcr, reset_mdcr, 0),


