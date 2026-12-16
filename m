Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434676;
	b=KZmx6z0fizf+iM+7PfbukUfEh7WuslHIz/lZ7OHW6AGewNhP6e2Zmb1cudYwtcZhVexq
	 3HfgjamwUxqHkapRStkUc/f7S/vMwyi9IX/P21Eci7acqOu90CvZrLC3nTSnBscPJK5+X
	 we+8wRuDjLxn9QwVRr0/JWU0WqEZk2+3MEkm4fF02CUJ00eEBBpyHsAvQ9YwleYvQmHZ5
	 B1lFFrzgHQGsDxmF1TKvXkFfsNaTr5PwwfMs52CUPnqqYlttRnT7Pg76qMiPQeBNohgLP
	 JhsA0CaAizRkHNFONsYk2ZiMBMZRah1FsjiAVTj1hlpk1u9HwajZ8JMnhp4WMIBTnCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434676;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=97Qf60FsuBctfCltWBYjzE2e16Prllnr64OXw4MQrAs=;
	b=MS22WYF1eIOn/w/Qvt9UmOKE8Rbb4Tzzgur07ksyCZlxJ3MI2kb94fIdGgziYThCgdX6
	 yexcRF0QsX+1j+achRkMwEA+L9C7fb3AXvCkBAl2hYC2F5W/fbl+v4p8D9TSikyUgefzV
	 RX0GJuO8q7KzOr2V5GD5zBr2Dr0Tlh9MVe38NmcFAT5UF3wLvmx9moaZvFJ1qYjwMuKfB
	 pv7A+IV8OtKLZt3OFvij1SJqJvbA59dCZe+CMIw1X/1Hu0xrL8Vy8YL6eVV8w91a7Qp9L
	 0m71IQRcwNic5bxtrbgyI6Xn3pVsHVRTS/YHQGnprpYGOfkpJ1zJvis7ex11I/fxIsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EBK3ca87;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C5A606A33C;
	Wed, 16 Dec 2026 15:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EBK3ca87
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4648A1F01565;
	Wed, 16 Dec 2026 15:24:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434675;
	bh=97Qf60FsuBctfCltWBYjzE2e16Prllnr64OXw4MQrAs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EBK3ca871kRjL8jMvWCB1XzegyXL5Okr4lElgT+tetAsm5tb2xrcoYU8p/S2VSHTY
	 YIZGk5Ghkvrrr0p6XhgYDjWqWvVbeHWwBK4Gh7ix4WDMmNrW3BY6ee9K7VS7O3fQ9m
	 EbzdwY30cSGXG2v6A8ItoAtvgE1FvoPeZyqyGuNY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 7.3 0429/1124] ext4: check return value of blkdev_issue_flush() when starting a fast commit
Date: Wed, 16 Dec 2026 15:42:50 +0100
Message-ID: <20261216145353.161438350@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1425,8 +1425,12 @@ static int ext4_fc_perform_commit(journa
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


