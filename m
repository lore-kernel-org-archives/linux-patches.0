Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436071;
	b=VAbr8l/jXaFXClFDrFBu3gLRGCJEyAEEAPRVwg0iEFJNgsRdyiZhvIB20KbZB1Tdrl10
	 p/2ThamPy+w7mXvMlQ9/Yg7QLVAgzqJ+qVXW9L/8Ftdagf0iCNr9ejxe//rndUVf7z/wt
	 +mRPFoffiaFD+M071Ed4yPP3ft/feHEqSzdDC7w5xWd3LjI6qqyUl6vkSEklpExhSMd7q
	 yj8QWKBdloyRWChdG6Q37oEvBo4YdBGR3eC8jPNsYB0ecUGuR1SrViDDrCX+663hEI8n6
	 hflOENjaTeFFwY774cHKViV46BnYq+oHkbg67Lt7NpvYSzQIuAjt0863DyKGRkbh6hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436071;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xjWrwszKD+yPOl0w/tIEIpug2oJfggQqMtQx1gRCpS0=;
	b=G+dlYcltmqjv04VXS75yFcgCw+0rI56E1P/pmIH9nQhdUKuvtDmSdDUsvNDM5ZVccJNh
	 CW1PFD/VJrZUhsVlvCSnMsywNq4jDUJk+rfZC0FJ+Gw0wsmkwhHQORNYaaxsqBsBBp1X8
	 9bXs7exZj1mI3PTHwwNJw7upF9HUSm7ALY63fJpjYlWqICsDFVn9lC7ddGfsxfsMgLzlG
	 qUqtvKGC14gu+rYOU+lZM6FJSpVfxboaiTBa/UGsgpW1APsiIOuVKQ4W4pjqg47QDEpyP
	 1Pqo70o/uDEkSSh62TvmuXKDKuwt0tfLnLSznfifbv8ZJ7Fr4M/VZtbAA51tyZRRagw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WoPS1ugt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E890A606A68F;
	Wed, 16 Dec 2026 15:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WoPS1ugt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 483D61F01576;
	Wed, 16 Dec 2026 15:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436070;
	bh=xjWrwszKD+yPOl0w/tIEIpug2oJfggQqMtQx1gRCpS0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WoPS1ugtxnGEsADVjGNFztCiwOptnftR3CMy7e2XWfCeJqbt+mclWieQGERS41xEM
	 iRhMXdyaoSXyj96kwwXXFSgjus7ubpjwdyQv8QQWcotAtpUi50q/f+stAp8F/RmtYH
	 u8jk2RLeNAoL80WO+poYmszlgzt874/uasTnCJsE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0925/1124] mmc: sunxi: Report manual stop errors correctly
Date: Wed, 16 Dec 2026 15:51:06 +0100
Message-ID: <20261216145405.969616250@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -470,10 +470,12 @@ static void sunxi_mmc_send_manual_stop(s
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


