Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916874;
	b=KXPd5IJlvYvVkH6kDCGWiunCip8lPizgWjw4GiUlP3RllsbgmrFDLbEEEXuyLpdd0ajH
	 6ROO9LAvH8i53K+73ksyvPgweKBc6DgG4szEhpdez2E1c1g8bjGLGzphtL0B6f/O1BeQ2
	 gjD2rVmPC0jiXa3rG7TbciHlRBX0rCOgjiSEr+VOiIHcE14jo2QmbJhZZoZ5sYmqShNgE
	 mZANlnjfwI6z1QtKYuKGBQj0B5L79U+v9n4HT79A2a5OUQZqyE8tl0W1Uqevu7C9vWrsd
	 kysbtgVAbEUa9SicHfmGNsEFaXiVjBuyLEJn8oIarAtZ7k6n+oHZv/jCFek4+mt7gxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i1p73beCesnGY/TP6EY9UEHuYeAauT3B3MKJiSKyjlw=;
	b=ABl3aErZwoCinZWBbrGVStK64zbMNVt59PYflzgH6fXEdUAWohjYXTFjBYnwRUYK42VI
	 cFj7rY6A/Mkjm8gX8K1C8h7w6Th1VQYoGCmEkMTkDnpRSwn1iulYWd1ymMV7IbV9IsIvh
	 uBp95xgZ2pii+IRgrfVfPa+yZkH7PHawOk2Xx+l7q1u1iq/Q8AG8GxONLpahD/uSXdDeE
	 Qd40IsWTW7WmYPdnOZm/G9PCUF+hHl0Z7kLatlEzDhZPPvCFGh+oWFLmo/8BmtoIQdBeu
	 pJDgirEbP4TY//fQtNQ5yni6GDf263WFxvFaT7DBzI/zmhYzx0SzXM1dGiHxhzGDUyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dVXat7mE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA28606A32E;
	Thu, 10 Dec 2026 15:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dVXat7mE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1E3B1F00936;
	Thu, 10 Dec 2026 15:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916874;
	bh=i1p73beCesnGY/TP6EY9UEHuYeAauT3B3MKJiSKyjlw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dVXat7mExaOpg3h/4axdgSJt93jyz/wTuyyu+PI7FECDELfBbxQdS6wWm3cP5zt3r
	 u+oxWTMe3JZ7tqH+vDpA5klkfdznTEkl3VyxG5ceAE6f+9UywNrqJgXk52aBvGFJz0
	 44zQhpNkPUHnE8KB2sywntbBCZE0cuqsBvn1KcDw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yunhui Cui <cuiyunhui@bytedance.com>,
	Jisheng Zhang <jszhang@kernel.org>,
	Andy Chiu <tchiu@tenstorrent.com>,
	Yicong Yang <yang.yicong@picoheart.com>,
	Paul Walmsley <pjw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 031/443] riscv: Fix SR_SUM leakage across context switches
Date: Thu, 10 Dec 2026 14:33:54 +0100
Message-ID: <20261210134020.649165983@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Yunhui Cui <cuiyunhui@bytedance.com>

[ Upstream commit 807b09be9c8f234ce758bcf43101f34e0a036b83 ]

__switch_to() saves the sstatus value of prev and restores the SR_SUM bit
of next with csrs. However, csrs only sets bits. If prev has SR_SUM set
and next has SR_SUM clear in its saved state, the old SR_SUM bit remains
set in sstatus.

This lets next run with user memory access enabled even though its saved
SR_SUM state is clear.

Use csrrc to save the sstatus value of prev and clear SR_SUM from the
live CSR before restoring the saved SR_SUM state of next. This keeps
prev's SR_SUM state intact, while preventing it from leaking to next.

Fixes: 788aa64c01f1 ("riscv: save the SR_SUM status over switches")
Cc: stable@vger.kernel.org
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
Reviewed-by: Jisheng Zhang <jszhang@kernel.org>
Reviewed-by: Andy Chiu <tchiu@tenstorrent.com>
Reviewed-by: Yicong Yang <yang.yicong@picoheart.com>
Link: https://patch.msgid.link/20261022083212.84721-1-cuiyunhui@bytedance.com
Signed-off-by: Paul Walmsley <pjw@kernel.org>
[ sashal: Adjusted context: this tree lacks the scs_save_current line and names the field TASK_THREAD_STATUS_RA, so the same three-line sstatus/SR_SUM change was applied by hand. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/riscv/kernel/entry.S | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
index 2f8bc50c3b4ab..27a28887559c7 100644
--- a/arch/riscv/kernel/entry.S
+++ b/arch/riscv/kernel/entry.S
@@ -503,13 +503,13 @@ ENTRY(__switch_to)
 	REG_S s10, TASK_THREAD_S10_RA(a3)
 	REG_S s11, TASK_THREAD_S11_RA(a3)
 
-	/* save the user space access flag */
-	csrr  s0, CSR_STATUS
+	/* Save and clear the user space access flag. */
+	li    s1, SR_SUM
+	csrrc s0, CSR_STATUS, s1
 	REG_S s0, TASK_THREAD_STATUS_RA(a3)
 
 	/* Restore context from next->thread */
 	REG_L s0,  TASK_THREAD_STATUS_RA(a4)
-	li    s1,  SR_SUM
 	and   s0,  s0, s1
 	csrs  CSR_STATUS, s0
 	REG_L ra,  TASK_THREAD_RA_RA(a4)
-- 
2.53.0



