Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869189;
	b=bMPZT+lmrieIWg/os4ue5uogJ2FX5S/a09gPRBXH5UH2jx3juvzmtfE6UudmYDeXMeA7
	 AKrFRMRVbt7/mQptD0YCxNwNk7xpL5fYGn0JjuL/gMR96PC0wkzhi/gyW6SiNMIsE0DKB
	 0JJ8o4C1vhrc/+wFkrQcKEK9mc8pABjF5bf+Fpxp+MiDqAtie245GFBNIZ83qEk71poZr
	 Z18XQEhWTyNNBiBMH0cs/+Gk3tIyo4oLuUaTWCCyLN5YDUfTPnW0MVwjKgzZJMTpCrIVu
	 jxw8YbvkZDUKZhw7kNyXfXSo1YYlLXoXlgF+dMweSsZC1ycMJ0dS8JTBwnBoNDIcu6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869189;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FP2PtdkTBSoPWXhFs5cUL2rNi0kcmmYIYDZj++b0Nrs=;
	b=nUfNWPljAaAvBx7NO7B+3fuBIOSxV+dg0g6BS27wx4ZXPQ7je457a+LZ1EJINK7u4Yr+
	 S7gk0rZUJtIctK+QEFXR9mYURsJs7dnTzsXvGUSBuFM2zlJYPQd9PfvO8EbOJ5BKN9dpb
	 wCUNy8v3ousIE/6ycNgdYeDwGj99aApd4dMp2IhGqULQEkz9plh9oOmQBeQ/HE74c4Pv6
	 vqHS/6BBImoDxby23JoL9wpGarjmYrpjqsSEV9qgxyXPRKOjqks4GMG/Pc5SmsPpcni/f
	 w9QC6hQE+atAUa1p076FYM+bqePD2ehDBYVMYQb5bngufiSGuzZc//35f4JVn6hu80w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FiHgT2nP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F29606A333;
	Mon, 21 Dec 2026 16:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FiHgT2nP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 174181F000D9;
	Mon, 21 Dec 2026 16:06:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869188;
	bh=FP2PtdkTBSoPWXhFs5cUL2rNi0kcmmYIYDZj++b0Nrs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FiHgT2nPfxwuh0PNl8Ptd5nsDED+UQwzm68CDONNHuJcSD8DHQABqAvSpaW6Pn2SZ
	 O2U45oLtsXFDuAP8X/4WHAkDGq2Csvlo6366cPKN/0Llxyqpir5F3xW39JpJ1uKeYv
	 XXEV2eICdGilpvTN5h25zCJ2wiZefUCKngGW8Im4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@bacik.io>,
	Tejun Heo <tj@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 296/359] kernfs: RCU free a new node that was already in the idr
Date: Mon, 21 Dec 2026 16:53:16 +0100
Message-ID: <20261221155112.918729000@linuxfoundation.org>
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

From: Josef Bacik <josef@bacik.io>

[ Upstream commit 2204ee09145af1f787c4182b1fc88cdc8693e007 ]

kernfs_find_and_get_node_by_id() can read a node after the error path of
__kernfs_new_node() has freed it.

Commit 4207b556e62f ("kernfs: RCU protect kernfs_nodes and avoid
kernfs_idr_lock in kernfs_find_and_get_node_by_id()") moved the lookup
from kernfs_idr_lock to RCU and made kernfs_put() wait for a grace
period. The error path still frees the node right after idr_remove().

Fix by freeing the node with kernfs_free_rcu() there as well.

Fixes: 4207b556e62f ("kernfs: RCU protect kernfs_nodes and avoid kernfs_idr_lock in kernfs_find_and_get_node_by_id()")
Signed-off-by: Josef Bacik <josef@bacik.io>
Link: https://patch.msgid.link/20261202-b4-kernfs-new-node-v1-2-25b4eb0468a2@bacik.io
Acked-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/kernfs/dir.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index cfc95009b0717..2dbd09888f81b 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -716,14 +716,16 @@ static struct kernfs_node *__kernfs_new_node(struct kernfs_root *root,
  err_out4:
 	RCU_INIT_POINTER(kn->__parent, NULL);
 	kernfs_put(parent);
-	if (kn->iattr) {
+	if (kn->iattr)
 		simple_xattrs_free(&root->xa_cache, &kn->iattr->xattrs, NULL);
-		kmem_cache_free(kernfs_iattrs_cache, kn->iattr);
-	}
  err_out3:
 	spin_lock(&root->kernfs_idr_lock);
 	idr_remove(&root->ino_idr, (u32)kernfs_ino(kn));
 	spin_unlock(&root->kernfs_idr_lock);
+	/* a lookup by id may still see @kn, this also frees @name and iattr */
+	call_rcu(&kn->rcu, kernfs_free_rcu);
+	return NULL;
+
  err_out2:
 	kmem_cache_free(kernfs_node_cache, kn);
  err_out1:
-- 
2.53.0



