Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912092;
	b=CVtg/nYFkIcaym+JDXVKObagHXP02gdpKr8XnzVRJnyEI3eUYRFCD7TamC0J6uPDjEMw
	 VSzUKtpLAJZXVFsEYXa0GeCZgU7e3sJapEddo+J4+NhYIgdPc/3ZFISGeUy8v7937er0r
	 kAN2vp4+ZakVOmF2VSoJyLebJNjc/kWT4du/gTPVIK456loxk4XtlzlcHVXNVQW6TiNiG
	 UufSFRBWAH4KMhNBLUlH4hFU3qyUM10SK60veP3Ar8YIy0X7mBtvAY0yGdQKBgh3EeZgE
	 cp6hrbLId9N1VCB9rkf4Opp5xkke1PMK5kFp1R9qBD7f0WkjhLCzAZgZxMLutVqWkVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912092;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vOTi8Nsc2mG+slN35/oLgm1F7y3Lj/bJaCDAkbHtoQ8=;
	b=TjgPE/OJZh/18nzUiUaC1o49O3u7ba0W2Ghkcj/3JHEdk48nEltXhUAwR8PG1wXx5Hxh
	 BZXDKI9zYKCrf1JdE67964rkgOCnDbudwi+z6Pz2FSzT+nWMqnatc/EwjZLQPg4l2otdT
	 oAX6qw7jnUDaNJfNasudduubEIAqMUIxttHjkQzBYpmQnFLuRwamxM8Bn5XCaU/smosF2
	 VqEkhEsMA8eiu8sD8qKEYKB1MtgY/oSAz/aShinM8Merp9SeSSS2qa3VJdxlqRwmaD7Rh
	 E6Py/vtIuxM+ltYGkJNlOxfIiJhqhg3cvdlFrb1OBiKKhR+Ta47EcR81Ycm6qfItmZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jo2rDekA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B24606A687;
	Thu, 10 Dec 2026 14:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jo2rDekA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CF4A1F0092B;
	Thu, 10 Dec 2026 14:14:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912091;
	bh=vOTi8Nsc2mG+slN35/oLgm1F7y3Lj/bJaCDAkbHtoQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jo2rDekAUos9ZHZv9fulWVbLrrNgPOXgFEO1GT/Qo+IKzPUIpbg9cD/hU5/wY0Tb7
	 kz/P91DUmhNBUbw+/2mid5peuuxb+i3IdRp6406ss9BTE9guQ/SQGe5+FFfBAwpRN2
	 zLx69SIrb6NGVt+3fAnh5vKizhFu/O2dstukTPA8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrey Misiurov <amisiurov@cloudlinux.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 192/588] ieee802154: keep the original error after a netns rollback
Date: Thu, 10 Dec 2026 14:34:24 +0100
Message-ID: <20261210134037.057764798@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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



