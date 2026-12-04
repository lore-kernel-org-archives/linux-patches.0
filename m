Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379531;
	b=Hu0x3g3RP5Dg4c1Bk7KkoWov6iJmrHfSpewrcXvgI86UWu/ekmakPHjjbbPwgXvxh0+p
	 OWdzw/ECWVp03Z33c5e/edvbiK8T2benhiHYWlVr9F7UXcBI2Wi8ZMgnXhH8EDI6lKYIl
	 Se6e0R5H9d61WZMHRQkv/Vs5gUgx0Jd5yE9pxgIA5+XDY1AQ51TnXmJz6P1Kz5ckSTGLE
	 IfkWqvghh1Kb4aDRawxFIeiXMF45DB8eghc64+IVAEjGe5tUE0EY3nRTsyUyuzBlr0IXN
	 iDIvHO6ZutabPFLgSxaSYZgzbaoODp4Bob5uZD7DGREolSXBUx3mLJXwRHN7LIz6TtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379531;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S1JdIrzjH8LjxPojp7VntF3B+pijDvsJeE+m28AQBaI=;
	b=LHzXEyoyw08vj6ol/kfKf7zklB7YuXEh4SJ/gHaHKla5mTJuXXx9EzXTKqbHq0Nc/l6O
	 4/KbjiNgo9ZxomObJnAybJdpzHDeniRxPlgE+j1jJ+KpNCL0VMXV78QhiLdGgEG0ivrz+
	 1r0M6AVznIJEhxZyMvLnmbdg1acEKk2mrJ9FbyLJEXqoccfcZrvIKntX+18WQYS95pxSa
	 qm+0nkhGqVVd8457nYMkG3Yk7gxjE9a9wdup7AjNOMGFB8VAzgUE95/wI6ipkPjVDLjQP
	 wOqxpAa81IO/aOOAG9ovRSQqQCLStapp3orPZh9x+PL31FG9SQdT/3EOBokePp0lNKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a22Fg7Ed;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE55606A322;
	Fri,  4 Dec 2026 10:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a22Fg7Ed
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26E591F00931;
	Fri,  4 Dec 2026 10:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379531;
	bh=S1JdIrzjH8LjxPojp7VntF3B+pijDvsJeE+m28AQBaI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a22Fg7EdcMNu1AyM4wmyoyKpRH5PPgfeHa3BnFNB37ggyV2/+vR/i0LPFGbLH9uYy
	 Sn1clnuAr9kjgctCTxCTwcYKFk10s8PISAh2YF8KSPH5gXDqYG+aNmDeRgHwzTTsds
	 sSVAPLwFZtB+BFvQ/RmVDbxUdPLcmWvq1JnmWmZ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0008/1167] irqchip/sifive-plic: Avoid signed shift in interrupt enable mask
Date: Fri,  4 Dec 2026 18:50:35 +0900
Message-ID: <20261204100702.265877558@linuxfoundation.org>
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

From: Pengpeng Hou <hppiscas@163.com>

[ Upstream commit 0f214e5bbee59d5952d3c061fd65ed9a1e175981 ]

__plic_toggle() builds a 32-bit interrupt enable mask using a signed
integer literal. A valid interrupt selecting bit 31 evaluates 1 << 31,
which shifts a signed int into its sign bit.

Use BIT(), matching the equivalent mask construction in plic_irq_eoi().
The resulting mask remains representable in u32 on both RV32 and RV64.

The issue was found by our static-analysis tool.

Fixes: 8237f8bc4f6e ("irqchip: add a SiFive PLIC driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Assisted-by: gpt 5
Link: https://patch.msgid.link/caplitmus-rv.v2.plic.87a8fc444de44e109889ba28703c76f3@163.com
[ sashal: adjusted context because __plic_toggle() here takes an enable_base pointer instead of a handler struct; the one-line BIT() mask change is identical. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/irqchip/irq-sifive-plic.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-sifive-plic.c b/drivers/irqchip/irq-sifive-plic.c
index 794bdb6d4d1e3..a9f1e87fec166 100644
--- a/drivers/irqchip/irq-sifive-plic.c
+++ b/drivers/irqchip/irq-sifive-plic.c
@@ -93,7 +93,7 @@ static int plic_irq_set_type(struct irq_data *d, unsigned int type);
 static void __plic_toggle(void __iomem *enable_base, int hwirq, int enable)
 {
 	u32 __iomem *reg = enable_base + (hwirq / 32) * sizeof(u32);
-	u32 hwirq_mask = 1 << (hwirq % 32);
+	u32 hwirq_mask = BIT(hwirq % 32);
 
 	if (enable)
 		writel(readl(reg) | hwirq_mask, reg);
-- 
2.53.0



