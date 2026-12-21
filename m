Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869405;
	b=IlduMQZRX7eq3wNyIoBDayGPK+/ELTqEkv3sOOTRCG0rJksxMQDz8fYr6G+WKZEzGe7i
	 r3tsWsd9zObfQJQNLjviA+QYl2cb3DyxvN+xR8ueGRJaVRHigRXfGqzp1kGbtgoJ4NQsr
	 9cWF0S+mNTmO5Vi1pqpTkicriIC+J8mN1txS4tTbUXkX6RQXGtoXHiOKpv6+cnQZQcuJ6
	 jzfMYNFy3SHj57aA8dG7u6CQhuPAvx4Xnty1/hPFHbLhHJi1IafcYst7OindPgot77mtg
	 zPrhkfW5B7z4ohz8IUZg1M1BPHf4F52XILM/JjnC7Zy4xyugdCNgW/waEXaGAnSMQHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gbf33dc3t/2vKKl/B9ZwRDzHOGpzbFsxQz+AjVOc8wE=;
	b=0JdjSKwEtDfF8hXmLzvTrQHAN3j9T4r5iRmvOgeBf9q7vODkQSOj3Boh9vrz5D327ADY
	 cPyVvP/9aLJwgx/lBiAYKJfTT6qt6ZauoE1hhcSC/cfzbmlYPuJ9wlnyTajP13TQytNVj
	 psbN1px/zEA24mqsPgvXJzSyPPLAnSJ3QqQXxm2M48wIeqMI53r/jxEZjIFw4mTlGOBxk
	 PADNwGqazbs/uVtCkDQFnQglqWs0Vj1M5s19cfwDIe8u/SZAe66ln4oYuqeEVm+2ZdWR0
	 YBVQhccVsul9qEDFTgwcQZ/wtggdlqFUnl7CLpZGML1oUKErL2zde176XxUf9qv/ivA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w5Xb12O6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1F6606A31A;
	Mon, 21 Dec 2026 16:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w5Xb12O6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACE831F000D9;
	Mon, 21 Dec 2026 16:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869405;
	bh=gbf33dc3t/2vKKl/B9ZwRDzHOGpzbFsxQz+AjVOc8wE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w5Xb12O6x3cKqoYR+WNEUtiwlz9AaBLe8xdPDnomQudoK0OYzjGerGIFYib5oYssy
	 j656juRB6AIBn8GNiMzB1jhdjM4oe2ODRqeaAs9zmqd64hGVFlWY81gn/cJCp+3Ryg
	 3ITxuU/UY7k+yb8TMMn46iYopAQHzL2ke/qdXpfU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amir Goldstein <amir73il@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.18 023/336] ovl: do not report atomic write limits in statx
Date: Mon, 21 Dec 2026 16:49:24 +0100
Message-ID: <20261221155103.860418948@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Amir Goldstein <amir73il@gmail.com>

commit 1968af98d3f027aa84a3df72bff6d8cbf62aa679 upstream.

ovl_getattr() returns the statx of the real file, including the atomic
write limits and STATX_ATTR_WRITE_ATOMIC.  But overlayfs files do not
set FMODE_CAN_ATOMIC_WRITE, so a write with RWF_ATOMIC to an overlayfs
file fails with EOPNOTSUPP.

fsx enables atomic writes when statx reports atomic write limits, so
generic/091, generic/263 and generic/760 fail on overlayfs over xfs
with "dowrite: write: Operation not supported".

Keep STATX_WRITE_ATOMIC in the result mask, but clear
STATX_ATTR_WRITE_ATOMIC and the limits, which tells the caller that
atomic writes are not supported.

Fixes: 0f9ca80fa4f9 ("fs: Add initial atomic write support info to statx")
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
Link: https://patch.msgid.link/20261214125400.2751010-1-amir73il@gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/overlayfs/inode.c |   12 ++++++++++++
 1 file changed, 12 insertions(+)

--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -178,6 +178,18 @@ int ovl_getattr(struct mnt_idmap *idmap,
 	generic_fill_statx_attr(inode, stat);
 
 	/*
+	 * Overlayfs files do not support RWF_ATOMIC, so do not report the
+	 * atomic write limits of the real file.
+	 */
+	if (stat->result_mask & STATX_WRITE_ATOMIC) {
+		stat->attributes &= ~STATX_ATTR_WRITE_ATOMIC;
+		stat->atomic_write_unit_min = 0;
+		stat->atomic_write_unit_max = 0;
+		stat->atomic_write_unit_max_opt = 0;
+		stat->atomic_write_segments_max = 0;
+	}
+
+	/*
 	 * For non-dir or same fs, we use st_ino of the copy up origin.
 	 * This guaranties constant st_dev/st_ino across copy up.
 	 * With xino feature and non-samefs, we use st_ino of the copy up


