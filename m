Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439869;
	b=rCeUQ07bP/8v7NLbHfxHzRsizqJc2AGrdLOiFiQhhco2L9xcnUh0YzFRmBeXNCncoCM+
	 L8P/9A7dUgBjY2z0Yd7KoN+R28Ynly2scdbNd2TIqcijGlrChOEfaQeSN1xEiwQ491ZCv
	 Jrc6eZ9qDKCtKwWZ+0BQ7xu7s3wihv1l9AD3Q3rwtmRZZXzehuTxbruX7FJxDY9TNNnzB
	 ik8HIO+nAeUu6oSAan0zGT9X+up0p05VwQg+qP+VwS8n5PmGUzR9YrpwI89cX8ZVGf1vK
	 zG7rShZeo10gXfEohgF8p9nnFrAuZNbNlUvEzezxFQ2XbGYw6N0hEVrCX2IYhNaqnRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439869;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=18NvgU0xpD33zJFTr3n9geIjuLDO6Nz3QXl5Bg9xVL4=;
	b=rUQGEazMDQBiBO5rMN6wDS0qKqv4WBy+VVg4AWcHR/iwWKOeGIrLwFiWkppff1d7TK75
	 81b4JvBnVInReNhzFIXA0MEXO1Cu/bAFdfhbQ+M6+D9nDobYrn3v8o05pDI9TT9LNbV2B
	 ynXEcWnbHmWH3IIWoOHkBLHJUAyW+OJ5Q97MIDmcbJF6SMWdLY8DOqf0j028jgmwI87VN
	 G3RmuxMW0t8sxcwq9cPbfT9Ipa+5s7REorYhzpTudewURPC60pwvk7BpGZbh2jkvb2JkY
	 0pguX4A4rGqT3rLoi7INheECFDicwzOHwHz2m/gpkQFsu2NXCJD5aDVrmdBwIJ0BszA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="MVQH7a/r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 575AE606A31D;
	Wed, 16 Dec 2026 16:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MVQH7a/r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9A831F00936;
	Wed, 16 Dec 2026 16:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439869;
	bh=18NvgU0xpD33zJFTr3n9geIjuLDO6Nz3QXl5Bg9xVL4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MVQH7a/rBQD7iUjK82FyZV6zueuprvGaizqfJcTUwfxGWPv+X9upg5n8713pwGWAT
	 Bqu7AmAalXdsu/SEcgTtH1hW5rQxlIATk/Lv+ooAL4ofXzczOrazE8bbY+EOYk/46i
	 TW9w3G9mzP6s2SDW0wwdw7DEUWa5UBHwoiagMxXA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.18 851/986] selinux: keep pending boolean values across policy loads
Date: Wed, 16 Dec 2026 15:51:50 +0100
Message-ID: <20261216145349.322503977@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Christian Göttsche <cgzones@googlemail.com>

commit 6c86abb463d23a25683aba4b884a85de697638ed upstream.

Setting a boolean via selinuxfs takes two steps: writing the pending
value to /sys/fs/selinux/booleans/<name> and then committing all pending
values via /sys/fs/selinux/commit_pending_bools.  A policy load in
between recreates the pending values from the committed ones of the new
policy, so the subsequent commit silently drops the change, while both
writes report success.  With concurrent policy loads, setsebool(8)
therefore occasionally loses updates.

Carry over the pending values of the booleans present in both the old
and the new policy.  For booleans without a pending change this is a
no-op, since security_preserve_bools() already transfers the committed
values to the new policy.  Both the pending values and the policy load
are serialized by the policy mutex.

Cc: stable@vger.kernel.org
Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/selinux/include/conditional.h |    2 ++
 security/selinux/selinuxfs.c           |   23 +++++++++++++++++++++++
 security/selinux/ss/services.c         |   16 ++++++++++++++++
 3 files changed, 41 insertions(+)

--- a/security/selinux/include/conditional.h
+++ b/security/selinux/include/conditional.h
@@ -20,4 +20,6 @@ int security_set_bools(u32 len, const in
 
 int security_get_bool_value(u32 index);
 
+int security_get_bool_index(struct selinux_policy *policy, const char *name);
+
 #endif
--- a/security/selinux/selinuxfs.c
+++ b/security/selinux/selinuxfs.c
@@ -460,6 +460,27 @@ static void sel_remove_old_bool_data(uns
 	kfree(bool_values);
 }
 
+/*
+ * The pending boolean values of a new policy start out as its committed
+ * values.  Carry over the pending values of the booleans that exist in both
+ * policies, so a value written but not yet committed is not silently lost
+ * if a policy load happens in between.
+ */
+static void sel_keep_pending_bools(const struct selinux_fs_info *fsi,
+				   struct selinux_policy *newpolicy,
+				   int *bool_values)
+{
+	unsigned int i;
+	int index;
+
+	for (i = 0; i < fsi->bool_num; i++) {
+		index = security_get_bool_index(newpolicy,
+						fsi->bool_pending_names[i]);
+		if (index >= 0)
+			bool_values[index] = fsi->bool_pending_values[i];
+	}
+}
+
 static int sel_make_policy_nodes(struct selinux_fs_info *fsi,
 				struct selinux_policy *newpolicy)
 {
@@ -493,6 +514,8 @@ static int sel_make_policy_nodes(struct
 	if (ret)
 		goto out;
 
+	sel_keep_pending_bools(fsi, newpolicy, bool_values);
+
 	ret = sel_make_classes(newpolicy, tmp_class_dir,
 			       &fsi->last_class_ino);
 	if (ret)
--- a/security/selinux/ss/services.c
+++ b/security/selinux/ss/services.c
@@ -3067,6 +3067,22 @@ out:
 	return rc;
 }
 
+/*
+ * security_get_bool_index() - look up the index of a boolean by name in the
+ * given policy, e.g. one not yet committed.  Returns -ENOENT if the policy
+ * does not define the boolean.
+ */
+int security_get_bool_index(struct selinux_policy *policy, const char *name)
+{
+	struct cond_bool_datum *booldatum;
+
+	booldatum = symtab_search(&policy->policydb.p_bools, name);
+	if (!booldatum)
+		return -ENOENT;
+
+	return booldatum->value - 1;
+}
+
 static int security_preserve_bools(struct selinux_policy *oldpolicy,
 				struct selinux_policy *newpolicy)
 {


