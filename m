Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910483;
	b=kGp4A6S24vd8DyS1u2j8zv/VYPnLSDv3NZmTz/XHZcOqoj+89tdk/kuSmg2meuCjm0oC
	 8XAqLAnK69yK1y5rDIdGGXQ4z2+7W3MPCMVuDVGeNdMEFxeg7/P2kHqar30gLX/ReDMZx
	 cgdIQ2lgFjb4qYyK61qAa+Ra8lsDRbU7wDJGeAgpWe0Ark257v2qRriS7dn7gm94OEN1E
	 X+r5NUGavut4bAkygmhO9U2qrp66iR0VvYI3TrngGogVZqIKbmcuoN6Dwz0N5xkXm9GhW
	 gVmcCnLTF8x/e5642qQ6+vtPMRYQ55Ahsqff2opjzrWnfU3hLyhVVB70sYfAdRHD1Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910483;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D6pP9HBRnlco74BKmS4ATvGy+sUQpl8axeBeiNV3I1s=;
	b=pHwIP0BaFgqupRJnLPzsuBbeEx2jvIuzQrJQLKm6GjCL8PpRELRmlTutBp+42pw8CwA8
	 LijilWx/dN5eDIjzAgE05LP/A6vZ12OKrX3W2vXMyW7Kx9uhsTJJDIqlWSPw/mu3J9+o+
	 fIJoiNtUqiP0i78gmS1Vn41vtEh6gA3kGmTgBIxMy1ekLmN5uy6Hu2jURCMQiw4d5tVAJ
	 U/rDqWUaHC3zZTNynD54Rk+KhUYO6OZpGix24q5Q+lQQm82X+RZk6P7gCDkZaew9FTi4p
	 iMupdN7/gt1YZbq4xBVlW8XYXj968fsiQV3y+kHbImUyov8nO2uarrN9nFCBFEUbltg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xWDzYRNe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794F4606A31A;
	Thu, 10 Dec 2026 13:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xWDzYRNe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0590B1F00936;
	Thu, 10 Dec 2026 13:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910483;
	bh=D6pP9HBRnlco74BKmS4ATvGy+sUQpl8axeBeiNV3I1s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xWDzYRNeuLRfNTaeLyzkOuZFmaeUgLit/cXQK8EdT4y7/eyPwzTSMwIePPvZbqDcg
	 zeLkdqtx/gKD4GPYWmxq0lK8xtZinFFjllCM7dKwIWoWpzBxYd5/2YnHM3uqjj086I
	 Hr4yNcGY6KKLqV52l8vf2gO+/VONsUJKkIBEfIXI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Akisaira <akisaira@outlook.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 7.3 130/509] fs: dont reset userspace_init_fs when PID 1 stops sharing it
Date: Thu, 10 Dec 2026 14:34:37 +0100
Message-ID: <20261210134026.810303407@linuxfoundation.org>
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

From: Christian Brauner <brauner@kernel.org>

commit 9fb0037607f869683d79501b2ed3832b676cf02e upstream.

In Android's second stage init StartPropertyService() spawns two
threads. They share PID 1's fs_struct via CLONE_FS. So they share
userspace_init_fs. Afterwards SetupMountNamespaces() calls
unshare(CLONE_NEWNS) on the main thread to create a second mount
namespace and setns()s right back into the initial mount namespace.
unshare(CLONE_NEWNS) implies CLONE_FS so PID 1 switches to a private
copy of its fs_struct.

Ever since v7.3 validate_fs_switch() notices that PID 1 stopped sharing
userspace_init_fs and resets root and pwd of userspace_init_fs to
nullfs. But it does that in place and the two property service threads
still use userspace_init_fs. So they suddenly find themselves in nullfs,
libselinux can't open /sys/fs/selinux/access anymore, every property
write is denied and init stalls.

Before commit 14adbd5341aa ("fs: stop sharing fs_struct between
init_task and pid 1") PID 1 shared init_fs with init_task. So
userspace_init_fs was init_fs and the reset was a no-op as the first
stage chroot had already updated init_fs.root.

There are a couple of fixes to not leave stale state behind but it seems
that there is legitimate userspace out there that does need this. So
stop resetting userspace_init_fs for now. I can probably rework this to
something sane but I'm not sure it's worth it. Kthreads and
usermodehelpers keep using what PID 1 left behind, just like they kept
using init_fs before PID 1 got its own fs_struct. Keep the notice
though but downgrade it to pr_info().

Fixes: 9a8e29695888 ("fs: make userspace_init_fs a dynamically-initialized pointer")
Fixes: 14adbd5341aa ("fs: stop sharing fs_struct between init_task and pid 1")
Reported-by: Akisaira <akisaira@outlook.com>
Closes: https://lore.kernel.org/TY4PR01MB14006C85EBAAA186836A6E05CA67A2@TY4PR01MB14006.jpnprd01.prod.outlook.com
Cc: stable@vger.kernel.org # v7.3+
Link: https://patch.msgid.link/20261119-work-fs-pid1_unshare-v1-2-b6a7e468bd68@kernel.org
Tested-by: Akisaira <akisaira@outlook.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/fs_struct.c | 40 +++++++++-------------------------------
 1 file changed, 9 insertions(+), 31 deletions(-)

diff --git a/fs/fs_struct.c b/fs/fs_struct.c
index 538eaaecbadf..56dc79b065bd 100644
--- a/fs/fs_struct.c
+++ b/fs/fs_struct.c
@@ -165,46 +165,24 @@ int unshare_fs_struct(void)
 EXPORT_SYMBOL_GPL(unshare_fs_struct);
 
 /*
- * PID 1 may choose to stop sharing fs_struct state with us.
- * Either via unshare(CLONE_FS) or unshare(CLONE_NEWNS). Of
- * course, PID 1 could have chosen to create arbitrary process
- * trees that all share fs_struct state via CLONE_FS. This is a
- * strong statement: We only care about PID 1 aka the thread-group
- * leader so subthread's fs_struct state doesn't matter.
+ * PID 1 may stop sharing userspace_init_fs via unshare(CLONE_FS) or
+ * unshare(CLONE_NEWNS) which implies CLONE_FS. That doesn't mean it's
+ * done with it. Android's init unshares to create a second mount
+ * namespace and setns()s right back while its threads keep sharing
+ * userspace_init_fs.
  *
- * PID 1 unsharing fs_struct state is a bug. PID 1 relies on
- * various kthreads to be able to perform work based on its
- * fs_struct state. Breaking that contract sucks for both sides.
- * So just don't bother with extra work for this. No sane init
- * system should ever do this.
- *
- * On older kernels if PID 1 unshared its filesystem state with us the
- * kernel simply used the stale fs_struct state implicitly pinning
- * anything that PID 1 had last used. Even if PID 1 might've moved on to
- * some completely different fs_struct state and might've even unmounted
- * the old root.
- *
- * This has hilarious consequences: Think continuing to dump coredump
- * state into an implicitly pinned directory somewhere. Calling random
- * binaries in the old rootfs via usermodehelpers.
- *
- * Be aggressive about this: We simply reject operating on stale
- * fs_struct state by reverting to nullfs. Every kworker that does
- * lookups after this point will fail. Every usermodehelper call will
- * fail. Tough luck but let's be kind and emit a warning to userspace.
+ * So never change userspace_init_fs behind userspace's back. Kthreads
+ * and usermodehelpers keep using what PID 1 left behind, just like
+ * they kept using init_fs before PID 1 got its own fs_struct.
  */
 static inline void validate_fs_switch(struct fs_struct *old_fs)
 {
-	might_sleep();
-
 	if (likely(current->pid != 1))
 		return;
 	/* @old_fs may be dangling but for comparison it's fine */
 	if (old_fs != userspace_init_fs)
 		return;
-	pr_warn("VFS: Pid 1 stopped sharing filesystem state\n");
-	set_fs_root(userspace_init_fs, &init_fs.root);
-	set_fs_pwd(userspace_init_fs, &init_fs.root);
+	pr_info("VFS: Pid 1 stopped sharing filesystem state\n");
 }
 
 struct fs_struct *switch_fs_struct(struct fs_struct *new_fs)
-- 
2.56.1



