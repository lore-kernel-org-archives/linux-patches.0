Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914769;
	b=mYGaGZgNWGal0S2mNlkygJCKCm7hcU7zTUNjfmjEzTXJJKkz0czYEMABPCNJK2HqguN6
	 yXlnWTPkTSlc9+xW/OXvErZ7bTtzhii7NiBYP0lf7ndcpOiG12fk/0+tc/G3D4ng6S2jT
	 3u3coynYyfS91Nizmlu2U2OQxY/UJOq2zxs555D09Raa/mI/5iZmZDPEv1oUeASuQ+F7e
	 0OmOqXEJq2BbPNbvzU9pEhy94lWxbKQbfcBS6yXIeofS6yL67M+/YJMNNfJyLCARbfYUq
	 HCEycC48jb+UkfimAkpByzQaMZNZCacqvIup0tAtW+t/ES0oO+LkfBtSjFs+UejBxEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914769;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=haZBt5e9rWMmSF9Y+SQS4Izr5E0ODPdZbbRWfcoY+b0=;
	b=TDpxbrSE0WerzIzS+s2tVrq2UJ/SiCrM0FDcRJzLxw2IPsQgRVQybUV+N0T1l9uFZiOc
	 +0UkihOvh4y2WN8nxx1kWzpfyVLIZzffyJcbi/UJpDmwANzV+ihUjcGS+FhfyZcGoqvSE
	 ibDWaZBf2asC4V5gBdQwcVyt5TIb8nvQnKYgM5r4FvQIqBcXi5nERHaIX1QJC8YHqgds9
	 nrARq69vFkQN2kjJWy+PofCLd0peLIA0M74pocwwzzWwPzsfeWqDP+xoQPg5Wfg1v0URS
	 4zer6qx6sGexHC6UUYmow8Ra1tM5suco3XuIpiX9KUu9ls0oInFZUBpeySzlBsxQHcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k6CYj3Ln;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFC9606A31A;
	Thu, 10 Dec 2026 14:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k6CYj3Ln
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4BAF1F00A04;
	Thu, 10 Dec 2026 14:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914769;
	bh=haZBt5e9rWMmSF9Y+SQS4Izr5E0ODPdZbbRWfcoY+b0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k6CYj3LnWOJOp/SUKl7eTcTKDgV1aqduzEfA7rL4bzX2SX4SZuaQ0OSZNhSaEhjni
	 xNnt97SJcGyzSh6DlHOP/d4Bdy6xczQjAJDEFI6j5W5wKQmiTjc9bkWQiuXfhDJ5Fu
	 MfscUwzCE2I3KJ8uHmInRMUzKcn+b9DaTaOEwZ3M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Layton <jlayton@kernel.org>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 385/592] NFS: dont let delegated c/mtime stamps go backward
Date: Thu, 10 Dec 2026 14:37:36 +0100
Message-ID: <20261210134042.085080567@linuxfoundation.org>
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

From: Jeff Layton <jlayton@kernel.org>

[ Upstream commit 427d4cd8048c8e18e7d0c7d0637e7fbec9fba078 ]

With a timestamp delegation the client stamps c/mtime from its own
coarse clock. That can land before the server's fine-grained ctime the
client cached from the OPEN or SETATTR reply, e.g. on a WRITE right
after an exclusive create. The server then either rejects the times
(they don't pass dl_ctime) or can't apply the ctime, since
inode_set_ctime_deleg() never moves ctime backward. Either way the
c/mtime the client reported while holding the delegation changes
after DELEGRETURN; git t1092 over NFSv4.2 sees a stat-dirty file.

When a delegated stamp isn't after the cached ctime, use the cached
ctime + 1ns instead. Compute the stamp before storing it, so lockless
readers (getattr, CB_GETATTR) never see the trailing coarse time.

Fixes: e12912d94137 ("NFSv4: Add support for delegated atime and mtime attributes")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
[ sashal: Inlined the comparison from nfs_delegated_stamp() in both existing functions, including the combined atime/mtime handler nfs_update_timestamps(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfs/inode.c | 38 +++++++++++++++++++++++---------------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
index 016c19906bf1e..a9c71ee97d50c 100644
--- a/fs/nfs/inode.c
+++ b/fs/nfs/inode.c
@@ -635,25 +635,27 @@ nfs_fattr_fixup_delegated(struct inode *inode, struct nfs_fattr *fattr)
 	}
 }
 
+/*
+ * With delegated timestamps, the client's coarse clock can trail the
+ * server's fine-grained ctime cached from an OPEN or SETATTR reply. The
+ * server won't move ctime backward when the times are returned, so a
+ * new stamp must land after the cached ctime.
+ */
 static void nfs_set_timestamps_to_ts(struct inode *inode, struct iattr *attr)
 {
 	unsigned int cache_flags = 0;
 
 	if (attr->ia_valid & ATTR_MTIME_SET) {
 		struct timespec64 ctime = inode_get_ctime(inode);
-		struct timespec64 mtime = inode_get_mtime(inode);
-		struct timespec64 now;
-		int updated = 0;
-
-		now = inode_set_ctime_current(inode);
-		if (!timespec64_equal(&now, &ctime))
-			updated |= S_CTIME;
+		struct timespec64 now = current_time(inode);
 
+		if (timespec64_compare(&now, &ctime) <= 0) {
+			now = ctime;
+			timespec64_add_ns(&now, 1);
+		}
+		inode_set_ctime_to_ts(inode, now);
 		inode_set_mtime_to_ts(inode, attr->ia_mtime);
-		if (!timespec64_equal(&now, &mtime))
-			updated |= S_MTIME;
-
-		inode_maybe_inc_iversion(inode, updated);
+		inode_maybe_inc_iversion(inode, true);
 		cache_flags |= NFS_INO_INVALID_CTIME | NFS_INO_INVALID_MTIME;
 	}
 	if (attr->ia_valid & ATTR_ATIME) {
@@ -665,18 +667,24 @@ static void nfs_set_timestamps_to_ts(struct inode *inode, struct iattr *attr)
 
 static void nfs_update_timestamps(struct inode *inode, unsigned int ia_valid)
 {
-	enum file_time_flags time_flags = 0;
 	unsigned int cache_flags = 0;
 
 	if (ia_valid & ATTR_MTIME) {
-		time_flags |= S_MTIME | S_CTIME;
+		struct timespec64 ctime = inode_get_ctime(inode);
+		struct timespec64 now = current_time(inode);
+
+		if (timespec64_compare(&now, &ctime) <= 0) {
+			now = ctime;
+			timespec64_add_ns(&now, 1);
+		}
+		inode_set_ctime_to_ts(inode, now);
+		inode_set_mtime_to_ts(inode, now);
 		cache_flags |= NFS_INO_INVALID_CTIME | NFS_INO_INVALID_MTIME;
 	}
 	if (ia_valid & ATTR_ATIME) {
-		time_flags |= S_ATIME;
+		inode_update_timestamps(inode, S_ATIME);
 		cache_flags |= NFS_INO_INVALID_ATIME;
 	}
-	inode_update_timestamps(inode, time_flags);
 	NFS_I(inode)->cache_validity &= ~cache_flags;
 }
 
-- 
2.53.0



