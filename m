Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435712;
	b=EJWtiMy3H+C//2q67/SVVXoUrxINgJ8+i+8TladVrO/QR1AFnAML0wbkl+pih5p65U1q
	 WceLsTxBI5M0MBXqoG0hOjmFaJIx8DlELnlMMiYs0zI+fI8wM09qAwWjMMeYtS/8LV2xD
	 FVMASCpHFNq1y1TVBWUbjNJVLm3ka3Me8z4g6Y/suBAnmlVufqO06mDlcvwtcSl9Ou84R
	 Q1uVs7cQjhL2oMJFry+Sshl9cSVEuS/0lT1iKVyGoVFX9lbqcetwW3LzBsJuUpNqZCNuM
	 dkyKkJc/312roBpN7+TZP6fXG5/8nxo+RNiuD9EAR80VNp4T+yC6OIdtJbAmQhPbUcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435712;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EJyUqQYuOG5/SmU4ctVXIn4oDrW6hjronJwIsKELUn8=;
	b=5fuLTvo2SPscbiLEJaJ6gTrU6nKEXR/PjF6IBIFZ5u1yxICZ2V6fySEJ13rbh0pz9m1N
	 HTz0IDcFHaGuaudpZH4n3UznaE/2oUzXz6LHAAVXA4lLnj2Z6Es6fM/LbcVqMd3Mppi9d
	 2OamSxcxeKr1IYNeFzGSsj7OO8tzwyfqtzLPnTqTuUoyFygS/ja4OFCOfZtld9zltylJN
	 tkkVWEh3DafaSqgQQG8kIiSH/eHzXABTcSLeQdE6KCbTrLrAa4BstVxMNU+JOs4hXd3vp
	 e3GnC3h4RrOzhiMPgfLRhhf/aWFZ5Lts44IMA0H16yGaasFqDrb4CPtcfjLZMfGVTYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IdWZQmC1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CA1606A321;
	Wed, 16 Dec 2026 15:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IdWZQmC1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E9CB1F01562;
	Wed, 16 Dec 2026 15:41:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435712;
	bh=EJyUqQYuOG5/SmU4ctVXIn4oDrW6hjronJwIsKELUn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IdWZQmC1+JtRNQ13Uhp3vc2uDEKOAJeWjXzAxGOHn14A30QpMKjDRMcdBcTQaF4rX
	 T/SGF59r+jMHFCV8Bgr+DyuAKztR0baRahtR3V2aG3tbexNqAiRtDiPifi+9K/Y0M3
	 m+wLLOLFyEhenPoEu10s4BLLHIhUHTYvxcYxgLUw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maoyi Xie <maoyixie.tju@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Chandru Gopi <chandru.gopi.dev@gmail.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>
Subject: [PATCH 7.3 0797/1124] ieee802154: look up the wpan_phy dump ifindex in the callers netns
Date: Wed, 16 Dec 2026 15:48:58 +0100
Message-ID: <20261216145402.786899352@linuxfoundation.org>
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

From: Maoyi Xie <maoyixie.tju@gmail.com>

commit 680451326592b1c6e37197f6deaac34bd65f5d8a upstream.

nl802154_dump_wpan_phy_parse() looks up NL802154_ATTR_IFINDEX in
init_net, while the dump only returns phys in the caller's netns. For a
caller outside init_net, the result depends on what the ifindex is in
init_net. If no device there has it, the dump returns -ENODEV, even
when the ifindex is one of the caller's own 802.15.4 interfaces. If an
802.15.4 interface there has it, the dump is empty. If any other device
there has it, the filter is ignored and the dump returns every phy in
the caller's netns.

GET_WPAN_PHY needs no privilege, so an unprivileged process outside
init_net can use this to tell which ifindexes exist in init_net.

Look the ifindex up in sock_net(skb->sk), as nl80211_dump_wiphy_parse()
does. Commit 66e5c2672cd1 ("ieee802154: add netns support") added the
netns check to the dump loop. It also removed the "TODO netns" comment
above this lookup but kept init_net.

Fixes: 66e5c2672cd1 ("ieee802154: add netns support")
Cc: stable@vger.kernel.org # v4.8+
Assisted-by: LLM codeql
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Tested-by: Chandru Gopi <chandru.gopi.dev@gmail.com>
Link: https://lore.kernel.org/20261020065125.896530-1-maoyixie.tju@gmail.com
Signed-off-by: Stefan Schmidt <stefan@datenfreihafen.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ieee802154/nl802154.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/net/ieee802154/nl802154.c
+++ b/net/ieee802154/nl802154.c
@@ -581,7 +581,7 @@ static int nl802154_dump_wpan_phy_parse(
 		struct cfg802154_registered_device *rdev;
 		int ifidx = nla_get_u32(tb[NL802154_ATTR_IFINDEX]);
 
-		netdev = __dev_get_by_index(&init_net, ifidx);
+		netdev = __dev_get_by_index(sock_net(skb->sk), ifidx);
 		if (!netdev)
 			return -ENODEV;
 		if (netdev->ieee802154_ptr) {


