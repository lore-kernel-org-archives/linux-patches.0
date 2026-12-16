Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443161;
	b=d4rP5ssYj4DpNf02smgcccjCAkDmg5mpoGW6fqgduC0jQsEUJYyFAbM+VK5BcxHi11PE
	 oOX2j79KCT9hoaA2lWvSi1+ChSg3dHt/QgseZ34vxT+KwUnsHxzFzSBb1byJvvwU2ASNV
	 lzEQ4eReGXjUCBC731+X5zrwAuwahxn0Jbd8yK94pPyGAp7i64MCioOghTpWaBrnPJwVh
	 6q47P6SnS+5GbrZfFmdN2TYriP59+CrAC9HDlYza7aK3mfMzIMZ1zoIynFxk92BO52lNC
	 cVENioD7DNSCBfGtZvEW0OeLeATv86k1nYaPg5a2zPGDSx2D8X3wyd65sxB0ZKEFLIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443161;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nDkHp8xQlU23InUE9dJuntYKo4tgaJxUC+a6tHvmt68=;
	b=g/foI4r9i/5Et9tdKP/GCndJSRn3sRPAzfKhkpN+h6yT3o51PWY9VRP4eisc8MrMJDha
	 FEMOIlKmSx466OOc67ykFocncUTOAZfrnco2aKR+or5LcCqXB6ZeKU5OL2qh6m1HA4HIu
	 WoccX0iQ4rTSSnouYQj5LnHfrihM1sBWLd57teeH8xUaOdw/K4/slZzJiFdiDj48uw6PB
	 7w2ZJVt8P18rV13nHqubBj3v+20fXuqtUNw0BqcL3b3KGqeIJeQq/n4wIixinQJbl3GXT
	 7sKW3DOHFIUzCra0LAG47lyyjgC74NhbblqkLyOOSke31jz+MGSlZ8jPK28Xpdz0Wjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="qgYYBoW/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955FD606A31D;
	Wed, 16 Dec 2026 17:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qgYYBoW/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2AFF1F00936;
	Wed, 16 Dec 2026 17:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443161;
	bh=nDkHp8xQlU23InUE9dJuntYKo4tgaJxUC+a6tHvmt68=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qgYYBoW/rCZTcfONg5jXRSH8Gvp2mQ8OpP/RzXv2Ou6aQrky9TflaUFCBmqSQ4Ifq
	 3KU677PwJASORP0CFh+xShoFpQtBUWNC6WAkMN2eqPG2OAKzO6tyGRXl6pBz102kda
	 kggEKtU3v8bPIx/hw7dxEwd2oI9U72RSCPNFkkLM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qiliang Yuan <odys.yuan@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.6 290/631] jbd2: fix shrinker scan budget accounting in jbd2_journal_shrink_scan()
Date: Wed, 16 Dec 2026 15:47:46 +0100
Message-ID: <20261216145301.794720568@linuxfoundation.org>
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

From: Qiliang Yuan <odys.yuan@gmail.com>

commit 0bc15784860ec2c61ec7abd1ccba6e931ba830b6 upstream.

do_shrink_slab() reads count_objects() once per invocation to derive
a one-shot scan budget, then calls scan_objects() repeatedly until
that budget is exhausted or scan_objects() returns SHRINK_STOP.
include/linux/shrinker.h documents that scan_objects() "should track
its actual progress" in sc->nr_scanned, so do_shrink_slab() can tell
when there is nothing left to examine and stop early.

jbd2_journal_shrink_scan() never updates sc->nr_scanned, so it
defaults to the full sc->nr_to_scan on every call. do_shrink_slab()
therefore always believes a full batch was examined, regardless of
what jbd2_journal_shrink_checkpoint_list() actually did, and keeps
calling scan_objects() until the budget derived from the (possibly
stale) percpu checkpoint count is drained, even after the checkpoint
list has already been fully drained.

jbd2_journal_shrink_checkpoint_list() already tracks examined
buffers accurately: it decrements its nr_to_scan in/out parameter
for every journal_head walked, whether or not it gets freed. Derive
sc->nr_scanned from the difference, and return SHRINK_STOP once it
comes back zero, since that only happens when the checkpoint list
had nothing left to walk. Key this off sc->nr_scanned rather than
nr_shrunk: a batch can find every buffer in its transactions busy
and free none, while later transactions may still hold buffers
whose writeback has completed; sc->nr_scanned reflects that real
work either way.

Tested by creating 20000 small files, running sync, and letting
checkpointing settle for a few seconds (with systemd-journald and
cron stopped, since their own writes to the same filesystem keep
re-populating the checkpoint list and mask the effect being
measured), then triggering "echo 2 > /proc/sys/vm/drop_caches" while
tracing jbd2_shrink_scan_enter/exit:

                      total scan_objects()   calls with
                      calls                  nr_scanned == 0
  before this patch   22                     10 (45%)
  after this patch     8                      1 (12%)

Fixes: 4ba3fcdde7e3 ("jbd2,ext4: add a shrinker to release checkpointed buffers")
Cc: stable@vger.kernel.org
Signed-off-by: Qiliang Yuan <odys.yuan@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20261001-fix-jbd2-shrink-scan-nr-scanned-v5-1-5348b51efce2@gmail.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/jbd2/journal.c |   12 ++++++++++++
 1 file changed, 12 insertions(+)

--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -1310,10 +1310,22 @@ static unsigned long jbd2_journal_shrink
 	trace_jbd2_shrink_scan_enter(journal, sc->nr_to_scan, count);
 
 	nr_shrunk = jbd2_journal_shrink_checkpoint_list(journal, &nr_to_scan);
+	sc->nr_scanned = sc->nr_to_scan - nr_to_scan;
 
 	count = percpu_counter_read_positive(&journal->j_checkpoint_jh_count);
 	trace_jbd2_shrink_scan_exit(journal, nr_to_scan, nr_shrunk, count);
 
+	/*
+	 * Key SHRINK_STOP off sc->nr_scanned (buffers actually examined),
+	 * not nr_shrunk (buffers actually freed): a batch can find every
+	 * buffer in its transactions busy and free none, while later
+	 * transactions may still hold buffers whose writeback has
+	 * completed. sc->nr_scanned only comes back 0 when the checkpoint
+	 * list had nothing left to walk.
+	 */
+	if (sc->nr_scanned == 0)
+		return SHRINK_STOP;
+
 	return nr_shrunk;
 }
 


