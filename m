Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388078;
	b=lVJwDzwXjkHFjW6L8vhZQl8++8Y7cfZ5fcPM9mH5DOxlpqbIGaRySvlPJA75cJ7rj9eo
	 F12uRQ16SPA6oz/Ryzd274horgEUHVEvM8Ck/Z1+icDoHhQWvzyGpjKRYlLYCQuY605xB
	 5CiWcn2ah8xjxSH3MAk8yw5c4yHEAb1MTQMszr4fgxxxnVemjp03GtGnpgp5VZ3CH+dEl
	 yOUfF2m5fzz1NHJmiYvhGzQwU5xMbdcanA2jvXpdOvXnPHIPtQFQeCYhMUaLZRk9DP/Oi
	 j5P6XDb6bibLqt4zFWb1Mnl5XeTX9lslB0y7cHr/9EiJ/TXAt5rVIZthLsSjS2KqjuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388078;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tN7AItilioWESXFCcb2D3WlI8FZ25BlMt97wfbQxt04=;
	b=0iDNrO2/VYuywVA4r6gx3jxeebecJnQqMtKNS7A1ZcIiqY+VFm849i7eJskyKHO3ri17
	 +wno4NA50kd1eP0fw/areBN4mSKwwFFnWhZfdQdNUeY4O2m2oKc3bA4PcUBchs9OkJqJ4
	 XsYYLR/eNSRFnjExneGk7ZOL3Zbs8Utfsk2UYJdAC6wC1BsNbiQQMRj3HIyoPcvqO6k1V
	 EnVeq19c1KgBkfXG1cgIsH7U/8BKb1mq2pgHsv3WWy8SQlAVbT9gk7GG4/6h9IcUv3gew
	 zWUSTl7kpOziIKG/158KubFRQnpBg1SrMbzYdZmsu/nQJ9vzGQdQmuqW3dTKuEzQ9Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rIVq1HOM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E431606A322;
	Fri,  4 Dec 2026 12:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rIVq1HOM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA4661F00931;
	Fri,  4 Dec 2026 12:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388077;
	bh=tN7AItilioWESXFCcb2D3WlI8FZ25BlMt97wfbQxt04=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rIVq1HOMATkPgqrtbJY1G+dxa1tfHTRyrPz7aRq84B8wJhIQnppPDG2JSjwaujQgc
	 BywWEceH+hsZBnZ6YCtEi937Y8kJiuOQfKqX0JflSTApki83zzN9nPRln1rAm4zDUb
	 KmmpF0+sdH4ZolliSfX0RoyGwgG0UigExkL6A7c0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Velkov <iav@iav.lv>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.1 0475/1059] mmc: meson-gx: honour the busy timeout for R1b commands
Date: Fri,  4 Dec 2026 19:00:06 +0900
Message-ID: <20261204100656.556660182@linuxfoundation.org>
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

From: Igor Velkov <iav@iav.lv>

commit 7e3cc541aa5855bc36e6cbffa82efc2795955a10 upstream.

For a command without data the driver programs a fixed 1024 ms into the
CMD_CFG timeout field, and for R1b the controller waits for the card to
release busy within that time. The core sends erase and cache flush as
R1b with busy timeouts of up to 60 s and 30 s, and the controller gives
up after one second:

  mmc_erase: erase error -110, status 0x0
  mmc1: cache flush error -110

Program the timeout from cmd->busy_timeout, kept between 1024 ms, the
fixed value until now, and 32768 ms, the most the field holds, and
rounded up to a power of two. The clamp comes first: MMC_IOC_CMD passes
cmd_timeout_ms from user space straight into busy_timeout, and
roundup_pow_of_two() of a value above 2^31 does not fit in unsigned
int. sdhci takes its command timeout from cmd->busy_timeout in the
same way.

Fixes: 51c5d8447bd7 ("MMC: meson: initial support for GX platforms")
Cc: stable@vger.kernel.org
Signed-off-by: Igor Velkov <iav@iav.lv>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/host/meson-gx-mmc.c |   16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

--- a/drivers/mmc/host/meson-gx-mmc.c
+++ b/drivers/mmc/host/meson-gx-mmc.c
@@ -216,6 +216,20 @@ static unsigned int meson_mmc_get_timeou
 	return min(timeout, 32768U); /* max. 2^15 ms */
 }
 
+/* For R1b the controller waits for busy to be released within this timeout. */
+static unsigned int meson_mmc_get_cmd_timeout_msecs(struct mmc_command *cmd)
+{
+	unsigned int timeout = cmd->busy_timeout;
+
+	if (!timeout)
+		return SD_EMMC_CMD_TIMEOUT;
+
+	timeout = clamp_t(unsigned int, timeout, SD_EMMC_CMD_TIMEOUT,
+			  SD_EMMC_CMD_TIMEOUT_MAX);
+
+	return roundup_pow_of_two(timeout);
+}
+
 static struct mmc_command *meson_mmc_get_next_command(struct mmc_command *cmd)
 {
 	if (cmd->opcode == MMC_SET_BLOCK_COUNT && !cmd->error)
@@ -856,7 +870,7 @@ static void meson_mmc_start_cmd(struct m
 		cmd_data = host->bounce_dma_addr & CMD_DATA_MASK;
 	} else {
 		cmd_cfg |= FIELD_PREP(CMD_CFG_TIMEOUT_MASK,
-				      ilog2(SD_EMMC_CMD_TIMEOUT));
+				      ilog2(meson_mmc_get_cmd_timeout_msecs(cmd)));
 	}
 
 	/* Last descriptor */


