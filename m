Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388315;
	b=c15kzltaOT6Ic8dOIOL9GXjgWxRcEjlP2S/2yCCVwE4UWg9toHsNjeCHw4ETjiZGWqiM
	 dUQjNU5tomOHGhdam/bMcyA9h40/NbgB5J7fte/K8wr0UrjWW3tT/v0oWL1Hl37EUer3K
	 oi+pxjIjLznO6LO/4Cl2NtzOcQKKziQBccs9Twu/bWfOhh7GQxkgNcJuEUq4SBM+dSqrh
	 BeR4tr0enWqFvBPiRt2ekN1qmU++rTAicUebfB5xoz/lBIB6CYxN4yq8AYfhtgbkYLoy2
	 6lYTb1RHe6rfDwFU+0fQk6L0GMzzNKlstVpH5spWqr3qODEHr1+NHniU9HriD2A42hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388315;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FXnZ2hB9dPmZYNXK4rRrb/1QHR64zCJkrsiCAUE2x40=;
	b=zN2p7qt//tosv2OgHyC9y5IHvPTjoRwkLTvZ6xNggqfMWUGaEGsxGCaim0HbnjRFiiQD
	 AytfCaHmRaywHrO2DxGiC7WCWiFiu+9TWn08Fk0HefLUxliCmkxZyDG7DAyfcV3ogC5TD
	 Gw6r+M1CaFliJvlprqrjAiFF+xaDE3sqWlauwGgszpvqjE9pTowMTmqtTW13+TY0SpdX8
	 rLbGA3NZphKoT+/1g8My3AO/mudxsSTohZo6434ExXCGnP6LLs2GH+X9GUiyAkRBE42xz
	 EbJp/EDHeDnkER57GdfpCjWZ/u0CdgDOKROM9r0712p8gXvd3YGIrUa0cPJfOUu69AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="u/XMd/9i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA355606A32C;
	Fri,  4 Dec 2026 12:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u/XMd/9i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 803701F00931;
	Fri,  4 Dec 2026 12:45:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388315;
	bh=FXnZ2hB9dPmZYNXK4rRrb/1QHR64zCJkrsiCAUE2x40=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u/XMd/9it2ET2chdh+029paICMkCrtAJX4TzLuei/wch/Y8M4UsL19WsqcG6AZZH7
	 F7gC+aUd4Lh2b9HRiwoCyGVCokaSqB5YM2z9L9WaOzhFbwZSWK/b+x6QSdSVlmQ2Ah
	 e3bIYNC2NLEvoTanrlh7Kpz1JmBx6EF9e1l4aQd8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikulas Patocka <mpatocka@redhat.com>
Subject: [PATCH 6.1 0567/1059] dm persistent data: dont leak bufio buffer if find_leaf fails
Date: Fri,  4 Dec 2026 19:01:38 +0900
Message-ID: <20261204100658.847764626@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Mikulas Patocka <mpatocka@redhat.com>

commit b27523a0781aae0b51ac13f29dc65373d14b8434 upstream.

If find_leaf fails, the function dm_btree_cursor_begin would return an
error, but it would keep the dm-bufio buffers held. This would result in
a memory leak and a warning when releasing the dm-bufio cache.

This commit fixes it, so that dm_btree_cursor_begin releases the buffers
on error.

Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Assisted-by: Claude:claude-opus-5
Cc: stable@vger.kernel.org
Fixes: 7d111c81fa29 ("dm btree: introduce cursor api")
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/md/persistent-data/dm-btree.c |    8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

--- a/drivers/md/persistent-data/dm-btree.c
+++ b/drivers/md/persistent-data/dm-btree.c
@@ -1582,7 +1582,13 @@ int dm_btree_cursor_begin(struct dm_btre
 	if (r)
 		return r;
 
-	return find_leaf(c);
+	r = find_leaf(c);
+	if (unlikely(r)) {
+		dm_btree_cursor_end(c);
+		return r;
+	}
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(dm_btree_cursor_begin);
 


