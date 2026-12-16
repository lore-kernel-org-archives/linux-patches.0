Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441241;
	b=v4MDmvxrjIPDZbRAPpKeHbGxU15knXNqQUrPC0MqrwLk2kV/040m8DWPgTqv3cKHbo9g
	 M41V6RWCz7qs4f8P3J8h9bSJ+iaPiOJvFSMhFcCe26bQja5aeNipDfGkKH7UVptfQUNfg
	 prxrQrDb1epWa2O861OinNO2i4cmv2HIL6FgskmEoKG+AeEyiSiTSmiFNTTYKki9VTwCO
	 506kPpf4M5TzC6TOPCOCtxfyKn/H9L01jdqcTp2BZwxFSY+x3S/6TIRxF41BYE5T1Ymyf
	 YrVPxC3n3vLDs13eC8Xt1jnancd7lBt+ygKxu/7JQlHCxZpPJKiZlLdZ5vdG2WJM4SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441241;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f7oQWWd/CYn5vgoomi+gsvj8UAiqqRfEzF4shY3Y7ZU=;
	b=YAYREsN/gvlv6nAb7ff1jMOVZg0N6udFaRPUVkw7mmWUlRVOThIlTrGIV7l4dg63ho8W
	 c/36el1ILBAGpUEkPIJL1PaSh7nlOgkEyr5ztWcGrPIhDevGTUoT1D00xO4Y2/sGYE2Q8
	 ASKtmniz61Pg2xbMmhYVW1vyShV3nXdtc5beWe+w6lVuqPbNGXZbYdu9IyXPzWUQiGiHH
	 YsE8Gup9VhfJ5s/kqnTy8lAhm4ZIOpNVLQhgZqhvK0ze8hqHpXLkxICGta+VsFpA2rm4/
	 EBEU6L7mp75an2Ivqrgw6ADYyyuFfP6ZUl6QTBTx0H+IAxKfndFip2AOn3LB1cKyMpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BFNFUSgl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5616D606A6B9;
	Wed, 16 Dec 2026 17:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BFNFUSgl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9715B1F00936;
	Wed, 16 Dec 2026 17:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441241;
	bh=f7oQWWd/CYn5vgoomi+gsvj8UAiqqRfEzF4shY3Y7ZU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BFNFUSglKsxbuGqkH7TANYn/qgvmRX0H2WsRK27DnlZbG8xTfxm6b9su8HWwGH9Bl
	 lbZbEcHVni9c9OeP45+S6+GTbBisC2MyE97Lawb+FrAlboKZmgij4iDvW6MMH1s6qA
	 qcqFgtk9Yd2KWBH8872vY8YL8LCBw17+LwuxeG+o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.12 355/747] ext4: check return value of blkdev_issue_flush() when starting a fast commit
Date: Wed, 16 Dec 2026 15:47:05 +0100
Message-ID: <20261216145315.594075951@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1120,8 +1120,12 @@ static int ext4_fc_perform_commit(journa
 	 * If file system device is different from journal device, issue a cache
 	 * flush before we start writing fast commit blocks.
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
 	if (sbi->s_fc_bytes == 0) {


