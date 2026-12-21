Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869992;
	b=TvrAIWxi+pkYazAaSX4+R58BK+AX9b9Kx3IdCgHkkCie4sAuA4uoxZu7cNeB0Pd+c+7m
	 q4ScNI+a0qIbo6B5mvEede/52OK8Fx5dvJdN66+v6LlTkXYCTxgSwTgQH4EKvP/sqZtDN
	 uOSdrGZkI9GwA9FGNgvONqjwxKeP7dOLLC2G9VOl215JWynqqZIVE5Xa0lXrOuILbOKpF
	 nSGOt7BsK7RhVzRIoxE5FdLgym1G+oSm4aQUeDldboZ04Awt9b+NtW+4grTCamMugJMXK
	 2ULJjOOjJ5obRQ22KrWOAa+cXUcfkAJFUcXMk6/OpG7ZI0tidhwcEpmm8TL9mNX167w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869992;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LzkV4VnP2godCs8D4HdIiahJXGEhObu6j7HCx2rqHMk=;
	b=23YQr9Mu7JExXukJ8CWrZSXi819v1kEh8Vu/Q+zY9Ikf/MG92+L1XPxiUJVPOV0IAMv+
	 PCKPngS8ZvkQ9nVvDtBnMB8VIxMgmSvv9H+MttlfHsawpV3ie5T49HRwGZwjn+9It+zA0
	 NZlY5RNmtUk2F8Os6T5pjXeFLme3m5z8+41iz4MPD4wAr9CxqXGi8Ru0iiiwKcWfQMk1U
	 FZzh/F1P1l0pljXxt6Q1r73jI3a+lh2PvA96SZPjriNCP8txCGxyvjaTSwYZsOUpeldGA
	 1uRm1Fs9k+CkjoMLFTG79aw2OYAKjurirn2FzUNJSrVbJn9t1PI9hn//1J3I8DSkLYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="hFFf/I7O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EA0606A31A;
	Mon, 21 Dec 2026 16:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hFFf/I7O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 178591F000D9;
	Mon, 21 Dec 2026 16:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869992;
	bh=LzkV4VnP2godCs8D4HdIiahJXGEhObu6j7HCx2rqHMk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hFFf/I7OmNB1iP6mX2gZVu9hghrkWm6aJdXE7Gdqwjk9tmTDffBQCilp9GNO0FZLA
	 QJzxXqx5/JYuey0MVrOjzb42omZGluTLCkbo6Rfl8Ox1MCTY9hjaRt8fC5XRzOMyMi
	 NC7/xauTvl0rzyrAXY97H7u+OhhF2SSaxjPxEQlo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@bacik.io>,
	Tejun Heo <tj@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 257/336] kernfs: deactivate a new node before publishing its id
Date: Mon, 21 Dec 2026 16:53:18 +0100
Message-ID: <20261221155109.345336484@linuxfoundation.org>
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

[ Upstream commit 868e8aec9a0658d8f0e466a81bddfdc5ea4aafa0 ]

kernfs_find_and_get_node_by_id() can return a node that is still being
initialized, although it must fail for one that was never activated.

Commit c25491747b21 ("kernfs: Add KERNFS_REMOVING flags") made it test
kn->active instead of KERNFS_ACTIVATED. The flag is clear in a zeroed
node, but an active count of zero reads as active, and
__kernfs_new_node() only sets KN_DEACTIVATED_BIAS after the node is in
the idr and has its reference count.

Fix by setting kn->active before the node is added to the idr.

Fixes: c25491747b21 ("kernfs: Add KERNFS_REMOVING flags")
Signed-off-by: Josef Bacik <josef@bacik.io>
Link: https://patch.msgid.link/20261202-b4-kernfs-new-node-v1-1-25b4eb0468a2@bacik.io
Acked-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/kernfs/dir.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 374eaa95ec3a7..7ec2822f31f88 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -642,6 +642,9 @@ static struct kernfs_node *__kernfs_new_node(struct kernfs_root *root,
 	if (!kn)
 		goto err_out1;
 
+	/* must be set before the idr publishes @kn to lookups by id */
+	atomic_set(&kn->active, KN_DEACTIVATED_BIAS);
+
 	idr_preload(GFP_KERNEL);
 	spin_lock(&root->kernfs_idr_lock);
 	ret = idr_alloc_cyclic(&root->ino_idr, kn, 1, 0, GFP_ATOMIC);
@@ -657,7 +660,6 @@ static struct kernfs_node *__kernfs_new_node(struct kernfs_root *root,
 	kn->id = (u64)id_highbits << 32 | ret;
 
 	atomic_set(&kn->count, 1);
-	atomic_set(&kn->active, KN_DEACTIVATED_BIAS);
 	RB_CLEAR_NODE(&kn->rb);
 
 	rcu_assign_pointer(kn->name, name);
-- 
2.53.0



