Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442298;
	b=OoaIGyxLeRt7Int5u4mPymTJBxJ/f5ynwjzDl7gDM6ru6orgrpjaFyPvNvawrs7NrjJF
	 h614d3kfCMInQBm//NYiuVFnpFJ4M2pOtMSpUovfZvmgfDnMbGaroLzweouOEvzM7Fd1t
	 ULnNGWuM7MujZdpaujxOoUKBCQ/JAfY0pehz5eXY44rkpJ5HU59v/4N1OTWbhi/0iXzvz
	 79ozK5NFwXl5hbLepqBSsS83vai7XtjsKKZCvilLocBDxgRk2XW6T0W5ytdYhYk2zWPiI
	 IMwLG+thmtCO2D0tSuGMoA4Mj86mEL5RYEp2+zPbcZKCrMm4GJvRxnXIC+8q3b+8a3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442298;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kHv4WPKF9TJ3O8euyPbxIX2xTUgcZR4raosLK5JBDB8=;
	b=KpDqM6dVFWzYK2YNrCydKTx/Bu02RAWC1/ykxNLbBQD6aG4NZWheA/lgAHGs2/LgL1Ra
	 69Bja3krbytzD8HaH+8R5ml2FzvJfb3W5v/9WcQR8v5p0RN4pJH4M18MddiCHSR0andh5
	 2CYwRBUXqK+jVJoqJIZJWuCLDgLK5JNqii4vqjNiJW5oV5Qat033Ken7Rd9VaOA7IuvO5
	 aNCf3XKkOd32beCYqdVKzkoqJZ4aYo2IEB42G2MxSEcTJVcG4TYkGb+hypicX+bIirMi+
	 i8fr86ZMRhAcLgTB2KlM0ydyhdANa+VX9zJF2fUGLGuybRGIGgKNcTDV3QnScofvXMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ye5Nw2nw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B317C606A31D;
	Wed, 16 Dec 2026 17:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ye5Nw2nw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 130EE1F00936;
	Wed, 16 Dec 2026 17:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442298;
	bh=kHv4WPKF9TJ3O8euyPbxIX2xTUgcZR4raosLK5JBDB8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ye5Nw2nwoEyPqr0hG+CUCpykKmaMhwOol42Hqqtp2DNXlWbcehhAaDtfIXGdjr/7W
	 kftHr57VNk4aEMwmZHeKjFquXAojn1XZ1vpTDjyk3KVa6CuBWYhL8NElE4aSyg096w
	 vWei+AUkckg9b5IR3SKynKuWOzgQmz48YINxR/gc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.12 731/747] selinux: keep pending boolean values across policy loads
Date: Wed, 16 Dec 2026 15:53:21 +0100
Message-ID: <20261216145324.880337873@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -20,4 +20,6 @@ int security_set_bools(u32 len, int *val
 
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
@@ -3131,6 +3131,22 @@ out:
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


