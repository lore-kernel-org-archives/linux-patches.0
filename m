Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913499;
	b=Vl0Dn2LbLDGKzNnrziM3ffLKsEp5X3lDah265IwFG3k5KFzckk3S3n4Tz6AYJCX5GzUT
	 LboiAwuNnBx8RBo8apQnPPmXSyaDlG8CElYGSoaTcSI5q/lDzmBnGCWHyn/V8dckH2lHk
	 +ZgWyo71R0xSHA/YuJbHDXPQiCGfWClpt05kQjXI5n6Vh9T6H+2AxpMZDHONvFZF6yJaG
	 0AwkifjhHb5q89thJsPmB74pTPrWA9tdM/e+b9FwFwNM0G23Nz6aiBJpjRkSevDQD9Vgy
	 U6TxGPc0PTB6LlV4VEC13zhDgpo4rRRTX5r0rzxnQ7drU12FCF4gS+otAtbUmb9awEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0uYyI+Ck02zTWusEF+qaZfRSxfAsmdThMQqafeGW4ik=;
	b=Rnp8ep+5cfoOLwvT4uJlSeSU173RCV1itpI98tSbfaovuCCdd/QMXLGINAt1DtVGwiTi
	 Dh/qKg6klUxMc9k2CqYW/dDB8ecdG68dLl8GrpkYsuMyM8KH34aKpTkGMcsqbt31l64Q4
	 P9p76YutNI41PLAchtGTG9WYQ8MEwbyjilXCEVaHGI/55cxHj6hFMUd+kpBp8PR05Xtp5
	 Lsj31zSArELA6RjBtLmXM2jBc8h9I+H4E0eVpiJ6H4GCjS2N/mMUmFV191z+HQMcLJVGM
	 vONZ8Hl85yPEnDX3X6ZamvteW+VInodSJYK+XYVHnigyHFQ7g7Q91fvijMz9eeTK8/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vspMCRBd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA007606A31A;
	Thu, 10 Dec 2026 14:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vspMCRBd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 274111F00A06;
	Thu, 10 Dec 2026 14:38:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913499;
	bh=0uYyI+Ck02zTWusEF+qaZfRSxfAsmdThMQqafeGW4ik=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vspMCRBdgKbLQ8qGx7yoB03vGB2QPacEcvC5pM14792P9v3b3nAcVer3s9SIaou5f
	 uzgBaqn5q4z6GRy9vhziCs1HJMOQPQD73zn3aKS0xrqFBAB+Tvw02dYLCm0e6BK++U
	 +a/2Fc5r6Hb9W/5dWDG3Z2HVUqSE8d/qeF42ZwCE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luke Wang <ziniu.wang_1@nxp.com>,
	Bough Chen <haibo.chen@nxp.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Ulf Hansson <ulf.hansson@linaro.org>
Subject: [PATCH 6.18 480/588] mmc: sdhci-esdhc-imx: wait for data transfer completion before reset
Date: Thu, 10 Dec 2026 14:39:12 +0100
Message-ID: <20261210134044.129933628@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Luke Wang <ziniu.wang_1@nxp.com>

commit 8ceb70c9f970bfbdceb1e51578850a60b9de2236 upstream.

On IMX7ULP platforms, certain SD cards (e.g. Kingston Canvas Go! Plus)
cause system hangs and reboots during manual tuning. These cards exhibit
large gaps (~16us) between tuning command response and data transmission.
When cmd CRC errors occur during tuning, the code assumes data errors even
tuning data hasn't been fully received and then reset host data circuit.

Per IMX7ULP reference manual, reset operations (RESET_DATA/ALL) need to
make sure no active data transfers. Previously, resetting while data was
in-flight would clear data circuit, including ADMA/SDMA address, causing
data to be transmitted to incorrect memory address. This patch adds
polling for data transfer completion before executing resets.

Signed-off-by: Luke Wang <ziniu.wang_1@nxp.com>
Reviewed-by: Bough Chen <haibo.chen@nxp.com>
Acked-by: Adrian Hunter <adrian.hunter@intel.com>
Signed-off-by: Ulf Hansson <ulf.hansson@linaro.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/host/sdhci-esdhc-imx.c |   18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

--- a/drivers/mmc/host/sdhci-esdhc-imx.c
+++ b/drivers/mmc/host/sdhci-esdhc-imx.c
@@ -216,6 +216,8 @@
 #define ESDHC_FLAG_DUMMY_PAD		BIT(19)
 
 #define ESDHC_AUTO_TUNING_WINDOW	3
+/* 100ms timeout for data inhibit */
+#define ESDHC_DATA_INHIBIT_WAIT_US	100000
 
 enum wp_types {
 	ESDHC_WP_NONE,		/* no WP, neither controller nor gpio */
@@ -1477,6 +1479,22 @@ static void esdhc_set_uhs_signaling(stru
 
 static void esdhc_reset(struct sdhci_host *host, u8 mask)
 {
+	u32 present_state;
+	int ret;
+
+	/*
+	 * For data or full reset, ensure any active data transfer completes
+	 * before resetting to avoid system hang.
+	 */
+	if (mask & (SDHCI_RESET_DATA | SDHCI_RESET_ALL)) {
+		ret = readl_poll_timeout_atomic(host->ioaddr + ESDHC_PRSSTAT, present_state,
+						!(present_state & SDHCI_DATA_INHIBIT), 2,
+						ESDHC_DATA_INHIBIT_WAIT_US);
+		if (ret == -ETIMEDOUT)
+			dev_warn(mmc_dev(host->mmc),
+				 "timeout waiting for data transfer completion\n");
+	}
+
 	sdhci_and_cqhci_reset(host, mask);
 
 	sdhci_writel(host, host->ier, SDHCI_INT_ENABLE);


