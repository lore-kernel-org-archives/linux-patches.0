Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917507;
	b=Pr+Uu1v+yCkIbEMDfUd4hnAndnzqRMnFQZl2S50bpyhx4C/jSho8UwugAWFnwRLPtU6K
	 AdgKcGU5ucdZj9/9t26jsXkJDbAeaPOqUOyH48UOHoU16KPnLDQNPbMqKvO84/FZYMd6L
	 LMkhDv+5NIcjOpE9TRVztiMqzh7baUXkyyIK0g690fhBlu0wYiZKxzvQOX9OLLEC7y6Mp
	 qrt7rCKeM2jLdhkfxJan7geu2VZSY4gIMBIkRbU+brwsaigYEIgyU4Q8BNtaFcmVlKsWt
	 tgVTIw/5BtYLJhYs/ywH6XpAAmWKCmdGyj1sQnSjn04heqDHJLCpQdm5SClgmXTMKIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+zrUzxP85EfIv3XwGMNhXC990eYEmZSb4pDnF+7i0NI=;
	b=GujuAHXf7rvuHY9Ee1N1/On8Cb+4yw6MsF3hnHQ0VptrXB+LyGvghmyqWXoSR79Y5TjK
	 NYDB1XJY5d5vhGyjFw2+c756dc7ytCCYUk9l+nwqER+IxEx5YYqRzcYY+X7fgnX9uAEpc
	 KoF3e9XOG1lXRmm0LdLawJUQt+GEemknt8lMjRatosiLwFazenNQgvyzTJBn3GW77DZRo
	 EsMkCcTXX2DG5VcEurMa1BkFwUR0erBmA/k1xK/mKQyus9h2P7Oykkb/1Lx/xcpf4dK59
	 qHmTjZhy39UbZsKZSIHiE1Vh9M43P2F0z8pJcYTXZYHH/FBa2PAhUd2hLBsJhBbYdfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l9XCRvAW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A74606A331;
	Thu, 10 Dec 2026 15:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l9XCRvAW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2138E1F00936;
	Thu, 10 Dec 2026 15:45:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917506;
	bh=+zrUzxP85EfIv3XwGMNhXC990eYEmZSb4pDnF+7i0NI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l9XCRvAWqp54ognowZsFwimUCgyFGL0i2sP179HPt7MhbGZK+oAdFSFWYgPlh5M3T
	 /qaxXNYmy32SxkF+wAFWhgIdu28LE5m5j/X+wTiWoZH/bh7Wx3CJI/XrFvytDJdoXs
	 2LqC0i4cWH0/SDD9E4zl8uSVd84YxEJVsuJjsqqc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mark Korenberg <socketpair@gmail.com>,
	Ming Lei <tom.leiming@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 254/443] ublk: publish a new device by its id only once it is set up
Date: Thu, 10 Dec 2026 14:37:37 +0100
Message-ID: <20261210134026.872227019@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Mark Korenberg <socketpair@gmail.com>

[ Upstream commit e5c463e5074a940c644d54d8fc29aba06709aab0 ]

ADD_DEV stores the device in ublk_index_idr when it allocates the id,
and control commands find it there as soon as ublk_add_chdev() has
initialized its struct device, before the char device is added. If
dev_set_name() or cdev_device_add() then fails, ublk_add_chdev() drops
the initial reference to free the device. A DEL_DEV that found the
device meanwhile waits for ublk_ctl_mutex, then calls ublk_remove():
cdev_device_del() of a device that was never added, and a second put of
the initial reference, which frees the device under the callers still
holding references.

Reserve the id with a NULL entry, which idr_find() and the idr iterators
skip, and store the device once ublk_add_chdev() succeeded.

Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver")
Signed-off-by: Mark Korenberg <socketpair@gmail.com>
Reviewed-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20261105-ublk-del-gendisk-hang-v1-1-913a91a4314d@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[ sashal: adapted hunks to the older driver's offsets and context, keeping the existing idr_alloc() range (0, 0) instead of UBLK_MAX_UBLKS, which this tree lacks. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/block/ublk_drv.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 97afb83e973d6..1f17afb84bcf0 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1454,14 +1454,18 @@ static int ublk_alloc_dev_number(struct ublk_device *ub, int idx)
 	int i = idx;
 	int err;
 
+	/*
+	 * Only reserve the id: the device is published by
+	 * ublk_publish_dev_number() once it is fully set up.
+	 */
 	spin_lock(&ublk_idr_lock);
 	/* allocate id, if @id >= 0, we're requesting that specific id */
 	if (i >= 0) {
-		err = idr_alloc(&ublk_index_idr, ub, i, i + 1, GFP_NOWAIT);
+		err = idr_alloc(&ublk_index_idr, NULL, i, i + 1, GFP_NOWAIT);
 		if (err == -ENOSPC)
 			err = -EEXIST;
 	} else {
-		err = idr_alloc(&ublk_index_idr, ub, 0, 0, GFP_NOWAIT);
+		err = idr_alloc(&ublk_index_idr, NULL, 0, 0, GFP_NOWAIT);
 	}
 	spin_unlock(&ublk_idr_lock);
 
@@ -1471,6 +1475,19 @@ static int ublk_alloc_dev_number(struct ublk_device *ub, int idx)
 	return err;
 }
 
+/*
+ * Make the device visible to control commands by its id. Before its char
+ * device is added, DEL_DEV could find it and remove a char device that was
+ * never added, and drop the reference that ublk_add_chdev() drops on
+ * failure.
+ */
+static void ublk_publish_dev_number(struct ublk_device *ub)
+{
+	spin_lock(&ublk_idr_lock);
+	WARN_ON_ONCE(idr_replace(&ublk_index_idr, ub, ub->ub_number) != NULL);
+	spin_unlock(&ublk_idr_lock);
+}
+
 static void ublk_free_dev_number(struct ublk_device *ub)
 {
 	spin_lock(&ublk_idr_lock);
@@ -1780,6 +1797,8 @@ static int ublk_ctrl_add_dev(struct io_uring_cmd *cmd)
 	 * ublk_add_chdev() will cleanup everything if it fails.
 	 */
 	ret = ublk_add_chdev(ub);
+	if (!ret)
+		ublk_publish_dev_number(ub);
 	goto out_unlock;
 
 out_free_tag_set:
-- 
2.53.0



