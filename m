Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444831;
	b=CQ3h435/57kfftONlzzlcsqbPSkHPIdgihO9zyc6c/6Wmdq/8oxFeYwjggWom6JdGzCn
	 sLkgoVhv/coxlHeihjZlmhQVHrxFe6ExgjKCSFsM9e5HGDSX44gwbb8g9kDJ+8Cv8VowV
	 RsuGOtlF6bcLkEYEdsUol+fWnor6MqTZ34TWF86NY04pJNnFxfPmQhQrT6qXnCpWn42wS
	 6v/PBKYBJtapKgbVudu180F6feg/UdpYPyV8fRPBcTFiD4HmklhschwbGZg8hEGOYynk5
	 TYcdBYaodZy0OmIh6A2V4854gP5FeK69tvsPW2BHj/Uvbv0HUFUzvtlAHGSOEM4Tr6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h5lmfu90QwWXOAs/iIIvczn9AQUElDhU6Nzk42Thhmk=;
	b=TrfAhtRrmh0kchIaxd3EX/RlYKe9F+3hi7Rd632Bp8DUUQyhIYidggpe09dv1rzAjltG
	 3RzlElDyKuBaSFULzsxGRXEyOPxsMx9tBKrFtutbtYXZDZVEGPv6Dl52QCLIsDl6E3uWI
	 1J5MBw1c4t4FRUH31gz8zQWrpXDrYn9sdDm5mpbrx2R9QM0uBQ8itdEaoFYB6e4kA6g6R
	 SUrSiqBVFU8vIGC6718YnwOYs3XWTaJ/CxFLkL5FvEU+JQhmzlvBnFqd5S9kmZ2jS/4lx
	 yMB5jkfSMNpZDkdMXlQWY89GVbe7pgd22jlMrs/IGhFSXZqMgrCa86o5YOYUZGTpB6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0q140XEx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BED606A332;
	Wed, 16 Dec 2026 18:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0q140XEx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FE611F00936;
	Wed, 16 Dec 2026 18:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444830;
	bh=h5lmfu90QwWXOAs/iIIvczn9AQUElDhU6Nzk42Thhmk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0q140XExc613CO/dMHy5weDN1KSXBkxGw95DYZXWPpRsOa20f7vt6uIPvm8PeGIM7
	 sN+oyCyLrE77/aH9jWGdAi+Fxsw57hYkePa4fq0dIxgNBIR7s3vPx1MyDoaEtqL515
	 3/rkLO/HbuDthvAIpD5DwaYr9/VzU0EgoRQhAu7o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	guolingxing <guolingxing@tju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.1 244/540] jbd2: check return value of blkdev_issue_flush() when checkpointing
Date: Wed, 16 Dec 2026 15:48:21 +0100
Message-ID: <20261216145252.990423581@linuxfoundation.org>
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
@@ -358,8 +358,14 @@ int jbd2_cleanup_journal_tail(journal_t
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


