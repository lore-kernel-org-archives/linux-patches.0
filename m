Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869407;
	b=uKccbvbJCsWOTSjLasnKUq+RSlWeYjymbiacG0lVR2H9COMDWv44GYzoNJJb0C0Zo67x
	 ePx6Q0OGIuYdJrD67O5LDDTyVR12ylcCRtOJqQL1ClR9w5PfUMeYeJClU5IBxBnuwNURF
	 fP9ibZsK/RrSmG1Hd7ckCG2aGO2ztGl15jx2htwvgYbH3548RGbtzLiBkZBdAFIbBk1Q/
	 rF2KC72/qve3ZvMG/kXfcrco01sPg7jsJUDQQT6wFflIZ+AdUD/XsACHzIkVsnCCDYU2u
	 fyQVNvHo7ezXdKwTsfqPlSsHotoVX7tFC8AVNug9yeLVnAuGShDAePXMmX++2+cl5kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869407;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LlmbiJK1sBkZln/Qk2kgLThz8mGkt3Wzb9H1y480wn8=;
	b=NEzwa47nh5l8pLRPO2kvRzFH4uBW1xZ5JFbglYfouNw6MKDxRbhNWtsOkIx1ilrahqst
	 cnYtbQjfgvahRBCAjPlpgEnAYtQ/lwXQm9LJJSjuY5+JcpHuGSfeYxJNq6F1V8Q4vQtrq
	 HddEMpPjyBM3OTrfv8AJ4Hg4WzdDqmtsN1Imgsx5sQx29XuBgKPUwReB5tVdAQduZxnOA
	 Xrk+dhfIZLHR21FrYg//f4gGqVzpRHHoK8c6khBYWIk6fyMbN7svf4VUkTtUwHvgoRF0x
	 ZDNiENwt/4wOjJHA8x7rrGiVfDi4Pd2RbM/3JEgNRNksbdmUUp2ifX3j1EYSZLhXK6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IWPj02oe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7CE606A337;
	Mon, 21 Dec 2026 16:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IWPj02oe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DC411F000D9;
	Mon, 21 Dec 2026 16:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869407;
	bh=LlmbiJK1sBkZln/Qk2kgLThz8mGkt3Wzb9H1y480wn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IWPj02oeHfXuWFnPBQyUxJn7FcYvawI8DkgE8ZhO/oNUgqKmY+4wYJmChlfE2E92E
	 cfjZpoepa5+bhBdDCFtDqJaM1Ytyfhaz+wOdcITjp8Mjcv5bkoUQDrGT4B+37QXO/B
	 ksSCx6lO8NEk+4lJd/KPO7lQzjmFLXX9bFgpO+7A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 6.18 024/336] ovl: check ownership before changing system.* xattrs
Date: Mon, 21 Dec 2026 16:49:25 +0100
Message-ID: <20261221155103.883868666@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

commit 355f76d45b4bddf95e15aab6f2ea9a036450386c upstream.

A missing permission check for system.* xattrs can let a task copy up
files that it doesn't own, and change xattrs that the upper fs reserves
for the owner.

overlayfs works on the layers with the mounter's creds, so it has to
check the caller on the overlay inode first. But xattr_permission()
leaves system.* names to the filesystem, and only the POSIX ACLs get a
check, in ovl_set_acl(). ovl_other_xattr_set() passes the rest on:

    vfs_setxattr()
      xattr_permission()                  0 for system.*
      ovl_other_xattr_set()
        ovl_xattr_set()
          ovl_copy_up()                   as the mounter
          ovl_do_setxattr()               as the mounter
            f2fs_xattr_advise_set()
              inode_owner_or_capable()    tests the mounter

The copy up stays even if the upper fs doesn't support the name.

The fix used here is to require the owner or CAP_FOWNER on the overlay
inode first, as ovl_set_acl() does.

Other tasks can no longer set or remove these xattrs on a fuse or NTFS
upper fs. Where their calls failed with EOPNOTSUPP, ENODATA or
EOVERFLOW, they now fail with EPERM.

Fixes: 1175b6b8d963 ("ovl: do operations on underlying file system in mounter's context")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/overlayfs/xattrs.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/fs/overlayfs/xattrs.c
+++ b/fs/overlayfs/xattrs.c
@@ -230,6 +230,14 @@ static int ovl_other_xattr_set(const str
 			       const char *name, const void *value,
 			       size_t size, int flags)
 {
+	/*
+	 * The VFS leaves system.* to the filesystem, and the real filesystem
+	 * only gets to check the mounter's creds.
+	 */
+	if (strncmp(name, XATTR_SYSTEM_PREFIX, XATTR_SYSTEM_PREFIX_LEN) == 0 &&
+	    !inode_owner_or_capable(idmap, inode))
+		return -EPERM;
+
 	return ovl_xattr_set(dentry, inode, name, value, size, flags);
 }
 


