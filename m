Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910475;
	b=QOwXG958sOhGmch8rpXkzET05L0n2pHGlkkpmnViWrkI3OessUmXsqq7HCLRk53XoNzh
	 5v1dEhBf4u2Yw89RxyZz103hZ0MipuVWq1wHfulcUZ72bsAtSZcDVkInPNDPtUNWk5LJi
	 j/CBSXUwsWTb4GbZNL6m9/FKX5VhtIZpDwHCaipp58xhGja2bOeddFNy8pdY8P1jKV+Wc
	 QAh+D86atVXUdZ3qMbbtjhS9I+1E8kLBta/u/veAWVaHw6/tICoofFrmaCyL1EarX/OuG
	 IXmNL7k8ZHGUyGJAgrz9Ta41lRMwC732IYUMWOFh9GMI/7x7+bcQ54crAEYbRmEfA1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910475;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UicBsmdUuFDeNUBgNdAHadZnCA9Vp+G6qPqBPgNziug=;
	b=q8AkeN5pNfXEub0UkZknmziyoJunaGQQslFdpBerG/t8VbGpX0WrgQMP/w6ZqOsYGCpR
	 tzy51dU3gLuyHfaCFLZYAZfPgcS88mwhFc7D9hBbgrj8C6CTWJZUYdfivloZC0eJ3vI2+
	 +f7T9M25ypTpMn44sqmpNikYzMDKC8ffvz3pk8jFFYpJotmy6TO3+P3buvAwCbUnyDw5F
	 Krx5SOTlrFqixbe9aHYrZFhTVC03kXBBk0Y13oA+xHvYeFVet4UBRnjcydOEqAwyRRgmF
	 qenxayxP9aiSQ9DCPtEstsFiY+9VfcF4qFUnO0uzqX4UoLuzQcbqzeLvPa9dZ7MhM/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mc7l+Jq1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15734606A33B;
	Thu, 10 Dec 2026 13:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mc7l+Jq1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66B631F00936;
	Thu, 10 Dec 2026 13:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910474;
	bh=UicBsmdUuFDeNUBgNdAHadZnCA9Vp+G6qPqBPgNziug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mc7l+Jq1z2n/JeBboptOETsml2gljjUPA2J6v7vO8qC5WjrhTFfKpVONK5r7P4Q/B
	 J74ikDbcbST6VEirmontTALDfzn6MLHkEp//Pd0lh6/k5yhS786S5h3C6Bookzg7bX
	 NKP2jYkolJmPTxdSOtoySw7x4klfCetEvZ7WtafY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dominik Maier <dmnk@google.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 7.3 127/509] xattr: require inode owner or CAP_FOWNER to write user.* xattrs on sockets
Date: Thu, 10 Dec 2026 14:34:34 +0100
Message-ID: <20261210134026.733185605@linuxfoundation.org>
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

From: Dominik Maier <dmnk@google.com>

commit edc664da652c4c180af0c74b810ced2c78b741d1 upstream.

Commit dc0876b9846d ("xattr: support extended attributes on sockets")
enabled user.* extended attributes on S_IFSOCK inodes so services can
publish protocol discovery metadata (such as user.varlink=1 or /dev/log
structured logging support) on bound UNIX domain sockets.

However, connecting to a path-based AF_UNIX socket requires MAY_WRITE on
the socket inode, so public system daemon sockets in /run and /dev are
routinely created with mode 0666. Because xattr_permission() allows
S_IFSOCK writes without checking inode_owner_or_capable(), any
unprivileged local user who can connect to a 0666 socket can also call
setxattr() or removexattr() to overwrite or delete the daemon's user.*
attributes. Moreover, on tmpfs mounts such as /run (where unprivileged
users normally cannot create files), shmem_xattr_handler_set() uses
simple_xattr_set() and charges each attribute against the superblock's
sbinfo->free_ispace pool, allowing an unprivileged user to exhaust /run
inode space via a 0666 socket and cause -ENOSPC for privileged daemons.

Require inode_owner_or_capable(idmap, inode) when mask & MAY_WRITE is
requested for user.* extended attributes on S_IFSOCK inodes, matching
sticky directories while keeping unprivileged MAY_READ discovery intact.

This issue was discovered with an AI-assisted code review tool (ARTIST)
and reproduced in QEMU/KVM on an unmodified v7.4-rc3 kernel without
kernel modifications or error injection; a standalone reproducer is
available upon maintainers' request. The fix was compile-tested with
-Werror and checked with checkpatch.pl --strict; an equivalent fix was
verified against the reproducer in QEMU/KVM.

Fixes: dc0876b9846d ("xattr: support extended attributes on sockets")
Cc: stable@vger.kernel.org
Signed-off-by: Dominik Maier <dmnk@google.com>
Link: https://patch.msgid.link/20261119192204.2648126-1-dmnk@google.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/xattr.c |   10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

--- a/fs/xattr.c
+++ b/fs/xattr.c
@@ -152,9 +152,9 @@ xattr_permission(struct mnt_idmap *idmap
 	}
 
 	/*
-	 * In the user.* namespace, only regular files and directories can have
-	 * extended attributes. For sticky directories, only the owner and
-	 * privileged users can write attributes.
+	 * In the user.* namespace, only regular files, directories, and
+	 * sockets can have extended attributes. For sticky directories and
+	 * sockets, only the owner and privileged users can write attributes.
 	 */
 	if (!strncmp(name, XATTR_USER_PREFIX, XATTR_USER_PREFIX_LEN)) {
 		switch (inode->i_mode & S_IFMT) {
@@ -163,13 +163,13 @@ xattr_permission(struct mnt_idmap *idmap
 		case S_IFDIR:
 			if (!(inode->i_mode & S_ISVTX))
 				break;
+			fallthrough;
+		case S_IFSOCK:
 			if (!(mask & MAY_WRITE))
 				break;
 			if (inode_owner_or_capable(idmap, inode))
 				break;
 			return -EPERM;
-		case S_IFSOCK:
-			break;
 		default:
 			return xattr_permission_error(mask);
 		}


