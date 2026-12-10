Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910538;
	b=nCOyfPXSvkkV4mpWaES7Q849zkGPeW+9xBNZAGunPMWHc8MYfLThKoVLC0XnMV9JjtIk
	 EojOLlkaRgEkFQokJWrpFr0sZ4w+VLopN/cg78Fw6M/h2A8cRmV1gyjAmoRlHwaFcBw0z
	 iNxzOaw4qf0eQziEEvBX2tr8vobiBhSVBP6Hd/+XQ6f9WskuhkmXCALSKL3YlE47ztbzz
	 dmtCg+odRpV5vHgLGj5y+qyJnDf3Qtu6IE39/uXKkhftbiz1t/Q4kRX1DE0AzFFeZY1Ge
	 S/8CLOP/uAM8HaIs6l2GFC48LmHYi6izmCcu7ZokmSmQOoPGeYC+hJbWg0fyj+nmMRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910538;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1jNHqTQF8Gf7+S3WIsUwSX+VRSrOYQ4jN4bfxLUIR0I=;
	b=oETMhb/ESwEVP6jTMWzfjHSLZPoF1G+BhwlWlgURyXjF6TX0Acds2FlvJrVjKKqjLze+
	 elnkEZPSjxTA4whteCS4vx5dIPSfRzGXoCypkzBYORwgs9MOVCmdZPbBfRHGgbhT6ltmC
	 Aw11hX39RFagLBeez7bYgOyd21iTfJ6jh86E2qf6zlIFyaZ7ZRevNEVLGZlKMOexD1g+j
	 FMMou0BV9QPTOU3Nz+mv70BolsTVtel9PPybADoA9MVoBMSwLesZU5/KlSj2LO0w6j26k
	 Y9hk1GztgdDTfqN6JWW/KJq3p6R1mP8BtooQP+R80AkgdKjsSlHI10tFfdIZfYGdysA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KW5bZfmt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD96606A31A;
	Thu, 10 Dec 2026 13:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KW5bZfmt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D29011F00A1B;
	Thu, 10 Dec 2026 13:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910538;
	bh=1jNHqTQF8Gf7+S3WIsUwSX+VRSrOYQ4jN4bfxLUIR0I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KW5bZfmtpSB6f+pFV/aBN3em5zg7dYymKhQIGHcKd36BkQX2bxgSQ3pzdYZ/q1KRU
	 I3i3iENM7DSiWw9EuvMvDS7Iwo8qRCFsvdCCI6DWibXETWcyRRWLjcOlhn2KNg/7rh
	 WfrF3Uthn7HX6Aou6vrs7G5gx2H+P1MZC0PahVZg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 7.3 147/509] lsm: put the copy up creds when an LSM hook fails
Date: Thu, 10 Dec 2026 14:34:54 +0100
Message-ID: <20261210134027.266449346@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

commit 1868b4bac64325bf0059bd141d0185c0de5469c7 upstream.

security_inode_copy_up() leaks a struct cred when one LSM allocates new
creds for an overlayfs copy up and a later LSM then denies the copy up.
One such pair is SELinux and a BPF LSM program that denies
inode_copy_up. Enabling both LSMs and loading the program requires
root. After that, each denied copy up leaks one struct cred, no matter
which user triggers it.

The hook calls each enabled LSM in turn. SELinux or Smack allocates the
creds and returns them through a pointer argument of the hook. A later
LSM can still return an error, and the hook then returns that error with
the creds still allocated. Its kernel-doc does not say that the caller
owns them on error, and the only caller, overlayfs, does not put them.

Reproduced with SELinux and such a BPF LSM program: 36000 failed opens
and chmods by an unprivileged user on an overlayfs mount left 36000
struct cred objects allocated, which kmemleak reported.

Fix this by putting the creds in security_inode_copy_up() when the hook
fails, so the caller gets either creds that it owns or none.

Cc: stable@vger.kernel.org
Fixes: d8ad8b496184 ("security, overlayfs: provide copy up security hook for unioned files")
Signed-off-by: Chris Mason <mason@kernel.org>
[amir: put the creds in security_inode_copy_up() instead of in overlayfs]
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/security.c |   14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

--- a/security/security.c
+++ b/security/security.c
@@ -2292,18 +2292,26 @@ void security_inode_getlsmprop(struct in
 /**
  * security_inode_copy_up() - Create new creds for an overlayfs copy-up op
  * @src: union dentry of copy-up file
- * @new: newly created creds
+ * @new: newly created creds, must point to NULL on entry
  *
  * A file is about to be copied up from lower layer to upper layer of overlay
  * filesystem. Security module can prepare a set of new creds and modify as
  * need be and return new creds. Caller will switch to new creds temporarily to
  * create new file and release newly allocated creds.
  *
- * Return: Returns 0 on success or a negative error code on error.
+ * Return: Returns 0 on success or a negative error code on error, in which
+ *         case @new is left pointing to NULL.
  */
 int security_inode_copy_up(struct dentry *src, struct cred **new)
 {
-	return call_int_hook(inode_copy_up, src, new);
+	int rc = call_int_hook(inode_copy_up, src, new);
+
+	/* An earlier LSM may have prepared creds before a later one failed */
+	if (unlikely(rc < 0) && *new) {
+		put_cred(*new);
+		*new = NULL;
+	}
+	return rc;
 }
 EXPORT_SYMBOL(security_inode_copy_up);
 


