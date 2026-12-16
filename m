Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441979;
	b=dOZuDWb+L+HQFlOoqTBVInhsFk/8VE5+IENJm6Sjzwd55RNzvhdrqYMQ7ko/iAyp3Ozk
	 VhA4eZ3x94Vt7rDHa8pU8IfiH7mIlPHGmkre0UCGEOv8t7g3n6ud/BztTKNSEqepTJBxf
	 UQNvHj6ZamL+2B8L3A8uz2HOA87MfBEjJgAWOIpj6j8xKLBW8+d8upWsS7e5Y6+J0hduc
	 gqsYbx00J+3y4v4lak1zsd9HXMaMbjM4QZzAX6OLFoBaeJ7NqltC/7B01wg2t6R0hx2+H
	 F890bj+onLPEytkUEdBj8WW9mMWZKHzB5/wINN4O9YX1D2udGKA525h7EU09MWqY21w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441979;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mP9J124MRsaWGklrEVfT4OZPPKpM7hCeJLQKCJ8Q/4A=;
	b=JR6K+Rdz25NFFvnp8SiA0FQvBw+BaaAiMPBP6jcJ+NZYOr+E7PwuE94TRpD3mUoB0b9T
	 sJOPAAt+AHhsCLxQLBPzPUnsgyVfQh90YDQF/J1JFiM0xN9XPgpzUcZmKnNVd5Mv3OfTp
	 68RrYEd8RmQKaZin395efQzju2V6V8n4Bc2DxXXVKOSno+Rk/0m7FlaYmKTLH8cI7qNqs
	 wJAm2PxZKEDwm1pRD8jJzLkSmd4ZzAi2M4f259N5nRlWOOmisAJ+xiIjq0MG2br/8hK7S
	 WHhoZQ2QLv87/edTudqLchw1PDnmI8tB9phnOxpuHo7qpWb0jpQjyrSmDG6QlRgSQ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nbp13fET;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07A8606A31D;
	Wed, 16 Dec 2026 17:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nbp13fET
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1224B1F0156B;
	Wed, 16 Dec 2026 17:26:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441979;
	bh=mP9J124MRsaWGklrEVfT4OZPPKpM7hCeJLQKCJ8Q/4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nbp13fETFnHJE+kT0S4I5xZgmQuIArWIj/Kgb0ZrM18gblYU7+Jo9hvWQl1SO3ygB
	 kvMHXRazFY7l4O2+cfHRJnSod/wZF83X4hAZZM5RRT50aTsF0Y2/MPKqZ6mfcLRG7O
	 EkicBvm4vYYxOMJMWQvsi4eD8f3CEbvI6CLylBPA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maoyi Xie <maoyixie.tju@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Chandru Gopi <chandru.gopi.dev@gmail.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>
Subject: [PATCH 6.12 590/747] ieee802154: look up the wpan_phy dump ifindex in the callers netns
Date: Wed, 16 Dec 2026 15:51:00 +0100
Message-ID: <20261216145321.555725310@linuxfoundation.org>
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


