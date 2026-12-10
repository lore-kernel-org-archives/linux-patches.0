Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910480;
	b=GBXwO+Yud9Fcun+ttB8gSYeTm59m8mihD1VgmLmMc9B4hdY/dNFRj/BJPePNkcIJjX+y
	 MI5Dnv0gbGPoLzf1gV3mDtGwfnhOLZAt86rBn7aW998BpfNhrAnkJfaWirR7x4M/54pvS
	 v+lrmFKL7UHRkqJZBqdvRigHjgrtyN17CjDDFNa/Y2CToUkYso2nqYp6okkj6nINTr4yM
	 9YWxqtlW+fRr2PhL/Rf5qCaQrOa+/TBQbjHWWwSa+Oobx7vlcyL/FdiIiTU5X/u+EVWdB
	 k/hyraaYw8VHV99MsJcQ2FVSwA3VARm4ecBrXHm3DQBhS1H8Ja2jNnHwS2vEG/6Y3gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910480;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bHq/2l/QTpRMaNKmp1NSx0xKhdIs0x3i5DL12vhn/5Q=;
	b=AVocfuDCzepqLKhn9zgNpfA7l/oFYLoIO8mSbLdA2i2RQ23aeFAMOCQ99MxBsE85EUi0
	 E6gD8wZoi6aBpoYw3zOeTH9GsmGHEGgImCdlJFyqolfMl6LWHE9IJAda3952fbmi43wJC
	 BrkDnkd5qSe+khYZtVU74pvfsezQjFZb9z84GZitRrxVWP0obdVewugE16cT7In0Hk1S4
	 XGUteyGOzG1m05FDnU51j2TV1pEXgK3wSF+sixTXL9T57r/tD50DNVS9rccFcifruz3n1
	 X2keR6oLQ0TCevxYY8RKMhcc4TyHvqMK9QMmNoTaZ+3vKdony7yDXAa6F08iYerGXXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cVjSYZtH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F8A606A325;
	Thu, 10 Dec 2026 13:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cVjSYZtH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 078DB1F00A06;
	Thu, 10 Dec 2026 13:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910480;
	bh=bHq/2l/QTpRMaNKmp1NSx0xKhdIs0x3i5DL12vhn/5Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cVjSYZtH02KBOXQsCKDEBbwJmmpTnu8BOX0aMK8n6ecxUX0QJ/fkTUfBKwV81G7jH
	 nnTCqLpiqcXUC0YsqrjZGaBWLk8zPTGebSks16NY/PQnG2ihuJoGQf7+b4ebwJ93Ut
	 2Xxm73e7WjkVyXMShjelZx8aFhKf5Gng8PeSCWQU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 7.3 129/509] fs: let pivot_root() move userspace_init_fs when nobody shares it
Date: Thu, 10 Dec 2026 14:34:36 +0100
Message-ID: <20261210134026.784552615@linuxfoundation.org>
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

commit 4fed2dfd842a010252ea6237b939991007b12346 upstream.

chroot_fs_refs() only finds userspace_init_fs through the tasks that
share it. Currently that doesn't matter because validate_fs_switch()
resets userspace_init_fs to nullfs as soon as PID 1 stops sharing it.

But in the next patch we'll stop resetting userspace_init_fs and it will
keep what PID 1 left behind. If no other task shares it either a later
pivot_root() would leave kthreads and usermodehelpers behind on the old
root and keep the old root pinned. A plain umount() of the old root
would then fail with EBUSY.

Before PID 1 got its own fs_struct chroot_fs_refs() found init_fs
through the kthreads. So handle userspace_init_fs explicitly after
walking the tasks. If the walk already updated it through a task that
shares it nothing happens.

Fixes: 14adbd5341aa ("fs: stop sharing fs_struct between init_task and pid 1")
Cc: stable@vger.kernel.org # v7.3+
Link: https://patch.msgid.link/20261119-work-fs-pid1_unshare-v1-1-b6a7e468bd68@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/fs_struct.c | 32 +++++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/fs/fs_struct.c b/fs/fs_struct.c
index 34699f3b6f88..538eaaecbadf 100644
--- a/fs/fs_struct.c
+++ b/fs/fs_struct.c
@@ -53,6 +53,21 @@ static inline int replace_path(struct path *p, const struct path *old, const str
 	return 1;
 }
 
+static inline int replace_fs_paths(struct fs_struct *fs,
+				   const struct path *old_root,
+				   const struct path *new_root)
+{
+	int hits = 0;
+
+	write_seqlock(&fs->seq);
+	hits += replace_path(&fs->root, old_root, new_root);
+	hits += replace_path(&fs->pwd, old_root, new_root);
+	for (int i = 0; i < hits; i++)
+		path_get(new_root);
+	write_sequnlock(&fs->seq);
+	return hits;
+}
+
 void chroot_fs_refs(const struct path *old_root, const struct path *new_root)
 {
 	struct task_struct *g, *p;
@@ -66,20 +81,15 @@ void chroot_fs_refs(const struct path *old_root, const struct path *new_root)
 
 		task_lock(p);
 		fs = p->real_fs;
-		if (fs) {
-			int hits = 0;
-			write_seqlock(&fs->seq);
-			hits += replace_path(&fs->root, old_root, new_root);
-			hits += replace_path(&fs->pwd, old_root, new_root);
-			while (hits--) {
-				count++;
-				path_get(new_root);
-			}
-			write_sequnlock(&fs->seq);
-		}
+		if (fs)
+			count += replace_fs_paths(fs, old_root, new_root);
 		task_unlock(p);
 	}
 	read_unlock(&tasklist_lock);
+
+	/* Kernel lookups and usermodehelpers use it even if no task shares it. */
+	count += replace_fs_paths(userspace_init_fs, old_root, new_root);
+
 	while (count--)
 		path_put(old_root);
 }
-- 
2.56.1



