Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436464;
	b=kD0UAOGtlqehfQBxcAWgYdohBa/y7rDnqywxpBdp7Bb2bBLLU/15foWJl/5Y1y0HJlq7
	 Ek8WpLRDG27SBd2WLq8rpRKxY9j6Q0w6OBm9+bJtCE0sKK61bdmr/PpCopnDxe8wswMcn
	 shgR0MLsINy1RRGqzTbAl3H5hWCEb5mjAscZnFO3j30ribwgrufvHI/XS8pgPu5MpKOUu
	 v0X76VMm4nzihGE91+4Lh18VOACnBNILkUXTbZRbgzFLu1AaX37fVHIsxxdztB26bBozG
	 OrRWQvXxfvAmKoAkf4t+vfgC/IhqW4+BcW7x0Lg0Ml1z6rFiGAp8qMQ6aU+uDlXwNEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436464;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cWxNVE1VBNR5Ht46hWwRY/lRfGNUNlWlmsmcARVmpLY=;
	b=msqaDam2x5JFCZisUekZOoMYDxuzqz8NjEhEwMd69UUAxrhS87twwhATQnSJlIxknOke
	 8dDRtUV4M1FIdyt+b7R6ura+rOStZCX4YdGC8S2nL19USCVDuMY5mRGwBiTpFsUYBmNTD
	 K/qwNi1ABf+vS5XC/du/uaDvbTLLKfVnUrqQjdDsNgsGSnZ3YyTGM1Sqc5wQ+EXiAK3zy
	 JOVLP8rRi8y3P1dTyOJ+zSi9Z1ENxv9/iqgthKxODpiSmdtAhoXAgZ8dbcWu6ThkqbNx4
	 T4ODYeT7BwOYBRsIkCSBdTadpnjvlRiPfLTNhBzD+FBkU39+vSIf/zIlyT+mnzGRClg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="UdK3/zKw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B27606A326;
	Wed, 16 Dec 2026 15:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UdK3/zKw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 330CF1F01562;
	Wed, 16 Dec 2026 15:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436464;
	bh=cWxNVE1VBNR5Ht46hWwRY/lRfGNUNlWlmsmcARVmpLY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UdK3/zKwRoEG8CkjUClNaLAQspVFz/oUfB11W3jm+L1mPZKH+YsoysCo+9UfKamo+
	 CDizMy+Kd0FcPCYLnnf53i5M2IP/pKcSLeq/Pu+wPn4965FONDtxNJaJ85pe3qfR0D
	 xsdLKhCkQVXEybVmNsOLhzDSKPvQbiHiuCjU4JTg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Bridges <icb@fastmail.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Subject: [PATCH 7.3 1027/1124] ksmbd: ignore the allocation size create context on a read-only share
Date: Wed, 16 Dec 2026 15:52:48 +0100
Message-ID: <20261216145408.482086080@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Ian Bridges <icb@fastmail.org>

commit fecd3599f21255553989b4a4303de77ec05ac556 upstream.

On a read-only share, ksmbd refuses writes over SMB, even from a user
whose account could write the files in the underlying filesystem. Such
a user can still open an existing file for write on the share, but the
WRITE requests that follow are refused.

If the open carries an SMB2_CREATE_ALLOCATION_SIZE create context,
smb2_open() still calls vfs_fallocate() on the file, and the filesystem
allows it because of the user's write permission. The user can thereby
reserve any amount of disk space through the read-only share, up to
filling the filesystem. The file's size and data do not change.

Ignore the context on read-only shares. It requests space for a file
being created or overwritten, and such a share permits neither.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/server/smb2pdu.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5274,7 +5274,8 @@ resolve_path:
 		if (IS_ERR(az_req)) {
 			rc = PTR_ERR(az_req);
 			goto err_out1;
-		} else if (az_req) {
+		} else if (az_req &&
+			   test_tree_conn_flag(tcon, KSMBD_TREE_CONN_FLAG_WRITABLE)) {
 			int err;
 
 			if (le16_to_cpu(az_req->ccontext.DataOffset) +


