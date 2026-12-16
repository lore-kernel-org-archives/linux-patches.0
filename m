Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438536;
	b=XrU0rZojs+wqRPUWvro/uXNx28zJby04KmRwvC8xBrA9W0ttRJyQvDIREUQHPWEfbJjs
	 NrG+aSAIp2K7vryaNJulJBPw7yF3oA8M+ARPrmEObjxWhGiAuAdxWvmGhrK6RGOY8puZE
	 uxDpkVp9Tz08Nm9qNkAqPdW4lHXQBFtTa0q3WPI0hyCAqrx412gZwT08k9WN3BWe2+v2G
	 AqBCoepU+kgDICEQw+2uRPHiRtaHNgxk5wqOLHnYhUdl5ysVL32/0RelmkraNqIdU5WGb
	 d8knJk/GrC0KFhmVeKZIIERiZ7TcWJHsIM5yIutahYUa9DCxf8MH1Io4ztrSwUFOomA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438536;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E15PN1sq2TfjsRjDiQWioPjjsouvxXof8Mq1vtNTWIw=;
	b=HS8DkM3H6v9Q4OvT0/BedNQxatKN+VxLIkMoMWxyIeK7vXENCgYOZ9fx4tHjawfOSkEC
	 Py5e5huYiOWQmHTCTnvS0nPiO9P6tTKZUOJxQZDSfipV2ZnpKggigJf+LtcNp6ybbU0+d
	 L+DszVOj2aSPvd0MOHrKiBvdn8Sgpgf/CGMyl/wikv7kPWLEhdrxIiDyuu9gfdYYD5m/3
	 qnp7kqCVunQWdHsSussf/P9RbwydZA43aygYRoMUeh7FucStp67CdjtU/D7FLP8sdd9Z9
	 pYrcBNJyN0kcVy69daoMYtLRIlXtjaQAZjA9PWc91xMEngNuUl35pSLkgOQgfIuicmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ec91WMX5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD6A606A31D;
	Wed, 16 Dec 2026 16:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ec91WMX5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99DB81F00936;
	Wed, 16 Dec 2026 16:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438536;
	bh=E15PN1sq2TfjsRjDiQWioPjjsouvxXof8Mq1vtNTWIw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ec91WMX5ZUHGhP4BbOJdKLbPAM+LIW6mXpog/l3iS7s6Az5zvw7x3H5QqNubsaAW/
	 oMZ8JSB/dVR+tiBjHOWDM/T5T12WIEwt0EU27MEv7wpaQ8SKKcznTrnO06S6SWOTE6
	 hNM/QqkNGPF/+NIyfZBZiKXH9zcOTmQ94/AIscZU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	guolingxing <guolingxing@tju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.18 351/986] jbd2: check return value of blkdev_issue_flush() when checkpointing
Date: Wed, 16 Dec 2026 15:43:30 +0100
Message-ID: <20261216145337.686807841@linuxfoundation.org>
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


