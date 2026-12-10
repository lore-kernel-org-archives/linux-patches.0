Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916307;
	b=dYGR3+a0ojgLarZ1yKoBENrAF56WLkNYdLNjvRrJKARsKHa/i3DedKeHQlJMPUw68q+m
	 qN52nmdNRPCjLSBGlTtyU7n/5/Oq+J6IpP+Jeuqw+k8snogSZ7C8Rl7NUdiqmL+Mfd56V
	 K7LnVtl7Qz0a2eMyhdbuhu9akhJ6ri95T5loHvmTqxyPX3RSdpNAUE9lCc0akhprKqypH
	 sxF8u3JK7f7GrysLLJuZwUoIxmUO2k3jlFlpcPiGGkjfLap3wk09wNfgy/J7NGYmbEFAq
	 x5K9b5giDWplbZpCLqK1V0budm/uXIY0j04Ulsd3jDaGOK+IdSmgbAh0y24uOvC551Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4VFDqffPxnWAPRmRPMLuAvUSYW/Kx+EIhiEfgMzLYTE=;
	b=aaCTJPPzVXzSwPwKOnHBFfSFxChaRpccJEBzZmzVvkvLJ7SUVHRxcyOVjncRcaK7CpfJ
	 yB1R6+ksj72QF/ec0xF7gueGdhQqJ2awTzU4INj07aos/1BGkfIfu0ibpyt34U4Aq/TA2
	 kLc1VDPN6niSkgzQlc2qK5S9PB+IR3rlJh2RIrcojIYaGU7mOuLh5M8Occ8j5WvsgTKrc
	 cxt8odZ/4kBC0yFD+u0Q3H14KwGFed0imQa2QxPXMG1YeHkoWrJD5iBw7xVD37qFQ9YkM
	 Zhn1whJ3IZL5G4KvbcYW7HAA2rwmdwFS/Ff1aiflKIDRS2LyZWne1e3QXdn/EmCpLlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CNXYLXuo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DBC606A329;
	Thu, 10 Dec 2026 15:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CNXYLXuo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F01101F00A10;
	Thu, 10 Dec 2026 15:25:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916307;
	bh=4VFDqffPxnWAPRmRPMLuAvUSYW/Kx+EIhiEfgMzLYTE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CNXYLXuop1QnGy+1YIK6mfqHtKx8nSr+df3WdzneHV9Jteb9OOURnC8knypco6ncT
	 jhhHieppL4ADVLoVyjcFo7aNI7NffHyjU6Ked4MOTeUGsG5D5V5N7v5sbRbhU3FgYY
	 p31N0qoX8zpjlcLNw5ad1KhXGW6Zhw+rlouwMN8Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+5307e3bcacec2ce4c2f0@syzkaller.appspotmail.com,
	Kirtikumar Anandrao Ramchandani <kirtiar15502@gmail.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 331/502] dm: Reject table setup after queue or disk teardown
Date: Thu, 10 Dec 2026 14:37:59 +0100
Message-ID: <20261210134031.954200786@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
[ sashal: Placed the guard before the existing switch to preserve I/O statistics for bio-based devices. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/md/dm.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm.c b/drivers/md/dm.c
index ee729dafd924b..6ab55244aa818 100644
--- a/drivers/md/dm.c
+++ b/drivers/md/dm.c
@@ -2336,14 +2336,18 @@ int dm_setup_md_queue(struct mapped_device *md, struct dm_table *t)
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



