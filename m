Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444870;
	b=eJ/u8dsjfXyrSFLbIbEqRbMqy0+/c3Xh5c7K3btjbw61/ELss4lKwjL71N0zQ5+mjVsA
	 8W6TOgjesgBbIB4TIES1eLyZA5+h2VZmDLG6M7ye9zoI0PpTphNc9zgEi7ScxOPVwEOi1
	 MMzsyQIv7BI221Y4z1vvEp7lfrhfSC8tRdwlaBgPF11Bkq6tKpmdGI2RwLZJa5ER5H3ZM
	 iXxihk+YtNM0RX0XKAqwzo8rTv2wjSmvuysOGMNeXjgbPoyM46AZJMAo3cY/mO2mwWfai
	 pcz5NYGVskEP99Uwx5DoN3JZ/xMk7muUm1zw6/aN9OBMiAPpGBUAxiGoIM+HxFJsG2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444870;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qAVAopvumvZ2nEWfyzgalbKizwQyTSz8gLIad4hkBIc=;
	b=XFfEtlzR4clsspXiJB2mWGkvJbInCpex/PxxuXdRptdOGjiB7XORBfVByngC7WLOMeXn
	 OSxloJ/8HpjeGF2WhBDBU92yIdJdb5+W9eMBzW6lVzlbrj2shVC3ObQ04ZWU87VQOAnZn
	 5L1LzFDcane+07/2y5zgH6KgULJG4R3ygo1+fqommNuME3NlsWor9gQOn3/vXpW3x8MHF
	 7+MNjSYKjdtkttaO6vaOrVypzqwhmJNkPeku1AjKAgiINek6w/RbsRNZwmArxZK+AwMF/
	 pJ/Ncshj36rFKDhunJWVQy5x2xZX5tjpVd0JHXwTxG3fQH7ro42YP01Mtp0t4ueTOQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RsYRUGPk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F115606A334;
	Wed, 16 Dec 2026 18:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RsYRUGPk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDD371F01562;
	Wed, 16 Dec 2026 18:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444870;
	bh=qAVAopvumvZ2nEWfyzgalbKizwQyTSz8gLIad4hkBIc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RsYRUGPk5a6VCPbpT0F/yxmIynBNJMFkPLNsHneRyvAFmfrbytv7Rr+VaxVjZp7IC
	 HpBzJ2Cd1LT0WrFtGfy0fp4O3k/kRge+ABqlK2cdBnZrtVJm/yI/CtICcJWZZjJ1c1
	 437BR5uUpGaR/afZHpEUMN/IfRMU73M3e9X8BmRE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.1 261/540] ext4: check return value of blkdev_issue_flush() when starting a fast commit
Date: Wed, 16 Dec 2026 15:48:38 +0100
Message-ID: <20261216145253.422515546@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -1142,8 +1142,12 @@ static int ext4_fc_perform_commit(journa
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


