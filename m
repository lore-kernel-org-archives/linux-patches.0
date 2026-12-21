Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870055;
	b=I48OsZK1L9Mah8Zbo+PPoQAGnpTE4jW5iknSoyte2LNswLts728OoVEUZ+SNWL63pBzV
	 57nxMV2pWPhcOv7ieR6I42SEr3meTovdMd2uKqd/ptrGww3hW7yITuq10lc2bQZXz1D6y
	 f16oqnJ83/12V3fMZ18hedrfeD0jXbugv/9r4awDb179okASBP7XdocT4xXQwr13elajK
	 Ut3CALcjHg9CmWrd/thRKEYzIoitw7NwnGd11VjU7DxbWwGEkxLsPW7vMloRcFhNJnlum
	 qS+KqxuNeWkiJPgsu+NkSDxdCstrD9/BXtXOMZrsXewPmFc1q/z+54ctRoYXsadqP5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870055;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cip05+enuDK2VGuRc0LQVbYfXlw7eVigaQ+tt8QZxvU=;
	b=dt23hlEn3NtMS+dmrk5GtbhPY5GZSt4t+GmYjVW3c7TOLgYZ9BaMZBT1PTXsyzDDnql9
	 zMnUMsXHBXtcSU7Ga07gazlEtSJwX2x2BRtqqY/Lmy2VIg+nsnVJEKXmqGjQkd+3YKeLQ
	 kSE9nbEu7dUGUEAvVpWiY8DeFOzrwcCc3LQ95gqrmZS+d8GNEA5oeUDpsopVAgSSk9rf9
	 qFEmRzJVXjTPmDX2ctfMG7mdHsRCfGe2MhSylbBU6QRx0z8pCuxmJfVH+6X0soT5/uL4n
	 LF+h25C6Y+37ny329aMhi3HBebXnkAMoC6SJ9LITv2hGXziPO9fTYFHbb2wCyUDCmdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KOeYcMZt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A56606A31A;
	Mon, 21 Dec 2026 16:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KOeYcMZt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55BC51F000D9;
	Mon, 21 Dec 2026 16:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870054;
	bh=cip05+enuDK2VGuRc0LQVbYfXlw7eVigaQ+tt8QZxvU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KOeYcMZtYatExJwUJ6OMkpau3iM6vyZo/I8vg+wuA+tE6Uc99fU7lvfUnxzAt9e3U
	 uqG5xW6+JTFjAlcn7CQ6dB4z/NC1KTB6BMjBzkF9aFmlQ3kgRwk1QjQ3sC4WbvI28b
	 HN/FQvp8o9fGNz0XFqifAQH7OXDMxLoprqOiTdBg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Chan <michael.chan@broadcom.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 284/336] bnxt_en: Do not reset BQL of TX queue 0 when stopping an XDP ring
Date: Mon, 21 Dec 2026 16:53:45 +0100
Message-ID: <20261221155109.980576410@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Björn Töpel <bjorn@kernel.org>

[ Upstream commit 1b038973466e43c1ef44a9bd9ffc7543c4d5c86c ]

With TPH, bnxt_tx_queue_stop() frees the TX rings of the stopped
queue's NAPI. It passes txr->txq_index to
bnxt_free_one_tx_ring_skbs(), which wants a ring index to tell XDP
rings from stack rings, and resets BQL of the TX queue with that
number.

An XDP ring has no TX queue, and its txq_index is 0. With XDP
attached, the NAPI of an RX queue holds only its XDP ring, so each
restart of an RX queue resets BQL of TX queue 0 while that queue keeps
sending. When a packet queued before the reset completes,
dql_completed() finds more completed than queued:

  kernel BUG at lib/dynamic_queue_limits.c:99!
  RIP: 0010:dql_completed+0x23a/0x240
   bnxt_tx_int+0x291/0x390
   __bnxt_poll_work_done+0x28/0x100
   bnxt_poll_p5+0x283/0x460

bnxt_tph_update() restarts an RX queue when its IRQ moves to a CPU
with another steering tag.

Pass the ring index, and reset BQL only for stack rings, by their
txq_index. bnxt_free_tx_skbs() already passes the ring index.

On a BCM57504 with XDP attached and TX queue 0 busy, the first RX
queue restart through that path, from a test-only debugfs hook, hit
the BUG. With this patch, 200 restarts ran clean.

Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")
Reviewed-by: Michael Chan <michael.chan@broadcom.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
Link: https://patch.msgid.link/20261214133447.3099126-2-bjorn@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 309bb18b1ba43..38f8bf3fbae44 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -3498,7 +3498,10 @@ static void bnxt_free_one_tx_ring_skbs(struct bnxt *bp,
 		}
 		dev_kfree_skb(skb);
 	}
-	netdev_tx_reset_queue(netdev_get_tx_queue(bp->dev, idx));
+	/* XDP rings have no TX queue */
+	if (idx >= bp->tx_nr_rings_xdp)
+		netdev_tx_reset_queue(netdev_get_tx_queue(bp->dev,
+							  txr->txq_index));
 }
 
 static void bnxt_free_tx_skbs(struct bnxt *bp)
@@ -11738,7 +11741,7 @@ static void bnxt_tx_queue_stop(struct bnxt *bp, int idx)
 
 		bnxt_hwrm_tx_ring_free(bp, txr, true);
 		bnxt_hwrm_cp_ring_free(bp, txr->tx_cpr);
-		bnxt_free_one_tx_ring_skbs(bp, txr, txr->txq_index);
+		bnxt_free_one_tx_ring_skbs(bp, txr, txr - bp->tx_ring);
 		bnxt_clear_one_cp_ring(bp, txr->tx_cpr);
 	}
 }
-- 
2.53.0



