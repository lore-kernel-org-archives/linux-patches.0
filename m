Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439894;
	b=qypG/Rbqi2HUCtPP9t7gLLUDR+S5C0T2jU8ebqrkBUOcp7l2JBVaAxtHaSnmJchENPVv
	 HiDRyp47jvuH2F4ebXzltQFHo0FwxYBjCzSNMLdUVFp/sR0hqGZVx9GlmKRd2a73E34AH
	 0kFKpwcYWCe/dwHbCYBVIUXccM8TBzQPZP0Y7CITStBpgRFvkWjhpp2zGFAuR4ctx5kGN
	 Kqcyoj2nOd+Af1r3ak9aF5IGNLKF36G0HxzCnHe0MM7I/I1ztzi5xcqymx8xG/0dD+SvB
	 iqlO+sVKdauKxlTLzBh5PptoDEZ8hKDEURc5JiU3jqOxB/VAzzrUlLase3UFJPZsjGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439894;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=unmM+5tH/mAokhGslxyPwxKgqtZxwK38dYWh+fLMxAY=;
	b=jPRJdwHAW6DTKRnjyCJQimfhtZXjPyJOniTgfdBiB5+LL1bQ61ih9oIeLw4EczerKUVN
	 eyoPY2Ih5mxWs1/Dj2i01VnnXRSrYnD0v3aZhQqlx6JtNzYDki7GxKnln61zqouzFdNr3
	 MJlCpYADyVAytk1Nf9r8S1dDQUi3Q7hdLCAkogjPFmXakf6zgrhW1Ju81c4zZ2R0uMw/Z
	 Dfa2Qb6RXwzyZMvYaPLBDXxmzlXRCfGqs+I2jqNZ+xKbi4yEzZ5129GO2wKQyHL9a6ySs
	 PPBn7nBSuGIxgEZQwysii6xpP/NDazOmm16wkx+PlrwTd3gSsDY2CgNTXTQKr78/aGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kqUhFp8t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F95606A31D;
	Wed, 16 Dec 2026 16:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kqUhFp8t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A71FB1F01565;
	Wed, 16 Dec 2026 16:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439894;
	bh=unmM+5tH/mAokhGslxyPwxKgqtZxwK38dYWh+fLMxAY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kqUhFp8tAZc3NXZOce6yMdR1oA+cnxvD4auNqI7bVF7S9nZ6kFJjk4082cyhIzu4a
	 NIqRfPuY8SIaK15aMLCjwhfNgmyrh41LzW/rfj5jt/U37xbu28KGQ7I5C3InFvYx96
	 JZd4woIMywiWqUOQNGRKFMx+IEpjgbsw8yGU7aGQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Bridges <icb@fastmail.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Subject: [PATCH 6.18 859/986] ksmbd: ignore the allocation size create context on a read-only share
Date: Wed, 16 Dec 2026 15:51:58 +0100
Message-ID: <20261216145349.515319310@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -3723,7 +3723,8 @@ int smb2_open(struct ksmbd_work *work)
 		if (IS_ERR(az_req)) {
 			rc = PTR_ERR(az_req);
 			goto err_out1;
-		} else if (az_req) {
+		} else if (az_req &&
+			   test_tree_conn_flag(tcon, KSMBD_TREE_CONN_FLAG_WRITABLE)) {
 			int err;
 
 			if (le16_to_cpu(az_req->ccontext.DataOffset) +


