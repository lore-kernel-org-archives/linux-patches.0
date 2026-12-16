Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441594;
	b=UEysNVvSCs64BZb5Z9MIYZuiwywa0+d0WS6QDXPVflsQudzngmLX+Kl7pwMrN/qcKLXW
	 XDoRqjzHavBqy+GRDxVbS4T1pDsJix8NhbPNYIkC44qKTviQ1K+9C30wZuG9pskDKdoVY
	 daQxeIS/p6StcAJ5SloDB3eisA42iWwuPp/F9hs2PLxfcHHXwDg6YNJIhRqbiYheckAWc
	 OzZ+ArBRoxEAY1VBLhOMAdxp6B67faUz4wHlyZVMjcs1DjqAK1tkz7g+jmBOD1dEKy9ks
	 o/1JUU562MYJzuj1QiXEgiCHW514PMREix5/t1OYQOUTk1ccEKz+kDxA25EYU1AbfCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441594;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QkChJvaTu98/kJofcp3HXUnXXrnbmorh2K9EsPUgU0k=;
	b=4sQL2cPeuXne4QO/QvwFCeioVZCqtZ0YPeLqDxSEbbHd2vceCoiv4nP0BgneiteFOCFg
	 XNjAErhWnBE59DsBGCV7LQjrdYkDoJQRDJ2vLWMTgSSnhqf3Ijpf8Oz07Sg0dGEIkgv1c
	 P75O3oaPo2o9xSmyWh98oIn31SdBhoq/oXQM/l17rt/G75Yf2g8RWI+1gfuF/TU3PwvOW
	 PNdpNl4fuIUEXabE+nCPV1kixWUJvFUKl0kmEsmeyEI4XfQ6FRfC25jA7NxNziZsiLT9H
	 3Zoji4zKKUIljoVtyiUSFYRLKMUqyzWvz7zS5K+BwV/ggGfSa4C4fNgJz7inSljd8kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OQr7H9Mz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7BB606A31D;
	Wed, 16 Dec 2026 17:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OQr7H9Mz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B25391F00936;
	Wed, 16 Dec 2026 17:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441594;
	bh=QkChJvaTu98/kJofcp3HXUnXXrnbmorh2K9EsPUgU0k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OQr7H9MzltrTUQIcPfNFmQnHw0NdzOa5kNyrdhgTAp4Siz7vkHUoup/SDvcXDkR3s
	 LpWCeKV/uOZ+tKWFV2iz/2ogPpkIgvzWvAPeY9h+WyJitIufSk7gi15LDTRqYryNYJ
	 vI+/q00y3sDbqp+eedQght9hQRT7aN2KNPFrs54k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 481/747] bpf: Destroy inode storage after an RCU grace period
Date: Wed, 16 Dec 2026 15:49:11 +0100
Message-ID: <20261216145318.999730880@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: retained the gfp_flags argument and task_free hook that upstream had removed ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/bpf_lsm.h        |  4 ++--
 kernel/bpf/bpf_inode_storage.c | 40 +++++++++++++++++++---------------
 security/bpf/hooks.c           |  2 +-
 3 files changed, 25 insertions(+), 21 deletions(-)

diff --git a/include/linux/bpf_lsm.h b/include/linux/bpf_lsm.h
index 625f4926da534..ceb6d0d9bc74d 100644
--- a/include/linux/bpf_lsm.h
+++ b/include/linux/bpf_lsm.h
@@ -44,7 +44,7 @@ static inline struct bpf_storage_blob *bpf_inode(
 
 extern const struct bpf_func_proto bpf_inode_storage_get_proto;
 extern const struct bpf_func_proto bpf_inode_storage_delete_proto;
-void bpf_inode_storage_free(struct inode *inode);
+void bpf_inode_storage_free(void *inode_security);
 
 void bpf_lsm_find_cgroup_shim(const struct bpf_prog *prog, bpf_func_t *bpf_func);
 
@@ -76,7 +76,7 @@ static inline struct bpf_storage_blob *bpf_inode(
 	return NULL;
 }
 
-static inline void bpf_inode_storage_free(struct inode *inode)
+static inline void bpf_inode_storage_free(void *inode_security)
 {
 }
 
diff --git a/kernel/bpf/bpf_inode_storage.c b/kernel/bpf/bpf_inode_storage.c
index 564ba5f414f57..6f326a617f74e 100644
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
 
 	rcu_read_lock();
 
@@ -90,14 +85,16 @@ static long bpf_fd_inode_storage_update_elem(struct bpf_map *map, void *key,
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
 					 value, map_flags, GFP_ATOMIC);
 	return PTR_ERR_OR_ZERO(sdata);
@@ -130,29 +127,35 @@ BPF_CALL_5(bpf_inode_storage_get, struct bpf_map *, map, struct inode *, inode,
 	   void *, value, u64, flags, gfp_t, gfp_flags)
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
 			BPF_NOEXIST, gfp_flags);
 		return IS_ERR(sdata) ? (unsigned long)NULL :
 					     (unsigned long)sdata->data;
@@ -168,8 +171,9 @@ BPF_CALL_2(bpf_inode_storage_delete,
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
index aa1c7915ed225..8e8ae3dd0a41c 100644
--- a/security/bpf/hooks.c
+++ b/security/bpf/hooks.c
@@ -14,7 +14,7 @@ static struct security_hook_list bpf_lsm_hooks[] __ro_after_init = {
 	LSM_HOOK_INIT(NAME, bpf_lsm_##NAME),
 	#include <linux/lsm_hook_defs.h>
 	#undef LSM_HOOK
-	LSM_HOOK_INIT(inode_free_security, bpf_inode_storage_free),
+	LSM_HOOK_INIT(inode_free_security_rcu, bpf_inode_storage_free),
 	LSM_HOOK_INIT(task_free, bpf_task_storage_free),
 };
 
-- 
2.53.0



