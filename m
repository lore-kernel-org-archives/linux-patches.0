Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914243;
	b=HxqsjZQJmr9m52Iqr8g/BNHtr35hdxqSltE1XzCHZzLBZwHtubnBNlDsIvoJD5bi42Mj
	 maTaTnHaiRkt/BZezM/sGFdPrg/frOv7NhBdLZX/NI6p3pv3clqAMvOLRXotvVhdSKI+D
	 ir862Fmo0ymgz62ocNCbaqt0YJfLvcuLGx7gfWBhkCcLxqm6blxOPoqdgb56CuTLuLG6p
	 hWuA9Q+2znZI2Mws5BzEciA1K3KOIIdvJYqe8ztHJEzIVTR4eOx9jew1qRM0asrQnussV
	 hKwkET258L1bj+LHCxL0tS2RYEHcWOEfhy7D5j2xiobUBSNccvrsDC6iq4GfWADC3gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914243;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5+UHfaSCxmun3YrcPpEmOrs7rRFtjdi53ge3D2OjWuo=;
	b=KwDutIL+5Hf4X5icKaAXPmwv7sHxPlTyLGgNTeQenF7GBBW+MdOqeKmFlfcLxMLIl9ul
	 9rhF6fRC+pzU96TPwrJ/EI3N9J/UjLvX+E9xny0WMjA8BDMsf5KAhHEw1x/TN9gt8a0Jg
	 6t34K6AYsfyM0OqvkmHpSF+bgg+HLflvdcLZyiBC3ItEZYOw9qnjCO79c775SQgesQsax
	 WEHemWUU1OL5pdwJ6mt8yHgMyMqP50qFosRqzjbcm9OQB7/N55jkw387B3f+kUiq6ZUhU
	 maL4AYmtVapTH3BlgWalqeVnXWJ6w6JEKgFaPQiOXca0mZIh0K9lXuMKPVG+A4uebKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z0ZrMya6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54630606A31A;
	Thu, 10 Dec 2026 14:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z0ZrMya6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A590B1F0092B;
	Thu, 10 Dec 2026 14:50:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914243;
	bh=5+UHfaSCxmun3YrcPpEmOrs7rRFtjdi53ge3D2OjWuo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z0ZrMya64tm6gRTcO+CwrqedDCdtW1UeqRw+GmJHyqjwaDUI6AC0iivyKMjEkBQjh
	 +I6umkPDIxvh9AuR6JxUwn7M8ZrfnY+j+b3yYbpSgfh54dtSHR+QA1ypDmSSnVhvmr
	 xiJZ726A8XICqBfyc9KN9XgpB4boArGAlOJIcI74=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.12 181/592] lsm: put the copy up creds when an LSM hook fails
Date: Thu, 10 Dec 2026 14:34:12 +0100
Message-ID: <20261210134037.083066115@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2773,18 +2773,26 @@ void security_inode_getsecid(struct inod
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
 


