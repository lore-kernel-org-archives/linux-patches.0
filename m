Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914040;
	b=2k3IIsS9/DwbEEO4V8H/hFeclUqxPOj8kLSUPoydt2kyk99fixLApPfJG+S19P/M+R5s
	 qcNDk1PU9GB15h2mnAEh/sDq6khm04WVifq9j5Q7WWRQq1FNUOwosZmJVqilLUJ3+vf6I
	 bKqKgrCbFkAwW8fFqqHkC9GbnEJeAw41rFEDM8R5kCgup/B6aYJ2UCxvXaHWZUyga6XDu
	 diwLEDzQpLcf98dHnWXltccHjpg5u02zlYVQv5HtCotY3BRvBJv9a6amJsXYySCRy/las
	 8qxUJsFfD8B5oEMzOLSmWWh5ZbyxGBwV0y/HlLYHulTxHHzlNHMoaMu2qTmXaSeum2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=j2VB8F2kgAUB+ofB4SMxJ4XQY1aYzEizbljWgEActYc=;
	b=wtrCqKMOYbeFl0+flv8RHsQgeIU+rJ0fbj6R0L0cX0tclGWkq/8qaPuUP6qZvioNPEVS
	 W5rXi68/oS6iCGs3OAruJga0+xLykGfGjNibhEF+8JjZOPnxX47Gafq6mKXLJc/S6U+90
	 AvNhDGLAY/HAQ0kKb0aymkcZCfa+eBDZFDvpcpjKzQm6qV9TzfTJTQuiTARJBzpq5z/lI
	 x7z/qAE3T89QFAS8LcdNYHwM+f0VCrK/UHkIzR96RDhENr4qCcUEYc/RNfLKHn1+xgUVl
	 clTSx3U8kVd2s/zW+D1sy2y8OpjK4dhEwRUZbJqyVgMgue+2zIn3FO8FUN9iOLKuWYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lJSH3Oc8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C9E606A32E;
	Thu, 10 Dec 2026 14:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lJSH3Oc8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D064E1F00936;
	Thu, 10 Dec 2026 14:47:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914040;
	bh=j2VB8F2kgAUB+ofB4SMxJ4XQY1aYzEizbljWgEActYc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lJSH3Oc83HlDmtMbFsiKSizjWon2edggC37AgrqMaCbdQvKKIcwMjZeQQtBEg8M4I
	 eonFJfC42Bcx7tI+8jy1CCKBb3pXDJ/NHCpJALO2EWiJnbCoqChD55PoT9XTFMAAp8
	 csFOFlsbjpJVM6OJmhyE1vwgSmY51Bq7lQ0iE4E8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dwi Siswanto <me@dw1.io>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack3000@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 099/592] landlock: Fix layer composition of LANDLOCK_ACCESS_FS_REFER
Date: Thu, 10 Dec 2026 14:32:50 +0100
Message-ID: <20261210134034.907409445@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Günther Noack <gnoack3000@gmail.com>

[ Upstream commit 0ad8ea7fa7dc0f0d0e45f7ed4933d5433dac4291 ]

In landlock_get_fs_access_mask(), only add the
LANDLOCK_ACCESS_FS_REFER right if any filesystem access rights are
handled at all.  This prevents us from accidentally treating
non-filesystem layers as if they handled LANDLOCK_ACCESS_FS_REFER.

landlock_get_fs_access_mask() is used when initializing the layer
masks for doing access right checks, so this bug meant that we
unintentionally denied "refer" (e.g., link, rename) operations in
layered cases, where the same operation would have been accepted if
only either one of the two layers had been enforced.  If the rulesets
individually allow an operation, the composition of these rulesets
should also allow it.

The bug only manifests as soon as one other layer handles filesystem
access rights.  Otherwise, Landlock filesystem path walk is guarded by
an early exit for the case that no filesystem-enforcing layer exists.

Reported-by: Dwi Siswanto <me@dw1.io>
Closes: https://github.com/landlock-lsm/linux/issues/67
Closes: https://github.com/landlock-lsm/go-landlock/issues/66
Fixes: fff69fb03dde ("landlock: Support network rules with TCP bind and connect")
Cc: stable@vger.kernel.org
Signed-off-by: Günther Noack <gnoack3000@gmail.com>
Link: https://patch.msgid.link/20261113-b4-landlock-refer-nonfs-layer-v3-1-02d7e42bcdfd@gmail.com
Signed-off-by: Mickaël Salaün <mic@digikod.net>
[ sashal: Adapted the fix to the older layout by patching landlock_get_fs_access_mask() in ruleset.h (struct landlock_ruleset, unprefixed INITIALLY_DENIED macro) and fitting the erratum hunk to different context in abi-4.h. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 security/landlock/errata/abi-4.h | 21 +++++++++++++++++++++
 security/landlock/ruleset.h      | 13 ++++++++++---
 2 files changed, 31 insertions(+), 3 deletions(-)

diff --git a/security/landlock/errata/abi-4.h b/security/landlock/errata/abi-4.h
index c052ee54f89f6..e678a4d79d535 100644
--- a/security/landlock/errata/abi-4.h
+++ b/security/landlock/errata/abi-4.h
@@ -13,3 +13,24 @@
  * protocols to operate without unnecessary restrictions.
  */
 LANDLOCK_ERRATUM(1)
+
+/**
+ * DOC: erratum_5
+ *
+ * Erratum 5: Denial of ``LANDLOCK_ACCESS_FS_REFER`` in layered domains
+ * ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+ *
+ * This fix addresses an issue where ``LANDLOCK_ACCESS_FS_REFER`` was implicitly
+ * handled in domain layers that handle no filesystem access rights.
+ *
+ * With this fix, a reparenting operation is allowed in a layered Landlock
+ * domain if and only if each layer, enforced on its own, would allow it.
+ *
+ * Impact:
+ *
+ * In kernels without this fix, if a domain combined a layer that handles
+ * filesystem access rights with a layer that doesn't, the resulting layered
+ * domain would deny all ``LANDLOCK_ACCESS_FS_REFER`` operations, even when the
+ * filesystem layer granted these operations with a rule.
+ */
+LANDLOCK_ERRATUM(5)
diff --git a/security/landlock/ruleset.h b/security/landlock/ruleset.h
index 631e24d4ffe96..aaa3651c761ce 100644
--- a/security/landlock/ruleset.h
+++ b/security/landlock/ruleset.h
@@ -364,9 +364,16 @@ static inline access_mask_t
 landlock_get_fs_access_mask(const struct landlock_ruleset *const ruleset,
 			    const u16 layer_level)
 {
-	/* Handles all initially denied by default access rights. */
-	return ruleset->access_masks[layer_level].fs |
-	       LANDLOCK_ACCESS_FS_INITIALLY_DENIED;
+	access_mask_t handled = ruleset->access_masks[layer_level].fs;
+
+	/*
+	 * Handles all initially denied by default access rights, but only for
+	 * layers handling filesystem accesses.
+	 */
+	if (handled)
+		handled |= LANDLOCK_ACCESS_FS_INITIALLY_DENIED;
+
+	return handled;
 }
 
 static inline access_mask_t
-- 
2.53.0



