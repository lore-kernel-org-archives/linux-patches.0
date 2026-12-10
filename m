Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910108;
	b=YnRW58nWDtTq+NBpcDc1IZ+9pMo2m87LJ4XO3uk36H0fMlzO2XyFIODwyrUASClP2Jl5
	 zfR46qvhulD80wNcQBrOzQRVxBCJXJ+x3JQKjbIeF9b/l9L7UrEldFNatahs4BNF2CmLQ
	 yEUkU+Ne95qi01s8dCboLKEeSGdhkNqAxYyFBHs1te98hXkt4wRsx8+GC4iNXHImzDrkh
	 eTL+ONmdPbnRi9r1iDena6Rpj1SCX/cQ/MRbH8PBs6W310iUlI+fwT8bdKiAsiXoi9DmN
	 KcKHKCv8ekAfYPpSxP44hNC0Gte9W3WYmgPGsjYZpPIrFRgKxKttevdh0+5PrppSLwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=es+slRnQAofag1P97tW1S7YvUEudW69jfkGY8f4WLuU=;
	b=NDTAKC5ltmU5Qo1uo7qHFNFEdde+/bY1RFdvgzcKMwVz7+QNovevUbAGrcyWpKRDvp31
	 0uZ5ik8qGeCQtNXs4XS1b4xdxciNVz/oTj+PKdacEkIhpOpn1rCzhYyyfjeT7p6hou3zm
	 QGzLBwwBY33jpxRWyhFYeQQS+AVjkxEJdvwZIVSfGLlDR6muokqLvNQwFSCX7jtQx7XTI
	 jvjgcm+qO15yKPF3Sl5fwX/Cxzsn+Xy5okgkPCXOAgCBItmh6y0IWLn5iShyEHuydKrsm
	 re4+uxJC/CdUveKMK8BnGDm/jvONldqElCqsbVZD29jCwMqSKJefKosZ6icpxAARM7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fbNLc9Dm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30BD606A331;
	Thu, 10 Dec 2026 13:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fbNLc9Dm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD7BD1F00A12;
	Thu, 10 Dec 2026 13:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910108;
	bh=es+slRnQAofag1P97tW1S7YvUEudW69jfkGY8f4WLuU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fbNLc9DmQ4xLCYqzSzPRb1UiU27npfn8OL9H2G9D8yng+/JQhZBD01EdAd/GMEehO
	 REtxRWsX168aG71AvOocAJ2DoRNns7KJI3/j+POi72eKkzDlCKUKyhThfPniyJaqpr
	 wcHX5h9mpHmV1LpAQ46Y6TSuu4lLiZQMjwV75Z7I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Benjamin Coddington <bcodding@redhat.com>,
	Jeff Layton <jlayton@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Salvatore Bonaccorso <carnil@debian.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 002/592] fs: Introduce FOP_ASYNC_LOCK
Date: Thu, 10 Dec 2026 14:31:13 +0100
Message-ID: <20261210134032.339913388@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Benjamin Coddington <bcodding@redhat.com>

commit 8cf9a01edc216b16b5839eb793ac544d2c97ce97 upstream.

Some lock managers (NLM, kNFSD) fastidiously avoid blocking their
kernel threads while servicing blocking locks.  If a filesystem supports
asynchronous lock requests those lock managers can use notifications to
quickly inform clients they have acquired a file lock.

Historically, only posix_lock_file() was capable of supporting asynchronous
locks so the check for support was simply file_operations->lock(), but with
recent changes in DLM, both GFS2 and OCFS2 also support asynchronous locks
and have started signalling their support with EXPORT_OP_ASYNC_LOCK.

We recently noticed that those changes dropped the checks for whether a
filesystem simply defaults to posix_lock_file(), so async lock
notifications have not been attempted for NLM and NFSv4.1+ for most
filesystems.  While trying to fix this it has become clear that testing
both the export flag combined with testing ->lock() creates quite a
layering mess.  It seems appropriate to signal support with a fop_flag.

Add FOP_ASYNC_LOCK so that filesystems with ->lock() can signal their
capability to handle lock requests asynchronously.  Add a helper for
lock managers to properly test that support.

Signed-off-by: Benjamin Coddington <bcodding@redhat.com>
Link: https://lore.kernel.org/r/3330d5a324abe2ce9c1dafe89cacdc6db41945d1.1726083391.git.bcodding@redhat.com
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Christian Brauner <brauner@kernel.org>
[Salvatore Bonaccorso: Resolve conflict in include/linux/fs.h. v6.12
already defines FOP_UNSIGNED_OFFSET as bit 5, so FOP_ASYNC_LOCK goes in
as (1 << 6), its value in v6.13.]
Signed-off-by: Salvatore Bonaccorso <carnil@debian.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/filelock.h | 5 +++++
 include/linux/fs.h       | 2 ++
 2 files changed, 7 insertions(+)

diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index bb44224c66763..c412ded9171ed 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -180,6 +180,11 @@ static inline void locks_wake_up(struct file_lock *fl)
 	wake_up(&fl->c.flc_wait);
 }
 
+static inline bool locks_can_async_lock(const struct file_operations *fops)
+{
+	return !fops->lock || fops->fop_flags & FOP_ASYNC_LOCK;
+}
+
 /* fs/locks.c */
 void locks_free_lock_context(struct inode *inode);
 void locks_free_lock(struct file_lock *fl);
diff --git a/include/linux/fs.h b/include/linux/fs.h
index fc63611ac3c6c..57a9f2e1e23ca 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -2177,6 +2177,8 @@ struct file_operations {
 #define FOP_HUGE_PAGES		((__force fop_flags_t)(1 << 4))
 /* Treat loff_t as unsigned (e.g., /dev/mem) */
 #define FOP_UNSIGNED_OFFSET	((__force fop_flags_t)(1 << 5))
+/* Supports asynchronous lock callbacks */
+#define FOP_ASYNC_LOCK		((__force fop_flags_t)(1 << 6))
 
 /* Wrap a directory iterator that needs exclusive inode access */
 int wrap_directory_iterator(struct file *, struct dir_context *,
-- 
2.53.0



