Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442254;
	b=l4MjT7mXL+NmmPNGuGhyGt5V8cV84EM2RPtTVvlD5pX/tJkN2S2GxUjEYmU7oLoMrQRA
	 h4CsaM1kKi8xLdCxEKfW4QN7oKlHaUq6r3xJX6vjDc6CVsZcuU8TcnoJDrUY+cSH5JZfD
	 d13REy+jdufGrvr0YsfkV1SY3iR4DcKg62NtC0ltbCrYzW2czTD+83L/lDupTZyacC/Kt
	 UUks+o7c/G9MMGKeij+yu+V316dc8rkX3fBO1OMsPkiH62hX2x0ycStXwl+ZKat+c/T5u
	 CdI/IddWyfaQmJEUc74FWWtIYbCwJ2khJkXi9gcuZtMajgo8StJU4bs7DJBS9wDNKKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442254;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ah0ptlT9EcJraSEl6bro3VUVauRFL9/RpvID6UGKzg4=;
	b=Z3V6ZKAvcX2J1li1MtANu+RGKqTTQSAbEcbkeVaDaQoun8ia2jsNecPRh996lf7FNWFU
	 2MciqE3O+PCaFHVnt2IasKd1+iCLctxG8gmjbXk5lCSOlR5NvJW347jbB2RXSnwha3JJu
	 ArlrO2LyPoFwM9epKmMcuqctZfRS3y5Vplk/3ag2flsXWV2DsPZykjZrH4ndP/0mW1hMo
	 G5e2t0nqsfLSODK5FL1ICWstEsO+PSi6ELwpOhs/qTVZrM7bqPYN5zLjbh5WRBzNsM2Hs
	 oaXg0Hp+LHvNlmkvaHYtOku4fahM5Bx4saqwgxmCyJaTcubKdOBCDj4M19NDcG1Jk6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wjr+F0xf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BE0606A320;
	Wed, 16 Dec 2026 17:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wjr+F0xf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC8051F00936;
	Wed, 16 Dec 2026 17:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442254;
	bh=ah0ptlT9EcJraSEl6bro3VUVauRFL9/RpvID6UGKzg4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wjr+F0xf+Qyo9b6MdyfCzj9SspPbxfIH/yy3oqsNdl6eC5iGpKDqfIzZ3sr/xZnVl
	 dnjDk1HRoAsbVJeg1hAS1P3W9CRhcVF7u0XQPqUz3LY4fz1TPTmBmx/na1uuwOgyPM
	 kddKVpYsh7jiov9NDtV9XGR+HsPm29WHjiAqxAqE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 677/747] mmc: sunxi: Report manual stop errors correctly
Date: Wed, 16 Dec 2026 15:52:27 +0100
Message-ID: <20261216145323.611728274@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jernej Skrabec <jernej.skrabec@gmail.com>

commit 14dbf08fd8492086f375573dd1340992884ae03c upstream.

When a data transfer fails, sunxi_mmc_finalize_request() sets the stop
command error to -ETIMEDOUT and the threaded interrupt handler sends a
manual stop command. This has two problems:

- If the manual stop command succeeds, its response is stored, but the
  provisional -ETIMEDOUT error is left in place. The request thus
  completes with a stop command error that didn't happen, and as the
  block layer only checks the card status in the stop response when
  the stop command didn't fail, errors reported there are ignored.
- If the manual stop command fails, -ETIMEDOUT is stored in the
  response instead of in the error field. The block layer then decodes
  it as an R1 card status with random error bits set.

Store the error of a failed stop command in the error field, and clear
the provisional error when the manual stop command succeeds.

Fixes: 3cbcb16095f9 ("mmc: sunxi: Add driver for SD/MMC hosts found on Allwinner sunxi SoCs")
Cc: stable@vger.kernel.org
Signed-off-by: Jernej Skrabec <jernej.skrabec@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/host/sunxi-mmc.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/mmc/host/sunxi-mmc.c
+++ b/drivers/mmc/host/sunxi-mmc.c
@@ -471,10 +471,12 @@ static void sunxi_mmc_send_manual_stop(s
 	if (!(ri & SDXC_COMMAND_DONE) || (ri & SDXC_INTERRUPT_ERROR_BIT)) {
 		dev_err(mmc_dev(host->mmc), "send stop command failed\n");
 		if (req->stop)
-			req->stop->resp[0] = -ETIMEDOUT;
+			req->stop->error = -ETIMEDOUT;
 	} else {
-		if (req->stop)
+		if (req->stop) {
 			req->stop->resp[0] = mmc_readl(host, REG_RESP0);
+			req->stop->error = 0;
+		}
 	}
 
 	mmc_writel(host, REG_RINTR, 0xffff);


