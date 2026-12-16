Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436326;
	b=LN522VLwEgwFIlQthTbAZ08YbxzmUAxuJNkn6F7m2axpxh+bsKB9LGMpBkRc3NnnqNgP
	 sIZwN0urTGHjTVwkAjUXkvUo2iKQ7eug1HjaPuw1g3dIlYCZ+CPpPTjOekbQqGZOAO9G4
	 LxLzuO5SbaI1/qGfLlWA8cMjIpBjKq32oWzE20jtcd6p9OQF/jUmuNurf6Nlxv2YhSwyd
	 C/NEchyG/RFbYoHtcu+mWXdPjzHmcym/EL0j65cMF0UaRBMwfHOUXc9PSxxtC9enK6gfG
	 /yio6hgNswJFqXn1nuJCB2zWQKLN88OB43Gq9yCJoD8wzy6x+P+h509LSsOlnotid3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lJdHgvnXsrI2XzU67o9FlpdXuDeLQJBU/zqXAS6ROws=;
	b=5eYk8Cu3n4jCJ0SW1ulOQOfL0pARMv8Ha5uFDL8a7FOMonAJlmVV+ETKVAkShNsQ2XSX
	 AmBh9np8BO1wIWFl5QnMrkmsC8Z6SpLhjSwswEo9Kuh8k97VlJo4zt8f0KVirEgFP4el1
	 1ekvk0rk1hFBFjAOY0PiSQqvkZtTIfrdyDa55LLjTQI8ZIyR/E9YnjvrgJbDB/0Cr/d4s
	 9WiTILQkmjmySw612zVH2kWRrIHomAqqSqi5fiRsL2JeJvLmGSxVzZwJMUykJ894z/u4R
	 BQr1BKCXLCsWWroL+VjNIQNzhrGgCMlue2qheUebUWRMvXo9mLQ8HMAvfme43V1J+fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hr2RN7J8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C39C606A326;
	Wed, 16 Dec 2026 15:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hr2RN7J8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0CFA1F01562;
	Wed, 16 Dec 2026 15:52:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436326;
	bh=lJdHgvnXsrI2XzU67o9FlpdXuDeLQJBU/zqXAS6ROws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hr2RN7J86KekagqBFOwLDiVq296vvt56BZHQM67cMnW5MFmRCDNshTttvWqb7mxRR
	 6a7jMzWyZwJHiN5YUY/UB1MrXoZFvtPMVk3dTMRR+dNVT09o6EMRS6VF/M4rWa8hBy
	 l0wHneOi79dsNfAQcBXEUg9eqdsUCeQNeeA33QCI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 7.3 1015/1124] selinux: keep pending boolean values across policy loads
Date: Wed, 16 Dec 2026 15:52:36 +0100
Message-ID: <20261216145408.191285736@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -458,6 +458,27 @@ static void sel_remove_old_bool_data(uns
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
@@ -492,6 +513,8 @@ static int sel_make_policy_nodes(struct
 	if (ret)
 		goto out;
 
+	sel_keep_pending_bools(fsi, newpolicy, bool_values);
+
 	ret = sel_make_classes(newpolicy, tmp_class_dir,
 			       &fsi->last_class_ino);
 	if (ret)
--- a/security/selinux/ss/services.c
+++ b/security/selinux/ss/services.c
@@ -3070,6 +3070,22 @@ out:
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


