Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917467;
	b=L8ktL8g5p1wwMn3CIqjrtZ9x5VnQnyHIO7TK1+/jRBQxYXbcd2DR9umWYhWazkV3Dtta
	 zdc/k2Bus56w3OkYkW0ojk51zSTYtNN9GbM1czV3qrgfV9NqWUbIBhSQbCxjwN39feW8j
	 IK4O6WOXVM0mRx+bpArpJPCLWFmdsgEJqSxvg/SMDgYg8JZVrs1qPGEOgwXmFS0zR6E4A
	 8I7an9JXQsYWEGhIiT7ucf9cDQucOGWDzhOKtuV5Z5y9i4F+ck5MmEXhATFkKben6nQY9
	 ErFrr0uQFYHX63lI7Lh+aIjIgF67h4DwAdUh51sEsDnIpHTUkiMB4w44pRfzqbTMBtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917467;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+Oxcgh25eO8bhvmpuZBSXqtT7x5EsGcNH0F6hxgNMBw=;
	b=u/ehxHZE32k4NBYAB0zLbzLtjdLcIKPmpEk5iLjeNDhrfJ29F15+tD1CjLoUTyz2+TgT
	 9vsmJ/3MMPBmflEVMRpXTbo8WT5Lc3w+2P5YcVNXIz1uUq9Fvdreswf1PSJfZD3rdlqJw
	 yyuswJ04WXdmN0YKmgyHHheblnMeY3ZEQaAJ2a4ZlNi85jnoK9SFryoe7P//Td1OnzS3M
	 8eDEiTCiCPfdP1wfV1TdCYj2dtMbateKxHOGsiuwpCpxdKC9O96v4C2ktbgSI0aMDVHDi
	 BGb2Bi71nGRJME2/1CZapJ0KHWQksaSwaYjGlMnX6aoXVfl7Yg76jN4hVSWWy4ievGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sqqdMoxa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6C9606A31A;
	Thu, 10 Dec 2026 15:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sqqdMoxa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 614D91F00936;
	Thu, 10 Dec 2026 15:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917466;
	bh=+Oxcgh25eO8bhvmpuZBSXqtT7x5EsGcNH0F6hxgNMBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sqqdMoxaG+cB63s3LvlHxqTyDAeD4NSH+4ZGljzdKR6odA7vuhkQ0cZqrAHmpIsw3
	 MA3BodETnkjF6tOXesLKhgHGPckt7vmAeczyBBdgk7JEQiHlJm7Id0b4FJJXq0xAYG
	 p9Yn4fXa/D1RaFnsbEJGvmtgpSt8z8pgDtyMkz8s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrea Parri <parri.andrea@gmail.com>,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 241/443] iov_iter: take an unsigned long segment count in import_iovec()
Date: Thu, 10 Dec 2026 14:37:24 +0100
Message-ID: <20261210134026.535022415@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Andrea Parri <parri.andrea@gmail.com>

[ Upstream commit 965e5e451146a19f69523fbcbc73d07e401a3775 ]

readv(), writev() and their positional variants, process_vm_readv(),
process_vm_writev(), vmsplice(), process_madvise(), vectored aio and
the btrfs encoded I/O ioctls all take a full-width segment count, and
all of them hand it to import_iovec() or __import_iovec().  Those take
an unsigned int count, so on 64-bit kernels the upper 32 bits are
dropped before iovec_from_user() checks the count against UIO_MAXIOV.

A count of 0x100000001 is therefore imported as one segment: writev()
on a pipe writes a byte and readv() reads it back, instead of both
failing with EINVAL.  A count of 0x100000000 returns 0 as an empty
vector.

import_iovec() was added with an unsigned int count, but the helper it
wrapped, rw_copy_check_uvector(), took an unsigned long, as does
iovec_from_user() today.  Until v4.1, readv(), writev(), preadv(),
pwritev(), process_vm_readv(), process_vm_writev() and vectored aio
therefore failed these counts with EINVAL, as did vmsplice() until
v4.18.

Widen nr_segs in both import helpers so the UIO_MAXIOV check sees the
count the caller passed.  Callers with 32-bit counts are unaffected.

AI assistance was used to find the bug, develop the fix, and run the
reproducers.

Fixes: bc917be81059 ("saner iov_iter initialization primitives")
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
Link: https://patch.msgid.link/20261026180619.4147910-1-parri.andrea@gmail.com
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[ sashal: Widened nr_segs to unsigned long in import_iovec() and __import_iovec(), with context adjusted for the older unsigned nr_segs, unsigned fast_segs wording and the missing import_ubuf(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/uio.h | 8 ++++----
 lib/iov_iter.c      | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/include/linux/uio.h b/include/linux/uio.h
index 87fc3d0dda98f..76a9bacb82185 100644
--- a/include/linux/uio.h
+++ b/include/linux/uio.h
@@ -333,11 +333,11 @@ struct iovec *iovec_from_user(const struct iovec __user *uvector,
 		unsigned long nr_segs, unsigned long fast_segs,
 		struct iovec *fast_iov, bool compat);
 ssize_t import_iovec(int type, const struct iovec __user *uvec,
-		 unsigned nr_segs, unsigned fast_segs, struct iovec **iovp,
-		 struct iov_iter *i);
+		 unsigned long nr_segs, unsigned int fast_segs,
+		 struct iovec **iovp, struct iov_iter *i);
 ssize_t __import_iovec(int type, const struct iovec __user *uvec,
-		 unsigned nr_segs, unsigned fast_segs, struct iovec **iovp,
-		 struct iov_iter *i, bool compat);
+		 unsigned long nr_segs, unsigned int fast_segs,
+		 struct iovec **iovp, struct iov_iter *i, bool compat);
 int import_single_range(int type, void __user *buf, size_t len,
 		 struct iovec *iov, struct iov_iter *i);
 
diff --git a/lib/iov_iter.c b/lib/iov_iter.c
index c3ca28ca68a65..885cfbd6ef70d 100644
--- a/lib/iov_iter.c
+++ b/lib/iov_iter.c
@@ -1763,8 +1763,8 @@ struct iovec *iovec_from_user(const struct iovec __user *uvec,
 }
 
 ssize_t __import_iovec(int type, const struct iovec __user *uvec,
-		 unsigned nr_segs, unsigned fast_segs, struct iovec **iovp,
-		 struct iov_iter *i, bool compat)
+		 unsigned long nr_segs, unsigned int fast_segs,
+		 struct iovec **iovp, struct iov_iter *i, bool compat)
 {
 	ssize_t total_len = 0;
 	unsigned long seg;
@@ -1832,7 +1832,7 @@ ssize_t __import_iovec(int type, const struct iovec __user *uvec,
  * Return: Negative error code on error, bytes imported on success
  */
 ssize_t import_iovec(int type, const struct iovec __user *uvec,
-		 unsigned nr_segs, unsigned fast_segs,
+		 unsigned long nr_segs, unsigned int fast_segs,
 		 struct iovec **iovp, struct iov_iter *i)
 {
 	return __import_iovec(type, uvec, nr_segs, fast_segs, iovp, i,
-- 
2.53.0



