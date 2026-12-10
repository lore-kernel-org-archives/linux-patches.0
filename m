Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912126;
	b=Jaf/WcwBFYkgtuTJGRiLYFWO3XpDKyM5Jj7iwKJsE2doJT3+Inf5f9nCaucJDsvxqXgu
	 Lmw4VdIxoCbdnTXWCwY8tzITlMWvsYV7gDcrMVYtOYb5bjLIzNJhtkJ0sVntlNAWkbQu1
	 BBgn/TyTas4I4OrhatadDEGZPFfPbmCQHKbZX5TIax2CRq+RkinajHKJJiuZtobHE04G0
	 N1wdgEflNoVt7O4daqnQ7cySwxwbNfObIio75Kmn+2ZJYpue9eN83P3i19njoe9T36p+G
	 u16gOWcPPmlZD6T6CLOeOxWkIPCk5E3drM9tFmhIiLtYuMFt9dw6MD0NwPXslW/BgPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912126;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aW+OodYEz8475Dx+QvnC6OydEEmjTTRuabtuuqOeHQ0=;
	b=16hHlK7Jcj7dASxIieX3TF3tph21x2e6yBLR2nQHIm+Vg10DQWSZf/hycho7c8eSYwEc
	 tX6zVr4N9b6oVSBHEiJcSTwPdat7r3XvBNuZLWtnvngwXRTPUxam0xeo8ot+p0mvkcKWp
	 sXww/J3wTs82vSwXnJ6bZP0tXWzSQQHexwfQ606eh8Pn9TpkchZpfNPkoG8pH7osC2J0C
	 ascpCQ3rR4EpyEwnO7mllhcST7S629NHgmVt+X/A5dPILfSkVwbeqzO98aH3pUFYnFO8d
	 u4pz86DPHwwO6Gq3PccvyzNsMIaQcKS942RDDPyLhxv/+B/5RiFK/R0Lvnb9PFGHUpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gVhc3STm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF4F606A329;
	Thu, 10 Dec 2026 14:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gVhc3STm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEB0B1F0092B;
	Thu, 10 Dec 2026 14:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912125;
	bh=aW+OodYEz8475Dx+QvnC6OydEEmjTTRuabtuuqOeHQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gVhc3STmq0WqXb109wJR7GMvUWypuhRLT+O6wtOrp38iEfNZ8IZCFV3WekflVM1vF
	 Ku4yQaWqJDjGiRjpQjfrDyQGXiJHvyWSi2c4u+evb0hmPZjkCk+naaMQp23aNEaX41
	 79eAeanReXGTthn/xys1t15B//zyJMp6rTJrjRgY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 203/588] fs/stat: reject invalid flags for empty paths
Date: Thu, 10 Dec 2026 14:34:35 +0100
Message-ID: <20261210134037.353213178@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit 675308db518e207f9b13c120ae4a3a121c8ba981 ]

vfs_fstatat() and statx() take the file descriptor fast path for empty
paths when AT_EMPTY_PATH is set. These paths bypass the flag validation
in vfs_statx(), allowing unsupported flags such as AT_RECURSIVE to
succeed.

Return -EINVAL for unsupported flags in the vfs_fstatat() fast path,
and validate flags in vfs_statx_fd() as is already done in vfs_statx().

Fixes: e896474fe485 ("getname_maybe_null() - the third variant of pathname copy-in")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Link: https://patch.msgid.link/20261108125617.2383285-2-thnkslprpt@gmail.com
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/stat.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/stat.c b/fs/stat.c
index 484b61ccc1152..5c4f73f693cef 100644
--- a/fs/stat.c
+++ b/fs/stat.c
@@ -322,6 +322,11 @@ static int vfs_statx_fd(int fd, int flags, struct kstat *stat,
 			  u32 request_mask)
 {
 	CLASS(fd_raw, f)(fd);
+
+	if (flags & ~(AT_SYMLINK_NOFOLLOW | AT_NO_AUTOMOUNT |
+		      AT_EMPTY_PATH | AT_STATX_SYNC_TYPE))
+		return -EINVAL;
+
 	if (fd_empty(f))
 		return -EBADF;
 	return vfs_statx_path(&fd_file(f)->f_path, flags, stat, request_mask);
@@ -373,8 +378,12 @@ int vfs_fstatat(int dfd, const char __user *filename,
 	int statx_flags = flags | AT_NO_AUTOMOUNT;
 	struct filename *name = getname_maybe_null(filename, flags);
 
-	if (!name && dfd >= 0)
+	if (!name && dfd >= 0) {
+		if (flags & ~(AT_SYMLINK_NOFOLLOW | AT_NO_AUTOMOUNT |
+			      AT_EMPTY_PATH | AT_STATX_SYNC_TYPE))
+			return -EINVAL;
 		return vfs_fstat(dfd, stat);
+	}
 
 	ret = vfs_statx(dfd, name, statx_flags, stat, STATX_BASIC_STATS);
 	putname(name);
-- 
2.53.0



