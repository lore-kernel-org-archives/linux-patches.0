Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443268;
	b=486BdCSaT9/c5JUQavELW761hD6mxC5VYBr1/VMeXAm/Dr9L0A95x+xiYTeqUzFel3TK
	 oMsXhsTQ3jixdJfDBBEOhzpeMNQMR76dhteGdWijnBaSYgnwfC6MJ36XTtDBXh4CooZ1l
	 yq+zB7YwzlIiMiZwTJsnB7FEkrv5zVlte9v9yk1ElquRDI3MDRwvJbvrCSk0rccqeAlOA
	 sY8YnoT6TTP5HwygfO6FyPLRLk8u303hWPEoRF77/mX/2RwGVmcKH5V8PlDqxO0z2OlPG
	 ijkfh+76ntX4wq4xD08r+7HeTcRuXJhjjv4wL709m/Nf0Xllh4xeyHuuFX/mf+Q62DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443268;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2/BL00JKE2ACQYI93fDVNReEYyx6wqRuuHfgTtGgLGE=;
	b=N41u3fHSCt7/KkZoNh5UvfQSGJ6ImOH/FjgU5BahY5k4yfsUdijvX6pFAFEn6/H6YGWC
	 vNlOjYzcU+F8GFbcdFWs/ivD805Rcmv8Tb68MmMpuQR8impplmRyacmzXly5zwc83lHY+
	 ssRnEvDCAiOEDOvmW89zKD9IgBMyaTSHzHmnqKYo/5kku/kN6Vw++PH+AiBP2o4y0oNep
	 K9IPdNyFf1U4TFPPJl76JgUk3LX6H7Rqn5CLZiDojc3BWDx3rZa/c+AdF7QPsueBUQTAh
	 /mfiYSb4yZmJ10t/1LgV9r7A9fsJTiycYrgO5RJqo6nIDn36huJygDa3Xf6mzdfRJVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J8XukqTd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20028606A31D;
	Wed, 16 Dec 2026 17:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J8XukqTd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8F61F00936;
	Wed, 16 Dec 2026 17:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443268;
	bh=2/BL00JKE2ACQYI93fDVNReEYyx6wqRuuHfgTtGgLGE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J8XukqTdQTRjT6qzimAH0Az61eqZOExVHOIzxkxu4UNFUpHPbLKBDnbfcNsB8ygQ2
	 T+jrdmLt8Ecg34pMeF7S1f4cgT3jxECetVQNf7eR7nMLvtymFys0nbmQ/EVgVv1xXU
	 ITgWWVSD57Z7krdg2yDSAwlGDyL3oOouZapHaW+8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.6 287/631] ext4: check return value of blkdev_issue_flush() when starting a fast commit
Date: Wed, 16 Dec 2026 15:47:43 +0100
Message-ID: <20261216145301.718245662@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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


