Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438557;
	b=jIMo3JE+0Mdo/szJ7EZmdwtSBMkMHLbS/OGVxublT22di+T8WG4TsZ5fCQVir0CGqhA6
	 BDUieuVBBd2lbA3V6jP+m077xjlEzK3wqmDsZJL0Cuerk6Y5j+f6cwYiCg2WrIWzQIg42
	 h9BTsnSUUTKUVYSM/6D9HtB4hCKe8lN86WinpGCaoNcFnj7uWLsWIW3xxvvUGlXVkDuqC
	 EHbHiLgXjnINGZiFkgVWH5zxxzyvbVkwoPMMm3brgYTb8dYCGCDvvHVclVLEAZ348QQXf
	 A32aBe2ksAbw4aivK31PN3hfVvorb5uM3hQZJ27CveddNlN5CPaNfFSR6kaaIzmgTDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438557;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/t6cIj99kLxCYzeR6XaM+tRFlLGlvlzuhM0mvr64P0o=;
	b=ZTnY7a6YmyA36Dm6SBj4tkF2ih1g93fGk+3I+aX0bsxHLvr/ZClqLzE/Acln/z7nDPCY
	 2d1FKNNOfWg8PtQ7m4v8awh9sqpVnK6w25g74Coe4oV9yazVSidNnqvvyOGugAgsWyqqa
	 87pFsHP173X07aTOiOe/CVbKcW/RijqTJKNzlRJ7TQk0Kb5Vds6KmWB/CNWtqMOGttW/3
	 tpTJnS1vel6YRGuoM8989gvE54EcYXJzUBNnqzTtom6opJo0+2T8gelY9c3Tsf0uESl0j
	 Cs7bq2LtIbylDh24WbUOrH31oYZzRQ67jimozhEZJ82HFPsZkdS5Am586T/ZvEwomWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kRAo8sPy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEC1606A31D;
	Wed, 16 Dec 2026 16:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kRAo8sPy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E7C51F00936;
	Wed, 16 Dec 2026 16:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438557;
	bh=/t6cIj99kLxCYzeR6XaM+tRFlLGlvlzuhM0mvr64P0o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kRAo8sPyzgcjjdvIbxUJV1Z393UPJjG7zQ7sv/6YoxkhzwVRtuMCuVT2znfulLOuP
	 klXtSx+X+saYmjNTlOVAPhGb9N39zaNR2hZ8XwZcEv77txboBZSo/dq7rcVredN23W
	 8zGmPOWh6UWoLPDAKqF4gl6m2sfexZlQUH/sKoBo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qiliang Yuan <odys.yuan@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.18 384/986] jbd2: fix shrinker scan budget accounting in jbd2_journal_shrink_scan()
Date: Wed, 16 Dec 2026 15:44:03 +0100
Message-ID: <20261216145338.404224923@linuxfoundation.org>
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
@@ -1276,10 +1276,22 @@ static unsigned long jbd2_journal_shrink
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
 


