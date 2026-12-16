Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438546;
	b=gjV/rb24hcnwQwH4cnm84Ri7Ub03jSTeVLRccsvVZ5FZJl61m1mrLo4CJgqDGCw0kosQ
	 BoD6+vgnOjs3IMB4GG+p1fog518U785XXdqKwXs4cMXGHxn9RrNPVQd35CjzoRMwW/QBQ
	 ymwdUO7w2UgariSQ8fTQ6UXrVLlLYFuiq5rtleAaj33zbwbv0pHEB0RDjcvj4Gmjk0Nac
	 w7NBthe5qFzzyuoDub2A8xUwN73UbLpRPGD+ZFCww7mmHc579cHX8xkHlPpEs9FdG1VS8
	 vI61r7eFBAgmAIBwLHaKBHCDHzNsxj+VLxrsCA+L9vY92nViah9uu9qkAgpzFpEA+Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mn56afOSoadFTt5WKu34RvGChENrgwSrX1BIhgOinXE=;
	b=eBSjYbtvtxVYBWidGAS3MNc+QCu9/pXMS07QeBzWSfRUlOpIzxVeVXqu8fXnqxAdIRHv
	 gxLNcIRvJA2BttKt+MdE8onXSFrY6Ee28HmEm23t6erG39SySQjtl6TX9v7VKcL19+ln4
	 E8idpJlFnDnNIQaxWHXRXWL28yejxuBti9pQrFC/wgK8XrF637wnaW6EZsVc0T2uFLYMD
	 r2KlEAxH5w4FsaLQo4IwkGur7fJrbvM2ur2/JylYM9QUT7c16pygQR5m4oCm+Ip1618g+
	 O24KWyR860Tvg+w9DI5F3++VS5HwFjwZpRwiyLn0Hj7nU8jaIiwwj2hyqgJ7dA2aTNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CqneXKym;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834D6606A31D;
	Wed, 16 Dec 2026 16:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CqneXKym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1F1A1F00936;
	Wed, 16 Dec 2026 16:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438546;
	bh=Mn56afOSoadFTt5WKu34RvGChENrgwSrX1BIhgOinXE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CqneXKyml6bO7zhuLCaP60doCRlIp8eK9qqzPTTv2P665HiPse0LhBWrNfW1zv9px
	 8PRaRxy9juG3gt2buxtLf4AIFpyi1xv2tGbhwN3vidrA4g/79YFre4B1Xj//UDhJea
	 bnf1QP2RrbqzJh44D8dIHXTxMsXrK88l9MraVSFk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.18 380/986] ext4: check return value of blkdev_issue_flush() when starting a fast commit
Date: Wed, 16 Dec 2026 15:43:59 +0100
Message-ID: <20261216145338.316131391@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: guolingxing <guolingxing@tju.edu.cn>

commit 6025f9d156cfb6cd67186dbb14ce1e277f73cc66 upstream.

When the file system device differs from the journal device, a cache
flush is issued on the file system device before fast commit blocks
are written, but the return value is ignored.  If the cache flush
fails, the fast commit blocks are written and the fast commit
completes anyway, even though the updates covered by the preceding
transactions may not be on stable storage yet, so the fast commit may
provide guarantees it cannot keep.

Check the return value of blkdev_issue_flush() and abort the fast
commit if the cache flush fails.  ext4_fc_commit() will then fall back
to a full journal commit, so the caller still gets the expected
durability guarantees.

Since a cache flush failure now aborts the fast commit, also issue
the flush only when the journal barrier option is enabled, consistent
with the file system device flush issued during a full journal commit
and with the fast commit tail block flush.  This keeps file systems
mounted with nobarrier working on devices with failing cache flushes.

Fixes: da0c5d2695265 ("ext4: issue fsdev cache flush before starting fast commit")
Cc: stable@vger.kernel.org
Signed-off-by: guolingxing <guolingxing@tju.edu.cn>
Link: https://patch.msgid.link/20261013082331.2089623-3-guolingxing@tju.edu.cn
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/fast_commit.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -1104,8 +1104,12 @@ static int ext4_fc_perform_commit(journa
 	 * Step 5: If file system device is different from journal device,
 	 * issue a cache flush before we start writing fast commit blocks.
 	 */
-	if (journal->j_fs_dev != journal->j_dev)
-		blkdev_issue_flush(journal->j_fs_dev);
+	if (journal->j_fs_dev != journal->j_dev &&
+	    journal->j_flags & JBD2_BARRIER) {
+		ret = blkdev_issue_flush(journal->j_fs_dev);
+		if (ret)
+			return ret;
+	}
 
 	blk_start_plug(&plug);
 	alloc_ctx = ext4_fc_lock(sb);


