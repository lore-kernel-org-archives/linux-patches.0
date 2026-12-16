Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439877;
	b=A90vkyCBsFrMuo1NFRMkW9/Mo/T+VVv6ay9Njqz9Gd08+bhuxg6LDvIvILk4r+xM90Mj
	 sRcoiH6yvOhTQgifXKNcfGA7aEvpbWwkmpdHxAZwnHzVlYpi6DibGWEy/9pErVSCJHzDQ
	 GI10FJDn8Y/i6ZjoFMN2YaI1gWF9UK2zwBM/45jg7Mpim7mPh/U9C4dz7lXjJqVYjS0bU
	 QK7aUJuFqYMsAu6UyP+RzlI36JFGB4NSENLx0ISHC3tXuCsrFvRFFAWJkyG4vuDq5lSmz
	 C/+Enzi0nUQQHdEAwKDKHD+phUa85mlwWHnDjSBnJT73rfvOL0svR1TNZXnW6L0/rmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439877;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bwv3n95zoklPdMyv+vpc6Ohsu6OBcg8jWXSVA/z5+TE=;
	b=snLYbKOnk7ck6VQLeFPeTcd1Hc7s4fMbLp94y9aXvJQ4znQSldmmSF5lywgLr14S0y6H
	 kTU2WFRDIb4iJwRVpVgV2we70BwAEdhuP3BeCNGJfOrEsAfem6vkuGRaZISJquUo6PNEy
	 g852D6xuRu9JPeaFdch3DI5i4GBwtp2oABV0psvlwbowWpYrJSzaZpfN0EoRF/A70CGW9
	 jIjX31HaOJOr24Pv8Bmvnvdmhn4OrnpZzp8HhfS3HiEQRo4YqhSzjnZjhUH7X0w/EOTRH
	 +7QLtvNMqPvtc/L5xuX08sPlmYNBmfyUH33yJFoJqhHt8j9nrop0Jc8jDbuiIB9/UCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fXL0Flcn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA81606A31D;
	Wed, 16 Dec 2026 16:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fXL0Flcn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F07BE1F00936;
	Wed, 16 Dec 2026 16:51:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439877;
	bh=Bwv3n95zoklPdMyv+vpc6Ohsu6OBcg8jWXSVA/z5+TE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fXL0FlcnR0MPDDeA7cYOebghF5DdOcDjaJjQZqFEmvJTYaHNz4kV10ZOR+nUaE7US
	 kSFnsHm/o9NmTAhysw1rmk9mWlhnFat8M+/B8Hg+AwzS/ZeI4jiJh44L5+gkFH7pGu
	 gqSlcW1pWjWU4YPBpQR0lL7QtQCwT+fdZrzERfN0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	miklos@szeredi.hu,
	akpm@linux-foundation.org,
	18670333770@163.com,
	guoziyang25@nudt.edu.cn,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.18 854/986] selinux: recheck backing files on remap_file_pages()
Date: Wed, 16 Dec 2026 15:51:53 +0100
Message-ID: <20261216145349.397736349@linuxfoundation.org>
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

From: Ziyang Guo <guoziyang25@nudt.edu.cn>

commit e4c92daf5c50a040912f15ca47698f165bd85b5c upstream.

remap_file_pages() re-runs the mmap permission check on the file that is
already installed in the VMA.  On a stacked filesystem that file is the
backing file, but the check is still the plain mmap_file hook: it checks
the backing inode with the caller's credentials instead of the mounter's,
skips the intermediate backing layers, and can deny a valid remap with a
spurious fd { use } check between the caller and the mounter domain.

Reuse the backing-file recheck that mprotect() performs: check the user
file with the caller's credentials, then every saved mounter and the
lowest backing file with the mounter's credentials.  The helper is shared
with selinux_file_mprotect() so the two paths cannot drift apart again.

With an overlayfs mount and a policy that grants the user access to the
top-level file but no fd { use } to the mounter domain,
remap_file_pages() fails with EACCES and logs the following denial, while
it succeeds after this change:

  avc:  denied  { use } for pid=123 comm="remap"
    scontext=...user_t tcontext=...mounter_t tclass=fd

Policies that deny the user file or a backing layer still deny the remap.

Cc: stable@vger.kernel.org
Cc: miklos@szeredi.hu
Cc: akpm@linux-foundation.org
Cc: 18670333770@163.com
Cc: guoziyang25@nudt.edu.cn
Link: https://lore.kernel.org/lkml/CAEjxPJ5tOwBfXpqbb_pFkjtHGtrHYL_idAj=es9QDGE1qPLDBA@mail.gmail.com/#r
Fixes: 82544d36b172 ("selinux: fix overlayfs mmap() and mprotect() access checks")
Signed-off-by: Ziyang Guo <guoziyang25@nudt.edu.cn>
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/selinux/hooks.c |   56 ++++++++++++++++++++++++++++++++++-------------
 1 file changed, 41 insertions(+), 15 deletions(-)

--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -4130,6 +4130,29 @@ static inline int file_map_prot_check(co
 	return __file_map_prot_check(file, prot, shared, mounter_check, false);
 }
 
+/*
+ * Recheck a backing file that is already installed in a VMA.  Operations
+ * which do not go through backing_file_mmap() (mprotect() and
+ * remap_file_pages()) only have the lowest backing file at hand, so check
+ * the user file with the caller's credentials and every saved layer, then
+ * the backing file itself, with the mounter's credentials.
+ */
+static int selinux_backing_file_recheck(const struct file *file,
+					unsigned long prot, bool shared)
+{
+	int rc;
+
+	rc = __file_map_prot_check(file, prot, shared, false, true);
+	if (rc)
+		return rc;
+
+	rc = backing_mounters_has_perm(file, file_map_prot_to_av(prot, shared));
+	if (rc)
+		return rc;
+
+	return file_map_prot_check(file, prot, shared, true);
+}
+
 static int selinux_mmap_addr(unsigned long addr)
 {
 	int rc = 0;
@@ -4167,11 +4190,21 @@ static int selinux_mmap_file(struct file
 			     unsigned long prot, unsigned long flags)
 {
 	const unsigned long map_type = (flags & MAP_TYPE);
+	bool shared = (map_type == MAP_SHARED ||
+		       map_type == MAP_SHARED_VALIDATE);
 
-	return selinux_mmap_file_common(file, prot,
-					(map_type == MAP_SHARED ||
-					 map_type == MAP_SHARED_VALIDATE),
-					false);
+	/*
+	 * remap_file_pages() passes the backing file that is installed in the
+	 * VMA.  The regular mmap() path checks the user file and then calls
+	 * selinux_mmap_backing_file() from backing_file_mmap(); re-run the
+	 * backing checks here as well, otherwise the backing inode is checked
+	 * with the caller's credentials, the intermediate layers are skipped
+	 * and a valid mapping can be denied by a spurious fd { use } check.
+	 */
+	if (file && (file->f_mode & FMODE_BACKING))
+		return selinux_backing_file_recheck(file, prot, shared);
+
+	return selinux_mmap_file_common(file, prot, shared, false);
 }
 
 /**
@@ -4215,7 +4248,6 @@ static int selinux_file_mprotect(struct
 	int rc;
 	const struct cred *cred = current_cred();
 	u32 sid = cred_sid(cred);
-	u32 av;
 	const struct file *file = vma->vm_file;
 	bool backing_file;
 	bool shared = vma->vm_flags & VM_SHARED;
@@ -4271,18 +4303,12 @@ static int selinux_file_mprotect(struct
 		}
 	}
 
-	rc = __file_map_prot_check(file, prot, shared, false, backing_file);
+	if (backing_file)
+		rc = selinux_backing_file_recheck(file, prot, shared);
+	else
+		rc = file_map_prot_check(file, prot, shared, false);
 	if (rc)
 		return rc;
-	if (backing_file) {
-		av = file_map_prot_to_av(prot, shared);
-		rc = backing_mounters_has_perm(file, av);
-		if (rc)
-			return rc;
-		rc = file_map_prot_check(file, prot, shared, true);
-		if (rc)
-			return rc;
-	}
 
 	return 0;
 }


