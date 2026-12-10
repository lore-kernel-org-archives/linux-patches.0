Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917578;
	b=jcv0XT4TFXlEtrunNpIR/epRgsix8M2AKpM3DqY8pfx786G5G5+9+ZE7BKUqq6u79FqR
	 x4L7wqVGOo8n+TzjqOSTuNqto3epm18/L3wxZq9RLbv2ujdKhwGU2zmAatv64f820/QZ4
	 gKAzl/facU5yavlgTDhb9rcjOYqmClL9/kKA+hVYGm9y+HWRBik4VFHICQyzeadbd3lPV
	 XBLOGQZfwMO9q39it3PZi6O06VNOzrKAvyZX8VuZzXvnB62V89xoKUMJ2ZAqn4FJKR3Kv
	 keiEHunYmuU5Vq4/msBn3i/ERDbmHqKckJ9aKohYKvKOMJ/e9YxbawJUYp27mHkCE6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917578;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pLHIhDjWJxFfSPt1dNpkq9b9XPRs7xry6sDnlHXIj+s=;
	b=zMzru/s8TwP8uo2yFW6r8Z1nCuNpCwZZm2P8FcWYCGoG4vCy9TKTLPbPCG0tYvrmlVkE
	 spxQCpmweCrUQUJJCTgDX2qfOKsZPOHs+NFlAfDM1Qwg+tgiF+v2+vy7yt2RJ201ZROBh
	 AUn4KNfbjQyzheaXe+ZJeSrjQCqk42Ksl9MaNfte9TpAV+JBQ8C/RewC07jizrRvhIiFv
	 xo75lu4XI60oZxhShTfjLR87SvjCiANSY64izTszkH5qSnB/M5GFayiOODJ0/wHT0X7ml
	 ij2BIlA5ruyJE12l+jTBHtNeKrit53w51EQoXf2yyIGmPdvLUm6NdbiuJuGwHSjNGcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VAtIYO3I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B3F606A31A;
	Thu, 10 Dec 2026 15:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VAtIYO3I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A27D1F0092B;
	Thu, 10 Dec 2026 15:46:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917577;
	bh=pLHIhDjWJxFfSPt1dNpkq9b9XPRs7xry6sDnlHXIj+s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VAtIYO3IY9itp9uIJh7KmBDf2b3iphFAW8MOCfDTLtLMVLA1JFgbBsYNeTkjszS9M
	 /QSbkoclITgfLBslsgYV8uC46fyrwVtHNLCwXMU1hmin1bV3+dScUbru5/B8YfmSNW
	 I+Mu56BrM8YtETwWKYAwMzrrGsA+1YgvNHc7W4vI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+5307e3bcacec2ce4c2f0@syzkaller.appspotmail.com,
	Kirtikumar Anandrao Ramchandani <kirtiar15502@gmail.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 280/443] dm: Reject table setup after queue or disk teardown
Date: Thu, 10 Dec 2026 14:38:03 +0100
Message-ID: <20261210134027.557441208@linuxfoundation.org>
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

From: Kirtikumar Anandrao Ramchandani <kirtiar15502@gmail.com>

[ Upstream commit ae310e4ad872a42f4707a596e66417f2aaa52826 ]

A failed table load can leave a mapped device in a state where its
queue has already been initialized or its disk has been removed, while
md->type is still DM_TYPE_NONE. A later table load then calls
blk_mq_init_allocated_queue() on the same queue. If del_gendisk() exited
the old hardware contexts, blk_mq_exit_hctx() dereferences their cleared
flush queue pointer.

Reject setup attempts after queue initialization or disk removal. A
failed request queue initialization still leaves md->tag_set NULL and
can be retried. Set the request-based disk operations only after that
initialization succeeds, so an unsuccessful attempt cannot leave a
bio-based retry with request-based operations.

Reported-by: syzbot+5307e3bcacec2ce4c2f0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=5307e3bcacec2ce4c2f0
Cc: stable@vger.kernel.org
Signed-off-by: Kirtikumar Anandrao Ramchandani <kirtiar15502@gmail.com>
Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
[ sashal: Adapted the guard and the fops reordering to the existing switch (type) in dm_setup_md_queue() instead of upstream's if (type == DM_TYPE_REQUEST_BASED) structure. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/md/dm.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm.c b/drivers/md/dm.c
index 0a3375309f822..cb9972256a327 100644
--- a/drivers/md/dm.c
+++ b/drivers/md/dm.c
@@ -2319,14 +2319,18 @@ int dm_setup_md_queue(struct mapped_device *md, struct dm_table *t)
 	struct table_device *td;
 	int r;
 
+	/* A failed setup may have left the queue initialized or the disk dead. */
+	if (md->tag_set || test_bit(GD_DEAD, &md->disk->state))
+		return -ENODEV;
+
 	switch (type) {
 	case DM_TYPE_REQUEST_BASED:
-		md->disk->fops = &dm_rq_blk_dops;
 		r = dm_mq_init_request_queue(md, t);
 		if (r) {
 			DMERR("Cannot initialize queue for request-based dm mapped device");
 			return r;
 		}
+		md->disk->fops = &dm_rq_blk_dops;
 		break;
 	case DM_TYPE_BIO_BASED:
 	case DM_TYPE_DAX_BIO_BASED:
-- 
2.53.0



