Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439676;
	b=zinkW4QoUkddqSRLwVisNzNn3PFfFdm3O0JLjcW7CzxE5EH9jPtEvEPUKcHGwQXACTBZ
	 M3yI//19lQi89OUa8sSI5/qzurJBxFuDY2PMQpL8Bb+Vn/Blq9SLS22BBzNLsR9qgJeG/
	 FK9ViKQZ1PMLvyg1jcpyWT15r/0cuXgLSJouFh6ESj1oJusHFXB+M54dAZD3jGxj7zfIp
	 oJ2/ZG8rvEI9XDR7mOLfjinHvHhhS72qvNmN6UAFY0vJLiQo/lX3y2o6Jwf395sZSYzsZ
	 AhWVS4LWYO76eYXWUePlbQjLsLhu4gZO4Ef7uYTAGLbYWhPKzyqPUM9TPncW+aJ7zuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439676;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TRqfPxd2I8F4C9vCDrVmH+uvH6/3gHJoludDKoZYdP4=;
	b=gD4tlN7DGVhIFdRWjZLQeme3hhtUne4EJFv+HhVu6l2GTGmFta8j/PHJkIQnOMVVRsLf
	 Cp9GUjf96Kq6+lgaAJFW8+LNi3ZxuqITMU5SfCMhz3LZBpNZdSN0aeW2RftiqnfLyG6xv
	 rsxJm6F7odCwF5FMGAmVaGGK49sAYNp0cNAoESlox3BesZfKdCe4Wb9IySqfe5vrGmq2I
	 m16vsBO0K3NYVd41GJWECpjdXGEPldpTWw49k0QI8U2ofU670Fvwnms7gleE03PxianS7
	 4mHKTDaHWz3Z1qx3qCwB5brMQ4n/SCoP6aSb4A0/Q/2X9fmETS0ozALcXnSi1WW8+hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kXMhDF8z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8DC4606A31D;
	Wed, 16 Dec 2026 16:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kXMhDF8z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18C551F00936;
	Wed, 16 Dec 2026 16:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439676;
	bh=TRqfPxd2I8F4C9vCDrVmH+uvH6/3gHJoludDKoZYdP4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kXMhDF8za9+EEFBKOGMJ6x8ZzQDJgl/jzt3+KtuuUDL34zMwT4VCWb7sr5F7TP0W6
	 YEfoUafjTQEMEmS07kB8tMiQjxPVlZuzhw+k2Ur4w8ztmx/C4bHvn+r2jWrWM1Ng/k
	 R4qxdAMFDwXncVjGPq8lDZitVVwgC/s+1VyOurk8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 782/986] mmc: sunxi: Report manual stop errors correctly
Date: Wed, 16 Dec 2026 15:50:41 +0100
Message-ID: <20261216145347.662952263@linuxfoundation.org>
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


