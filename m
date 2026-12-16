Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444077;
	b=K/df2E2EsnFofInmvQJ4GMJejtFb4IIFZ06+N6qCxnfkW4pQ40Ac8IiPaVWEYOHWjE3H
	 NTJlxsILX+edKw6oqLH5kYiNDq3+b5ZbxQY1HAdXaPlhX1Ss8iVwEJENbI2rpc6r/m9LZ
	 OsnI5Qn1LGZF1sxDWr/HS/Wau6tC//d+GDKFYJFiLlMEtJqC/L5u8/Zn/3XXp95SHIISZ
	 IKwoWHSdAtmen4nyHnOL403EL9jTzKcRapl1qjgfTvOGZYFVhBGZ/nxdSdFevp9GEg/SG
	 XM+EwOMhWLXjbRUW+UGTeMWY9pf07YMgwh05jzhALaJvfgRTW1rN6nkMlffyWJQ4pQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444077;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N4jBdk02lBMAo4wyqdr2kpWmJ9fxc4/PG4m7yRCqovE=;
	b=w6j5A0pAbSjdnWLhnUoSMAP8UraaPTZIGLwxico2MB+GIHqZzftFmkCkClVtKAH3zCMh
	 XHAnh6DmitCO527Eh734SO1qBq8BzESP7Dh+YZ1IGxwWgnPThP+YPZwJCZdgX9IJvYBJ2
	 XmbSktao4VY1dEw25m6tVkAcecVBewKTsLyLSUpFbkpSb9ejiZSyWlFmLjp2Y4n3gCIwH
	 FMIOkC4qOa3Ji7UuSPAAyacWC8ivIa+hr56o/2lcEJeAHJh3qokHNKRK2azEIgJdjDRN2
	 FrxG6S+o2t/OsecoQ6HQ6wl/Hfavw/EwOk9h8ap8ttrE73CmQs/kAkcyTMauANPEAtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=muGpHD7h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09B4606A33A;
	Wed, 16 Dec 2026 18:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=muGpHD7h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED0B01F00936;
	Wed, 16 Dec 2026 18:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444077;
	bh=N4jBdk02lBMAo4wyqdr2kpWmJ9fxc4/PG4m7yRCqovE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=muGpHD7h2zPni0hnOWB2wMqBTN1Q5KlxLPfHoEdW2ACJ5SJQhN+84xz5PeaD2mN0w
	 vsgrjyWZq54m/s5ky3JRg0QQmzueeqjZGhyAZFvx13Lm1IOLG2HZnHuXzXnBTGU4Kp
	 B24H35NlSQVPJk07A9BKs5NR/F3rL3z+KxgFND4Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 575/631] mmc: sunxi: Report manual stop errors correctly
Date: Wed, 16 Dec 2026 15:52:31 +0100
Message-ID: <20261216145309.494417073@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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


