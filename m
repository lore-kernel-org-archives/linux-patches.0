Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433477;
	b=ScG/jZzCSixDuOYhg2Aw4IVXSPx1dU1TJA5PTT/j6wBk7rPToBoW5BLrUGVZr7ICJEcI
	 OM1fiTaf3HeZQmTFmyni+iaiGbK0YaWd+fY/BVvb4ejBEadbg+JzL1WyTFlQ+qYVn1uZd
	 EY3kTPuziHiwn9kXxbeygi5YNj8ScfLjM5yOu8FT1mxyO1gkU+1fA0wlTqaHgiOM1lTCg
	 /ktVBMQhkOMBiRPBXb9QcD8fG4uOqI6ER3ZJOqv5Tw24CfjldDhWBfxI4D7BIPMB4FCza
	 I3aas3WRHJejI/emyGbPImp5lWy0zG9ukVmKUV31ZG0g0eA1Vk5+Wfo/h8W0UYqXqWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433477;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=79KD32mdKyVEWEXRME4zZT3sLr8KdtptxzI9Jd5sGcU=;
	b=dAGseQf/edi0sC8FvoX6SKNpIwr7ufbQEK/lwkYoHIe5MF2PDextv+VSzBeiZV/1yhoq
	 iQV2wc2COOQeCM42NqO2onWJMhSdfOcW28buwNjBYqLRXjJLgv90Htskfh753e/lSk9a7
	 f7lkG1kaTNaDH/IwIzF+TXextVPQ70zMYj50stWLI0d5J9hli4xbXgi0c/SfALasJu+U/
	 h7KGg4HVxyjdRQLV2dyXzaMRpHzGjhY50hOUpve395kwkQn3bmYY44Flaccc+UUHgd0Xz
	 x/4V51aDn0QdTU+9+G+C0/iKlcztBg1AsgP5AP4wxVN8WQRj+nT3L2V9MfWgCWeye3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0OAQq+eX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8E0606A320;
	Wed, 16 Dec 2026 15:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0OAQq+eX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A0261F01562;
	Wed, 16 Dec 2026 15:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433476;
	bh=79KD32mdKyVEWEXRME4zZT3sLr8KdtptxzI9Jd5sGcU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0OAQq+eX5cQROogMORy0973ZF+tNK/v8/N3U0c+FgwwTFdb/31u5uTn7HELUD++/y
	 K2cdGUQMyq3D/sgA91rEuXG+lach0T+IaAdwBP55ulNGEbrMepD63C9Z2t5EHPn2ab
	 2LFBGoSPqWmbsVppSQBM+oqbQDWf1H4a3OHUWFvc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Damien Le Moal <dlemoal@kernel.org>,
	Dongdong Hao <doubled@leap-io-kernel.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0218/1124] scsi: leapraid: Fix init_cmd_priv error handling
Date: Wed, 16 Dec 2026 15:39:19 +0100
Message-ID: <20261216145347.975029622@linuxfoundation.org>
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

From: Dongdong Hao <doubled@leap-io-kernel.com>

[ Upstream commit 04feb5fd2c23894ebc2cdaf4a4cc38b8667b17ac ]

leapraid_init_cmd_priv() ignores the return value of
leapraid_internal_init_cmd_priv() and always returns success. If
dma_pool_alloc() fails, io_tracker->chain remains NULL, but the SCSI
midlayer considers the command successfully initialized.

A subsequent I/O requiring more than LEAPRAID_SGL_INLINE_THRESHOLD
DMA-mapped scatter-gather entries dereferences the NULL chain buffer while
building the chained SGL, causing a kernel crash.

Return the result of leapraid_internal_init_cmd_priv() so that allocation
failures propagate to the SCSI midlayer and abort initialization of the
affected request.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Dongdong Hao <doubled@leap-io-kernel.com>
Link: https://patch.msgid.link/20261104092808.206067-1-doubled@leap-io-kernel.com
Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/scsi/leapraid/leapraid_os.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/drivers/scsi/leapraid/leapraid_os.c b/drivers/scsi/leapraid/leapraid_os.c
index 507f11862276f..cbfaf1725bae0 100644
--- a/drivers/scsi/leapraid/leapraid_os.c
+++ b/drivers/scsi/leapraid/leapraid_os.c
@@ -936,22 +936,16 @@ static int leapraid_init_cmd_priv(struct Scsi_Host *shost,
 				  struct scsi_cmnd *scmd)
 {
 	struct leapraid_adapter *adapter = shost_priv(shost);
-	struct leapraid_io_req_tracker *io_tracker;
 
-	io_tracker = scsi_cmd_priv(scmd);
-	leapraid_internal_init_cmd_priv(adapter, io_tracker);
-
-	return 0;
+	return leapraid_internal_init_cmd_priv(adapter, scsi_cmd_priv(scmd));
 }
 
 static int leapraid_exit_cmd_priv(struct Scsi_Host *shost,
 				  struct scsi_cmnd *scmd)
 {
 	struct leapraid_adapter *adapter = shost_priv(shost);
-	struct leapraid_io_req_tracker *io_tracker;
 
-	io_tracker = scsi_cmd_priv(scmd);
-	leapraid_internal_exit_cmd_priv(adapter, io_tracker);
+	leapraid_internal_exit_cmd_priv(adapter, scsi_cmd_priv(scmd));
 
 	return 0;
 }
-- 
2.53.0



