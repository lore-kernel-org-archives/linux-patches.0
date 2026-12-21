Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868614;
	b=FrI6237e96zZBdB0UKHJE5Y2Nsj0NA1/BoG41mHv/bKmhhQ/Kw03tr5eaGpbhxUmmPEk
	 DsygDF3Q4AE+A64RE5sGialBiAdeSath+bVCL/FrIdsCmjFWp0DmyhEu0txxw7avJZJhj
	 RRTt/1O75MT+ksOjd2ldbyhZc+oKerkWvZfUzBzQp1/PTKTBWs51KzMidEWhbRwJI1uxt
	 U6Xqfwn32BwbbQ0idaATZX7paokZqFvnzm2WaXba/Q6xH9NjheAWsaAxz/5ZE3/89720c
	 ANgcfe6+gibDoW1PL9NF7P/1pE0pEGqTJTJr0/84FclAiK22uvbZALqUcKOL2SZFqoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nGrBP2se01d0NOaFgwng7IDRhEqBoFs9+22rGKJ4nJs=;
	b=OkHV34O8mop7EV5WK3q/gNJK0tI40WF8zWmGnDq2rjSnQ+F72Bitv6ay0YaKrNeScEbv
	 VN1oJLije03XnJWVErXChS5meL/DrkvqaOC0L98UgbveJWtgqmjL6Ce3Ov27GisUjknhE
	 tsTbq1Vv3P0Sd8bNIYpI3CuXb3SAwtQ/RJpuWkd4mTy0rsXfxYi7fJz2WeqgBq00vq8LX
	 z4hqmElbzFOuGmnva5EBuC+u2rAUMptvRTKBi1i1UHm8PJXqKCdhY7SNvb7ZFLXXsXq8U
	 GmKxb6xJAYUZzlnBQbOXmUANWyGY7QvfCND8Ws5aZ9dMfPoVQQsQcx20Q7p8z9SxLLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zQZhSDfI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF45606A31A;
	Mon, 21 Dec 2026 15:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zQZhSDfI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7018E1F000D9;
	Mon, 21 Dec 2026 15:56:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868613;
	bh=nGrBP2se01d0NOaFgwng7IDRhEqBoFs9+22rGKJ4nJs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zQZhSDfIt2Ev9bhp4RTrvaBldu1YPmqWJYpffCQOagBJTACZfptxbFz5/rDNgwjY+
	 6SqUwteJfHqtk9GxvcRgXasBiquqUJcRxwiNkHQuxTRp5nE6b1wRegUZ6288Zc4Ak6
	 jfdIf0WwBqdnzBUowmbdWLV1kqZm0MLZiB1p1uXM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 7.3 030/359] ovl: check ownership before changing system.* xattrs
Date: Mon, 21 Dec 2026 16:48:50 +0100
Message-ID: <20261221155106.712780175@linuxfoundation.org>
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
@@ -222,6 +222,14 @@ static int ovl_other_xattr_set(const str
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
 


