Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911236;
	b=CgetCCa/uJ0SgyPct6ZmcdxSDhXKa/it3n8be3ij3d5f9izA+JRrjNl+vey4hmh8JSLn
	 qhmImmoVwTgqHbq56KW1n9uDhQG2lpr5nmG18JtwoYBB8Vt+srQ7wPbt+4J6yOPdxoa/6
	 ZtYClG/KwBfuW5AX1qPbl8CDYj0t7qiv6p0JcUndd8zin4cf6EAer91xkx1a65lHTvwnc
	 GRgcMHDkk0Rp1VF+DSHYvYZ74+XufdhtLGOzzDYNzF0jrBev1ZhF7U/mdmFNENAY07Yfn
	 BYxOzVUxA6z+HUdRWC+PyvEICzgGZZwW6gdN3wHeYLgg8boSMDsyukE+GHgzBOL5prA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911236;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LhzhHwEaUPQYv4f7BfWZdG4vmGo182e8VGFh1cbv7mA=;
	b=o14EiIQxyU2dLsZfttAkLfvIpF4SGDUKH8lP4aHSR9weBb3UpkYUfSkyT4cwTycWng/n
	 geoq9Jj7OJnxMFJxroCNdSRiDeMJ5gKwe6mT4FxzjAK4YcCFLn/tMrkR3rTXhnfQuuaCf
	 M1FlsdkdGNKKhPtjOPDCsUF3olfhVhZhgO5RKnpjPXTGRLpl5YyG7dB+zNBS832sY6MOQ
	 455O1kpfrIrpgJ92OacDnR914LpM9pjKBr5K7wMOUOEEzTNyc3D3d4DTzU+vh3BBeGp8M
	 VlXDQpvWniM8N3qyolF7yqPBaJe4/hkiIUfwMZW+6XOGipCPhBQRKTCRn7iJRCroOww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IG7om1NQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D3A2606A325;
	Thu, 10 Dec 2026 14:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IG7om1NQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78E6A1F00936;
	Thu, 10 Dec 2026 14:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911236;
	bh=LhzhHwEaUPQYv4f7BfWZdG4vmGo182e8VGFh1cbv7mA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IG7om1NQPcaiNwgyxzpvbcLRjfliI+0jwo4T/l7+mPz1WyMTvknsT1MrNZw7n2yLT
	 wnR5OjZH6zHi/BKW7kci681jZnnYTEiHp8OcVIpYUvU/05Ata00D3F7ljueaV6FX5A
	 OhlvpwuBM7BF9D1h6TM/p69p8JQ8SHtvfc/ZWecI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 367/509] bpf: Destroy inode storage after an RCU grace period
Date: Thu, 10 Dec 2026 14:38:34 +0100
Message-ID: <20261210134033.078076110@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit f6f85b59efbda05fcc03472f57012759879f9875 ]

BPF inode storage hits a use-after-free on the inode if an RCU path walk
creates an element after security_inode_free().

bpf_local_storage_destroy() expects that BPF programs and syscalls can no
longer add or delete elements. But bpf_inode_storage_free() calls it from
security_inode_free(), and an RCU path walk can still run a BPF LSM
program on that inode until a grace period has passed:

    RCU path walk                       evict()
    =============                       =======
    security_inode_permission()
                                        security_inode_free()
                                          bpf_inode_storage_free()
      bpf_inode_storage_get(F_CREATE)
        storage->owner = inode
                                        call_rcu(i_callback)

bpf_local_storage_map_free() later dereferences the stale storage->owner.

The fix used here is to destroy the storage from the
inode_free_security_rcu() hook, and to make the LSM blob its owner.

Fixes: 8ea636848aca ("bpf: Implement bpf_local_storage for inodes")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261203163706.50213-1-mason@kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/bpf_lsm.h        |  4 ++--
 kernel/bpf/bpf_inode_storage.c | 40 +++++++++++++++++++---------------
 security/bpf/hooks.c           |  2 +-
 3 files changed, 25 insertions(+), 21 deletions(-)

diff --git a/include/linux/bpf_lsm.h b/include/linux/bpf_lsm.h
index dda272d78f013..c1d15bc21db37 100644
--- a/include/linux/bpf_lsm.h
+++ b/include/linux/bpf_lsm.h
@@ -44,7 +44,7 @@ static inline struct bpf_storage_blob *bpf_inode(
 
 extern const struct bpf_func_proto bpf_inode_storage_get_proto;
 extern const struct bpf_func_proto bpf_inode_storage_delete_proto;
-void bpf_inode_storage_free(struct inode *inode);
+void bpf_inode_storage_free(void *inode_security);
 
 void bpf_lsm_find_cgroup_shim(const struct bpf_prog *prog, bpf_func_t *bpf_func);
 
@@ -82,7 +82,7 @@ static inline struct bpf_storage_blob *bpf_inode(
 	return NULL;
 }
 
-static inline void bpf_inode_storage_free(struct inode *inode)
+static inline void bpf_inode_storage_free(void *inode_security)
 {
 }
 
diff --git a/kernel/bpf/bpf_inode_storage.c b/kernel/bpf/bpf_inode_storage.c
index f9e81060c1f45..fdae59b25cd34 100644
--- a/kernel/bpf/bpf_inode_storage.c
+++ b/kernel/bpf/bpf_inode_storage.c
@@ -20,15 +20,12 @@
 
 DEFINE_BPF_STORAGE_CACHE(inode_cache);
 
+/* The owner is the blob: the inode can be freed ahead of it. */
 static struct bpf_local_storage __rcu **
 inode_storage_ptr(void *owner)
 {
-	struct inode *inode = owner;
-	struct bpf_storage_blob *bsb;
+	struct bpf_storage_blob *bsb = owner;
 
-	bsb = bpf_inode(inode);
-	if (!bsb)
-		return NULL;
 	return &bsb->storage;
 }
 
@@ -53,14 +50,12 @@ static struct bpf_local_storage_data *inode_storage_lookup(struct inode *inode,
 	return bpf_local_storage_lookup(inode_storage, smap, cacheit_lockit);
 }
 
-void bpf_inode_storage_free(struct inode *inode)
+void bpf_inode_storage_free(void *inode_security)
 {
 	struct bpf_local_storage *local_storage;
 	struct bpf_storage_blob *bsb;
 
-	bsb = bpf_inode(inode);
-	if (!bsb)
-		return;
+	bsb = inode_security + bpf_lsm_blob_sizes.lbs_inode;
 
 	rcu_read_lock_dont_migrate();
 
@@ -89,14 +84,16 @@ static long bpf_fd_inode_storage_update_elem(struct bpf_map *map, void *key,
 					     void *value, u64 map_flags)
 {
 	struct bpf_local_storage_data *sdata;
+	struct bpf_storage_blob *bsb;
 	CLASS(fd_raw, f)(*(int *)key);
 
 	if (fd_empty(f))
 		return -EBADF;
-	if (!inode_storage_ptr(file_inode(fd_file(f))))
+	bsb = bpf_inode(file_inode(fd_file(f)));
+	if (!bsb)
 		return -EBADF;
 
-	sdata = bpf_local_storage_update(file_inode(fd_file(f)),
+	sdata = bpf_local_storage_update(bsb,
 					 (struct bpf_local_storage_map *)map,
 					 value, map_flags, false);
 	return PTR_ERR_OR_ZERO(sdata);
@@ -126,29 +123,35 @@ BPF_CALL_4(bpf_inode_storage_get, struct bpf_map *, map, struct inode *, inode,
 	   void *, value, u64, flags)
 {
 	struct bpf_local_storage_data *sdata;
+	struct bpf_storage_blob *bsb;
 
 	WARN_ON_ONCE(!bpf_rcu_lock_held());
 	if (flags & ~(BPF_LOCAL_STORAGE_GET_F_CREATE))
 		return (unsigned long)NULL;
 
-	/* explicitly check that the inode_storage_ptr is not
+	if (!inode)
+		return (unsigned long)NULL;
+
+	/* explicitly check that the blob is not
 	 * NULL as inode_storage_lookup returns NULL in this case and
 	 * bpf_local_storage_update expects the owner to have a
 	 * valid storage pointer.
 	 */
-	if (!inode || !inode_storage_ptr(inode))
+	bsb = bpf_inode(inode);
+	if (!bsb)
 		return (unsigned long)NULL;
 
 	sdata = inode_storage_lookup(inode, map, true);
 	if (sdata)
 		return (unsigned long)sdata->data;
 
-	/* This helper must only called from where the inode is guaranteed
-	 * to have a refcount and cannot be freed.
+	/* This helper must only be called from places where the lifetime of the
+	 * inode is guaranteed. Either by being refcounted or by being protected
+	 * by an RCU read-side critical section.
 	 */
 	if (flags & BPF_LOCAL_STORAGE_GET_F_CREATE) {
 		sdata = bpf_local_storage_update(
-			inode, (struct bpf_local_storage_map *)map, value,
+			bsb, (struct bpf_local_storage_map *)map, value,
 			BPF_NOEXIST, false);
 		return IS_ERR(sdata) ? (unsigned long)NULL :
 					     (unsigned long)sdata->data;
@@ -164,8 +167,9 @@ BPF_CALL_2(bpf_inode_storage_delete,
 	if (!inode)
 		return -EINVAL;
 
-	/* This helper must only called from where the inode is guaranteed
-	 * to have a refcount and cannot be freed.
+	/* This helper must only be called from places where the lifetime of the
+	 * inode is guaranteed. Either by being refcounted or by being protected
+	 * by an RCU read-side critical section.
 	 */
 	return inode_storage_delete(inode, map);
 }
diff --git a/security/bpf/hooks.c b/security/bpf/hooks.c
index 7b98f5d1e2be8..7a06c2eba5348 100644
--- a/security/bpf/hooks.c
+++ b/security/bpf/hooks.c
@@ -14,7 +14,7 @@ static struct security_hook_list bpf_lsm_hooks[] __ro_after_init = {
 	LSM_HOOK_INIT(NAME, bpf_lsm_##NAME),
 	#include <linux/lsm_hook_defs.h>
 	#undef LSM_HOOK
-	LSM_HOOK_INIT(inode_free_security, bpf_inode_storage_free),
+	LSM_HOOK_INIT(inode_free_security_rcu, bpf_inode_storage_free),
 };
 
 static const struct lsm_id bpf_lsmid = {
-- 
2.53.0



