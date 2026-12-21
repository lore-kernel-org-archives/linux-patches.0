Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870035;
	b=pxV5MfosIOZ/QKG4Xdf1dVlQGHdnK8hAwt1ILG2NUAjmX5GNYboZJweviEyaLhpUSNqZ
	 xuwxHX9K4PVcrdr6T42B4BwNKy5ixxFCe4nLqAGF0iyBmYR7xP2R55ZVtNT8w6tob4mAA
	 ZZgA68o1WDqdut8Iqg5w1HYP3o9knHl2qO3Zj+ShASx16gnJopUbLuvkUI15EApNCfQX+
	 xpLOCaH0Tx6bi/hiBiRGCBzp6VO5aG98wPh5Ud5TPQMs4W1tJOfYGTO9HHgJklCp7KkFe
	 8z9W/yLSlRi7EtsaGODsZQYWx5DmjzLMGxeIXheSA3nXTdZaSz8doXk60t9GsZE11bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870035;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tX4ybFiVljvduuoFcUQY/4Cy3CIN/IYO9iJjqCsXag8=;
	b=SvVSNFC1TuUwsZpLuJZnIw672HZhATmN7uLlDzZelI07H/8+Cut5De/bhptD/uuKevYD
	 wENtcKC3NiL8tWp3yPQFQp977ECHuy0q6yhE5vs0PbOelZLCLpXIamij1UNqDuK+bJmk5
	 9SKU4EmOgu7itqF+htwK/h96pjQaShCHPqHx6cx2HzV8IxcA1MAPVBkFaWoU8L86y3VQZ
	 j3sjaMMo+W3be3IgxSe8o7RZ2YoiuQ4jJHSBjEQKWMH6kiHixQFdqJltF/7SAtY6y9WRJ
	 /GGA8VU91GSOQt13AENkwo4sBS5Uwh3nsG5ZMlPtg1Ynvw/Y2Y3UEgWyF1hMBryQlzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JrWv2FXf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E647B606A31A;
	Mon, 21 Dec 2026 16:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JrWv2FXf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51D521F000D9;
	Mon, 21 Dec 2026 16:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870034;
	bh=tX4ybFiVljvduuoFcUQY/4Cy3CIN/IYO9iJjqCsXag8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JrWv2FXfeCLc08D6wLKdomWsJiEVOW6V4fj/oQAW8TraBoczdsLewF232urLW3cW7
	 WQfCS0RV1y0y6Kcnjl5x4rWNTbYegUkjfl7QCrwNqHxc8KGHQOznzptoFdUzFlN1Di
	 ECMZJEBV8nGmeXrGu+m2ZkUSGjWD/OecZpCymuyA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Kyuwon Cho <kyuwon.cho@skku.edu>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 230/336] macvlan: reset conntrack on broadcast delivery
Date: Mon, 21 Dec 2026 16:52:51 +0100
Message-ID: <20261221155108.722093850@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Kyuwon Cho <kyuwon.cho@skku.edu>

[ Upstream commit 035e8551018552be3eb2fd78c886a0f09d24363e ]

macvlan_broadcast_one() forwards received broadcast and multicast
traffic to macvlan devices. Receive-side flooding passes a mode mask,
so bridge-mode receive clones take the same non-local path as private,
VEPA, and passthru clones. Only bridge-mode transmit flooding takes the
local __dev_forward_skb() path, which scrubs the skb.

The source-MAC receive path can also hand the original skb to
macvlan_broadcast_one(). In every non-local case, an unconfirmed
conntrack entry attached by tc act_ct can remain shared with another
delivery. Concurrent netfilter processing may then reallocate or free
conntrack extensions while another skb accesses them.

Reset conntrack state on every non-local broadcast delivery before
passing the skb to the macvlan device.

Fixes: b57dc7c13ea9 ("net/sched: Introduce action ct")
Reviewed-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Tested-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Link: https://patch.msgid.link/179650126445.3819839.1650251654907234826@skku.edu
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/macvlan.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/macvlan.c b/drivers/net/macvlan.c
index 2448296d93055..8d6cab667949b 100644
--- a/drivers/net/macvlan.c
+++ b/drivers/net/macvlan.c
@@ -237,6 +237,7 @@ static int macvlan_broadcast_one(struct sk_buff *skb,
 	if (local)
 		return __dev_forward_skb(dev, skb);
 
+	nf_reset_ct(skb);
 	skb->dev = dev;
 	if (ether_addr_equal_64bits(eth->h_dest, dev->broadcast))
 		skb->pkt_type = PACKET_BROADCAST;
-- 
2.53.0



