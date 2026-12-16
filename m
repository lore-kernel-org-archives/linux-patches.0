Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443616;
	b=hDQ98V4GFflo1P3UojGVa+UHEf4bN7xAMlIdWQWZC5D3JW6omY2bhsmLHGcjcuh+VAIm
	 BsQhsV6Qm/gljPqzC0O6nUCob/6FA5PLqcnA09Y1sL8bGRRWVr18hCX8HW6hbUxBXgta+
	 gG74dIbbXMN9PjldsR2dutEVCa7ldaEKvRFcu+BP1X0WNmeWomiR/iNzNALO8ZT76mzjt
	 z2AO4YdF4eDefWNk81e27roH2zJSw0ol0klObYONGb3JO2T8a70qHxb7n+t3Vzz7tWCw+
	 3GUNiyqUTdkiTSKMbkpZby4Bkozm7Jgrdw2Qd725IGqNdYOlP64EiILuldsdEk+KPWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KNitb7I3TKKA5TBFjzdsUcyzgOgurub+DPZ3Iw2H3F0=;
	b=qBrhz8688THywre5iZDTHLHv0k0wByzI559mmGe27aXGTsEf0z3zAvUQI2zU37QrLj/O
	 hNJHw7tjT2IBW7k/AvCdTwLAds7MH/lbJ/ebU3mo7o4QlLe6Nl5lyb4lmPTYyR8HGi0Ne
	 G8CZBC2xbcdHb5PvSNRucqKqlfeEyu7LpwzZ1ExaeMNuhfYFRAp0Bv+wF1KZamlpzmgIs
	 +2UEjPdHu8ft62G+WPP2YAdA1s7xRc4Qc9tUY2ANBhnW7SDSPyPVN8WcMxl92NcSQunwd
	 4AqM+FL/Q62HGyX914UsRT94Fcb+sGGkkSKV/FWUlzS5Rkoxx9ep5VsLOtf/Cp3SiOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UYWkn9ja;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4A8606A31D;
	Wed, 16 Dec 2026 17:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UYWkn9ja
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C7D51F00936;
	Wed, 16 Dec 2026 17:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443615;
	bh=KNitb7I3TKKA5TBFjzdsUcyzgOgurub+DPZ3Iw2H3F0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UYWkn9jaRMsaFsFDR+OhrpqggsCwc/poe+CAHRw+5h+a1t594L/5luNhEiT4lhY6F
	 McC9WvkEzSAzpl+NP2wlSXTuG005jEeT0d4RZofntzi8EU5683v5FE+Sk+qOLsIN2e
	 8jAOJHklfm6CvOzK3tuahJYE9f/px8qPdf5KkZAU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 411/631] bpf: Destroy inode storage after an RCU grace period
Date: Wed, 16 Dec 2026 15:49:47 +0100
Message-ID: <20261216145304.953090703@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
[ sashal: Replaced the missing inode_free_security_rcu() hook with a guarded call to bpf_inode_storage_free() in inode_free_by_rcu(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/bpf_lsm.h        |  4 ++--
 kernel/bpf/bpf_inode_storage.c | 40 +++++++++++++++++++---------------
 security/bpf/hooks.c           |  1 -
 security/security.c            |  3 +++
 4 files changed, 27 insertions(+), 21 deletions(-)

diff --git a/include/linux/bpf_lsm.h b/include/linux/bpf_lsm.h
index 4f962dccc6c50..3e7b6e2250171 100644
--- a/include/linux/bpf_lsm.h
+++ b/include/linux/bpf_lsm.h
@@ -43,7 +43,7 @@ static inline struct bpf_storage_blob *bpf_inode(
 
 extern const struct bpf_func_proto bpf_inode_storage_get_proto;
 extern const struct bpf_func_proto bpf_inode_storage_delete_proto;
-void bpf_inode_storage_free(struct inode *inode);
+void bpf_inode_storage_free(void *inode_security);
 
 void bpf_lsm_find_cgroup_shim(const struct bpf_prog *prog, bpf_func_t *bpf_func);
 
@@ -73,7 +73,7 @@ static inline struct bpf_storage_blob *bpf_inode(
 	return NULL;
 }
 
-static inline void bpf_inode_storage_free(struct inode *inode)
+static inline void bpf_inode_storage_free(void *inode_security)
 {
 }
 
diff --git a/kernel/bpf/bpf_inode_storage.c b/kernel/bpf/bpf_inode_storage.c
index 288d776f2d487..947997457dff9 100644
--- a/kernel/bpf/bpf_inode_storage.c
+++ b/kernel/bpf/bpf_inode_storage.c
@@ -21,15 +21,12 @@
 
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
 
@@ -54,14 +51,12 @@ static struct bpf_local_storage_data *inode_storage_lookup(struct inode *inode,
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
 
@@ -92,16 +87,18 @@ static long bpf_fd_inode_storage_update_elem(struct bpf_map *map, void *key,
 					     void *value, u64 map_flags)
 {
 	struct bpf_local_storage_data *sdata;
+	struct bpf_storage_blob *bsb;
 	struct fd f = fdget_raw(*(int *)key);
 
 	if (!f.file)
 		return -EBADF;
-	if (!inode_storage_ptr(file_inode(f.file))) {
+	bsb = bpf_inode(file_inode(f.file));
+	if (!bsb) {
 		fdput(f);
 		return -EBADF;
 	}
 
-	sdata = bpf_local_storage_update(file_inode(f.file),
+	sdata = bpf_local_storage_update(bsb,
 					 (struct bpf_local_storage_map *)map,
 					 value, map_flags, GFP_ATOMIC);
 	fdput(f);
@@ -139,29 +136,35 @@ BPF_CALL_5(bpf_inode_storage_get, struct bpf_map *, map, struct inode *, inode,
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
@@ -177,8 +180,9 @@ BPF_CALL_2(bpf_inode_storage_delete,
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
index 2e9c247c3a632..9275c59853209 100644
--- a/security/bpf/hooks.c
+++ b/security/bpf/hooks.c
@@ -13,7 +13,6 @@ static struct security_hook_list bpf_lsm_hooks[] __ro_after_init = {
 	LSM_HOOK_INIT(NAME, bpf_lsm_##NAME),
 	#include <linux/lsm_hook_defs.h>
 	#undef LSM_HOOK
-	LSM_HOOK_INIT(inode_free_security, bpf_inode_storage_free),
 	LSM_HOOK_INIT(task_free, bpf_task_storage_free),
 };
 
diff --git a/security/security.c b/security/security.c
index 7c17766c79d26..3312bc2130e7b 100644
--- a/security/security.c
+++ b/security/security.c
@@ -12,6 +12,7 @@
 #define pr_fmt(fmt) "LSM: " fmt
 
 #include <linux/bpf.h>
+#include <linux/bpf_lsm.h>
 #include <linux/capability.h>
 #include <linux/dcache.h>
 #include <linux/export.h>
@@ -1543,6 +1544,8 @@ static void inode_free_by_rcu(struct rcu_head *head)
 	/*
 	 * The rcu head is at the start of the inode blob
 	 */
+	if (bpf_lsm_initialized)
+		bpf_inode_storage_free(head);
 	kmem_cache_free(lsm_inode_cache, head);
 }
 
-- 
2.53.0



