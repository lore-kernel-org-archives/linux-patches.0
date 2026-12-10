Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911956;
	b=ItxP+0u4Yp+QvB5VCwi8k4mckF/Sky+3hgMlX/16Wv71rWrJDAgMj6sWId3UFxQitMFc
	 wsNAnhsPODHak0pBZYoYUDHAfbt54cBxzRd3eiumjk9SDDgPgBC+TNvvSyaz0hMtAVUyy
	 3tKJGFYSXVDXUhgI64E+jfMCOHFNWryVS14lpxNmIN/8j8YIqXKJ8PSjf4zrsSOV4Z5uw
	 l1pTrmFPR2bNnjB/6JY7JZmVucZWd7R89HfkcABERllUQnSZutq/RuGMbiAZ9TNRSudRe
	 z2tPN/xh4faia3fn3DpY1wA9o5Gmg3ry57v3LxddzmndaFBZ6lrV6FEozU9UPKb2O+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911956;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j5FiD0F4CyxKz/e530ixQygoSrTarmOHUYPVnt8mW6Y=;
	b=PIW+KAoay27RB+SZOT6r++HTTVCNzmS8Cp0McDyju0FFXHncZs15NaNPVpWvzchngHCC
	 nzQwo7LbvK/jCDNLDbBf4Nc0Jgvlfnxq7DgMi+cwSMHEkgNR8wSFUXV16J4WIO2rVm+30
	 yCaefaqnO9x5qPF0TBdfrtC2ZwEsTASBK52VP3La5C2ghoFzkzlg5ohMetq+4MUCV+Wgw
	 JQxRZ13dgpNQmBZrz/2qIUXt+8HkdzymYNyoBWg9Wpqnn0GXWFLrSXsFAWRO/p2H9/Em1
	 ZXfdooypYrDBNGW+v6K6hOvg3rBMQOVTdZ+IdhMxWNjZQm1tBf6mnzjFHJN19XYWaIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z6aqC0bb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6124B606A682;
	Thu, 10 Dec 2026 14:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z6aqC0bb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 745C51F00936;
	Thu, 10 Dec 2026 14:12:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911956;
	bh=j5FiD0F4CyxKz/e530ixQygoSrTarmOHUYPVnt8mW6Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z6aqC0bbz6qIcRfKqWfAlxiEyORkjs5jb5au120IRMM6f4eIjIugPQrcWIbtJYmCd
	 ZcdVGCtV5kKxgKP75Pr/LzpdVgAhYotP8ytUHKUpBa+f323vN8hAW2BnYHj6ad2MBJ
	 5LHgW6rEPiFVaJqCFvZZ1dUAy4DxUOILjKq8Jo1U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 6.18 104/588] fork: clear p->mm when copy_process() fails
Date: Thu, 10 Dec 2026 14:32:56 +0100
Message-ID: <20261210134034.745682520@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

commit dab101c9414da2c0efed8b8db07ba79d88fe2fbe upstream.

When copy_process() fails after copy_mm(), the error path drops the mm
reference but leaves p->mm set. Perf and BPF can still reach the
task, and take a reference on the already freed mm through get_task_mm()
or bpf_find_vma(), resulting in a use-after-free:

    copy_process()               PERF_EVENT_IOC_SET_FILTER
    ==============               =========================
    perf_event_init_task(p)
    copy_mm(p)
    a later step fails
    mmput(p->mm)
      /* frees the mm */
                                 perf_event_addr_filters_apply()
                                   get_task_mm(p)
                                     /* use-after-free */

Similarly, a BPF program on the task_free LSM hook can call bpf_find_vma(p)
before the task is freed.

Fix it by clearing p->mm under task_lock() before dropping the reference,
just like exit_mm() does.

Further, if copy_process() fails before copy_mm(), p->mm is still the
parent's mm pointer copied by dup_task_struct(), without having taken a
reference. While nobody can access it concurrently, there is the
chance that it might get accessed later when a BPF program is attached
to free_task().

With CONFIG_MEMCG the task is freed after an RCU grace period, so the
parent might already be gone and p->mm in the child points at something
that was already freed. So let's just clear p->mm before freeing the
task. No lock is required as there cannot be concurrent access (and we
might not even have the lock initialized yet).

This has medium urgency.

Fixes: 375637bc5249 ("perf/core: Introduce address range filtering")
Fixes: 7c7e3d31e785 ("bpf: Introduce helper bpf_find_vma")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/sashiko-outbox-180866@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify description and comments ]
Acked-by: Michal Hocko <mhocko@suse.com>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
Link: https://patch.msgid.link/20261119-mm_failed_fork-v1-1-b3019f43d197@kernel.org
Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/fork.c |   15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2476,8 +2476,14 @@ bad_fork_cleanup_namespaces:
 	exit_nsproxy_namespaces(p);
 bad_fork_cleanup_mm:
 	if (p->mm) {
-		mm_clear_owner(p->mm, p);
-		mmput(p->mm);
+		struct mm_struct *mm = p->mm;
+
+		/* Perf events and BPF programs can still reach p. */
+		task_lock(p);
+		p->mm = NULL;
+		task_unlock(p);
+		mm_clear_owner(mm, p);
+		mmput(mm);
 	}
 bad_fork_cleanup_signal:
 	if (!(clone_flags & CLONE_THREAD))
@@ -2509,6 +2515,11 @@ bad_fork_cleanup_count:
 	dec_rlimit_ucounts(task_ucounts(p), UCOUNT_RLIMIT_NPROC, 1);
 	exit_creds(p);
 bad_fork_free:
+	/*
+	 * If set, p->mm points at the parent's mm without a reference. Nobody
+	 * can access it concurrently anymore, but prevent later access.
+	 */
+	p->mm = NULL;
 	WRITE_ONCE(p->__state, TASK_DEAD);
 	exit_task_stack_account(p);
 	put_task_stack(p);


