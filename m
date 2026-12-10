Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911844;
	b=G8tppIMqCOduaryqtMKyYSMFE2Fnl6Ob4r6VvYUzbMkZ5WULLTLsEETZ2ylWvb/rSRpB
	 uIEnqqYBMBDH6XwvS9Nl14DO35BgMm+taTrc1fsPcobr9k1rDYIfK5ioEC357FNOIj15G
	 azLQdFIfR24e6SSYXV1pXa67aHLc92VR2aqmbV8r23I8jXcd6JSzOYnikoSNm2JEO0BtA
	 sum3qz+kuPAnx5lXDvntu+YNoPfZDPtoq6+u62PTvP/tatwLaT+cK0Y14jFIW1lH8BszZ
	 ct3ReEDKxpe3eOStnGIcrdsrpuWKx+FwS62apTuROZfGsBdmeocfB/Arq6DSqiSuAYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911844;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zzi9ae7s5A1zHZBUCXA6yJLbCEcDkzRdxnKrq5Gu5fY=;
	b=oFb/k6rYECbPPWmMoAVQHuEuwpP0+7c5gweRVqEyEBQRb7Ax+Y3zrfAX21g+rkXAkdTe
	 vMoAy8JULzlP/HlsQxC7L+tI3dFQ5HKld2RB1omPkSOoyHZOro7/lpf72Mud4A+5OE/TN
	 IRpSqOVILEtC3oWdqBnE8d2Ibl9aGw1Q48mvDsca9fhODzWKTe5m2Z6KznDllKEpQV887
	 FJ230lCjw3+asC5x3hfc8qdDcwd7ZuGIFEWQAaW6EWaz/1Jbb2+WOg15VYq1Wm131BGVC
	 wwtIzOCLTsQdoUVi4NMgPfoTVDfZDur5DddFLfawpnVCtYHxXYSm+0gFLbdKSER09+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RzCpe56O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62341606A31A;
	Thu, 10 Dec 2026 14:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RzCpe56O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B51AE1F00936;
	Thu, 10 Dec 2026 14:10:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911844;
	bh=zzi9ae7s5A1zHZBUCXA6yJLbCEcDkzRdxnKrq5Gu5fY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RzCpe56O5c1ixBsh+T7gXfWuL05x0O3/vsEzTVnfTPCBMBMss925hSLV48/BXQVDh
	 EwiUh2/k6y+WnG57AaatSnoazJw8C/IY4yJeO3SnC+Y8wxaxnMFaeUqpan0k0Q9+0h
	 rsOBs0oKGhBJWzY+yhj3KoW7vhLwPHPBCQKZE3vo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.18 065/588] bootconfig: Fix xbc_verify_tree() to check subkeys of valued keys
Date: Thu, 10 Dec 2026 14:32:17 +0100
Message-ID: <20261210134033.714395296@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

commit 8e83fac77aa975cb0b2f2586d5072872a0147db6 upstream.

When a key node has both a value and subkeys, the value node is always
inserted as the first child of the key node (xbc_add_head_sibling()), and
subkeys follow as next siblings of that value node.

However, xbc_verify_tree() uses xbc_node_get_child(n) and checks
xbc_node_is_key(m) to descend into subkeys. When a key node has a value,
xbc_node_get_child(n) returns the value node, so xbc_node_is_key(m) is
false and xbc_verify_tree() completely skips verifying all subkeys under
that key. This allows subkeys under a valued key to bypass both the
XBC_DEPTH_MAX (16) and XBC_KEYLEN_MAX (256) checks during xbc_init(),
causing runtime -ERANGE failures in xbc_node_compose_key_after().

Use xbc_node_get_subkey(n) so that subkeys of mixed value+subkey nodes
are properly verified.

Link: https://lore.kernel.org/all/179530929234.109991.150550090881188440.stgit@devnote2/

Fixes: e5efaeb8a8f5 ("bootconfig: Support mixing a value and subkeys under a key")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 lib/bootconfig.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/lib/bootconfig.c
+++ b/lib/bootconfig.c
@@ -889,8 +889,8 @@ static int __init xbc_verify_tree(void)
 			return xbc_parse_error("Too long key length",
 				xbc_node_get_data(n));
 
-		m = xbc_node_get_child(n);
-		if (m && xbc_node_is_key(m)) {
+		m = xbc_node_get_subkey(n);
+		if (m) {
 			n = m;
 			depth++;
 			if (depth > XBC_DEPTH_MAX)


