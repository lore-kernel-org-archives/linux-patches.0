Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915466;
	b=Kp01tQqR6Y02z8x/aBH0BqV0EGAmsUu9sEvBW2c1Zxn/Gp5MNNgcvfM+AjRirRIFIAEo
	 CV8rAlehPEsyG0vkLM/IUnfHF6nxNwGHHYCI8MsN98zcmDQVyKfzD/reBGhiJaUfVc5ot
	 MU7p2dyfdIrqRvXgjujXqcyPESGIpJNo5rETFJ7HSxKlgIRyN2EZhX4KnqDLvYWC9gQXd
	 OUd17N44eifiGI0bfo6WfzUqWzguJAp63aB61stTkl49mbg+PZdjRzh5zKPbNpE//ojOg
	 QFr6dDXCgYS48R3tlImWgMcRCk0+QyEI+hGLPVpdK8543FiEYJpyY1xIsb1GtXzU1ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915466;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w2vjQaBHPmpbx+IBPddp/TLL47VSncV1mnMdKokm8II=;
	b=4jeig/98E8AtxnkMzKXO58dNAU+Y3hQIr3sgYZkkVSvo61FOgoELGHX0QlwxKz2t5qxv
	 7JK3AFonzZC9zFdmVhcEmnNUWoCAy22wcjHeZmfe65MBVtvRSclpBmFsaSa7Q/31MUrzc
	 F3/Ga8tU3qmQUoPICVWXSW2s3iu3LzcvwKfIN5Bcja83pqxbv0HU7fQSvDClihPMKnDOo
	 z+X+T1KCBZJ0siU75Tkn/956sfyahRGHNXNcNB/l+smhDzy3kY2bAzad0VcAymq+IFO4o
	 199Uf3r2k9JsOYT5ZFSlbLsxYxvetxkjNkTbfPHQPubLo9Atz9HIf0i5nMBixHEQ6cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m0Mls2DO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D19606A31D;
	Thu, 10 Dec 2026 15:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m0Mls2DO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E57571F0092B;
	Thu, 10 Dec 2026 15:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915466;
	bh=w2vjQaBHPmpbx+IBPddp/TLL47VSncV1mnMdKokm8II=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m0Mls2DObq2+oomUjEoKYNTt9lUSMgyduiddSCAx2fGcedDlXyPR8gLDxYGK7YDkZ
	 AYHYn8r7JonzHfdTxNwNqDHtbtTxOczWkts1sRxRcBO9VMUOwiyf5XtMtTVrPJ5C6W
	 7EIGnBqcr39sR18BRYQzgB65R+xbT/i67ocuZVfA=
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
Subject: [PATCH 6.6 043/502] riscv: Fix SR_SUM leakage across context switches
Date: Thu, 10 Dec 2026 14:33:11 +0100
Message-ID: <20261210134024.292092039@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
[ sashal: Adapted to the older layout by keeping the existing SR_SUM mask and swapping the save-side csrr for csrrc, leaving the restore side unchanged and using the older TASK_THREAD_STATUS_RA name. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/riscv/kernel/entry.S | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
index b9d321fb1f754..f25ab9aed2209 100644
--- a/arch/riscv/kernel/entry.S
+++ b/arch/riscv/kernel/entry.S
@@ -257,9 +257,9 @@ SYM_FUNC_START(__switch_to)
 	REG_S s10, TASK_THREAD_S10_RA(a3)
 	REG_S s11, TASK_THREAD_S11_RA(a3)
 
-	/* save the user space access flag */
+	/* Save and clear the user space access flag. */
 	li    s0, SR_SUM
-	csrr  s1, CSR_STATUS
+	csrrc s1, CSR_STATUS, s0
 	and   s1, s1, s0
 	REG_S s1, TASK_THREAD_STATUS_RA(a3)
 
-- 
2.53.0



