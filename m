Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441174;
	b=Sro7hew56SO3YQZRc41UZrVwRlQShqQHhhaOgEa91I5LVGWN7Y3tDwDeREdJdmN/ujZ2
	 td/N1DcjK3ui/QSVMrzpDmYQXZ9w0LMhgcGzt0jyBYO77Afbg7zQquRBW01JruEVejeOd
	 CzBhPuOGAoXaY8ZAP40O/B8beqdnGZ1+p3w/TXBDuJC9lt7k4MYN9S3Y0tsIir06RvfZt
	 Iu/aAFVVNTu0I5QE9jtlGA64AX6X5LQ07QtADpwEksVZ0xeJcqT7wO/i/kVo6PRHLud94
	 cpd/MmLcE6jNnjN4S0OBkQkn47HRagoenN07pv5v0fKGPwBAkhON0136tt4EVFyIEsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441174;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fqd978j9+yhJAeXk9zTNgMAGe4GjNXBP4ooByrx/J7M=;
	b=ob66KWDg3dTWikOm8Cabkf7/VfIRy0aVwEwydUgwAntEN/0aug+SCvFYWOWrQ8ytBIhD
	 gPzIKf0Tf809H+YSqs7lpJGLz4WDVCSmZMUzW28HXOtnRuKTKiPdvMeshjcLvo890LP0v
	 wVV6TMpJpGYlkCHByezKcz7hA0DFxkcYRxM25CjJXcniG/YNYltvARPqom3yU57e0FPXb
	 tV+H/pkD2Ietq2cXK3uxQzh3KyHmeaqqzhnVY537MXTM5VKhBfHnKhEbOPCWb1eOQHMXb
	 Uo1D1PLaoU//KAEFt7XRejX6UOxpw7OHYLC3VJFq5yPMgt7WmZGvCD7DfPWcjXkXEhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RfPppkf5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D4F1606BE36;
	Wed, 16 Dec 2026 17:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RfPppkf5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC3BF1F01565;
	Wed, 16 Dec 2026 17:12:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441174;
	bh=fqd978j9+yhJAeXk9zTNgMAGe4GjNXBP4ooByrx/J7M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RfPppkf5eMmbwDdjaIaENtYliRjLXTxxckO3E2Z2fbbHqcJXhiJn9TGArhJ8Kz91S
	 TJG307fSh363NCNM8oc/jtfnEVKxlTfqArbieS4xmemVhfEnbNWiNPYjEoL+KfE05P
	 Rkam0Cavp2eZMKM/3xrmxjaqfMilw6ImzFcXu3Kc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	guolingxing <guolingxing@tju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.12 330/747] jbd2: check return value of blkdev_issue_flush() when checkpointing
Date: Wed, 16 Dec 2026 15:46:40 +0100
Message-ID: <20261216145314.868080191@linuxfoundation.org>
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

commit 40b2a37f9a7e2264e7f62949ea5b27020a0eacb3 upstream.

jbd2_cleanup_journal_tail() calls blkdev_issue_flush() on the file
system device to make sure all checkpointed data are on permanent
storage before it updates the log tail in the superblock.  However
the return value of blkdev_issue_flush() is ignored so if the flush
fails, we still advance the log tail.  After a crash the journal
recovery will consider the checkpointed transactions as committed
and skip the replay while their data may have never reached the
disk, which may lead to a filesystem corruption.

Abort the journal when the flush fails, similar to how we abort
when detecting writeback errors of the file system device.

Fixes: 79feb521a447 ("jbd2: issue cache flush after checkpointing even with internal journal")
Cc: stable@vger.kernel.org
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: guolingxing <guolingxing@tju.edu.cn>
Link: https://patch.msgid.link/20261013014028.1152277-2-guolingxing@tju.edu.cn
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/jbd2/checkpoint.c |   10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

--- a/fs/jbd2/checkpoint.c
+++ b/fs/jbd2/checkpoint.c
@@ -346,8 +346,14 @@ int jbd2_cleanup_journal_tail(journal_t
 	 * need this to guarantee correctness.  Fortunately
 	 * jbd2_cleanup_journal_tail() doesn't get called all that often.
 	 */
-	if (journal->j_flags & JBD2_BARRIER)
-		blkdev_issue_flush(journal->j_fs_dev);
+	if (journal->j_flags & JBD2_BARRIER) {
+		int err = blkdev_issue_flush(journal->j_fs_dev);
+
+		if (err) {
+			jbd2_journal_abort(journal, err);
+			return err;
+		}
+	}
 
 	return __jbd2_update_log_tail(journal, first_tid, blocknr);
 }


