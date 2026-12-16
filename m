Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442315;
	b=gLl/qFX/q2qFgagPeQW/PxIXU4mudGnu0P2AHxpA8mmQlYcRVmn3thCyBbB1qtxfDZuV
	 qVBsYdWqdD4bOX6zHb+HcWlXwdRwcJ19CwqwQYy75OMoKjNJ8Uoa+KVOSIEfjML4Lq3kd
	 BNEG0tyTK/HvRzan59bOQzHlw7RvNJlHNF0344vpB+NMQGCGgKbnLF/w71gNRXymcbYB8
	 A0fwjDslIfEdM+FAMl8vlOXDhwR8UuHJ3G+RPuHZMU4r/Pv2EBRt+keRv3+WIsh91suKy
	 pn1RLKHXStdt0gXjiYzkvR5vfDmojH4Z4lAxCheBQNSTUzq8fd3A5/nyXId3z18W72Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442315;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DwdgxPvqL3pkRrKeKM/6voqqNpJJz1j3WyQgGjHEmuQ=;
	b=XtKq/9zLWtvGxx+OAGAopypWOCTL23R2QGlvmdL/SCiqoUp4l7co/f9vKphb7qOSp1BA
	 +sm9p5VPVEQq396Owj0wsCRLizCgRIgY72VxpbcJYqpjAWmzjhgnxvzLOrBvqx4SFbpAD
	 DWH/yikJfkAdYddv5Od9SUe7X+Z4N+zhm1JvzZjLut8XVMHHSBr626/QCKV5i4yH4Sw2z
	 38rMpEgErQsDU4Ib/id9A8WbIo1WdE6dKVF2WAvynVyIynVq4sxaqxL00mevqaQZwbbiD
	 vVRqRVQfIbyLSnSy6YlZOgZcBUB0FZVwWx1Xjo19qr0+lmxwUoaM4cJY7/1kewzyjUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UVClX2CG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57003606A31D;
	Wed, 16 Dec 2026 17:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UVClX2CG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4B4E1F00936;
	Wed, 16 Dec 2026 17:31:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442315;
	bh=DwdgxPvqL3pkRrKeKM/6voqqNpJJz1j3WyQgGjHEmuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UVClX2CGCHtgRE9VGc6nnmoSwtfsOzXwoatauDUfnBv1CkY7u/wX/iE73Cqv36W3+
	 NAZyGc3LHUaeIJZngIuUlEqOuNX91JyrdXU3gLAI+30IQDckL3Ky3Fnw8cSewdGaAP
	 9TJQLrb9S13V12Gi/rnDjIWCLDNIqSEtY7v2G3so=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	miklos@szeredi.hu,
	akpm@linux-foundation.org,
	18670333770@163.com,
	guoziyang25@nudt.edu.cn,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.12 737/747] selinux: check FILE__MAP when rechecking remapped backing files
Date: Wed, 16 Dec 2026 15:53:27 +0100
Message-ID: <20261216145325.024100031@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Stephen Smalley <stephen.smalley.work@gmail.com>

commit 1c8761d7cd8004646c585f2bfe639ee529a54652 upstream.

remap_file_pages() establishes a new mapping at a caller-chosen page
offset, so it must pass the FILE__MAP check that mmap() performs.
Give selinux_backing_file_recheck() a bool map argument:
remap_file_pages() requires map on the user-visible file with the
caller's credentials, and on every saved layer and the lowest backing
file with the respective mounter's credentials. mprotect() keeps its
existing checks, where map is not required on any layer.

Cc: stable@vger.kernel.org
Cc: miklos@szeredi.hu
Cc: akpm@linux-foundation.org
Cc: 18670333770@163.com
Cc: guoziyang25@nudt.edu.cn
Link: https://lore.kernel.org/lkml/CAEjxPJ5tOwBfXpqbb_pFkjtHGtrHYL_idAj=es9QDGE1qPLDBA@mail.gmail.com/#r
Fixes: 82544d36b172 ("selinux: fix overlayfs mmap() and mprotect() access checks")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/selinux/hooks.c |   33 +++++++++++++++++++++++++++------
 1 file changed, 27 insertions(+), 6 deletions(-)

--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -3976,22 +3976,43 @@ static inline int file_map_prot_check(co
  * Recheck a backing file that is already installed in a VMA.  Operations
  * which do not go through backing_file_mmap() (mprotect() and
  * remap_file_pages()) only have the lowest backing file at hand, so check
- * the user file with the caller's credentials and every saved layer, then
- * the backing file itself, with the mounter's credentials.
+ * the user file with the caller's credentials, then every saved mounter
+ * layer and the backing file itself with the mounter's credentials.
+ *
+ * remap_file_pages() establishes a new mapping, so it must also pass the
+ * FILE__MAP checks that mmap() performs, on the same subjects and objects;
+ * mprotect() only changes an existing mapping and must not require them.
  */
 static int selinux_backing_file_recheck(const struct file *file,
-					unsigned long prot, bool shared)
+					unsigned long prot, bool shared,
+					bool map)
 {
+	u32 av = file_map_prot_to_av(prot, shared);
 	int rc;
 
+	/* the user-visible file with the caller's credentials */
+	if (map) {
+		rc = __file_has_perm(current_cred(), file, FILE__MAP, true);
+		if (rc)
+			return rc;
+	}
 	rc = __file_map_prot_check(file, prot, shared, false, true);
 	if (rc)
 		return rc;
 
-	rc = backing_mounters_has_perm(file, file_map_prot_to_av(prot, shared));
+	/* every saved intermediate layer with its mounter's credentials */
+	if (map)
+		av |= FILE__MAP;
+	rc = backing_mounters_has_perm(file, av);
 	if (rc)
 		return rc;
 
+	/* the backing file itself with its mounter's credentials */
+	if (map) {
+		rc = file_has_perm(file->f_cred, file, FILE__MAP);
+		if (rc)
+			return rc;
+	}
 	return file_map_prot_check(file, prot, shared, true);
 }
 
@@ -4044,7 +4065,7 @@ static int selinux_mmap_file(struct file
 	 * and a valid mapping can be denied by a spurious fd { use } check.
 	 */
 	if (file && (file->f_mode & FMODE_BACKING))
-		return selinux_backing_file_recheck(file, prot, shared);
+		return selinux_backing_file_recheck(file, prot, shared, true);
 
 	return selinux_mmap_file_common(file, prot, shared, false);
 }
@@ -4146,7 +4167,7 @@ static int selinux_file_mprotect(struct
 	}
 
 	if (backing_file)
-		rc = selinux_backing_file_recheck(file, prot, shared);
+		rc = selinux_backing_file_recheck(file, prot, shared, false);
 	else
 		rc = file_map_prot_check(file, prot, shared, false);
 	if (rc)


