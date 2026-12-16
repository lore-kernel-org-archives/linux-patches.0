Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433929;
	b=vovXeGwpnBPH0+4FFt2U/dPWmtDfuoDt5vXnL42Ic1w+S//ZXXqK5WouRaCWnO85Tqum
	 VdomSI7FrMNga0Ju9lvV2ddCpz9uiUsGtVDIfDHBXPs6LpfSMJpyWA1IraIpIspw+U+lf
	 5bh+vJ5NvLb4vCOoKEUIpB/LX83SQRI9M/bCX9K174sYFBvxLSjhiLvXGuvQiXEYKRTbT
	 3TPCzcS40nyWJY1l0xYNikAZEb+IakNXeH++pKlEt5X3SH2L/Mjpo3meHyOpbB0V2FkLr
	 BBrkkk1jehD7O01pBpq+z/qSzP6Nx38N1rFymjYaOcIwS6+qZA67yvnHtDk2VKb35Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433929;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KYivw/6GugaI/IsYv/Iq8CVXfPc89umobmLrsslY/Vg=;
	b=qrIQ49dyxwhe3Z3yjaJc2iJFYZz7P3LJTdetippTbIH66KYpDQZ4XL8G3gLX8ldsrJTf
	 jt21+1szCH8i7Wmg3gDFj6hK9BuEBt6HJZZe+CrLe2nPC7uacjdKLxtCISmIZTrIBnI1V
	 jUCUG1h/wcI1l6yKE9mi8YmyyBon5cS0PPP+CBkF6vRbKC0Bgw0PxOl2IACauYXGY3TFu
	 QpCvuunQYsmLxROcxEDaNoC5xLQaWbsZ15+Gd2Go4cDpFWF68wVh9XzmLcAyNu4VJnBnf
	 8uAdBtdu6CYfY1V+q47maVO8StyKG6i0mB9Ud3ZVIRtARPfk8lr3IcoHjQ3ec64YN4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dr+f7oxM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C1BD606A320;
	Wed, 16 Dec 2026 15:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dr+f7oxM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65AA01F01565;
	Wed, 16 Dec 2026 15:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433928;
	bh=KYivw/6GugaI/IsYv/Iq8CVXfPc89umobmLrsslY/Vg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dr+f7oxMhGtJYcy2iELkNLqydHKhGqHErBhAmT7J7tsD68qTYnUaxaCQRRJMBtVhI
	 gcR6aNokxVgSoJp9pp73SMkADTRr+5fvQ3i8eSCZHjQhX20m3kcLXFPZ/hTGoL2mAl
	 RfSSO6NGqBHGXumRcZFDbBRnMS2F/dnkaArIEABs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Q8 <cipher.gnep@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>
Subject: [PATCH 7.3 0380/1124] perf: Fix perf_remove_from_context() event scheduling
Date: Wed, 16 Dec 2026 15:42:01 +0100
Message-ID: <20261216145351.928554532@linuxfoundation.org>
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

From: Peter Zijlstra <peterz@infradead.org>

commit d095321349222961813333277881b3c74f10b17b upstream.

Q8 noted that it is possible to get into an inconsistent state when
using perf_remove_from_context() on a group leader event.

Specifically, when the leader gets scheduled out, we should (when not
destroying the grouping) schedule out the complete group, similar to
__perf_event_disable().

Reported-by: Q8 <cipher.gnep@gmail.com>
Tested-by: Q8 <cipher.gnep@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/core.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -2629,6 +2629,7 @@ __perf_remove_from_context(struct perf_e
 	enum perf_event_state state = PERF_EVENT_STATE_OFF;
 	unsigned long flags = (unsigned long)info;
 
+	perf_pmu_disable(pmu_ctx->pmu);
 	ctx_time_update(cpuctx, ctx);
 
 	/*
@@ -2642,6 +2643,13 @@ __perf_remove_from_context(struct perf_e
 	if (flags & DETACH_DEAD)
 		state = PERF_EVENT_STATE_DEAD;
 
+	/*
+	 * When disabling a group leader, the whole group becomes ineligible
+	 * to run, so schedule out the full group.
+	 */
+	if (!(flags & DETACH_GROUP) && event == event->group_leader)
+		group_sched_out(event, ctx);
+
 	__event_disable(event, ctx, state);
 
 	if (flags & DETACH_GROUP)
@@ -2671,6 +2679,7 @@ __perf_remove_from_context(struct perf_e
 			cpuctx->task_ctx = NULL;
 		}
 	}
+	perf_pmu_enable(pmu_ctx->pmu);
 }
 
 /*


