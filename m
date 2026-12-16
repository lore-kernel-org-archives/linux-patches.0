Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434690;
	b=ru9f2Ic8XxZxK8dE/NwFT9h1I5OueXcDH6uDv8X2B0yhsuVvJvx/BUj/ea5H8xVSzsLt
	 g66r2K3DDFRLstVWqpfX1dSKsrzWc8nIajJAs6faV08greIdF3pwsH5lrAlxnae2IJ4OM
	 WtXN9dqWPki6GkO7E0VqsmTRVLNfBcj0lOiO0vzt1L+3bx4MNGV1G/4CcAX/ovcqetKjf
	 KJ4U1DdQhDF3D0SUNcJKAYC0M9V16l0pqnALtMZdBE8Hi2khZckqj8syobe5vMGXvujWK
	 AIE3VAUVX9AyipkUcf7SbRVsojax+qqZCIZspEHYhow1kGuRVq2FyunKSvr4GBiMcFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434690;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E/Lon98R4ImkeirMnbNz25PXDGFShRIbjpGzrwVsYXQ=;
	b=oWqN1LPJkrk5QC0OJJJbV4UbyPbDG7Zxd6KpKPsXNeNbltaTVnNQYhyKjUFvJyJYKXOk
	 zQGqXBQTL/98i/FYiWMqQNG89q57zHaYObsWuY+QQNoHZtSM1aegBuPBNRiOUE+7wtQNm
	 OGAhZUED+wO8iBPfq+GWZ/atxfHPSBjeCDtqWpityUAX7IAVHttzOkz8m7rBB3vsQc/AK
	 VFWZhxdyVPAKmMo3VLUrErHAO08dPD0crRqYH3T7xZ/ThWT/UMuzVuId196z49gogTfIH
	 uuGg0GuNEGdtvYP0i/B9wzNnibsf93VWXZu9yxyQNwE1BMt+npBD3UWKediBO8RxzWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S13RP4yq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660C8606A321;
	Wed, 16 Dec 2026 15:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S13RP4yq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB23E1F01569;
	Wed, 16 Dec 2026 15:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434690;
	bh=E/Lon98R4ImkeirMnbNz25PXDGFShRIbjpGzrwVsYXQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S13RP4yqYVlhVIdoJzmzgo1HYR99diXZBmc1QHshCgcshA5R9z3gfT8wYUJH63iXX
	 RZqDEP/tZ4h3Br4rXy3ushjJifztnGKJXlAFYBbEO+szi1UztHo7PTCUmblNypgBkG
	 rLMxdU0AEB/UeD16pqu3aWQiFz8luzCabdtkHm9w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qiliang Yuan <odys.yuan@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 7.3 0434/1124] jbd2: fix shrinker scan budget accounting in jbd2_journal_shrink_scan()
Date: Wed, 16 Dec 2026 15:42:55 +0100
Message-ID: <20261216145353.298804850@linuxfoundation.org>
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
@@ -1275,10 +1275,22 @@ static unsigned long jbd2_journal_shrink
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
 


