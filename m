Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379747;
	b=Why3v07CAjL9ex4Sjmdv0SyQeS9WV8dfvHpANs4ufgF7uZtQa6Yk205UHQjnbPIru7lU
	 IH5zUOHVYTL0UAiQuuG1xr1Ig6qnn1xF5M8rqhYJVchcdCTR174/F3zsIPBcSV47FBy86
	 DVVFoa6jm8wQcKpnJBB+SIyuzy4o51rvz1o+oJJolRNTp8mQNud0BOqvSnZqYKcMJqgeV
	 2jSGfHL71K2rw7ZpCwi720Up7ElpA3jkUggirM9ojyI4D56RnBQSsfD9b+N2jJIEcR/3h
	 xLLEKLGCRZ9EjDLREhMeChnSlmxvuKecegWPxLnamayu+pd5Yapky+b81cthGYOtoYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379747;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Ar0oR2pObW5vmOXTf+tIwbAU+My+b7O2jh2BKRZXHw=;
	b=VLhc8x9UDAjNXRzfSwjd+vUH4Ceko+05NPUlvlcjNMXfQIwq1txiKfyBskjbcYonTpjP
	 J7gpWWbcuWra3qB32PyC/2FCJfxdYnEtMXOdyksr1DaOW9GHxGVTSX3+6fWAIsBI/iXFy
	 hclk6ND2Y46ohGjTA56nkBz76JZ4bGwBUH6RQ1a92Ydhc2RHRUboqAj/LLFL9MFaTNrw2
	 T3AQLyX6EwUdT4TpeyvWYPaHOCA368B+32lOJv6kKm+kqMkpo43Bm1C25UU8/Uh1VQYzc
	 DuHqiFbNi0k72JLTFPFsJNAj0NXLKvo87RtIwjn/Ms/4IikN7vHhKn6Ufkdabck035w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RqAUqCLv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 846F6606A333;
	Fri,  4 Dec 2026 10:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RqAUqCLv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0263F1F000CE;
	Fri,  4 Dec 2026 10:22:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379747;
	bh=1Ar0oR2pObW5vmOXTf+tIwbAU+My+b7O2jh2BKRZXHw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RqAUqCLvurXlBmJiavqB81qcRfBENaPc2d80P+GM6GWSaYbiCes1ypRwjAFSLZ1/N
	 efbNlItTq6wwofdsEpDDaL+16sdbPLnL6gqI5OH7vNk95HaFo2UzSzThd/1wJWqFIs
	 9G7HuK1bbzRq1ccAt3YX6qCfpsWJRspacwjXtUIo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Laurence Oberman <loberman@redhat.com>,
	Matthew Whitehead <tedheadster@gmail.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0045/1167] scsi: aha1542: Remove unneeded scsi_dma_unmap() call
Date: Fri,  4 Dec 2026 18:51:12 +0900
Message-ID: <20261204100703.233567602@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Matthew Whitehead <tedheadster@gmail.com>

[ Upstream commit 9ec6671b137de06f0345962fb8091466b7d56a96 ]

aha1542 never DMA maps the command's scatterlist. Data is bounced
through a per-command buffer allocated with dma_alloc_coherent() in
aha1542_init_cmd_priv(), the adapter is programmed with
acmd->data_buffer_handle, and the payload is copied to and from the
request segments in aha1542_queuecommand() and aha1542_free_cmd().

The scsi_dma_unmap() call left in aha1542_free_cmd() therefore unmaps
a scatterlist that was never mapped. With CONFIG_DMA_API_DEBUG enabled
this results in:

  device driver tries to free DMA memory it has not allocated
    [device address=0x0000000000000000] [size=0 bytes]

Remove the call.

Verified by testing on real hardware.

Fixes: 2f2fef022c3e ("aha1542: use a local bounce buffer")
Suggested-by: Laurence Oberman <loberman@redhat.com>
Assisted-by: LLM
Signed-off-by: Matthew Whitehead <tedheadster@gmail.com>
Reviewed-by: Laurence Oberman <loberman@redhat.com>
Link: https://patch.msgid.link/20260929144528.7061-1-tedheadster@gmail.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/scsi/aha1542.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/scsi/aha1542.c b/drivers/scsi/aha1542.c
index 9503996c63256..8661056a920ee 100644
--- a/drivers/scsi/aha1542.c
+++ b/drivers/scsi/aha1542.c
@@ -271,8 +271,6 @@ static void aha1542_free_cmd(struct scsi_cmnd *cmd)
 			buf += bv.bv_len;
 		}
 	}
-
-	scsi_dma_unmap(cmd);
 }
 
 static irqreturn_t aha1542_interrupt(int irq, void *dev_id)
-- 
2.53.0



