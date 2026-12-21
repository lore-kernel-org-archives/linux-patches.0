Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868708;
	b=XsjN7ArCAHWHwWdwW6K//ABoAcMr6VcJ+81kPstOK1yZaGVjzS2yd+HJwK9nP7JjqOX0
	 1/KMTk6Kh1S72y7i6RVsdO+8WtMd2vBX1P2aFOSJVbhh/fxZaWTMBNOk8IMoWczt8e5bN
	 mEErdgz+6znj5Rz6nN4hCeQmuN9rCwSClnDbnAEJr/M4rnykxXXYiRmOVkeIQfs8+45XP
	 Rs5VDoM5mGesSxq0erxxTOkI1sNI/UL8KncukhJOoJdPyAwjYeD90ZdV+JIz53g7ih5Zh
	 inmCOSG8haErwcgoezHNN/l0FsdoTchL5LH9DDGORQKTIxSZO4pMYlxuKcojcWXKIew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868708;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=14vskq2SY0fvflr3YX9w/pQCnU9XhPdMSGF++kOkSVQ=;
	b=SaVgEtW9GN5i3aWOpaVyx209e6ob33mLPAZq6SfD4BhWQ97v+fnMl+p68WeT1G6sFwas
	 cojML9Oqew3JGUAbDpA3wEwXbaO9ve0cY4fYe4lfao1kEEbX2OltCvs/sihpHvol9qEH0
	 reKinlvoYXd3SyBEncmg8v3odpSSFkfcNLqaiyHQfOkvvTLymA651bjtGKhOPWEK1oksh
	 xtCyP2JyjMmGjedp/FsdlzIozY21+GDJPbSQ+4N59MlwjnhNXB6BAb2UMtXh+o39Xlarr
	 meWvIqzQqrxKqHunYyH0Vw+ojm75Wak+J2uX3TWU9u6p3EhfWFkg08r5Rdg9N+kXu2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VDWcOIpM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6963606A31A;
	Mon, 21 Dec 2026 15:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VDWcOIpM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44CAA1F000D9;
	Mon, 21 Dec 2026 15:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868708;
	bh=14vskq2SY0fvflr3YX9w/pQCnU9XhPdMSGF++kOkSVQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VDWcOIpM/jF3bEP934DSR7Qog8PU9zggksL8TKYa3zEGzB6rQ5c8G8mgwTQ6YOUs2
	 EIGpYIqvfmHorb08woen/KmrZwjBuxsQJbGJ66gG7C/Ruo/yUioeTXzgO5PvwwZOa2
	 /SstwbpviDUW9yrmUt80HWyYpfSETYpj1SWrK42I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 104/359] watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume
Date: Mon, 21 Dec 2026 16:50:04 +0100
Message-ID: <20261221155108.478153356@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

[ Upstream commit dbece9ccb781cf8414d41c04046ff3cf367ad5d5 ]

dw_wdt_irq() is registered with IRQF_SHARED and unconditionally reads
WDOG_INTERRUPT_STATUS_REG_OFFSET.  Because dw_wdt_suspend() asserts
reset and disables the clocks during normal dpm_suspend() before
suspend_device_irqs() runs (and resume_device_irqs() runs before
dw_wdt_resume() re-enables them), a shared interrupt firing in either
window causes an unclocked register read while the watchdog is in reset.

Track suspended state with WRITE_ONCE()/READ_ONCE() and full I/O-capable
barriers (mb()/rmb()) so the posted MMIO read-back flush in
dw_wdt_resume() and the status register read in dw_wdt_irq() are ordered
portably across weakly-ordered architectures such as RISC-V, and
synchronise with any in-flight IRQ handler via synchronize_irq() before
asserting reset and gating clocks in dw_wdt_suspend().

Fixes: 46a1946314bf ("watchdog: dw_wdt: Add pre-timeouts support")
Cc: stable@vger.kernel.org # 6737912c236a, 7985dcee602d, 050604ae00f1
Closes: https://sashiko.dev/#/bug/linux-f2a43bc3-4f5e-47b2-8d47-8fd4d6ed485f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261210113032.2108990-1-lee@kernel.org
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/dw_wdt.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/dw_wdt.c b/drivers/watchdog/dw_wdt.c
index 16dd8d272ee33..b0b8f8c8f8f9a 100644
--- a/drivers/watchdog/dw_wdt.c
+++ b/drivers/watchdog/dw_wdt.c
@@ -88,6 +88,8 @@ struct dw_wdt {
 	struct dw_wdt_timeout	timeouts[DW_WDT_NUM_TOPS];
 	struct watchdog_device	wdd;
 	struct reset_control	*rst;
+	int			irq;
+	bool			suspended;
 	/* Save/restore */
 	u32			control;
 	u32			timeout;
@@ -362,6 +364,12 @@ static irqreturn_t dw_wdt_irq(int irq, void *devid)
 	struct dw_wdt *dw_wdt = devid;
 	u32 val;
 
+	if (READ_ONCE(dw_wdt->suspended))
+		return IRQ_NONE;
+
+	/* Pairs with mb() in dw_wdt_resume() before accessing MMIO registers. */
+	rmb();
+
 	/*
 	 * We don't clear the IRQ status. It's supposed to be done by the
 	 * following ping operations.
@@ -383,9 +391,17 @@ static int dw_wdt_suspend(struct device *dev)
 	dw_wdt->control = readl(dw_wdt->regs + WDOG_CONTROL_REG_OFFSET);
 	dw_wdt->timeout = readl(dw_wdt->regs + WDOG_TIMEOUT_RANGE_REG_OFFSET);
 
+	WRITE_ONCE(dw_wdt->suspended, true);
+	if (dw_wdt->irq > 0)
+		synchronize_irq(dw_wdt->irq);
+
 	err = reset_control_assert(dw_wdt->rst);
-	if (err)
+	if (err) {
+		/* Pairs with rmb() in dw_wdt_irq(). */
+		mb();
+		WRITE_ONCE(dw_wdt->suspended, false);
 		return err;
+	}
 
 	clk_disable_unprepare(dw_wdt->pclk);
 	clk_disable_unprepare(dw_wdt->clk);
@@ -415,6 +431,12 @@ static int dw_wdt_resume(struct device *dev)
 
 	dw_wdt_ping(&dw_wdt->wdd);
 
+	/* Flush posted MMIO writes before unmasking the shared IRQ handler. */
+	readl(dw_wdt->regs + WDOG_CONTROL_REG_OFFSET);
+	/* Pairs with rmb() in dw_wdt_irq() to order MMIO before suspended. */
+	mb();
+	WRITE_ONCE(dw_wdt->suspended, false);
+
 	return 0;
 
 unprepare_pclk:
@@ -618,7 +640,8 @@ static int dw_wdt_drv_probe(struct platform_device *pdev)
 	 */
 	ret = platform_get_irq_optional(pdev, 0);
 	if (ret > 0) {
-		ret = devm_request_irq(dev, ret, dw_wdt_irq,
+		dw_wdt->irq = ret;
+		ret = devm_request_irq(dev, dw_wdt->irq, dw_wdt_irq,
 				       IRQF_SHARED | IRQF_TRIGGER_RISING,
 				       pdev->name, dw_wdt);
 		if (ret)
-- 
2.53.0



