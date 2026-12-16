Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433961;
	b=BkvKbJkokssQkJvGouW5ohoRGNSXIU4lPKZAcJ8Yvv2f3uuLq6cUQihH7CyFUyx5aDlj
	 h9Pi/nqKbR9k3pahO1vueu+49dGJLQb7+unSP6bFqsCVmL4Xn1GlxQw9xWmcV8sFeUvQ/
	 MrjUePQORlwpVxe+UFkGNY4wsLgFKoxNXKnfwdotKEsIC6lBL2IzX3qD0xOMx4Y+j85Mr
	 l6x8DLcVxEipXygDXMWy6oTzMfk4J5I4Tr99Z61MaqGKzCFUpHov+E6Tc5Ove4NOONnCn
	 9BsKigdb6/qV6OSv+s7pH4vUYjnmAhteyI/5V/1+ow3Or5g/Iy0Jpw06NHv+E7BvUJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433961;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RHhNohu36Drgs2X1Cgh7bBiHgpIYmxyKpmQiy2LnnZs=;
	b=rCiWg7QEb5dNi16ZB4rhH+ws7sIgLUIZKFdVVMwhIcVgvYs42+GGCYOKKAMtPOA+npFL
	 rqXdTH+3PYe+/bQWjEuRNZZ9tRk8N3TGCMeMthD+CdE+KgBVOet7szDFkfVqWimC+cmiS
	 tWs0/bJEGlG8ybdlLFpTE2i9pV15bkl7CfhKYu3gouQgLsL30ZcarHbZ7mT5nY0msT1iy
	 fGCo/zB2/slL6c1o3LMaxC4ZN0Uf78ALIACU+9PWinpMTgbdWgozBYiYDXojxivKIe4/t
	 as60R9LtAHKYDKzlCcXDsTNNCuV1hx1sqMMS7yaCC3RLkMEBvxwgn6BwgJBgKPC4/7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SUYB7Xhf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309B2606A322;
	Wed, 16 Dec 2026 15:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SUYB7Xhf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84C501F00936;
	Wed, 16 Dec 2026 15:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433961;
	bh=RHhNohu36Drgs2X1Cgh7bBiHgpIYmxyKpmQiy2LnnZs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SUYB7XhflZ4TOEW6jWWaGc4oRRqSNfhB2HHbmuB98PNnNG1CdvZM1d25kXW9m3CYL
	 8T0oDKsFoV7M7YsJDRD96jXAq9Ej21sRutJoud1elAZAzO/RIDwPgv/BhwcVBYj5Aw
	 lQAQMa7h/iaRWu+e3lmUcwHu0n7AuzRArpytMWLE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	guolingxing <guolingxing@tju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 7.3 0390/1124] jbd2: check return value of blkdev_issue_flush() when checkpointing
Date: Wed, 16 Dec 2026 15:42:11 +0100
Message-ID: <20261216145352.170870240@linuxfoundation.org>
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


