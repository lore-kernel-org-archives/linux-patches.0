Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869193;
	b=otg3jD9jqarl6Ps+qj97eoUcd1/VdFlf6YBjjkaapV9Ri/1SVy1QNZ1wjhUrobLbTUu1
	 wuHY9ngVeZCqe9j1POP56sc6BCkmTG1dqw3pNszn6HxVgSPkjiO7xzXVAjdYk9er25GMo
	 tXUISyV0xhA3+cEXo1ETPVzeEyGIcsdyRTDw0qs4caq9P2hn0pW57aVOzdPMsbpeeaGH4
	 u2Z3kmaVg6VhRKp6qdCgnoqQKOR08o2pbLG1sM1I4z+AeYXwwWSty5CExnWeTAuRoLG49
	 zWHq+z57iWsavDqvB1hmhARWozPXcQyE43plqPyugDwWyYNmA0coBMX/eLshklbBAhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869193;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OOXdVKAA3vvOxhrFID23h1sZcmhI6HumIUhBwFvD6no=;
	b=vHcX5qe1cEBm4bbEFtPSksAcrmcVCaveXqQpyAy+qN/ODfVmhQiG6G7BungP0zvLwck3
	 ChvN/YRgcRJNjkbVIQsJ4yFNd/kn/uSmH7XXThKj1dvABjaXokcdYzKNvBK450pgypy+X
	 dwY8psjkW633Z2P6/bKiPHFcBPdIERtV/QyMTx5y/u8gPLCpYO8ks/lrIC0mWRNtSpwob
	 HVXrEQ+WW/QLSdy6PTIT9p2BfYeZeKeK1Dp9Z+HQak5zCGMJ8SsYpJiRbY3zVSEaXV/Pa
	 +Pblkxkv/ShnIW08tQMJsOl+sFG0KJnMQ86KtwUDatNTTOy/UIK2/J9WTJD9lIlkrNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l2HWvvBe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DB3606A334;
	Mon, 21 Dec 2026 16:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l2HWvvBe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C2611F000D9;
	Mon, 21 Dec 2026 16:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869193;
	bh=OOXdVKAA3vvOxhrFID23h1sZcmhI6HumIUhBwFvD6no=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l2HWvvBeK3S0z8sGSjhGVFDZzR9zxo61v21ADKV/h5ILr/oC3MYRJEB14ea3kvNK2
	 OfYbBNBwixCQ/3QxWssdAQeEdXJkDJBJK58Q/R4QkPvkVVnYd9A/0JCP0p5WnqWqLX
	 sfn6V7Ay1TKd8oU6HR6XA0JPqr+INtiQrodJdGS4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+5c0ed4f2974a8b100ed4@syzkaller.appspotmail.com,
	Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>,
	Shuai Liu <847807867@qq.com>,
	Ernest Borowski <ernest.borowski.git@proton.me>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 298/359] fs/ntfs3: fix double ni_unlock() in ntfs_readdir()
Date: Mon, 21 Dec 2026 16:53:18 +0100
Message-ID: <20261221155112.964904378@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>

[ Upstream commit 3bbf289036b5960070e4d82d0a2685291df14e8a ]

ntfs_readdir() drops ni_lock before each ntfs_read_hdr() call and jumps
to out if the call returns non-zero. As posted, the patch that became
commit 7a5aa6c45072 ("ntfs3: release ni_lock before dir_emit in
ntfs_readdir to fix deadlocks") used out as the label after ni_unlock().
It was applied on top of commit fb058ccff579 ("fs/ntfs3: take ni_lock()
once in ntfs_readdir()"), which renamed out_unlock to out, so these
jumps now unlock a lock that is no longer held.

This also happens when getdents64() fills the supplied buffer,
triggering a lockdep "bad unlock balance" warning.

Jump to out_free instead to avoid unlocking an already released lock.

Fixes: 7a5aa6c45072 ("ntfs3: release ni_lock before dir_emit in ntfs_readdir to fix deadlocks")
Reported-by: syzbot+5c0ed4f2974a8b100ed4@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=5c0ed4f2974a8b100ed4
Link: https://lore.kernel.org/all/20261023223533.686085-1-christian.aurichzm@gmail.com/ # v1
Link: https://lore.kernel.org/all/20261029052102.1585462-1-christian.aurichzm@gmail.com/ # v2
Signed-off-by: Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>
Signed-off-by: Shuai Liu <847807867@qq.com>
Link: https://patch.msgid.link/tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com
Tested-by: Ernest Borowski <ernest.borowski.git@proton.me>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ntfs3/dir.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/dir.c b/fs/ntfs3/dir.c
index c82f3222bf350..5600d31c0f54d 100644
--- a/fs/ntfs3/dir.c
+++ b/fs/ntfs3/dir.c
@@ -566,7 +566,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *ctx)
 		 */
 		err = ntfs_read_hdr(sbi, ni, &root->ihdr, 0, pos, name, ctx);
 		if (err)
-			goto out;
+			goto out_free;
 
 		ni_lock(ni);
 		bit = 0;
@@ -610,7 +610,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *ctx)
 				    ((u64)bit << index_bits) + sbi->record_size,
 				    pos, name, ctx);
 		if (err)
-			goto out;
+			goto out_free;
 
 		ni_lock(ni);
 	}
@@ -618,6 +618,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *ctx)
 out:
 	ni_unlock(ni);
 
+out_free:
 	kfree(name);
 	put_indx_node(node);
 
-- 
2.53.0



