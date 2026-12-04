Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381358;
	b=F6XhxLurcg9pn/UTiXTpJxhkMlqlg1klCmmxvcAY4DhYSoGXZognAyVjS4x483EAKIty
	 UCcfUE9Rpb1HAx9DeOUr3U8LXsKA2Eib2N7GqnK9dXJfOhwmydoFxkLWvJn9aaEEIfhD0
	 EANMgIcZMzBNCboILCn7t+4gUJfccgca+dRjNUMmJPOXrKaV8atLeaAYa9g6HH1wDdllw
	 l/W9jNz7i2PVhuxER0h0Nk0N6a/kJ0Rmhr0I5IV66xxTvaOdV1spoQcjvOn7Ij0LCbSDd
	 PCWUhDp8jilZ8LvhA8ldNjeQ7xQatQuAZ/aLhUQV+7T74dk4Gz05wvie6i82DA3j71Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381358;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RDBXKvcWJQ/fWsNPzId8qaKPZWVqVvkwUNPyNtJCzrQ=;
	b=QRVGUbmwoE/VxpvdjmwUCktnKo34WrVtmxgM1fRldMyvngwjVPOqD//0hQV0GS/axlZG
	 82IKD1/gHBjafsfWdDGh5Ah4rwA0V1WsrlwtEnBq/PoI/5LIQ2B2CvBytc9tf/mlyrO9r
	 7gr4vNGsWhzljJZytr8C4AHjrCkA5UxTqTdX6KiFkVlhZjzmgqhVJe3tOp8upqSDTK3mH
	 iJYOG+KwX/YocnZlQEVIMcUbrkRswxNihy0NaSlF5jYtlsGAJc1QxFVFebl7KMX5kjCcW
	 qAZMjeTgVOqqCaE0M0N4WscMfT0kdPR4A/SOp9waCJVveGPtuBWxwdPIT8A5Hy8IENg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2PoS2Nkx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF74606A335;
	Fri,  4 Dec 2026 10:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2PoS2Nkx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCCE81F00933;
	Fri,  4 Dec 2026 10:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381358;
	bh=RDBXKvcWJQ/fWsNPzId8qaKPZWVqVvkwUNPyNtJCzrQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2PoS2Nkx+ulttUZXPfUlVTlJkIQfqXVBaSpRZUxuXTByWB6Kys0iKgrlOgddB24Ck
	 WODKH2UNQfVGgI3vw21ghuPzZ444vn3pjaDWIKeF/x2EVdtKhJqTjrQrfaq6DoUp3W
	 STXDWm4cfB0MXFdsbEHEapZ4fs5TncikJbIFsEUk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 670/742] tracing/filters: Check for missing operand after operator in parse_pred()
Date: Fri,  4 Dec 2026 19:08:54 +0900
Message-ID: <20261204100652.865970792@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

commit 42647658bdd8434a90c1b63391081396f36820ba upstream.

In parse_pred(), after matching the operator and skipping whitespace,
the filter string may terminate (str[i] == '\0') if the operand is
missing (e.g. "ip ==" or "common_pid ==").

For function events, the loop 'for (i++; str[i]; i++)' unconditionally
increments 'i' past the NUL terminator, causing an out-of-bounds read.
For other event types, allocating a predicate only to fail later during
value parsing is wasteful.

Check if 'str[i]' is NUL immediately after skipping whitespace after
the operator, and report FILT_ERR_INVALID_FILTER.

Cc: stable@vger.kernel.org
Fixes: 80765597bc58 ("tracing: Rewrite filter logic to be simpler and faster")
Link: https://patch.msgid.link/179323789181.740114.16161070743864669086.stgit@devnote2
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_events_filter.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1712,6 +1712,11 @@ static int parse_pred(const char *str, v
 	while (isspace(str[i]))
 		i++;
 
+	if (!str[i]) {
+		parse_error(pe, FILT_ERR_INVALID_FILTER, pos + i);
+		goto err_free;
+	}
+
 	s = i;
 
 	pred = kzalloc_obj(*pred);


