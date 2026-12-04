Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381511;
	b=0VnW9x5fP0610AP1EQQn5GfCS0mdp8IOQDCL0/ZKE/dF9o9evsd0Xi1rxBkpkLjw0xi9
	 3BFxFZLP0FX0WjNkmZ1Be3d8eHNSDiwK5BY/5aG4FoTQf/osHSrDISnyVsNftQ/EXIWeq
	 AusNovY3ukR9p7hO9/vP21QB0ry5PX0QU1CUeHnLSBPc2GoVtLJ58rZFyTnjGZ57RT1i6
	 +IR8ghH2ypoIfbocIZtJ7HbGiqaiBjx9qtDfq9fdrnlyQcSt8Am3HGARkfIH8SWdIrDXB
	 uAXiYGGDuNYVnEhsmVRsSj990BxD4ePHSZTx9DKVYprWBJylcuFZwKCqy3MzeDlBXgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381511;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+OQbWna8YJN6cu3rv72gx4FdUYslzAfM0jM4TxXFtTg=;
	b=p4XDvGss552p2+MrxO31Yzj11GdBToPAXZ5rfK7957H9PUlisnQdY/7jvaiRTMfu8VDp
	 GlU0hX8ab1wRRFYhzvzLUDZ37CmC2d2hWeF+7A0KE/uME3JGqZKWIYxnEdFwRntWrNnfK
	 T3YsuQOJ86XQfijXB8AdA/a9Et9z2AfA1sUt7havhTMOp3vFUQsttAPVhbUWSsHbUZBWE
	 uuw4Qbbm9mqc5rsqBY8/4RaVBbGFEmeaPdghcsW5iC/dbodq5UVIuz5OdDTwQGMQhLa3r
	 q2aHamrlUoxf0FkTnw4zl+kRvAyRDhECQkATDM5XUAKoFKpgyW+6QnycPnbjQaXErtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mNqpgDHh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944D0606A684;
	Fri,  4 Dec 2026 10:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mNqpgDHh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DC441F00935;
	Fri,  4 Dec 2026 10:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381511;
	bh=+OQbWna8YJN6cu3rv72gx4FdUYslzAfM0jM4TxXFtTg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mNqpgDHh/g56U9Tc/V1Ncc4mfNQwVDkkL1vqBcX9XmNToFtBbnPnGyGPgv++7uHOB
	 LUbt5JUWlhMT2TosW3IFtZ8+6E8Ms3CkGGYt/v4W1cGkDbf5CxCpQHXkbSW6DGF3Xw
	 tVTJTCFKsVa95h/oWlhnU3tG61kN/bvhWOQ1V6to=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dwi Siswanto <me@dw1.io>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack3000@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 735/742] landlock: Fix layer composition of LANDLOCK_ACCESS_FS_REFER
Date: Fri,  4 Dec 2026 19:09:59 +0900
Message-ID: <20261204100654.626727763@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/landlock/domain.h       |   13 ++++++++++---
 security/landlock/errata/abi-4.h |   21 +++++++++++++++++++++
 2 files changed, 31 insertions(+), 3 deletions(-)

--- a/security/landlock/domain.h
+++ b/security/landlock/domain.h
@@ -257,9 +257,16 @@ static inline access_mask_t
 landlock_get_fs_access_mask(const struct landlock_domain *const domain,
 			    const u16 layer_level)
 {
-	/* Handles all initially denied by default access rights. */
-	return domain->layers[layer_level].handled.fs |
-	       _LANDLOCK_ACCESS_FS_INITIALLY_DENIED;
+	access_mask_t handled = domain->layers[layer_level].handled.fs;
+
+	/*
+	 * Handles all initially denied by default access rights, but only for
+	 * layers handling filesystem accesses.
+	 */
+	if (handled)
+		handled |= _LANDLOCK_ACCESS_FS_INITIALLY_DENIED;
+
+	return handled;
 }
 
 static inline access_mask_t
--- a/security/landlock/errata/abi-4.h
+++ b/security/landlock/errata/abi-4.h
@@ -20,3 +20,24 @@
  * that rely on these protocols while using Landlock network restrictions.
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


