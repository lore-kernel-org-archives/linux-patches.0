Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385508;
	b=fjUAKAe2qrKIewrRfRUKeyIeikQ3fc/4Wh09IOqkU3XfrtdeHCrHY4mm00oF8+lYF7sw
	 BzQbNZusicxVZWaewiInocXou8uzMalR4bsguE4imWESiTb9Nx+ef+Ii4I3AwYvtRuJy3
	 jNberH4j5n2yvBdCT8oE2uQVZnzkXr0kI4KGLXyHGqulhvGY1sGxetWdHZIoAAEtHiKuL
	 As1jzZJraeDWGYnrdCRQnDfPVjQDpJx2bYhKSMu/ycv4YN8AD6mYSuNHuQFGFsx6Hw2AC
	 TtHcrQ+uqGxNGFfPf2zvMMRq+Jqtek806QCBbpokEgF7bgZwDlTxNTk5VUTAiHKMJew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6lpQE0FQi+aDTD4I+7b9JucG46PR5XdwtBEbEVOXLEw=;
	b=QvBZoLdLOeojnY7fySk3Kix/GrqeP1Fg8gE6op5mXxZ08IZRLlRvJdlm4xJvTm9udt0t
	 +8IfU25ozzhoGBsemRP9DUfkOkKS6ylFk+TiFMIj2jU+Yh6llPNU6GCpMMa3eTMr5ZKOr
	 0FUbq2gDpgtdFXndwrT6HPyBsjASbaNVRk/el80aDTrds2WGBL/p50I328JTUb3OeMgxI
	 25uMzV5Jz2Y4a78k22hPfMNEXHTBBjkL7EaqaO2cTSNXXkFA+aElaYVyLe6oK45SjrxNB
	 9OsEqasEACWSXP8gBzfh6gh7Tk7H1ujOlN/MamTVBfQk1UuqQmeLBB2pVbgNuPwmASg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QxIR353g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F4A606A680;
	Fri,  4 Dec 2026 11:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QxIR353g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A4831F00A21;
	Fri,  4 Dec 2026 11:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385508;
	bh=6lpQE0FQi+aDTD4I+7b9JucG46PR5XdwtBEbEVOXLEw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QxIR353g+rxyU+YEYmXqPM4OujOTowPfvd7CbL5DanwYbz9orYhDh/ca+wI/ekNN5
	 Yh/ncZQRPOS82pWK2bWEqSeQqyuUaqacVpXsO738NDmTbaXba0DKZyCXAJUoS5QTb0
	 0hZ7mhLRl5GIcSc4TAFqx+tqIULznH13z/lSXWZA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.6 0580/1167] wifi: mac80211: recheck injected headers after removing FCS
Date: Fri,  4 Dec 2026 19:00:07 +0900
Message-ID: <20261204100717.160194720@linuxfoundation.org>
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

From: Zhao Li <enderaoelyther@gmail.com>

commit 339564c7ac50464695dfed847f89d118f4cc1dc5 upstream.

Injecting a short frame with IEEE80211_RADIOTAP_F_FCS on a monitor
interface can pass a truncated 802.11 header to transmit handlers.

ieee80211_monitor_start_xmit() validates the linear 802.11 header before
parsing radiotap. Radiotap parsing then removes the four-byte FCS without
rechecking the remaining header length. Software encryption can subtract
the larger header length and pass the resulting negative length as an
unsigned size.

Recheck the required linear header length after pulling the radiotap
header and before handing the frame to the transmit path. Require at
least addr1, which the transmit path reads even for extension frames
whose header is shorter.

LLM assistance was used to find the bug and review.

Fixes: bddc0c411a45 ("mac80211: Fix NULL ptr deref for injected rate info")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Link: https://patch.msgid.link/20261028142101.11994-1-enderaoelyther@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mac80211/tx.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -2518,6 +2518,12 @@ netdev_tx_t ieee80211_monitor_start_xmit
 	/* remove the injection radiotap header */
 	skb_pull(skb, len_rthdr);
 
+	/* FCS removal may have shortened the 802.11 header. */
+	hdrlen = max_t(int, hdrlen,
+		       offsetofend(struct ieee80211_hdr, addr1));
+	if (skb_headlen(skb) < hdrlen)
+		goto fail_rcu;
+
 	ieee80211_xmit(sdata, NULL, skb);
 	rcu_read_unlock();
 


