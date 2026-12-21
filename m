Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870010;
	b=fH/HrcnpADLYvugryuVodGcG4aWi8oopcH4GpemZH/A0oJQMMyTIv+RDid3yQraW91QY
	 hsrvOyMmX80rKRjP5ynnuNZjkVQ+nZ0APhxfPw6LTMj1VzJ95sB7aom3fvJQqtIOIhmz0
	 bEaYz9/Iug9s2TTgRTdEeZFhMN4CnyQgot8r1Q0VRL2KGU5k3BkOpQSP0g89yWea5KP1a
	 Ddhfo55vGK7sI1IwQUBabhDsUvQJZWl4/7THSi9uFgvrXcfeO97t3IQPAB0xazTP69F++
	 yPoeLNLZnSuYeUoWp2TelOYykkp6iUXGd0BAjAs18JL3ExOOHqbrCRhNThhY3+wdG5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870010;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oUjD0Jtm7SmPj9LtKWVytZbFVQ/UwG2Tt1iWKN4+IxA=;
	b=2xr91E+uKoZYlQK9ByONADp+r131QU9Op1jmHcWTPLOH36wArtCb1nVX1qz4+APCgvNM
	 h3bTC8iAmAVBm6FC1da4a/+ABt3Ebji0Pn7Zz8rL7UO79hDHbzeMT5ISPZBQMTYvLenmG
	 6Wi52aVwsZNfmaY+S0HIWVy0/8Ffh5Vg4Rag6RivVZ4j/w8MyqfIHpnERv0EUXrBjFxd9
	 nLh1PwK3yXX3v6gbXGcAbvN/AhcyxSgrtYeMKww1LcyoIylsTFSc5c2IYLN4gNBeuE6eY
	 onmLLz3bd2s9q+JUQWZL79ct8sIVX8zCsu7Dg5oylzuSe92vb4gKp+4l1l+jWPNwfwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uYi67Elz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092F5606A31A;
	Mon, 21 Dec 2026 16:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uYi67Elz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9A81F000DA;
	Mon, 21 Dec 2026 16:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870009;
	bh=oUjD0Jtm7SmPj9LtKWVytZbFVQ/UwG2Tt1iWKN4+IxA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uYi67Elzbwc3Erbm/unB4SzW7vVC29olEojkh9k0tvJhQN9Hs15ytE4mhh18YeFS+
	 r8C57mGAlhXu56sl0Exe4oxfAkOlvjql0DbmxKMXiwgjEPi+oGLNd6uMb1yyDWmuym
	 tfsHBH/QG4oASxHN8LIvwe+O3KJfnjClybx0H58w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gleb Chesnokov <gleb.chesnokov@scst.dev>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 263/336] block: drop the claim on a rejected write open by path
Date: Mon, 21 Dec 2026 16:53:24 +0100
Message-ID: <20261221155109.488781830@linuxfoundation.org>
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

From: Gleb Chesnokov <gleb.chesnokov@scst.dev>

[ Upstream commit 9645b27aa1f24d7448a20e5512c46bfcb88da0c0 ]

bdev_file_open_by_path() checks whether the device is read-only after
bdev_file_open_by_dev() has already claimed it for the caller's holder.
On this error path, fput() can defer ->release() until after the caller
gets -EACCES. A different holder can still get -EBUSY, and the block
layer can still call ->mark_dead() after the caller has freed its holder
state. The caller receives no file with which to release the claim.

Use bdev_fput() to drop the claim acquired by this open before returning
-EACCES. The final file release can still be deferred.

Fixes: f3a608827d1f ("bdev: open block device as files")
Signed-off-by: Gleb Chesnokov <gleb.chesnokov@scst.dev>
Link: https://patch.msgid.link/b520c362-c26f-4796-847e-b982383582b0@scst.dev
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/bdev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/block/bdev.c b/block/bdev.c
index 13eab5db53e9d..f3defcdcd67c5 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -1077,7 +1077,7 @@ struct file *bdev_file_open_by_path(const char *path, blk_mode_t mode,
 	file = bdev_file_open_by_dev(dev, mode, holder, hops);
 	if (!IS_ERR(file) && (mode & BLK_OPEN_WRITE)) {
 		if (bdev_read_only(file_bdev(file))) {
-			fput(file);
+			bdev_fput(file);
 			file = ERR_PTR(-EACCES);
 		}
 	}
-- 
2.53.0



