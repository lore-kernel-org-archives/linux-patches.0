Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439874;
	b=LsAiaN99fDCMpqc7zHQPEVB56nAlgf4sp7nBSQ5Lc7qSAbxgASFGNYvxTJ3ckOmQoSCX
	 jdIS3MkjzFH53v+A6rVoO3vnkC51E3LSeDgfs4E/MXU3heoK7xGgrCZeZQRYBarWhejHU
	 j7pW97efeeFH4BDNgebhUHzLCcTZRMl+rivKtL9WBt7t52jCA7LcpKaM+68FxoqlJu5nm
	 rwJz1UXOjdU79YQVcpdRfWjib3riY2OHyz2WhoReixLZSg6h2QZu6k4yK67oFi09EZE0w
	 Tbrpiq+hbgKT9AnL2oDQuyuTvEZBPdRtjRdxArOgS2Jrfp94Px5+00cPU31adhq+Dnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nk/nCL6AA5ufUMRHd1zRzAE+QYpdsjWB06+rjBdF5D0=;
	b=2U4VMjbKN/v64rjwb0F33BKRzueNTvWXWtmnpAFB5hKVvH6TBZRt6JIPDRJ1NsTLWght
	 bK7Qo3IgJXYjBlkWImDQaINtGxtw7CMERY3wYq4DsQ+CP5Gq07SeSiR5rgPjCJDtbOvKX
	 a9U34KLx+wQ+MTSQNskYfpqFxNvpfaUEbv4tTTxZGraH3eDbtbqWc52SNAYSFthySPflO
	 saYSKsT+xVgd+BeaSDbLtyTo9BiktfMjBNA1awDBGFttJVCm5q9bDzDs6XRZud4w6JzbZ
	 tJT1zZoTfp3w221n9IXgaA2wv4hXOn9tXtIBEb7fmvgOTxPCJIKzefAgP2PMPX0kw2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="pi/Ju9Zo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9428606A31D;
	Wed, 16 Dec 2026 16:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pi/Ju9Zo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 355731F00936;
	Wed, 16 Dec 2026 16:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439874;
	bh=Nk/nCL6AA5ufUMRHd1zRzAE+QYpdsjWB06+rjBdF5D0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pi/Ju9Zot+c4QnIOiVu5J8/JSxx8p0E4b7oiyRoZvwXlZ+UDEfM+UrArWEYcGavvQ
	 ubDYsI1ky+BdsQvbx6GnFEIWT1qr06xZ12/b7BZaqVtgZfh05QYirM5c/3MvtVrUIR
	 sDSMLX2zyEAmrFxFVhwpyHY9BMo2Zg0m0dO7ke8w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+3857e9743aa17a4cd369@syzkaller.appspotmail.com,
	Jiayi Zhang <zhangjiayi1014@gmail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.18 853/986] selinux: read the inode SID once in selinux_inode_permission()
Date: Wed, 16 Dec 2026 15:51:52 +0100
Message-ID: <20261216145349.372493380@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Jiayi Zhang <zhangjiayi1014@gmail.com>

commit 8dfe78633ca298f3917c927019fbdd0d6381d431 upstream.

selinux_inode_permission() reads isec->sid without isec->lock. On an
AVD cache miss it reads it three times: in task_avdcache_search(), for
avc_has_perm_noaudit(), and in task_avdcache_update(), which stores it
as the key of the new cache entry. If the SID changes between the
second and the third read, the new entry pairs the new SID with the
decision computed for the old SID.

The SID of an inode in use changes when selinux_task_to_inode() stores
the task's current SID in its /proc/<pid> inodes, which pid_revalidate()
does on every lookup; when a directory is relabeled through setxattr;
and when an invalidated label is reloaded. For example, task A walks
through /proc/<pid> of task B while B executes a program with a domain
transition, and a lookup of /proc/<pid> by another thread stores B's
new SID between A's two reads. A's cache then holds the decision for
B's old SID under B's new SID. /proc/<pid> is a directory, the only
class the cache holds, so A's later checks on directories with B's new
SID use that decision until newer entries replace it, the policy
sequence number changes, or A's own SID changes. Children that A forks
in the meantime inherit the entry.

KCSAN reports the unlocked accesses:

  BUG: KCSAN: data-race in selinux_inode_permission / selinux_task_to_inode

  write to 0xffff88810d82b7d4 of 4 bytes by task 4030 on cpu 0:
   selinux_task_to_inode+0x160/0x1a0 security/selinux/hooks.c:4740
   security_task_to_inode+0x39/0x50 security/security.c:3374
   pid_update_inode fs/proc/base.c:2035 [inline]
   pid_revalidate+0x82/0xb0 fs/proc/base.c:2057
   ...

  read to 0xffff88810d82b7d4 of 4 bytes by task 4029 on cpu 1:
   selinux_inode_permission+0x3e6/0x740 security/selinux/hooks.c
   security_inode_permission+0x73/0xb0 security/security.c:1865
   inode_permission+0x1e3/0x3c0 fs/namei.c:661
   ...

Read isec->sid and isec->sclass once, with READ_ONCE(), and pass the
values to the cache search, the AVC check, the cache update and the
audit record. Mark the stores of the SID and the class on inodes that
may be in use with WRITE_ONCE(). The two values do not need to be read
together under isec->lock: only directories are cached, and the class
of a directory is SECCLASS_DIR once its label is initialized.

Cc: stable@vger.kernel.org
Fixes: 5d7ddc59b3d8 ("selinux: reduce path walk overhead")
Reported-by: syzbot+3857e9743aa17a4cd369@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b118362.8e3793c5.1bab8b.1377.GAE@google.com/
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/selinux/hooks.c |   66 +++++++++++++++++++++++++++--------------------
 1 file changed, 39 insertions(+), 27 deletions(-)

--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -1446,7 +1446,8 @@ static int inode_doinit_with_dentry(stru
 		goto out_unlock;
 
 	if (isec->sclass == SECCLASS_FILE)
-		isec->sclass = inode_mode_to_security_class(inode->i_mode);
+		WRITE_ONCE(isec->sclass,
+			   inode_mode_to_security_class(inode->i_mode));
 
 	sbsec = selinux_superblock(inode->i_sb);
 	if (!(sbsec->flags & SE_SBINITIALIZED)) {
@@ -1590,7 +1591,7 @@ out:
 			goto out_unlock;
 		}
 		isec->initialized = LABEL_INITIALIZED;
-		isec->sid = sid;
+		WRITE_ONCE(isec->sid, sid);
 	}
 
 out_unlock:
@@ -1601,7 +1602,7 @@ out_invalid:
 	spin_lock(&isec->lock);
 	if (isec->initialized == LABEL_PENDING) {
 		isec->initialized = LABEL_INVALID;
-		isec->sid = sid;
+		WRITE_ONCE(isec->sid, sid);
 	}
 	spin_unlock(&isec->lock);
 	return 0;
@@ -3129,16 +3130,16 @@ static int selinux_inode_follow_link(str
 }
 
 static noinline int audit_inode_permission(struct inode *inode,
+					   u32 isid, u16 sclass,
 					   u32 perms, u32 audited, u32 denied,
 					   int result)
 {
 	struct common_audit_data ad;
-	struct inode_security_struct *isec = selinux_inode(inode);
 
 	ad.type = LSM_AUDIT_DATA_INODE;
 	ad.u.inode = inode;
 
-	return slow_avc_audit(current_sid(), isec->sid, isec->sclass, perms,
+	return slow_avc_audit(current_sid(), isid, sclass, perms,
 			    audited, denied, result, &ad);
 }
 
@@ -3160,20 +3161,21 @@ static inline void task_avdcache_reset(s
 /**
  * task_avdcache_search - Search the task's AVD cache
  * @tsec: the task's security state
- * @isec: the inode to search for in the cache
+ * @isid: the inode SID to search for in the cache
+ * @sclass: the inode security class, only SECCLASS_DIR is cached
  * @avdc: matching avd cache entry returned to the caller
  *
- * Search @tsec for a AVD cache entry that matches @isec and return it to the
+ * Search @tsec for an AVD cache entry that matches @isid and return it to the
  * caller via @avdc.  Returns 0 if a match is found, negative values otherwise.
  */
 static inline int task_avdcache_search(struct task_security_struct *tsec,
-				       struct inode_security_struct *isec,
+				       u32 isid, u16 sclass,
 				       struct avdc_entry **avdc)
 {
 	int orig, iter;
 
 	/* focused on path walk optimization, only cache directories */
-	if (isec->sclass != SECCLASS_DIR)
+	if (sclass != SECCLASS_DIR)
 		return -ENOENT;
 
 	if (unlikely(current_sid() != tsec->avdcache.sid ||
@@ -3184,7 +3186,7 @@ static inline int task_avdcache_search(s
 
 	orig = iter = tsec->avdcache.dir_spot;
 	do {
-		if (tsec->avdcache.dir[iter].isid == isec->sid) {
+		if (tsec->avdcache.dir[iter].isid == isid) {
 			/* cache hit */
 			tsec->avdcache.dir_spot = iter;
 			*avdc = &tsec->avdcache.dir[iter];
@@ -3199,26 +3201,27 @@ static inline int task_avdcache_search(s
 /**
  * task_avdcache_update - Update the task's AVD cache
  * @tsec: the task's security state
- * @isec: the inode associated with the cache entry
+ * @isid: the inode SID associated with the cache entry
+ * @sclass: the inode security class
  * @avd: the AVD to cache
  *
  * Update the AVD cache in @tsec with the @avd info associated
- * with @isec.
+ * with @isid and @sclass.
  */
 static inline void task_avdcache_update(struct task_security_struct *tsec,
-					struct inode_security_struct *isec,
+					u32 isid, u16 sclass,
 					struct av_decision *avd)
 {
 	int spot;
 
 	/* focused on path walk optimization, only cache directories */
-	if (isec->sclass != SECCLASS_DIR)
+	if (sclass != SECCLASS_DIR)
 		return;
 
 	/* update cache */
 	spot = (tsec->avdcache.dir_spot + 1) & (TSEC_AVDC_DIR_SIZE - 1);
 	tsec->avdcache.dir_spot = spot;
-	tsec->avdcache.dir[spot].isid = isec->sid;
+	tsec->avdcache.dir[spot].isid = isid;
 	tsec->avdcache.dir[spot].avd = *avd;
 	tsec->avdcache.permissive_neveraudit =
 		(avd->flags == (AVD_FLAGS_PERMISSIVE|AVD_FLAGS_NEVERAUDIT));
@@ -3235,7 +3238,8 @@ static inline void task_avdcache_update(
 static int selinux_inode_permission(struct inode *inode, int requested)
 {
 	int mask;
-	u32 perms;
+	u32 perms, isid;
+	u16 sclass;
 	u32 sid = current_sid();
 	struct task_security_struct *tsec;
 	struct inode_security_struct *isec;
@@ -3257,9 +3261,17 @@ static int selinux_inode_permission(stru
 	isec = inode_security_rcu(inode, requested & MAY_NOT_BLOCK);
 	if (IS_ERR(isec))
 		return PTR_ERR(isec);
+
+	/*
+	 * isec->sid can change under us (relabel, /proc/<pid> revalidation);
+	 * read it once so the AVC check, the cache and the audit record
+	 * all use the same SID.
+	 */
+	isid = READ_ONCE(isec->sid);
+	sclass = READ_ONCE(isec->sclass);
 	perms = file_mask_to_av(inode->i_mode, mask);
 
-	rc = task_avdcache_search(tsec, isec, &avdc);
+	rc = task_avdcache_search(tsec, isid, sclass, &avdc);
 	if (likely(!rc)) {
 		/* Cache hit. */
 		avdp = &avdc->avd;
@@ -3269,9 +3281,8 @@ static int selinux_inode_permission(stru
 			rc = -EACCES;
 	} else {
 		/* Cache miss. */
-		rc = avc_has_perm_noaudit(sid, isec->sid, isec->sclass,
-					  perms, 0, avdp);
-		task_avdcache_update(tsec, isec, avdp);
+		rc = avc_has_perm_noaudit(sid, isid, sclass, perms, 0, avdp);
+		task_avdcache_update(tsec, isid, sclass, avdp);
 	}
 
 	audited = avc_audit_required(perms, avdp, rc,
@@ -3280,7 +3291,8 @@ static int selinux_inode_permission(stru
 	if (likely(!audited))
 		return rc;
 
-	rc2 = audit_inode_permission(inode, perms, audited, denied, rc);
+	rc2 = audit_inode_permission(inode, isid, sclass, perms, audited,
+				     denied, rc);
 	if (rc2)
 		return rc2;
 
@@ -3496,8 +3508,8 @@ static void selinux_inode_post_setxattr(
 
 	isec = backing_inode_security(dentry);
 	spin_lock(&isec->lock);
-	isec->sclass = inode_mode_to_security_class(inode->i_mode);
-	isec->sid = newsid;
+	WRITE_ONCE(isec->sclass, inode_mode_to_security_class(inode->i_mode));
+	WRITE_ONCE(isec->sid, newsid);
 	isec->initialized = LABEL_INITIALIZED;
 	spin_unlock(&isec->lock);
 }
@@ -3665,8 +3677,8 @@ static int selinux_inode_setsecurity(str
 		return rc;
 
 	spin_lock(&isec->lock);
-	isec->sclass = inode_mode_to_security_class(inode->i_mode);
-	isec->sid = newsid;
+	WRITE_ONCE(isec->sclass, inode_mode_to_security_class(inode->i_mode));
+	WRITE_ONCE(isec->sid, newsid);
 	isec->initialized = LABEL_INITIALIZED;
 	spin_unlock(&isec->lock);
 	return 0;
@@ -4709,8 +4721,8 @@ static void selinux_task_to_inode(struct
 	u32 sid = task_sid_obj(p);
 
 	spin_lock(&isec->lock);
-	isec->sclass = inode_mode_to_security_class(inode->i_mode);
-	isec->sid = sid;
+	WRITE_ONCE(isec->sclass, inode_mode_to_security_class(inode->i_mode));
+	WRITE_ONCE(isec->sid, sid);
 	isec->initialized = LABEL_INITIALIZED;
 	spin_unlock(&isec->lock);
 }


