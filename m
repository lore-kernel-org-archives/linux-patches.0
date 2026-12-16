Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434696;
	b=oIsiXHjxN/GLyGPI8kexVGYZlk4+5IKrFRphYh8eAPZAAiyWuC+954w81RVYoQmJqA0J
	 DfxKO+pTAuTch9jkW7QzXvpmqZBBNAx3aznNXMVy1KQt3ppVOOkzv7Ch9GaLO8RLfkdbN
	 GflsHrx6oUCMlRcNJTgDEUU786V/aW1xcdSdIgkjhSQdFxfsAZEP9DTjFNBUtP9DstUL4
	 EC0kbEmuVslgSLJmfxDeehWMUYGPS7lz69ASZJVFmu/9RLZPU3XlkbC2cN015vc62LmXX
	 Jbz+KrMkX6+K9EmN6Eibp64PVoEqzrrvt9USHDqcbriJWiSw62dH+l2HDQ1DZKahZ1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434696;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gYWIe9JyO2Jz1AaJ2jcJOEviCxXvm02yavYFnoGKuwg=;
	b=S/Wt7p52+kaFJMsTnx7DakVE4qegppR5hQf+vpJ4hh5+mvlXkzCDGCydvtLVoeISC6jB
	 g8WKG3M51pf6nILVAnnu3+kdQGLzmVOHnwd+VwpqrjqOnhyZzJsgXgojYmR7hssepMZZY
	 M5mrJC04dVazSmLMFyLbWZjwFADzy1k7dNqlj4e27z8z2S50kLoXgPPOb8ytWF9bPPIZw
	 ijZfcQZTk8/XI2mayG/jjvS2hrxgwZx/WUfrYm8KvP8iTMcOp8dKjkbOjuMSAexm/sFdQ
	 SYpoJ/Y8m34IVkIUnymXQgUioxMioSeqD5xYUPtXG4zmc72+b8G/YUs20YYvXnWXecQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lsS8CMtZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AD2606A31D;
	Wed, 16 Dec 2026 15:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lsS8CMtZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49C061F00936;
	Wed, 16 Dec 2026 15:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434695;
	bh=gYWIe9JyO2Jz1AaJ2jcJOEviCxXvm02yavYFnoGKuwg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lsS8CMtZR6NdRKtQ/EncfuchUbwvvMnTaUV3M7moXSrLxe3nzw5Sx+JLTmm0QOjNt
	 i5vhKXxgf1n98Yz271fDipBHmRG4hSfja7ukJabE35OS8bpNrlzUNC69AXOYAHW4K+
	 QkL4W86K+xLidaGxb37zgruPp4axDEMtzPQTA7s8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 7.3 0436/1124] jbd2: check return value of blkdev_issue_flush() for async commits
Date: Wed, 16 Dec 2026 15:42:57 +0100
Message-ID: <20261216145353.357318583@linuxfoundation.org>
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

commit 9e3cb03d39332370474222437660efb2ede3be6b upstream.

When asynchronous commits are enabled, jbd2_commit_transaction()
calls blkdev_issue_flush() on the journal device to make the commit
record permanent.  However the return value is ignored so if the
flush fails, the transaction is considered committed although the
commit record may have never reached the disk.  Abort the journal
when the flush fails, as we already do when waiting for the commit
record fails.

Fixes: f73bee49855f ("jbd2: Modify ASYNC_COMMIT code to not rely on queue draining on barrier")
Cc: stable@vger.kernel.org
Signed-off-by: guolingxing <guolingxing@tju.edu.cn>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20261013014028.1152277-4-guolingxing@tju.edu.cn
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/jbd2/commit.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/fs/jbd2/commit.c
+++ b/fs/jbd2/commit.c
@@ -912,7 +912,10 @@ start_journal_io:
 	stats.run.rs_blocks_logged++;
 	if (jbd2_has_feature_async_commit(journal) &&
 	    journal->j_flags & JBD2_BARRIER) {
-		blkdev_issue_flush(journal->j_dev);
+		int flush_err = blkdev_issue_flush(journal->j_dev);
+
+		if (!err)
+			err = flush_err;
 	}
 
 	if (err)


