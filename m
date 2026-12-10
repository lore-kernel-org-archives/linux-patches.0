Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915480;
	b=GzVyYcgVGathJzZtilVrRCu8808AV+JTqW9j0GSAvOwOexbx0bcaW5bFrD2W2pd0V26P
	 TtlQtQyKK9lf5vrFbtHhnhZ0WhvpoNaggDh6zjcJ6UQsQ2C+U8rAdIKcmGcC7sfcMgj1o
	 wzDxiUFsr7tOSb67x4zQa8jE1F0SwJuJmnQA2SjNLqlHh1NdwoOWSWzhABj6o5gUGM3WM
	 RqpG22csyTBldrJ4sGfZb0+KaIvu+ut7WiRSpPbDuVHY0qo/5jrQXL+qi+Wt+zJsSXDL3
	 Mz1n55ZiO47JBLRAu8r+13NV8eupYFHBbORlenx+EJqhMWuKUtgvre60JKNX7lYZTUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915480;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6rxqSZvdcnc/KKdZ31NoQ5hTWYSp7rqAwRUD0fHk0iw=;
	b=EtvFgVFX9sFdfwZOkTJqOwQ9HBa+IJ/7QpbXPobKEx+aa8IXXRqHLwIzrg3fKULTYpmh
	 5JNN0PzF/qYPbnqpiaTI4ofvadnZi3ig+nKjaksbnruJjeENUsNRvK01TZl3tzCRjobrh
	 /u1UbcRPtsI38to6qqz6g39mmPcaWrtpG155zk2yWpKzV2yOeluvxmTkvhbldWwVo5T9P
	 HfJD42E+GYuqYIGAObYphJSsP6Ha35ZlF3k1gTPMa68iPl690SvxQjvH47pM3OaSl30Fu
	 x3w2695kkbSzSFKgtWxKnp7lOMRkEEC8Xnr1iVTZVgUnchfdOO/zw3BEh7/GxJhQaCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0F6oetrk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C107606A31A;
	Thu, 10 Dec 2026 15:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0F6oetrk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB56A1F00936;
	Thu, 10 Dec 2026 15:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915480;
	bh=6rxqSZvdcnc/KKdZ31NoQ5hTWYSp7rqAwRUD0fHk0iw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0F6oetrkmUExM/6ygs4PdbZC0G6SIW8PbUWRZTCDFr6wpg7Ot7aIc5IBGdn00Z64n
	 iKo3Wy7Cep71dprrmXwvqgXRYVCJeIi5FpmH5YcOd1dXuwXSwBH5IVuxu1dCScB1Hr
	 ak3gFvJxeiYlrQbQ+UKzvPwPbxP1DqF5ttD6khBc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 047/502] virtiofs: fix use-after-free of fs->tag on device removal
Date: Thu, 10 Dec 2026 14:33:15 +0100
Message-ID: <20261210134024.400914764@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Miklos Szeredi <mszeredi@redhat.com>

[ Upstream commit 6df984631391616dafd9b989a3505d93ca4fd235 ]

The virtio_fs object is refcounted via its kobject, so a mount can keep it
alive well beyond the lifetime of the virtio device binding.  The tag
string, however, was allocated with devm_kmalloc() and is therefore freed
by devres_release_all() as soon as the device is unbound, i.e. right after
virtio_fs_remove() returns (see device_unbind_cleanup() in
drivers/base/dd.c).

virtio_fs_get_tree() looks up the instance, takes a kobject reference and
then drops virtio_fs_mutex before doing the sleepable part of the mount
(allocations, fuse_conn_init(), sget_fc()).  A concurrent device removal
can complete in that window:

  CPU 0 (mount)                         CPU 1 (remove)
  -------------                         --------------
  virtio_fs_get_tree()
    virtio_fs_find_instance()
    // reference taken, mutex dropped
                                        virtio_fs_remove()
                                          list_del_init(&fs->list);
                                        // driver core unbinds device
                                        // devres frees fs->tag
  virtio_fs_fill_super()
    mutex_lock(&virtio_fs_mutex);
    if (list_empty(&fs->list))
            pr_info(... fs->tag);   <-- use-after-free

The virtio_fs object itself is still valid here, only its tag has been
freed behind its back.

Fix the lifetime mismatch at the source: allocate the tag with kmalloc()
and free it from virtio_fs_ktype_release(), so that it lives exactly as
long as the object embedding it.  All probe error paths already drop the
final kobject reference, so they are covered.  Merely dropping the tag
from the error message would paper over this instance while leaving a
devres pointer embedded in an object that routinely outlives its device.

The other readers of fs->tag are unaffected: tag_show() is fenced off by
the kobject_del() in virtio_fs_remove(), the automatic KOBJ_REMOVE uevent
is emitted from __kobject_del() while the device is still bound, and both
virtio_fs_add_instance() and virtio_fs_find_instance() only walk instances
still on virtio_fs_instances.

Fixes: a62a8ef9d97d ("virtio-fs: add virtiofs filesystem")
Cc: <stable@vger.kernel.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-0328b3a1-043b-468e-8425-6a613d91b5ef
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
[ sashal: Switched devm_kmalloc() to kmalloc() for the tag and freed it in release_virtio_fs_obj() (kref-based) instead of the kobject release function, plus an added kfree(fs->tag) in the probe error path. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/virtio_fs.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index d78ad4cc4fc94..b29512e330976 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -165,6 +165,7 @@ static void release_virtio_fs_obj(struct kref *ref)
 {
 	struct virtio_fs *vfs = container_of(ref, struct virtio_fs, refcount);
 
+	kfree(vfs->tag);
 	kfree(vfs->vqs);
 	kfree(vfs);
 }
@@ -299,7 +300,11 @@ static void virtio_fs_free_devs(struct virtio_fs *fs)
 	}
 }
 
-/* Read filesystem name from virtio config into fs->tag (must kfree()). */
+/*
+ * Read filesystem name from virtio config into fs->tag.  Freed by
+ * release_virtio_fs_obj() so that it stays valid for as long as the
+ * virtio_fs object itself, which may outlive the virtio device.
+ */
 static int virtio_fs_read_tag(struct virtio_device *vdev, struct virtio_fs *fs)
 {
 	char tag_buf[sizeof_field(struct virtio_fs_config, tag)];
@@ -315,7 +320,7 @@ static int virtio_fs_read_tag(struct virtio_device *vdev, struct virtio_fs *fs)
 		end = &tag_buf[sizeof(tag_buf)];
 
 	len = end - tag_buf;
-	fs->tag = devm_kmalloc(&vdev->dev, len + 1, GFP_KERNEL);
+	fs->tag = kmalloc(len + 1, GFP_KERNEL);
 	if (!fs->tag)
 		return -ENOMEM;
 	memcpy(fs->tag, tag_buf, len);
@@ -958,6 +963,7 @@ static int virtio_fs_probe(struct virtio_device *vdev)
 
 out:
 	vdev->priv = NULL;
+	kfree(fs->tag);
 	kfree(fs);
 	return ret;
 }
-- 
2.53.0



