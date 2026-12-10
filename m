Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910804;
	b=nHyLlfRJLCxMuZLIRPy2JIlJjF9/a/HcGWQiDRPr4I2SCoao5NUJKEOVbHv1+AYEPdYM
	 MlPQSQI+XQ/vyvTe8TloTKRRfiCBnELnctxPEq8QMvQYTxeRQhH+FV+WCSGOZFuO/j8iK
	 cAxr/dD5CkSxDbe1aw+pL9XsZ1OEN54RI+jC2zaNKMyM+NHJQFG9vsduV3eHkOmQ1bC1+
	 vjyM9MwkJDOZEvDt7msq/KFXMjPOoVFJWeWZJbVZboeRgOY0HsL2Ln+gpsT8cXDV2EPS0
	 vG1msK1eq8024F75UJ+6LjJ3hj0tCAIKDNZr2yWcjqPw1DOE/onywIKFgClVIf0OVvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910804;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Av4y5RgTVCCoc/eikKywT3asaITyMMbzgn6hQdthfJw=;
	b=kkJsCLRzCaiaDBF14Fou5VSKsSj+xc5uDbBCbexiTIcKXPzgHPamZgAMn46+K+m/BTHZ
	 HLO+iyGH0XK99QSDWZSrVMymix6B3w7ZueEywHnc/N+TuXJP92SS+RzLRkJsxd635migt
	 L4E/wGW78ndpZPvasr4ouDSkE7JsEUK5S+B/3pymUVcJdP8QVsb2j6cMlMZjJLaa9Mlg0
	 kn4VMjRnNfgxNhxMAxFZG1J9V+nIinrx0S18k9Kx+AZ/RpNoWn7FSAt/negEDAF+UQnm9
	 Pc1LsuJR6VSbZ7IoA6STHjKzud2d4IaiW7wvwm5u4tpzaEX229BlwT4+5/BW4nc++VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v5aWgXLz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB49606A31A;
	Thu, 10 Dec 2026 13:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v5aWgXLz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC8EF1F00936;
	Thu, 10 Dec 2026 13:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910804;
	bh=Av4y5RgTVCCoc/eikKywT3asaITyMMbzgn6hQdthfJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v5aWgXLzrKMlHu2noZp/7OuNCv+CxTQpP9KukZ2bGZm4U7nTIZRtCQzaG97yK++Wz
	 v4OKFM31GZOUfyrAQHHP31n91yYX4j0RUjfX27Bc/pfL35IebKG9nwn4Gr70EntPLz
	 srtNf92ZxV9kcWw+aBGohc1WuOCEIU19eABoFv4Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrey Misiurov <amisiurov@cloudlinux.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 204/509] ieee802154: keep the original error after a netns rollback
Date: Thu, 10 Dec 2026 14:35:51 +0100
Message-ID: <20261210134028.777475814@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Andrey Misiurov <amisiurov@cloudlinux.com>

[ Upstream commit 006dfe9c1d686698e76c72872dac22d3962a9ece ]

cfg802154_switch_netns() moves all of a phy's netdevs into a new netns. If
one move fails, it jumps to the errout label and moves the already-moved
netdevs back to the old netns.

That rollback loop overwrites the same 'err' variable with the result of
each move-back. The move-backs succeed, so 'err' ends up 0 and the function
returns 0 -- success -- even though nothing moved and the phy stayed in the
old netns. nl802154_wpan_phy_netns() then tells userspace the move worked.

Give the rollback loop its own 'err' so the original error survives and is
returned.

Fixes: 66e5c2672cd1 ("ieee802154: add netns support")
Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Link: https://lore.kernel.org/20261120065750.3274661-1-amisiurov@cloudlinux.com
Signed-off-by: Stefan Schmidt <stefan@datenfreihafen.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ieee802154/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ieee802154/core.c b/net/ieee802154/core.c
index c0b8712018a16..f471744175182 100644
--- a/net/ieee802154/core.c
+++ b/net/ieee802154/core.c
@@ -255,6 +255,8 @@ int cfg802154_switch_netns(struct cfg802154_registered_device *rdev,
 	list_for_each_entry_continue_reverse(wpan_dev,
 					     &rdev->wpan_dev_list,
 					     list) {
+		int err;
+
 		if (!wpan_dev->netdev)
 			continue;
 		wpan_dev->netdev->netns_immutable = false;
-- 
2.53.0



