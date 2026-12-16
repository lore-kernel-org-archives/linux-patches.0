Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440393;
	b=s2OcFckOrspsQ6bOkHCqNnq7G8zlXQTTOUhBxt5YbP1v9nig7xkoeSN2udb/kViej4ZL
	 osqT2cJcjRMZv7Xb3ToMoBUeZJzyoWrnV06pK7ezSYryU+GWDslPVm7/iPHGgtHW1KSid
	 AK14Vzq8vMIvpVOHmceJC+bxNCpCkK8kWLmZU/UKAZlCgNUmQrXYnR9akk2Z3UEgZWBOK
	 yapKZK1KF73aRfnYFG6zVU6fuv6ZLLsvLb0mngUHSvqI24YYuZbLeS6UWfh2K3UP99hHq
	 iT8tlJeGbVna94DbaPZlyrP15X3qzU9rqlZzFNHBgm49GjPYwe896Gay0+XbnLv94PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440393;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fZZe4gOnGhw1aH13NvYDjlmN3qXsuRJo2AHI2aI7McQ=;
	b=JZ4QQJpc0B9GEZHMKfitvrks1iZ8W2iFFR5F6Vf4lkmUa70QbmNb521z2l+JHhh2X60O
	 pzRd7L+zXviwiCaBlnE3C9o7drsgTLu60JfsYSb0sC0YiCpicLcEcRiEhKygCUq3Dm//i
	 RgH/FPxZKZj2KayAOK7wrEz+u2F4Fcd7B8wjzV7s+BqrHaBEkv+Z4P6UaFCRwbMXaf5Le
	 l9mh/xVN69R0J3hQHaZ77R8hSlqvqg9kdegIjHRmHP4kzhq2o2a1wyroQcYdIxfadMvGS
	 AOO6PXY8rSknjASKtBgOMkyOP1fWeJ2wWyYxa02rLf1OSYSkFgVy3VQ03iIvnTRq8kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lGAjBojP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741B3606A324;
	Wed, 16 Dec 2026 16:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lGAjBojP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C93E51F01568;
	Wed, 16 Dec 2026 16:59:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440393;
	bh=fZZe4gOnGhw1aH13NvYDjlmN3qXsuRJo2AHI2aI7McQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lGAjBojPAnAY3YRzGP279HUn7IjHbRp4g4Cq3fUQXJ7cDg9KUwOR48w5iaYJ/7IhH
	 /WiX61X3Impt/eGd56cRIeZEXjogmwWMJ2C+DnKgmowQ8JraRFkDbqeZZQSVHlAF9P
	 cF+v5bq+qE0AGJDj3kbj56HsqPfxFo598iUcD4LQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuchao Zhang <ndaugoing@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 051/747] wifi: mac80211: drop oversized fragments to avoid extra_len overflow
Date: Wed, 16 Dec 2026 15:42:01 +0100
Message-ID: <20261216145306.944828297@linuxfoundation.org>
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

From: Yuchao Zhang <ndaugoing@gmail.com>

commit 5e4f3509793b4db2c0835340224743db680e861f upstream.

In ieee80211_rx_h_defragment(), fragment payloads are accumulated into
entry->extra_len as subsequent fragments arrive:

        entry->extra_len += rx->skb->len;

When the final fragment arrives, the head fragment is dequeued, and
pskb_expand_head() is called with entry->extra_len to ensure sufficient
tailroom for all queued fragments before copying:

        if (skb_tailroom(rx->skb) < entry->extra_len) {
                if (unlikely(pskb_expand_head(rx->skb, 0, entry->extra_len,
                                              GFP_ATOMIC))) {
                        ...
                }
        }
        while ((skb = __skb_dequeue(&entry->skb_list))) {
                skb_put_data(rx->skb, skb->data, skb->len);
                dev_kfree_skb(skb);
        }

In commit 69f132236827 ("mac80211: shrink struct
ieee80211_fragment_entry"), entry->extra_len was narrowed from unsigned
int to u16 in order to reduce structure memory footprint.

However, an IEEE 802.11 frame sequence can contain up to 16 fragments
(frag numbers 0..15). If a sequence of large fragments arrives (e.g. from
a malicious peer or rogue AP), the sum of fragment lengths can exceed
65535 bytes (for example, 15 fragments of 4400 bytes total 66000 bytes).
Because extra_len is a u16, this addition overflows and wraps around
modulo 65536 (e.g. 66000 wraps to 464).

Consequently, pskb_expand_head() allocates only the truncated amount of
tailroom (or is skipped entirely if the head fragment already has >= 464
bytes of tailroom). When skb_put_data() subsequently iterates through the
queued skb list, it appends the full payload into the undersized buffer,
causing skb_put() to trigger skb_over_panic() and crash the kernel in
softirq context.

A legitimate MSDU in IEEE 802.11 is at most 2304 bytes (or up to 7935/11454
bytes for A-MSDU, which is not fragmented), well below U16_MAX.

Fix this without increasing the size of struct ieee80211_fragment_entry by
checking whether adding the incoming fragment length would exceed U16_MAX.
If so, purge the queued fragments and drop the frame.

Fixes: 69f132236827 ("mac80211: shrink struct ieee80211_fragment_entry")
Signed-off-by: Yuchao Zhang <ndaugoing@gmail.com>
Link: https://patch.msgid.link/20260918034004.85078-2-ndaugoing@gmail.com
[assign a separate drop reason]
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/drop.h | 1 +
 net/mac80211/rx.c   | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/net/mac80211/drop.h b/net/mac80211/drop.h
index 59e3ec4dc9607..77d18db4a5145 100644
--- a/net/mac80211/drop.h
+++ b/net/mac80211/drop.h
@@ -67,6 +67,7 @@ typedef unsigned int __bitwise ieee80211_rx_result;
 	R(RX_DROP_U_UNEXPECTED_VLAN_MCAST)	\
 	R(RX_DROP_U_NOT_PORT_CONTROL)		\
 	R(RX_DROP_U_UNKNOWN_ACTION_REJECTED)	\
+	R(RX_DROP_U_DEFRAG_OVERFLOW)		\
 /* this line for the trailing \ - add before this */
 
 /* having two enums allows for checking ieee80211_rx_result use with sparse */
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index 415d16ed08084..cd40f277eabf7 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -2379,6 +2379,12 @@ ieee80211_rx_h_defragment(struct ieee80211_rx_data *rx)
 	}
 
 	skb_pull(rx->skb, ieee80211_hdrlen(fc));
+	if (unlikely((u32)entry->extra_len + rx->skb->len > U16_MAX)) {
+		I802_DEBUG_INC(rx->local->rx_handlers_drop_defrag);
+		__skb_queue_purge(&entry->skb_list);
+		return RX_DROP_U_DEFRAG_OVERFLOW;
+	}
+
 	__skb_queue_tail(&entry->skb_list, rx->skb);
 	entry->last_frag = frag;
 	entry->extra_len += rx->skb->len;
-- 
2.53.0



