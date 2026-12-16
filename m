Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436057;
	b=YIUm5tgAjr1vX8XnrkN+5arnxlx5G+9KefpsQTDd00JkEboXyu2def3Nh3ujQAVh+Wee
	 FtBg/Gi8I4kDzTd5frcWJIc0IXru7RbLwoFiolUF1D4nVBBN/AfYbNJCJAkHl6KeXvu47
	 aPyG6/V1SmWj2jvfKgvFJ2ay5qsFc9gEfDyJCyuPaEB87elXrWBCXBLwJOxxAYab7QnWj
	 hm4qZarGHFSNerucuqgOLOEPSpMltBpALvN4INqm/g23BxJb7WAuAYya+Ul9xEJN/jEp2
	 kbf1kWHeFfQNb6sJmtQhDno2wTEN4XV6IsAy8r71Aon8QPctuJBLzPHA2sIZ53rca2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=58J6+zIuRoQHuiQuCGKaw+DqGHTMcCkr3ot/1Lrt82E=;
	b=oA3sevLfErvW8gdVFQ8LujGFUeijesv1gq9erAk80ichAd8x1hcnChpwgm9us4JnsKkQ
	 JyS3Fnv6Ii+zvM1tmtHp+aZtUhc/TiwqMZMP7D889hrqbqN/adF7kWQxIyKsRHw0gH2Xt
	 tPrMCODaThoOHtlGKWP4V8NTXkP1m1aqebCFrG7DJ0ENQAmfrIdJOdf+4sdUfp7oo9830
	 AVX8j1ZD/bvbk1p5YCK0+XjuZaXgHwMXw308bFL7fkNzgtm1aSrbmJ0YKqjrnidtAOezd
	 PmM6x8saK9aBqoc1Q8diFZjRH65C1ze/fXmSWAb0Mt09nuOSrAjf6+O536TBWu9jXPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N7uUCVMN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F65606A31D;
	Wed, 16 Dec 2026 15:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N7uUCVMN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52D6E1F01562;
	Wed, 16 Dec 2026 15:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436056;
	bh=58J6+zIuRoQHuiQuCGKaw+DqGHTMcCkr3ot/1Lrt82E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N7uUCVMNsk2dYzknot68M/d9hTs3SFbLeYssOb+4HFcjkWrkoPQwUlrSF29+J3wHb
	 SN8nXAxS1Sa2X3f24/YQwSg8ZClulmqnSmtAiiEpBKi9JScD9WWQMq6YXV+MMriDB/
	 pesqK2kFit05yMI4w+D+Mm0iHNS1hlnpSzxivNcc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Philipp Jonas <pjjonas@web.de>,
	Sean Rhodes <sean@starlabs.systems>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0920/1124] mmc: rtsx_usb_sdmmc: allow legacy SD init after CMD8 timeout
Date: Wed, 16 Dec 2026 15:51:01 +0100
Message-ID: <20261216145405.842168881@linuxfoundation.org>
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

From: Sean Rhodes <sean@starlabs.systems>

commit b71754065395f87e89e7254f15f8f090c6327e1d upstream.

According to the rts5139 staging driver, SD 1.x cards do not respond
to SD_SEND_IF_COND. On an RTS5129, a preinserted 2 GB SD card times
out on that command and the driver then rejects CMD55 and subsequent
initialization requests with -ENOMEDIUM. This prevents MMC core from
trying the legacy SD path.

Do not suppress card detection on a timeout from a no-data CMD8.
MMC SEND_EXT_CSD uses the same opcode with a data transfer, so retain
the existing timeout handling for that command. Keep refreshing the
physical card state and retain suppression on other discovery timeouts
to stop repeated probes of an empty tray.

Fixes: 7185b6d33b17 ("mmc: rtsx_usb_sdmmc: suppress false CD after init timeout")
Cc: stable@vger.kernel.org
Reported-by: Philipp Jonas <pjjonas@web.de>
Closes: https://lore.kernel.org/r/523eb7d1cc0811df4a5e4c534538f3dd@web.de
Tested-by: Philipp Jonas <pjjonas@web.de>
Signed-off-by: Sean Rhodes <sean@starlabs.systems>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/host/rtsx_usb_sdmmc.c |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

--- a/drivers/mmc/host/rtsx_usb_sdmmc.c
+++ b/drivers/mmc/host/rtsx_usb_sdmmc.c
@@ -879,10 +879,12 @@ static void sdmmc_request(struct mmc_hos
 finish_detect_card:
 	if (cmd->error) {
 		/*
-		 * detect card when fail to update card existence state and
-		 * speed up card removal when retry
+		 * SD 1.x cards can time out on SEND_IF_COND. Leave card
+		 * detection enabled for the legacy initialization sequence.
+		 * MMC SEND_EXT_CSD shares the opcode but carries data.
 		 */
-		if (!mmc->card && cmd->error == -ETIMEDOUT)
+		if (!mmc->card && cmd->error == -ETIMEDOUT &&
+		    (cmd->opcode != SD_SEND_IF_COND || data))
 			WRITE_ONCE(host->suppress_cd, true);
 		sdmmc_get_cd(mmc);
 		dev_dbg(sdmmc_dev(host), "cmd->error = %d\n", cmd->error);


