Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869995;
	b=EzhNaigfq8EbG6mYv6nEfoKWnegwO5mTEMInLLKu8nCZ/Xg9h2J75NdKruGB9BM6AbmM
	 ztyA5qgYLjhddnH+0Bocen5x1OA9UhSh5b5iBmMpXNkoVSWHP03Br/b8E10f3yYksdm5D
	 Sp7fphrD+eIRDT6mCGhxNky3d9CVBNRFWYUR6Qm+fkuaEk22NEwk4eMebSj53JwKnU13K
	 Exov/KjBuZB8CruR2Jy6dnkt+Wqsht/3ZRQ7Fyphjp4a/+6TGPChbl2K+dOYEmwM6nEEe
	 /NNsfbPY1DnRkTNrzcUIul40XgeY1M8GoOfc64jo1KRHVmmYaPs8brFa33Vp7S0yAgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869995;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2EapxJMvpoGD7HXf0xTjMbGuP7z+KXTz2hTnLoU5haw=;
	b=IG1S+5SNzmtT/5Ig/BGtvpDcmnKduThVpJosg3EupVVqq+i/tVsZG6CuYGJI7tZxOG69
	 PBEy/akGFlryt19w/J1KvV/45QShEqIKJS86nekRLjzRYtbmcMJt8dmug/Tv0AYa7to9a
	 5PHPoDR9B0+3qjJDS0Pl/w9+tFT9R31d4Ch2/pMqcbmkHXu7rKWG10N3NZL0YI5R8voxb
	 h2NqWZwQhcuUDdKG+dVrRJCDBOaHxz3uTgwDArxRnM/3O7rcFJBQzzNStIN6YZmZ6s06r
	 c62o0YZeKgCEeX5Hltz/fYZnViezRtXGflNtRN54kNCeuinEViQxK8e62PPz/jONnOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J9zXV2iv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2923F606A31A;
	Mon, 21 Dec 2026 16:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J9zXV2iv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B88C1F000DA;
	Mon, 21 Dec 2026 16:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869995;
	bh=2EapxJMvpoGD7HXf0xTjMbGuP7z+KXTz2hTnLoU5haw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J9zXV2ivX5S8V9Fk8kvJMhTV+o9VuJx0mWqkjFOFjj/pZfLx2LkEFrcTD0OVmZyQy
	 2OKBXMvelXdd/qAdStZzAG5xd5D4JbcHeED3u3eFFbSoDZ0Ys6wXJe6Xop5tH6WHvK
	 HkkQ8viVddmXuK/8JVY2j3V7dIDvi2nC2qqWnCCY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@bacik.io>,
	Tejun Heo <tj@kernel.org>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 258/336] kernfs: dont take a failed id allocation for a wrap
Date: Mon, 21 Dec 2026 16:53:19 +0100
Message-ID: <20261221155109.370616407@linuxfoundation.org>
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

From: Josef Bacik <josef@bacik.io>

[ Upstream commit fd2bb2e50a0684df2df39ae0c151d60383c415b1 ]

After one failed id allocation every new node of that kernfs root gets an
inode number above 32 bits on a 64 bit kernel, and the 32 bit stat() and
getdents() fail on it with EOVERFLOW until the root goes away.

__kernfs_new_node() stores the result of idr_alloc_cyclic() in the u32
last_id_lowbits even when it is an errno. The next id is below that
value, so id_highbits is incremented as if the low bits had wrapped.

Reproduced with failslab on radix_tree_node while making cgroups, the
inode number of the first cgroup made after the ENOMEM:

    before: 0x1000002c0
    after:  0x2c0

Getting the last id once more is a wrap as well, and the stored errno
covered for that after an ENOSPC.

Fix by only recording ids that were allocated, and by counting an id
equal to the last one as a wrap.

Fixes: e23f568aa63f ("kernfs: fix ino wrap-around detection")
Signed-off-by: Josef Bacik <josef@bacik.io>
Link: https://patch.msgid.link/20261202-b4-kernfs-id-wrap-v1-1-99d9a77c1300@bacik.io
Acked-by: Tejun Heo <tj@kernel.org>
Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/kernfs/dir.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 7ec2822f31f88..b946f83528e54 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -648,10 +648,12 @@ static struct kernfs_node *__kernfs_new_node(struct kernfs_root *root,
 	idr_preload(GFP_KERNEL);
 	spin_lock(&root->kernfs_idr_lock);
 	ret = idr_alloc_cyclic(&root->ino_idr, kn, 1, 0, GFP_ATOMIC);
-	if (ret >= 0 && ret < root->last_id_lowbits)
-		root->id_highbits++;
+	if (ret >= 0) {
+		if (ret <= root->last_id_lowbits)
+			root->id_highbits++;
+		root->last_id_lowbits = ret;
+	}
 	id_highbits = root->id_highbits;
-	root->last_id_lowbits = ret;
 	spin_unlock(&root->kernfs_idr_lock);
 	idr_preload_end();
 	if (ret < 0)
-- 
2.53.0



