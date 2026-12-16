Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433651;
	b=jGtS9kk5cYf9dmItyiQXVXbv4zZuQxLtl7OM3T4SMCPy7cDAIXx575156iJ/q0e5or+t
	 DVmu+elw0wv4WbrtuGSjHSoTt7/+rcNSSQ6Lg6MpNe3Bzg40SRJc98s8QEc9Q5AOjUZOQ
	 z0JVOuVwmvZ997vtXEVVi/KAnASTFUOq9jlSnq5oh/fMC4GeQdAAG73wgU66JRAb8F+Dp
	 uuQaWR5lOsoc9uY54KAlpFkEYyXtrR/OdqQZ7I4g1lzdCLnq4MNI5t8GO52AB89Pv/ult
	 mZVJ8w7wFnzjb6ttnHQrFiDQ0qyzBAFhYn3QbH/MqHhWdm9oMB+OYNTvZ/vTxdrxKIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433651;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NlpRUZZdOIcKptJoqedyMkntgBSKDV8MAB1p2DikPLk=;
	b=aChUg7/m1k8D4FXflcwhJfit+UVvhC7CTHuU3EUhgVuduem90EShoDH+OWmL3Njq2Y7f
	 6nxksExn1j5m1XrqoO/7+CmQ/EQCiSDXbz4L5VCBdEbwy9srEZ9yxE74lTT/P50u10fkU
	 0TkUlB+XxBOCyUvRzVfmsxNJT+XEGIyaBiNe2/ayZvVLsGtzRXD52OeT9mEeXJtz9/4p4
	 jGqIrMiRxp/moN4DUZZUHD3QaRKPRIOTzXGdW4JMjzKVnkpszfTM7VHTw745Or7fC/9G3
	 r8Tcgqg+U9UnxRjvbkRpxB8GgKwgH+66Ao9cIeIEPfYY+5ElsYrlnRtBlzDZj0I936w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FV3oq1MM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19A0606A31D;
	Wed, 16 Dec 2026 15:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FV3oq1MM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42BC21F00936;
	Wed, 16 Dec 2026 15:07:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433650;
	bh=NlpRUZZdOIcKptJoqedyMkntgBSKDV8MAB1p2DikPLk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FV3oq1MM3WZpzNgomw5qyg+unqaCDA/DiMcKzhVgOxbZ6Fii9GoqHCcs/jj74oXuC
	 dyikcCFPeuxvkMn28MGm0DopIFuXSK1gMSoPoXbYXlQuHC0MIKKMC9alOtUO0VDmM8
	 DBwxdGWACMwNkkMFfRFsuHH/xf7hcr8vmA/NDHQ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack3000@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0279/1124] landlock: Clarify implicit handling of LANDLOCK_ACCESS_FS_REFER
Date: Wed, 16 Dec 2026 15:40:20 +0100
Message-ID: <20261216145349.446698132@linuxfoundation.org>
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

From: Günther Noack <gnoack3000@gmail.com>

[ Upstream commit 57493c3b7f449a60d1c43322158671b98684f9b1 ]

The LANDLOCK_ACCESS_FS_REFER right is handled implicitly in a ruleset,
but only if any other filesystem access right is declared as handled
in the given ruleset.

The old documentation was still a remnant from the times when
filesystem access rights were the only access rights that existed in
Landlock, but it became misleading when we introduced additional types
of access rights.

Fixes: fff69fb03dde ("landlock: Support network rules with TCP bind and connect")
Signed-off-by: Günther Noack <gnoack3000@gmail.com>
Link: https://patch.msgid.link/20261113-b4-landlock-refer-nonfs-layer-v3-5-02d7e42bcdfd@gmail.com
[mic: Reword _LANDLOCK_ACCESS_FS_INITIALLY_DENIED comment, fix comment
wrapping, and include erratum 5 in userspace-api/landlock.rst]
Signed-off-by: Mickaël Salaün <mic@digikod.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/userspace-api/landlock.rst   |  3 +++
 include/uapi/linux/landlock.h              | 17 +++++++++--------
 security/landlock/access.h                 | 11 +++++------
 tools/testing/selftests/landlock/fs_test.c |  7 ++++---
 4 files changed, 21 insertions(+), 17 deletions(-)

diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
index 84cb7bf6b3ed6..120f6fc0e573b 100644
--- a/Documentation/userspace-api/landlock.rst
+++ b/Documentation/userspace-api/landlock.rst
@@ -581,6 +581,9 @@ in the running kernel.
 .. kernel-doc:: security/landlock/errata/abi-1.h
     :doc: erratum_4
 
+.. kernel-doc:: security/landlock/errata/abi-4.h
+    :doc: erratum_5
+
 How to check for errata
 ~~~~~~~~~~~~~~~~~~~~~~~
 
diff --git a/include/uapi/linux/landlock.h b/include/uapi/linux/landlock.h
index cceda3b3b9618..abcc4da38f664 100644
--- a/include/uapi/linux/landlock.h
+++ b/include/uapi/linux/landlock.h
@@ -22,10 +22,10 @@
  * enacted.  Vice versa, access rights that are not specifically listed here are
  * not going to be denied by this ruleset when it is enacted.
  *
- * For historical reasons, the %LANDLOCK_ACCESS_FS_REFER right is always denied
- * by default, even when its bit is not set in @handled_access_fs.  In order to
- * add new rules with this access right, the bit must still be set explicitly
- * (cf. `Filesystem flags`_).
+ * For historical reasons, as soon as any filesystem access right is handled in
+ * @handled_access_fs, the %LANDLOCK_ACCESS_FS_REFER right is always denied as
+ * well.  In order to add new rules with this access right, the bit must still
+ * be set explicitly (cf. `Filesystem flags`_).
  *
  * The explicit listing of *handled access rights* is required for backwards
  * compatibility reasons.  In most use cases, processes that use Landlock will
@@ -376,10 +376,11 @@ struct landlock_net_port_attr {
  *   This access right is available since the second version of the Landlock
  *   ABI.
  *
- *   This is the only access right which is denied by default by any ruleset,
- *   even if the right is not specified as handled at ruleset creation time.
- *   The only way to make a ruleset grant this right is to explicitly allow it
- *   for a specific directory by adding a matching rule to the ruleset.
+ *   This is the only access right which is denied by default by any ruleset
+ *   that handles filesystem access rights, even if the right is not specified
+ *   as handled at ruleset creation time.  The only way to make a ruleset grant
+ *   this right is to explicitly allow it for a specific directory by adding a
+ *   matching rule to the ruleset.
  *
  *   In particular, when using the first Landlock ABI version, Landlock will
  *   always deny attempts to reparent files between different directories.
diff --git a/security/landlock/access.h b/security/landlock/access.h
index 1b1dede279255..a06a5f69b0646 100644
--- a/security/landlock/access.h
+++ b/security/landlock/access.h
@@ -18,10 +18,9 @@
 #include "limits.h"
 
 /*
- * All access rights that are denied by default whether they are handled or not
- * by a ruleset/layer.  This must be ORed with the .handled field of all
- * domain->layers[] entries when we need to get the absolute handled access
- * masks, see landlock_upgrade_handled_layer_config().
+ * All filesystem access rights that are denied by default when a layer handles
+ * any filesystem access right, even if they are not explicitly declared as
+ * handled themselves.  See landlock_upgrade_handled_layer_config().
  */
 /* clang-format off */
 #define _LANDLOCK_ACCESS_FS_INITIALLY_DENIED ( \
@@ -149,8 +148,8 @@ static inline struct layer_config
 landlock_upgrade_handled_layer_config(struct layer_config layer_config)
 {
 	/*
-	 * All access rights that are denied by default whether they are
-	 * explicitly handled or not.
+	 * All filesystem access rights that are denied by default as soon as
+	 * any other filesystem access right is handled.
 	 */
 	if (layer_config.handled.fs)
 		layer_config.handled.fs |= _LANDLOCK_ACCESS_FS_INITIALLY_DENIED;
diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index 732d8489df2fc..84a9385aa009e 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -3041,8 +3041,8 @@ TEST_F_FORK(layout1, reparent_exdev_layers_rename1)
 
 	/*
 	 * Moving the file2_s1d3 file below dir_s2d3 is denied because the
-	 * second layer does not handle REFER, which is always denied by
-	 * default.
+	 * second layer does not handle REFER, which is always denied as soon as
+	 * any other filesystem access right is handled.
 	 */
 	ASSERT_EQ(-1, rename(file2_s1d3, file1_s2d3));
 	ASSERT_EQ(EXDEV, errno);
@@ -3080,7 +3080,8 @@ TEST_F_FORK(layout1, reparent_exdev_layers_rename2)
 	ASSERT_EQ(EXDEV, errno);
 	/*
 	 * Modifying the layout is now denied because the second layer does not
-	 * handle REFER, which is always denied by default.
+	 * handle REFER, which is always denied as soon as any other filesystem
+	 * access right is handled.
 	 */
 	ASSERT_EQ(-1, rename(file2_s1d2, file1_s2d3));
 	ASSERT_EQ(EXDEV, errno);
-- 
2.53.0



