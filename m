Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433833;
	b=NhGbYgejBz6k0kdRreo89dpewMoKPheytLw2svWPEPHdBFOgDeQoUm7KHBKBXhkHCx1Z
	 LEHw+KIy/w3+SNUm40lj7FLU53EiRbgqnlh2IqAD9tpXtFs7d734Ui9ZGH3Of3Sfy80Rt
	 Fy1ZeV+/Y03VT0+Wt/VRKBxOe1jL+1ZiiskXCTL+fYlkGDlfekKL94h6F3oqJiBQ/AZ9N
	 6hRtUn6dhQXN8r3vLUxD8xKXkcEA4P1Dgkv8duw5J+tgUU7V1FoLjjd3PW7a8s7qINS4K
	 XL5RhkaK3lQXOp3M4GIXp/oGs/NB1wx2yNQHfLcxQmbudAQ9L5jkBTmCGHdI3am3l6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433833;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9/zadvY78LmYoDXcQfVcVUqmmt9H4POUuokKzlbVlrM=;
	b=yaxijc7nP2EksMKUbkk+t7cH/SOpWSe0vXD4gGyRnDObFWHecofzL/UGLTzpROZYGbjY
	 vN12Fu3rzk+vagj7BPTZlzhngYU8DXu3v3cP8y8o2jWalpFgFdzF96cToBCO4tLSlOkeF
	 hOSwwlR7hkaex4ZCHUbdJg63qLctunRpq9oNxgRcMhKras22j6LOJRsft57w3JiVBVzmq
	 UzCMtjKCuujxIW+INvzfSTbMJ8yX2JrawRucfNG6Oyxrw0ea4WAUM6xw99MJjLnI7Ihbx
	 DmF/OwFjX1F2sct+fYk1g+mphpr4zEIZbbAtU5wXpaeWFRo8ZLtVdNv3bjsat5zBFYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qj6PaqLt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AA3606A31D;
	Wed, 16 Dec 2026 15:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qj6PaqLt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8CA11F00936;
	Wed, 16 Dec 2026 15:10:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433833;
	bh=9/zadvY78LmYoDXcQfVcVUqmmt9H4POUuokKzlbVlrM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qj6PaqLtcMjD7j8guMrDahFc8jC7sK8bgFquPIUFAgG7bSOxkKVMqP34+YtdLivuO
	 UMmXKT/EUE2ils4jeWRg9cL8QHl66Dn5XBVZrVcmUsZAFfQDhTA6qENM7ZgqIVpCu3
	 sTW7x5EHUPpNhI7oxMXK73oks7qbww6pzRN+OolM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+d7d72f3d467710442af0@syzkaller.appspotmail.com,
	Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0337/1124] nbd: Reclassify sockets in the reconnect path
Date: Wed, 16 Dec 2026 15:41:18 +0100
Message-ID: <20261216145350.882696607@linuxfoundation.org>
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

From: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>

[ Upstream commit 553d28925fdea4044bad4ae1e2bf9484ad21f758 ]

Commit d532cddb6c60 ("nbd: Reclassify sockets to avoid lockdep circular
dependency") introduced nbd_reclassify_socket() to prevent lockdep false
positives when NBD sockets are used in memory reclaim paths. While
nbd_add_socket() reclassifies newly added sockets,
nbd_genl_reconnect_sock_cb() omitted this call when replacing dead
sockets during reconnection. Consequently, reconnected sockets retain
the generic socket lockdep class and trigger false-positive lockdep
reports.

Fix this by reclassifying the replacement socket in
nbd_genl_reconnect_sock_cb().

Fixes: d532cddb6c60 ("nbd: Reclassify sockets to avoid lockdep circular dependency")
Reported-by: syzbot+d7d72f3d467710442af0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d7d72f3d467710442af0
Signed-off-by: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Link: https://patch.msgid.link/20261112105939.260856-1-trintaeoitogc@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/block/nbd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index ffce519bf0087..b2b27f90a7ed4 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -1356,6 +1356,7 @@ static int nbd_genl_reconnect_sock_cb(struct nbd_device *nbd, unsigned long arg)
 	sock = nbd_get_socket(nbd, arg, &err);
 	if (!sock)
 		return err;
+	nbd_reclassify_socket(sock);
 
 	args = kzalloc_obj(*args);
 	if (!args) {
-- 
2.53.0



