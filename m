Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385275;
	b=tV6JsEpACy0rKZGUy+BOdP8Rrmx1P7vWT4r/fnLjqGV7MKSM+5P1lXwfVbJQZRm5xEw7
	 1XASk/YUrNhPcw5ipfXHYFng/NOVsX3CM3prSQbV6CSgFxE09YvFJ7RwXz6LNvYJ/PtbB
	 qnv0o1ofJYhkEJWHngvtRs4euwz8W1rFMcyXveyxzt8h/4y2pFM2uvn4K2yuBpEzxOmEB
	 h0AScERICyQlS9mnl/xmLvTYJJdRp6QQ+vdnyffuOlCio+EX9Lx1mCAVfop33aYJE0CoD
	 kSXFp6Grz4CUj+TuGtolyI5XnMmXt8ja8smT94/QnUPZGO0n/cDIm3RuyygiULGswnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385275;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ziQdoDDrbXOR3cWA66IyZV4SXmWAuDJ25X6eRABUbj4=;
	b=SrId+9eS3hMAiN6nRDxRP97cvqfvsLVibniUSU5ne0Hn4xSy3FNaXkD2VtTl8UBxidrJ
	 AfCKX00AxhNVTfTlGSfiFvChdCelMkFKoeOhg6yn/Q6qJ8hUbiHs8sEwKs4cbaYusjWT/
	 X0quzbKAyzLMxFiNN6++hyoCGQptocATyoDl6HPNAZ5p135sZNmmGJ86Ke+u/B1sZBF55
	 Gkdj9kButzpXG5EuLyMu3KOps/0fkTjSxGqwcmTB2PLx20ZCYque1wT/eO6KUCfHfZrwh
	 5DzMA9ldONzaauiM5TGvbMdFpi+IsEJOvthOaDwW/Tw7twhROWjdRMgO0+kPw3oboMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LiuRKloj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75620606A322;
	Fri,  4 Dec 2026 11:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LiuRKloj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AC6B1F000CE;
	Fri,  4 Dec 2026 11:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385274;
	bh=ziQdoDDrbXOR3cWA66IyZV4SXmWAuDJ25X6eRABUbj4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LiuRKlojJP+K3PmMTC9/6QLPsOSY+U0+5J46xmuYM7EuDJct5o6HMDbSNREisTQHY
	 x9FSa/64HhxTG4Rh8BgQ7i3xr2nM2PlNcwkVds/tEqKTsRzmutPlnjEShKg7JV3y2i
	 nKn9gEPrRqZe1k8glUJpzdxRfJnFu0ZiFeHtg+OE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.6 0487/1167] bootconfig: Allow keys with the maximum supported depth
Date: Fri,  4 Dec 2026 18:58:34 +0900
Message-ID: <20261204100714.745726684@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Zhiqi Zhang <zhiqizhangg@gmail.com>

commit cab697164b47eecfa2f146024f5d661f99a1a1e7 upstream.

xbc_verify_tree() accepts keys with XBC_DEPTH_MAX (16) components,
but xbc_node_compose_key_after() returns -ERANGE immediately after
storing the sixteenth component. It rejects the key before discovering
that there are no more ancestors to collect.

For example, a.b.c.d.e.f.g.h.i.j.k.l.m.n.o.p = value can be attached
to an initrd successfully. However, bootconfig -l stops listing and
prints "Failed to compose key -34". In the kernel, the same error
propagates through copy_xbc_key_value_list() during its length probe,
so proc_boot_config_init() returns before creating /proc/bootconfig.

Check the array capacity before storing the next component. This lets
exactly XBC_DEPTH_MAX components be composed while retaining the check
before any out-of-bounds store.

I found this issue while reviewing bootconfig's depth handling and used
OpenAI Codex to verify the failure and develop the fix. I reviewed the
change and wrote and ran the regression tests.

Link: https://lore.kernel.org/all/20261104073742.21202-2-zhiqizhangg@gmail.com/

Fixes: 76db5a27a827 ("bootconfig: Add Extra Boot Config support")
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 lib/bootconfig.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/lib/bootconfig.c
+++ b/lib/bootconfig.c
@@ -304,9 +304,9 @@ int __init xbc_node_compose_key_after(st
 		node = xbc_node_get_parent(node);
 
 	while (node && node != root) {
-		keys[depth++] = xbc_node_index(node);
 		if (depth == XBC_DEPTH_MAX)
 			return -ERANGE;
+		keys[depth++] = xbc_node_index(node);
 		node = xbc_node_get_parent(node);
 	}
 	if (!node && root)


