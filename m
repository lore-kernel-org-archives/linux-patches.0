Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438683;
	b=vtkph2ohjPdB8/HdbFFYX54tA5UgbVV67XM8kf1kLT3U5ucZ5sCMCieIZG7O6zbOjXn7
	 EfpTWEjVDNmGNsD27gVPjRXdCzHOXouZOBFwDpfWIR53GOcv5LVRIZYetWu44yHqk1ALO
	 ecmYTVyBl58atlUXIy7hTYmwfBFPQJ4Dx27xBOPkxRB0wcBpktb9Vuh+KFiJLvnmdE58L
	 TzoE2qoDB4XBFLf2MgxC0HGEjAog+pbWJYaJfJh5tvSRcCjvUcHMTZ6gtlvyTeUFHD5Zg
	 CIobZGQX7GVhLpnJ5Lau4ZYQ/+J0TgY8YV6eypQD/mx5KYsZfcOme5fDHfIGpPyTxvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438683;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i5x7qoxY9Na0ND/q67hpX8eawjCbbRR7czJ96eKtVsY=;
	b=Yo+IisXTIgrPbAcWfH2GD+XFEHrJXh5icxoWAGSrmqRBwBjdHefummyyLrDAAP5Kfjlm
	 QdcTT4HHfsZkjlSJAL/MGd3/Y1NAkjbRRSfGnY4HAfEW3q5LXlBVbLR3/KPhkki4ohgaG
	 XR6YG+mPw7ftsg3SQDgU5EvF8UmHNxe8t5zF6vFe6owEhni93fQT76itZjg0JJGRKG2R4
	 erVyFyLaW5tMC4FR8h7p34ugMi05NonvqjOf/C/304YMUK3te/v9YahFEO4RDWtGAVNd4
	 MITYDSOlF3+3+KKOj30txceVePh0/p6uPmph/lICZrmxB7w3vrg69r9WEuYKgUwPHhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j2AZ+SQQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8DCE606A320;
	Wed, 16 Dec 2026 16:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j2AZ+SQQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FA341F00936;
	Wed, 16 Dec 2026 16:31:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438683;
	bh=i5x7qoxY9Na0ND/q67hpX8eawjCbbRR7czJ96eKtVsY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j2AZ+SQQif828PokGjAV6RjrKBGpDBgy3OAQc3aaTOT3r6HvxTmzQl5eCan2Kaifh
	 IubGOtP/Wyo7LVdAVfYUuQhku2acOFvbdirI7Wj9rM+wTeYlT3AUnJS+AW7AzFP7Ia
	 ZqCQtuTTkPfBa6unPays3BTEdsS08e2+bGia6ugM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Roman Kagan <rkagan@amazon.de>,
	Ibrahim Elshahed <lshahed@amazon.de>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 6.18 393/986] sched/core: Clear a stale rq->core_pick after dequeue
Date: Wed, 16 Dec 2026 15:44:12 +0100
Message-ID: <20261216145338.605497529@linuxfoundation.org>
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

From: Ibrahim Elshahed <lshahed@amazon.de>

commit b704f052aa943903be7140fa8bd805b1de9d5afb upstream.

A core-wide selection leaves the task chosen for each sibling in that
sibling's rq->core_pick until pick_next_task() on the sibling consumes
it. If the task is dequeued before the sibling consumes it, for example
migrated away, the pointer stays until the sibling's next
pick_next_task() overwrites it. Until then
__sched_core_account_forceidle() keeps charging forced idle time to a
task that no longer runs there and, with schedstats enabled, to its
cgroup, even after the task has exited.

Clear rq->core_pick and rq->core_dl_server in sched_core_dequeue() once
the pending pick is dequeued, and don't wait for pick_next_task() to
overwrite them.

Fixes: 4feee7d12603 ("sched/core: Forced idle accounting")
Co-developed-by: Roman Kagan <rkagan@amazon.de>
Signed-off-by: Roman Kagan <rkagan@amazon.de>
Signed-off-by: Ibrahim Elshahed <lshahed@amazon.de>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261120105822.7770-2-lshahed@amazon.de
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/sched/core.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -334,6 +334,15 @@ void sched_core_dequeue(struct rq *rq, s
 	}
 
 	/*
+	 * @p left this rq, so it can no longer be the pick a sibling made.
+	 * This also avoids forced idle accounting charging it once it is gone.
+	 */
+	if (rq->core_pick == p) {
+		rq->core_pick = NULL;
+		rq->core_dl_server = NULL;
+	}
+
+	/*
 	 * Migrating the last task off the cpu, with the cpu in forced idle
 	 * state. Reschedule to create an accounting edge for forced idle,
 	 * and re-examine whether the core is still in forced idle state.


