Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916801;
	b=33YEthsfoMEFVGvjcpCjWrFE8yWl8zngBxIytrYC3/pePwct+4VjocBX2eOSPFtwGrLl
	 Y8MYkUD3mVTIudhvZD73n1c36i9t3lm9oFG8Spl3TLf8Mx1YLFMs8hYT33K1PKCfmysH1
	 nKVtGra9hTg3Q5vXGy+79dcBY419Ktyyno6hQb9Q+t5MxNFTwIot9B7G68YaTd0VmD2wE
	 VCN+Tk41gwK1J0wv2RQBxpH+Xyo5KSlRnf12d6G2aIe0iBFJVieHClCvK0LwHhkOfJzm0
	 /zr5haNPOBT5XFrMctmoS8uLPK0kcVQionSrBjCOPqTlF22jhOXphDIl07td+1PLXeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916801;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+OmgvzjMbs/l1b7G41GlQqfygE2pPtWrLjmKSygw6ss=;
	b=dQcg+YAZlyMJ52djG5u0mMRHgTu1ws/vQzm47LwPuEX9e26ZKTJoCSIpp+YlSkQt/PpU
	 YSCJKIlC3Ed2Qi2+vV6QkTvmHj0bUoGisMfKqevO/3kW7I6bWg1hho2h3vO+jzhRg+gcs
	 OBR3nY61Q1pffKScnkWUm4BESUZhq/Hqejot+pzuX5niXw6t6ZWqq9/j9bRRwH2DMxY/K
	 gt/0HC867HGSuPp9tS6QeQe9fHSNqczHyXlF9qJs4r4i/vsTX2vBGYPcwFfw5eXAYwuKx
	 f9MljHxCAz5Ja7zsnnhqgyAuz6+szw08hvKiVwb4/Cfhd4RAQHvctWfekuhUV13Z2ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XM5d42lh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9921D606A32E;
	Thu, 10 Dec 2026 15:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XM5d42lh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E74B81F0092B;
	Thu, 10 Dec 2026 15:33:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916801;
	bh=+OmgvzjMbs/l1b7G41GlQqfygE2pPtWrLjmKSygw6ss=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XM5d42lhn2qFKP5+5LGDq5Rg3IwEf3RF6D7vRz5B+mz/sT9U5Mnn3fBbd2B+swmL7
	 /XHvLCaRCiAJ7xXilVQxzZHj9B05pcgCMmSAaOh19eZcFvVLT35jKSL0VSBH11KY+n
	 KoeqQ8DR4KNbHpoob4GkCbpGWrbphn9JSD0nyk/A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 478/502] watchdog: npcm: Enable clock before checking running state in probe
Date: Thu, 10 Dec 2026 14:40:26 +0100
Message-ID: <20261210134035.791045301@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 737d492255e0cc77fed41d15bc2c2c7dd409becd upstream.

npcm_wdt_probe() obtains the watchdog clock via
devm_clk_get_optional_prepared() and immediately calls
npcm_is_running(), reading the watchdog register before clk_enable() has
been invoked.  On platforms with a gated peripheral clock, this causes
an unclocked MMIO access during probe.

Enable the clock before calling npcm_is_running(), start the watchdog
via __npcm_wdt_start() if it is already running (disabling the clock
otherwise), and disable the clock on subsequent probe error paths if it
was left enabled.

Fixes: af084fdccfaf ("watchdog: npcm: Enable clock if provided")
Closes: https://sashiko.dev/#/bug/linux-119dbba3-5231-4944-9d7e-e954378626c9
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261203173039.1142495-4-lee@kernel.org
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/npcm_wdt.c |   17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

--- a/drivers/watchdog/npcm_wdt.c
+++ b/drivers/watchdog/npcm_wdt.c
@@ -236,24 +236,35 @@ static int npcm_wdt_probe(struct platfor
 	/* Ensure timeout is able to be represented by the hardware */
 	npcm_wdt_set_timeout(&wdt->wdd, wdt->wdd.timeout);
 
+	ret = clk_enable(wdt->clk);
+	if (ret)
+		return ret;
+
 	if (npcm_is_running(&wdt->wdd)) {
 		/* Restart with the default or device-tree specified timeout */
-		npcm_wdt_start(&wdt->wdd);
+		__npcm_wdt_start(&wdt->wdd);
 		set_bit(WDOG_HW_RUNNING, &wdt->wdd.status);
+	} else {
+		clk_disable(wdt->clk);
 	}
 
 	ret = devm_request_irq(dev, irq, npcm_wdt_interrupt, 0, "watchdog",
 			       wdt);
 	if (ret)
-		return ret;
+		goto err_disable_clk;
 
 	ret = devm_watchdog_register_device(dev, &wdt->wdd);
 	if (ret)
-		return ret;
+		goto err_disable_clk;
 
 	dev_info(dev, "NPCM watchdog driver enabled\n");
 
 	return 0;
+
+err_disable_clk:
+	if (watchdog_hw_running(&wdt->wdd))
+		clk_disable(wdt->clk);
+	return ret;
 }
 
 #ifdef CONFIG_OF


