Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869216;
	b=5kHsxxwwd92k+n2T8D4XkFM3w8veoE9rfS9zkj+Z2mWJL7op0Km7QGRvcPmgfbzPY96n
	 YGP0spAfDrdr0J1WVQMbxYWeLe9nKFLDtoyNZtedsiCF9J2uwhN0PKqab1rLZsiRoaLaS
	 YfAmhkquL6Mnh+W0eREDS9eDET+aOydhkzlR50lnK1OKJDDKvKjHSQuOLgwh74DlXLlGv
	 CW6S/cAwy0YaQSUCbAip62e+F2sBrRw5UyoUTRo5zTHEU1GEKHSp36WchxCvsbO6mKGEv
	 dCtgcBVy5la0c8Z6Ocsa5Q5OwU9O2Hb81xuBHE882/wYg1aNa0Zm1ZzykhW5BxBzZsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iq8rswkzJlgAJ+oGMmvwtSqPqJzKvKhCN5TjOV3bny0=;
	b=ifiRHaa3BvKU9+Yc2mpcAz6ZlwzgX/nsYo3PDnKAUOs9GNl9IwdDV+zjrozjNV8bI27r
	 xavys+fHBsCRT+twaA6A184uo/cj20RPm1iTBqqs6IawSim16BiXFcyO5B40lJx2Hekb/
	 eSkeWwOR4mtij6vnwjVXYc6eO4z3N3nGq0giJMDlrQRuTFAkPcawTz/Z8qgRWobnRoKXl
	 lpykA8c7PdE6X10paC76hIf+k6a/9reMGr8j9vsObzb8mZ8sXK7zjvsM8dTmYsyzbPWHH
	 HbldMaoClx19NeA3NqG6blO9odsNDEnEIgC3U+rXtz8fQy6r2/BIiOzZTNOUi/EQM+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ks3k9yvx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43BE8606A31A;
	Mon, 21 Dec 2026 16:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ks3k9yvx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 918891F000D9;
	Mon, 21 Dec 2026 16:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869216;
	bh=iq8rswkzJlgAJ+oGMmvwtSqPqJzKvKhCN5TjOV3bny0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ks3k9yvxpyJy5U6LBFtjw6+YSRU7zYuX+32PiYhjRiX3jg9YpZ+bK/rUCk28rWzj9
	 5MgF3ttrjAbkmL53UQaUWY9Gwr4ueGZcWoTO1RVCUtWE7CQ6i6DIdIn5JO1LiI4tDi
	 ooBKfbiY3jT+XODZGWA0HNwWTbFCekgW2AHt/CaQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christian Brauner <brauner@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 306/359] kernfs: fix a race on the count of mmapped files
Date: Mon, 21 Dec 2026 16:53:26 +0100
Message-ID: <20261221155113.146390015@linuxfoundation.org>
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

From: Andrew Morton <akpm@linux-foundation.org>

[ Upstream commit 98ef9df1c031b231e7ac141de8385af59f448d59 ]

kernfs can leave a file mapped after the file has been removed.  A
process which has mmapped a sysfs binary attribute keeps access to the
memory behind it after the driver has removed the attribute, where it
should get SIGBUS.  The same race can also fire the WARN_ON_ONCE() at
the end of kernfs_drain_open_files().

It is unlikely to be hit: two processes have to mmap or close the same
file at the same moment, and the window is a few instructions wide.  I
know of no report from the field.  KCSAN reports the race.  With a delay
added in the window, the mapping stayed readable after removal in 20
attempts out of 20, and the other ordering fired the WARN_ON_ONCE().
With this patch the same tests get SIGBUS and no warning.

The cause: kernfs_open_node->nr_mmapped counts the mmapped open files of
a node, and kernfs_should_drain_open_files() uses it to decide whether a
node which is being removed has anything to unmap.  kernfs_fop_mmap()
increments it holding only that file's of->mutex, while close and drain
decrement it under the hashed open file mutex.  These are plain
increments and decrements under different locks, so an update can be
lost.  A lost increment leaves the count at zero with a file still
mapped, and removal skips the unmap.  A lost decrement leaves it above
zero forever, and the drain finds nothing to do and warns.

Make the count atomic.  Taking the open file mutex in kernfs_fop_mmap()
would also do, but that nests it inside of->mutex and mmap_lock, which
nothing does today.

Fixes: bdb2fd7fc56e ("kernfs: Skip kernfs_drain_open_files() more aggressively")
Cc: Christian Brauner <brauner@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Tejun Heo <tj@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Link: https://patch.msgid.link/5b475a8cf2754be4ac84cff41030c097.1@linux-foundation.org
Acked-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Acked-by: Tejun Heo <tj@kernel.org>
Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>
Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/kernfs/file.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/fs/kernfs/file.c b/fs/kernfs/file.c
index f2c59b7e703fe..5f764190e8f2e 100644
--- a/fs/kernfs/file.c
+++ b/fs/kernfs/file.c
@@ -23,7 +23,8 @@ struct kernfs_open_node {
 	atomic_t		event;
 	wait_queue_head_t	poll;
 	struct list_head	files; /* goes through kernfs_open_file.list */
-	unsigned int		nr_mmapped;
+	/* incremented by mmap, which does not hold the open file mutex */
+	atomic_t		nr_mmapped;
 	unsigned int		nr_to_release;
 };
 
@@ -502,7 +503,7 @@ static int kernfs_fop_mmap(struct file *file, struct vm_area_struct *vma)
 	rc = 0;
 	if (!of->mmapped) {
 		of->mmapped = true;
-		of_on(of)->nr_mmapped++;
+		atomic_inc(&of_on(of)->nr_mmapped);
 		of->vm_ops = vma->vm_ops;
 	}
 	vma->vm_ops = &kernfs_vm_ops;
@@ -594,7 +595,7 @@ static void kernfs_unlink_open_file(struct kernfs_node *kn,
 				on->nr_to_release--;
 		}
 		if (of->mmapped)
-			on->nr_mmapped--;
+			atomic_dec(&on->nr_mmapped);
 		list_del(&of->list);
 	}
 
@@ -801,7 +802,7 @@ bool kernfs_should_drain_open_files(struct kernfs_node *kn)
 
 	rcu_read_lock();
 	on = rcu_dereference(kn->attr.open);
-	ret = on && (on->nr_mmapped || on->nr_to_release);
+	ret = on && (atomic_read(&on->nr_mmapped) || on->nr_to_release);
 	rcu_read_unlock();
 
 	return ret;
@@ -826,14 +827,14 @@ void kernfs_drain_open_files(struct kernfs_node *kn)
 		if (of->mmapped) {
 			unmap_mapping_range(inode->i_mapping, 0, 0, 1);
 			of->mmapped = false;
-			on->nr_mmapped--;
+			atomic_dec(&on->nr_mmapped);
 		}
 
 		if (kn->flags & KERNFS_HAS_RELEASE)
 			kernfs_release_file(kn, of);
 	}
 
-	WARN_ON_ONCE(on->nr_mmapped || on->nr_to_release);
+	WARN_ON_ONCE(atomic_read(&on->nr_mmapped) || on->nr_to_release);
 	mutex_unlock(mutex);
 }
 
-- 
2.53.0



