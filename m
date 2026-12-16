Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434733;
	b=anUT5pO/StOmLswoRISLXVxiVpGyDTFO3kw+SNj6kTqUPEqrLpwBhQfLP2gIOPaxSZbs
	 Hf4hY88MmoD/722Y6L7tMAwvTztbOg0Lc3VXPGTSiPTEcRsSS8GZcLdNeYKTEp2EjCJpP
	 IrSIDMZki+6QGRYzyPKHjo8lRMy5v8I41Z/7x5SzAZo6loEZUQXbAXvzUvEBHw5CHqbzx
	 61e0QpUFm0YRpkqHRMubDUBUIQbZgAPF6jsCfULgKFiPNfrwpXMEtyNzAkMXDVt8ZjfcC
	 iRbhZ5CofSDePjvbe9xVHThvW89wiqsxeItsBdXAVtNPKvNtFt8mhRDvXWNLadbd/SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434733;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NBYZVGZUXk5X2Yoz1r8tUq+JDNCeHKmH8jsAbGNsN2Q=;
	b=tPf2dP135WEgvhuqXuZXaHdng8s1f9JvXx2DxXUUxf0ivnk/gEq6nqxgzgTRaJ9RWTjz
	 C+gyvWWoaCJEydcY8yhZ3LAfW42t401Grb38iqT6W08rQsK8lUpAP1tNFhx7lNvoMvAr+
	 +9turchXKs+YXcSBUB19tXdoG3IjPBDE0A0MrcMcN1dEZ13Sq5g8UT2cv9/I05SxkBChN
	 Hxul+TV906gm0VP8Ow/DeoDtQBOr4x2oGKnxNco/OHIv/v1nXXoJR/KgU/otEan+bauP4
	 5Qeh5KaY84sFx1LuJ7xp8mBTO851HJh+S8f7MNTxi/ytGG52/brpY4h1BTPgvXJZxMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y7Tj7bKT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A67606A320;
	Wed, 16 Dec 2026 15:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y7Tj7bKT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47EE21F01562;
	Wed, 16 Dec 2026 15:25:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434732;
	bh=NBYZVGZUXk5X2Yoz1r8tUq+JDNCeHKmH8jsAbGNsN2Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y7Tj7bKTyKlFVpfMx83FMFGiokn443ijZrWidowm3KTkI0N7xbgh3m1vusgFMMoak
	 X9X7C5E1jUq9ZTgrft5jPm9x+Nmhfe7Q2BIZAMeZtJxs7bHAYKlF7O9Hdruy8P8aKC
	 KN3ejkLbTL71tC11bw9MNQf2v76qFsewAinL9K6E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Roman Kagan <rkagan@amazon.de>,
	Ibrahim Elshahed <lshahed@amazon.de>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 7.3 0447/1124] sched/core: Clear a stale rq->core_pick after dequeue
Date: Wed, 16 Dec 2026 15:43:08 +0100
Message-ID: <20261216145353.640575932@linuxfoundation.org>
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
@@ -338,6 +338,15 @@ void sched_core_dequeue(struct rq *rq, s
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


