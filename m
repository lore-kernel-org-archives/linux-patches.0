Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916178;
	b=4EAy/LV3/RqT4hi5CwLXbS+tO6wBexEJB2Kj7WIXHk7N3XDI7RsIbbQfwXdJfVdpx1ut
	 zbEkl5jmDizGgDM0UUpCTYwj0FR6rgf4EdEBseJd8NVWDg0fGzIQR5rgqsozyLa4MFOmg
	 8PUGi3PdHR9zGvlVb2XNIk5th05QNQmxPyhl5ZzWP6NEmFg2Xq9hJ20Iw0v3LL1eAlZJk
	 a4MVy1AjlTh8aQ+FAk/07owCMDSCQ/eSfhc+nz2B/8NfvAzGXSndxjVmLN2wffdgMh42E
	 ZNTxZmki6avAVFkkgZpZYrkyJHwaU28B9WemCJCTF6OenmLoBWd/25ygOgsgSi/uLPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916178;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HViVDwDRs8RIJ4XgPPhBAdVLmZK1iklD5QzA8EHn1VU=;
	b=uRPU6MY/hV/VmkB/JbFbReTo6/OGv0dHxHo/qilUgdZ4L+skfgCNX6Kb5bGzSIE4Kiub
	 ESe2PDjb6MN9qJ39pwvp5PpcIvICAbtXIO2rZ44WQYuwBCyXMI8D+nDUjkb7HyepAgDEn
	 +QBuAASolf9i9MthbeHle6lZD1P45btPtJCf/yuRbtihuyS8JkcKvmz+1PSug91MK0bfS
	 z4i8OfGPV42uiUbOPHOu7qiAxlEuGj0b9bAZCFErALFT8c3OuHbLJqGLw5yzyLPhmLIS3
	 wxqm0Sl6u4KC96Rv+Qm78Xb9wrAna4DlI0aVoZ9F/8/xkEgokGpHfd4BjOUzXybFhow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mo42q3GS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40885606A31A;
	Thu, 10 Dec 2026 15:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mo42q3GS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 910AE1F0092B;
	Thu, 10 Dec 2026 15:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916178;
	bh=HViVDwDRs8RIJ4XgPPhBAdVLmZK1iklD5QzA8EHn1VU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mo42q3GSHSDxkpqKHzrL19E1Oy3iYeCeDxCQPaDIgjlgbGCeg2wwVkuQX5bOWQax6
	 a/iZsO6+KzNKgpJ9Lg5ZiHRBGrlEPoVHD7LC4ElOtbwoex3n6fH6A2adqfHDsOowN3
	 86WJ0hLPTpoi8jj5yCiLNYUNg7cW8WUOj0F2tNjE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrea Parri <parri.andrea@gmail.com>,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 287/502] iov_iter: take an unsigned long segment count in import_iovec()
Date: Thu, 10 Dec 2026 14:37:15 +0100
Message-ID: <20261210134030.782622639@linuxfoundation.org>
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
[ sashal: Adjusted the context after __import_iovec() to retain the existing import_single_range() declaration. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/uio.h | 8 ++++----
 lib/iov_iter.c      | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/include/linux/uio.h b/include/linux/uio.h
index 42bce38a8e870..2653a623dd503 100644
--- a/include/linux/uio.h
+++ b/include/linux/uio.h
@@ -367,11 +367,11 @@ struct iovec *iovec_from_user(const struct iovec __user *uvector,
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
 int import_ubuf(int type, void __user *buf, size_t len, struct iov_iter *i);
diff --git a/lib/iov_iter.c b/lib/iov_iter.c
index d6620eaa95153..33838f8fe5c0f 100644
--- a/lib/iov_iter.c
+++ b/lib/iov_iter.c
@@ -1457,8 +1457,8 @@ static ssize_t __import_iovec_ubuf(int type, const struct iovec __user *uvec,
 }
 
 ssize_t __import_iovec(int type, const struct iovec __user *uvec,
-		 unsigned nr_segs, unsigned fast_segs, struct iovec **iovp,
-		 struct iov_iter *i, bool compat)
+		 unsigned long nr_segs, unsigned int fast_segs,
+		 struct iovec **iovp, struct iov_iter *i, bool compat)
 {
 	ssize_t total_len = 0;
 	unsigned long seg;
@@ -1529,7 +1529,7 @@ ssize_t __import_iovec(int type, const struct iovec __user *uvec,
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



