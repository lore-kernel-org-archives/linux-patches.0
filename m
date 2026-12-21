Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869705;
	b=opR2NMgIHVRB6IrZPkOZXqq9sVp6V1ErW2g1qcdAhKARVOgpFns7tbUqOScWMU433iLx
	 F1IV0bgL7+XNTffv6sbhYw+B6tB8aMipfV//qn7CEHSfSJYzwMYth+YCXB1WrKZkJRM+m
	 AJDuL0zIrWX3F97tM0tGv9Qe8EYVoJyG2MJ/m/qPP+dJOdyC6LW3boSzwzUIEKapXQUbA
	 PBLUhYDEXt2jxDndkise5BpCUT2n1imPbn0uQQgXekWK8gbYutEXKPEw417gATQL2K02Q
	 oBd+YNO5DJCeVsbFA1HDoszgCyTvddYomm3/X2wm71QD4AoD1IP/Un+iMFn8bq88XRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869705;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wl5sjRCgcudZP8ZYfv1S7bFuUP7olKIj40C9eMPs+HM=;
	b=OOzedTJXRYl/982LnPB6y+6oXWh9lmkApPU/hTfco9ke4Ul1bqmcrwT81W4NcfDUiVzm
	 1l917xvkPNFlgCCgx2R9efLW3rTD+yS+74unl90RqHPUDfhWdOTl/QH2knRnMl6rhPddA
	 /02/GM8kpTJ8DrG1/UOSG9WTpc2QnkdIa64+q67N7HlL8P2DQmUKiHFqTLvq9ueHU15UW
	 REYL0S0f/HI6Mnkof6Z3nPQxSljFNkJe0w3FxCHrdcb+hUjw8C+bmgvGuarZnMlSXK9KD
	 px90MXQquUeaxiWUShHQfeTzZT3t5CjWOKTY4fZieU6mq3cdl/kEqECHpAcRrm9SL7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JGLD0DcS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98617606A31A;
	Mon, 21 Dec 2026 16:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JGLD0DcS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 051791F000D9;
	Mon, 21 Dec 2026 16:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869705;
	bh=wl5sjRCgcudZP8ZYfv1S7bFuUP7olKIj40C9eMPs+HM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JGLD0DcSCyzeTmAL51HRZu50MxTpS/MjqIdS058N5y3y5CzVphbMKHO4miTR3NcGN
	 OtbTruuS14zi2flisNbW1eZQxdF4qUNcTIXHK8Xh9Xfy3iYnRIabQz/C52AEFAXJXE
	 T2bbnSBJHDGuUnDmGWNZql7Z06YaYPVQjUaaQyjI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Velkov <iav@iav.lv>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Artem Shimko <a.shimko.dev@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 126/336] watchdog: dw_wdt: manage reset line during system suspend/resume
Date: Mon, 21 Dec 2026 16:51:07 +0100
Message-ID: <20261221155106.263744847@linuxfoundation.org>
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

From: Artem Shimko <a.shimko.dev@gmail.com>

[ Upstream commit 7985dcee602df5b97c75362dbab24d3746f2f3ef ]

The watchdog controller reset line is not currently managed during system
suspend/resume. This can lead to an inconsistent hardware state when
resuming from suspend, as the controller may not be properly reinitialized.

Assert the reset line before disabling clocks during suspend to ensure
the controller is held in reset while power is gated. During resume,
deassert the reset after clocks are enabled and before restoring register
state to guarantee the controller is properly initialized.

Tested-by: Igor Velkov <iav@iav.lv>
Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>
Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
Link: https://patch.msgid.link/20261024140854.25664-3-a.shimko.dev@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Stable-dep-of: dbece9ccb781 ("watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/dw_wdt.c | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/drivers/watchdog/dw_wdt.c b/drivers/watchdog/dw_wdt.c
index 2f9133156a849..deb084eaabd9b 100644
--- a/drivers/watchdog/dw_wdt.c
+++ b/drivers/watchdog/dw_wdt.c
@@ -378,10 +378,15 @@ static irqreturn_t dw_wdt_irq(int irq, void *devid)
 static int dw_wdt_suspend(struct device *dev)
 {
 	struct dw_wdt *dw_wdt = dev_get_drvdata(dev);
+	int err;
 
 	dw_wdt->control = readl(dw_wdt->regs + WDOG_CONTROL_REG_OFFSET);
 	dw_wdt->timeout = readl(dw_wdt->regs + WDOG_TIMEOUT_RANGE_REG_OFFSET);
 
+	err = reset_control_assert(dw_wdt->rst);
+	if (err)
+		return err;
+
 	clk_disable_unprepare(dw_wdt->pclk);
 	clk_disable_unprepare(dw_wdt->clk);
 
@@ -391,16 +396,19 @@ static int dw_wdt_suspend(struct device *dev)
 static int dw_wdt_resume(struct device *dev)
 {
 	struct dw_wdt *dw_wdt = dev_get_drvdata(dev);
-	int err = clk_prepare_enable(dw_wdt->clk);
+	int err;
 
+	err = clk_prepare_enable(dw_wdt->clk);
 	if (err)
 		return err;
 
 	err = clk_prepare_enable(dw_wdt->pclk);
-	if (err) {
-		clk_disable_unprepare(dw_wdt->clk);
-		return err;
-	}
+	if (err)
+		goto unprepare_clk;
+
+	err = reset_control_deassert(dw_wdt->rst);
+	if (err)
+		goto unprepare_pclk;
 
 	writel(dw_wdt->timeout, dw_wdt->regs + WDOG_TIMEOUT_RANGE_REG_OFFSET);
 	writel(dw_wdt->control, dw_wdt->regs + WDOG_CONTROL_REG_OFFSET);
@@ -408,6 +416,13 @@ static int dw_wdt_resume(struct device *dev)
 	dw_wdt_ping(&dw_wdt->wdd);
 
 	return 0;
+
+unprepare_pclk:
+	clk_disable_unprepare(dw_wdt->pclk);
+unprepare_clk:
+	clk_disable_unprepare(dw_wdt->clk);
+
+	return err;
 }
 
 static DEFINE_SIMPLE_DEV_PM_OPS(dw_wdt_pm_ops, dw_wdt_suspend, dw_wdt_resume);
-- 
2.53.0



