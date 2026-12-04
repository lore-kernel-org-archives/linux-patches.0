Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385932;
	b=lespFhgcWY/Uwnz4Fb3UbFOQU92Q3oy059nOmtUM28LB1wCW3aRuzGzfszHoVV74/lBC
	 Ygf0N+fmDpaqsn7adpiIEwM8h3kCeqfgleNLjimwf7KD3QXkCBH+z+gacvr4Nxdd3EknM
	 t2uxR2gCnc+bpKJ/JQMrIGfIRhePd/GT518Cdkc0wxQ9jWZlbp8blx3FeY/0almZwHn5P
	 7Jth5JQUM1QH7ubm40/YqjuiJNxqvRtUGhRUFR0Q/ghCzbjasIlxw6j8A4LoJxAafuFK8
	 GG4PX4S6S+qtIKE7Y7EVIlkrbwYKehNJUR+eZ/ipoGWlJwzNHkpqORtXhXY0g9Xp/4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385932;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K+MTGtaqEEG+KFld1LZa9mhG365j7khj4WXlrMvySYg=;
	b=uj9QFcpOWHgRIFBU2S5apoyzBtm4Lyc8b857wzAhkTKxlHZi/ihaMTaZMoQKL4jkt82H
	 iEQuXWoyJHC+JmriXVGZ+49hYYZuiEBlo2PYShXrclLUI8LAuU/0Qu/zg3c9tJZ+Li/GA
	 yXF2gppP2aPcyqQOVP4LxkURm8faFH37pQotzL2Xum8EGLom3MOR9Ipn0K0Y3Rda7jjIR
	 drCNCi2zQGiI5V9Z8vSrH2Fsb120Q7gsXSteYjjYEVZ3YDZZE0e1QKdVeetV/7KOD4tsd
	 QwFHGe+/qJcwD1typ0pk5Iwnm3yj5sZ7FoFaeWAXQ9DgCd+nhs1x9rJEo6iQ81fRuPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S16Mb1Gv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363A9606A32D;
	Fri,  4 Dec 2026 12:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S16Mb1Gv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5C291F00897;
	Fri,  4 Dec 2026 12:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385932;
	bh=K+MTGtaqEEG+KFld1LZa9mhG365j7khj4WXlrMvySYg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S16Mb1Gv3AGaRC5BMWGx/btWQAIH0RCgsFHFe5bfdpUiraEe8D7XfcAj1CLV1/nxp
	 8Oil32skyyTStYdIKVyx0IyvUWbIAko5lFdTbE1ZRma9sbAJfaFHHkx2T0HL94D53U
	 h+8ImvqV/mAHoijFAmZfn2jyrQndJ+blPOxxdheg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0752/1167] tracing/probes: Reject array count on non-dereference string sources
Date: Fri,  4 Dec 2026 19:02:59 +0900
Message-ID: <20261204100721.656979855@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

[ Upstream commit 0941144ebeaf3ce46c80711f00e935921eb28b21 ]

The runtime array loop (FETCH_OP_LP_ARRAY) for string types requires a
preceding memory dereference instruction so it can advance the pointer
address on each iteration. Non-dereference string sources such as $comm,
immediate strings, and eprobe event fields cannot be indexed as pointer
arrays, but finalize_fetch_insn() still accepts an array count on them
and emits an invalid FETCH_OP_LP_ARRAY sequence.

Reject string array counts when the preceding operation is not a memory
dereference.

Link: https://lore.kernel.org/all/179455855309.403392.4197028577158545202.stgit@devnote2/

Fixes: 40b53b771806 ("tracing: probeevent: Add array type support")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
[ sashal: Added the same six-line check before code++ in the string branch, using goto fail and the ctx->offset + (t ? (t - arg) : 0) error offset because the refactored helper and type_offset don't exist here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_probe.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/kernel/trace/trace_probe.c b/kernel/trace/trace_probe.c
index 3d49eaac0ac2e..3d9e9f2dcea84 100644
--- a/kernel/trace/trace_probe.c
+++ b/kernel/trace/trace_probe.c
@@ -1425,6 +1425,12 @@ static int traceprobe_parse_probe_arg_body(const char *argv, ssize_t *size,
 			 * For the symstr, it doesn't need to dereference, thus
 			 * it just get the value.
 			 */
+			if (parg->count && (code->op != FETCH_OP_DEREF &&
+					    code->op != FETCH_OP_UDEREF)) {
+				trace_probe_log_err(ctx->offset + (t ? (t - arg) : 0),
+						    BAD_STRING);
+				goto fail;
+			}
 			code++;
 			if (code->op != FETCH_OP_NOP) {
 				trace_probe_log_err(ctx->offset, TOO_MANY_OPS);
-- 
2.53.0



