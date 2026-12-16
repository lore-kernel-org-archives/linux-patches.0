Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439515;
	b=cvy6qsMuVLEQw2E6ief8f+JgFrkY6Mr7pO+I8bigzkrHtXxftOSNYgxqepuD5REKj7Mf
	 fzQh1oDWR995qQovcYaVbToqAE+jwqH7SwjFrXqjgN53SHo7HZnOSIJj966ZmNKvZtdF5
	 ZXlLfU+N+zTShCCTmqahuWnZps54fqm8O0yvrTx+qQwGig0A9JK9GtN/h8lWqzDr1cWba
	 i3XemoOTGdH2MinSJFbE6AaOJ0DFj+VpWu/28AhHc+uL6fciNvfyVR46wqK2+tgdl4ibU
	 Bg5Oi+iEMVsicqBpOWvTQSGPJ8Jfsx7Q/u8TP8c5x+Xgw+Gocc+b3NIspOODNQmV3Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439515;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CuBwoAtrWFGrJ0rW7kM3Z+Kk2hMIFlGpqBUqAn+9tWg=;
	b=wiVJWTby1rOU6smS/Dtx/N/5Z+zGGRESo/X6jKQkKTmNyuUqMVn3vGD5r5KnywH5STmU
	 SxQfkPj1k9zppsK7CMjnEIv/TjcMFnX3EWvIqrB3aFqUkTQ/CEyT6ImoDUezhlf0G+ku1
	 MTcw7akJmRyEDd4+FlE9V/HzH965lBZJQh/s3Hlw5GIJCbtJYCi3PjQ4FCA48ySSLUxKI
	 g7xc/kDAUzDOmnJUll1ijtHz1UynR9KYMFwO72doVzd1k1DTcldiZsyNTkbeehvtNBCMx
	 wtI2JN7uqRviALjJnaowVrTTRLu7aLRwes/tdCDyJA9wlW8BDTduRt+c/4HFYa5nPvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="cFLoK/t0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A51A606A326;
	Wed, 16 Dec 2026 16:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cFLoK/t0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EE431F01562;
	Wed, 16 Dec 2026 16:45:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439515;
	bh=CuBwoAtrWFGrJ0rW7kM3Z+Kk2hMIFlGpqBUqAn+9tWg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cFLoK/t0Dund4nX9jodVqFOrno1MwoQoSFz2qYFaWXSuTMO3WQpBgHsQ4p7nRQZzD
	 2XddY7USYm/PT/ZsLTf6c/r+pGxK1h0YF098FYXjq7ramQ3mmcrktJcw683HWOBckz
	 eqrPYMMQKFvEqWwLHhnE+saAG4dNVBMUW+1xy41k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Markus Haberlander <markus.haberlander@rosenberger.com>,
	"Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 6.18 725/986] i2c: cgbc: Fetch the status of a write transfer
Date: Wed, 16 Dec 2026 15:49:44 +0100
Message-ID: <20261216145346.288457872@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Markus Haberlander <markus.haberlander@rosenberger.com>

commit f67ca96ad26f2302c45a0b47c03418d1e778ec30 upstream.

A write transfer sends the I2C command to the board controller and
returns without reading the controller's I2C status, while a read polls
the status until the controller is no longer busy. The status of a write
is therefore never fetched:

- the write reports success before the bus transfer has finished, and
  an error such as a NAK is only reported by the next transfer;
- the controller keeps the status of the last write pending. On a
  conga-PA7 (BIOS PA70R026, board controller CGBCP032), a board reset
  with a write status pending does not power the board up again: after
  a reboot that follows a write on the general purpose bus, the board
  stays off until it is power cycled.

Read the status after a write as well, as the read path does: poll until
the controller is no longer busy, return the error it reports, and treat
any state other than idle as an error.

Tested on a conga-PA7 with v6.18.64 and "i2c: cgbc: Propagate hardware
errors when polling read status": without this patch, a write to an
absent address returns success, the next read fails, and a reboot after
a write does not come back. With it, the write itself fails, the next
transfer succeeds, and 14 reboots, each right after an acknowledged or a
NAKed write, all came back.

The patch and this changelog were drafted with the help of Claude
Opus 5.5 and reviewed and tested by me.

Fixes: 6894f640b8f3 ("i2c: Congatec Board Controller i2c bus driver")
Cc: <stable@vger.kernel.org> # v6.13+
Signed-off-by: Markus Haberlander <markus.haberlander@rosenberger.com>
Reviewed-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
Tested-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
[Thomas: Use USEC_PER_SEC]
Reviewed-by: Andi Shyti <andi.shyti@kernel.org>
Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261207-cgbc-i2c-storage-devices-support-v9-11-4fa27a0815d3@bootlin.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-cgbc.c |   16 ++++++++++++++++
 1 file changed, 16 insertions(+)

--- a/drivers/i2c/busses/i2c-cgbc.c
+++ b/drivers/i2c/busses/i2c-cgbc.c
@@ -254,6 +254,22 @@ static int cgbc_i2c_xfer_msg(struct i2c_
 		ret = cgbc_command(cgbc, &cmd, cmd_len, NULL, 0, NULL);
 		if (ret)
 			goto err;
+
+		ret = read_poll_timeout(cgbc_i2c_get_status, status,
+					status != CGBC_I2C_STAT_BUSY, 0,
+					USEC_PER_SEC, false, adap);
+		if (ret)
+			goto err;
+
+		if (status < 0) {
+			ret = status;
+			goto err;
+		}
+
+		if (status != CGBC_I2C_STAT_IDL) {
+			ret = -EIO;
+			goto err;
+		}
 	} else if (i2c->state == CGBC_I2C_STATE_READ) {
 		xfer.write = 0;
 		xfer.read = len;


