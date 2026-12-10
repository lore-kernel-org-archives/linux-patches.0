Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910739;
	b=MYgkVXjTDuAGbc2fyNQYxmM6cjQy5Ki6v8tGIrUyAieVPdWe6JNO8a1r+cuYjGbMaYei
	 PGohcuCp8H324GLjmlcTE5MI0c713NSDSGtuPbqGU5cf1w4Dkd9FfTatPu0oy0jWZA2C8
	 Y47dWD7/fnB6ftSKlKhJYW8/OS+/4qi1C6N04/7H0WwrXRSTGhxEGIPcXjZEQ4j529DZA
	 UCsZSvuoCqH6V3m5gj4xJVblBt65MBGfumj+z9gv1vwfm4OXEIBKm8OdyBxtfxOeTWcj/
	 ghT7HC7JN1T9c4GoeN1FahVKY4D30qRSP1rTrY2Peekn+nMdXm9XCNpzhqLaLK73o6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910739;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3it4s0ilJMMtNYbWf/egiTfSZNw6ei5Qjxt4yBQQ+38=;
	b=hT7/VNR9UfbLPyXKp/N+ydqYCdpsJHMeY8dnfPg5iW68+5eZLAmcxuSGnvuOb0T5RaNU
	 dDI5rGqJbQMYOYb0YWvUnsotFZ5ZFa0w74ZB6foL2dX3VIf3qRWYDVEMvUNUux56/hTL8
	 k6NgyPv/bwfR9ch0+egI2GESSOf3o4UO0HUPlbtxorsJPUuyNIuHArg5YkpSWbAI6Ezww
	 rMVDmn6N1QF5jrgebr21LqP6Gf90FRToIht09L2ab25RzlsXc10ngQLK9nkedTCNBP/Cz
	 gwvp9nNgXdMhQ4LmkyfJ2HgBKtcwFpQoaRqlSLzg+nCPBwCXy276IgM/bECwjbC6pBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="BpO3/jMv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF63606A31A;
	Thu, 10 Dec 2026 13:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BpO3/jMv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DF871F00936;
	Thu, 10 Dec 2026 13:52:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910739;
	bh=3it4s0ilJMMtNYbWf/egiTfSZNw6ei5Qjxt4yBQQ+38=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BpO3/jMv2OFkEF6P33L/ZznguH0DewgXeGGQh8OYoBy0yB8UfCa7vMnuEKxqVA+wQ
	 lG+5PLnZaoryLJuOjfTgiJtbjHAeKpHAkn+bHsSpSXA3Vl9ONb4oow+je2wetE2I9k
	 EstTowJ7XfVV/HNFIawprFbfmvkVccA9rq9i1jaI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 220/509] fs/stat: reject invalid flags for empty paths
Date: Thu, 10 Dec 2026 14:36:07 +0100
Message-ID: <20261210134029.204992742@linuxfoundation.org>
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
index 689c610f36769..3138fb2160b97 100644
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
@@ -371,8 +376,12 @@ int vfs_fstatat(int dfd, const char __user *filename,
 {
 	CLASS(filename_maybe_null, name)(filename, flags);
 
-	if (!name && dfd >= 0)
+	if (!name && dfd >= 0) {
+		if (flags & ~(AT_SYMLINK_NOFOLLOW | AT_NO_AUTOMOUNT |
+			      AT_EMPTY_PATH | AT_STATX_SYNC_TYPE))
+			return -EINVAL;
 		return vfs_fstat(dfd, stat);
+	}
 
 	return vfs_statx(dfd, name, flags | AT_NO_AUTOMOUNT,
 			 stat, STATX_BASIC_STATS);
-- 
2.53.0



