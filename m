Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389278;
	b=XeEccJ2jOm3FemluZVVTgbnyqUUg+ilgx1RkiBRVfblJGmUA3BbtxT+5UJHiSURj8Wdw
	 tZHn9zRM2c98oNeFlAakbnQ2yzbDKwgwIVKYdOq9xALIvCewLQIs6yRJ0hMzIy45nlaEs
	 CV9qciyKBCk7KHWvT/YwMKEO1iAvGDMIK8FzLhByAq87fGJHDH5OvlSJSmrtjR4E9a6Wq
	 F9tkZhKy4a1/wf/cpiQzgATXx199Gq1dWdqwf4yOqlSh8E4FPuYjdlhS2nQ3LxQC1dBTG
	 dzxllE3wvO4z5dXgxePglO8gOMhTHFYBwWXcoI56Sv/3xVwAmNmb71vZEhBWNTmvv0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389278;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GaEFM1D6kZFH7KGpsi3297JsHz+sIx1hGXexxXbsv0o=;
	b=0rVasDHVAWq8322J3A1kacUIbVXemcE+UQOm1khgo8nfwRC3eB9xAJCgmh3XhBL1+tVO
	 F9oIZDJmOFSD6PXMlOf22GqXoF5e+ZeNTe6Z+sgQdVdVbTyLBexymp2dbO14uQ8nnkcZa
	 QvJUnv2QXLoMIS9At0zj8JXzCIRiWh24mmVG2BJnAVp6Ja4aKJHI+0T6uCI1WeE+UnQ3K
	 fSLjt8iNYJYptwXBTZYBJIWa2jw/C/1KK1Kcjck2/1tudMQd7bNp2rT1yvoo0gKb/Sre/
	 KxtN0Bmyq6pj/Ft73cM8rkGDUkLysOW/NCIlldtAWz6WLuSCYAz8no3y8ZNnxtSVCcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qYBqHxPo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0DE8606A68A;
	Fri,  4 Dec 2026 13:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qYBqHxPo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E6501F00931;
	Fri,  4 Dec 2026 13:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389277;
	bh=GaEFM1D6kZFH7KGpsi3297JsHz+sIx1hGXexxXbsv0o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qYBqHxPo/IxDaa8voGXqcVMlhc+MmPi2yAm2a3pqM9cKscL+TkdvfpN5kpa5BUJap
	 WiPXKF9RNhDqt9Qinyd6G1FmuoztzpWU2hR9QXOUoJPBVsiJigBSP9VJQbqTVtgnld
	 7ekE8JzxvTMqMH79bB6AMH/OTynLtdIzQVNzO4hg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linus Walleij <linusw@kernel.org>,
	Sahaj Chaudhari <sahaj123.sc@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0892/1059] gpio: davinci: use controller-specific MMIO for BINTEN
Date: Fri,  4 Dec 2026 19:07:03 +0900
Message-ID: <20261204100707.114926992@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Sahaj Chaudhari <sahaj123.sc@gmail.com>

[ Upstream commit a142f1c5de4b9c03910cc304a26fbbdef69ca422 ]

The file-global gpio_base can be overwritten when probes for multiple
DaVinci GPIO controllers overlap. The later IRQ setup can then write the
BINTEN register of a different controller.

Derive the BINTEN address from the current controller's mapped bank
instead of shared global state.

Fixes: 118150f22d6b ("gpio: davinci: move to platform device")
Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Sahaj Chaudhari <sahaj123.sc@gmail.com>
Link: https://patch.msgid.link/20261124121500.2cd5cbf30f89-2-sahaj123.sc@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-davinci.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-davinci.c b/drivers/gpio/gpio-davinci.c
index 1e55f4eb0d992..8154371d67ef4 100644
--- a/drivers/gpio/gpio-davinci.c
+++ b/drivers/gpio/gpio-davinci.c
@@ -46,7 +46,6 @@ typedef struct irq_chip *(*gpio_get_irq_chip_cb_t)(unsigned int irq);
 
 #define BINTEN	0x8 /* GPIO Interrupt Per-Bank Enable Register */
 
-static void __iomem *gpio_base;
 static unsigned int offset_array[5] = {0x10, 0x38, 0x60, 0x88, 0xb0};
 
 struct davinci_gpio_irq_data {
@@ -197,6 +196,7 @@ static int davinci_gpio_probe(struct platform_device *pdev)
 	struct davinci_gpio_controller *chips;
 	struct davinci_gpio_platform_data *pdata;
 	struct device *dev = &pdev->dev;
+	void __iomem *gpio_base;
 
 	pdata = davinci_gpio_get_pdata(pdev);
 	if (!pdata) {
@@ -625,7 +625,7 @@ static int davinci_gpio_irq_setup(struct platform_device *pdev)
 	 * BINTEN -- per-bank interrupt enable. genirq would also let these
 	 * bits be set/cleared dynamically.
 	 */
-	writel_relaxed(binten, gpio_base + BINTEN);
+	writel_relaxed(binten, chips->regs[0] - offset_array[0] + BINTEN);
 
 	return 0;
 }
-- 
2.53.0



