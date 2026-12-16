Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443036;
	b=Ig4f7YDgDNDLBGvE6qase4K/9G+2s6vOp6xXLSZeFOM5iRGkoLrMeHkwiXO8ly/dBZBt
	 R8MhojBDvlBCoE8pNvjB2FuZ6xmRcvR9i+F8mvNfZSd91OGz/NfYx90ALt9hzKP1PpObJ
	 ntZIT/d9OFlSubEnMyC9R5vxBkiyjb46TMQ0J/ueqFSdvfohPUPkwYQb6mmA8uZRG8y5p
	 76z8/XgTT//Ly2gXNJf/86sHvpPjwtvVkjqSfwAiu8VEryiM/e67iuepS4PGXaNrqc13c
	 bhqW/E0PJcFVUKqwo6OdunloZdTTZ26MSfM5JDy+sQjA/KcwA98SIHbel5nLiFUWsYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443036;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sJXUZauLwJrqthHPSEVnGFkLfxIq5yDIkngfL29R10w=;
	b=S+0sypgJ3wnMndubPuubKUSLPIXEK4rAPucoLRUQaRh6Tj7pE02wTXwY7PnBDNmQCT7G
	 fs3NYQKLLdmaTJZza3E9SLMyKDguaCW2axbZ9XPsLWVm+WTYdpCYY6u3pOPQNa6ta/u0e
	 c6iMPe5C7sKvE0b4nTrAwd0w3wq6Z3GWaJ7dY4zjGPyKRgIfMtkv6nZwlh9oRIMF/aFVI
	 JHLFNtyGGLmFgh96tWp71Imt9Wux511AUOFZIaKOoaLF9alA3FQ1W1x0V+/BEOwKnb6Ja
	 +Hplu/LlIA98C3dIt7o0BQbp0R2z1Bwr6D7Rs9t59wx+oa7Wp2aQW313TOMY3qvx3NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O0yEqNI5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1E2606A31D;
	Wed, 16 Dec 2026 17:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O0yEqNI5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 063ED1F00936;
	Wed, 16 Dec 2026 17:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443035;
	bh=sJXUZauLwJrqthHPSEVnGFkLfxIq5yDIkngfL29R10w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O0yEqNI5mr5Egmq03RONXIDozzEyZ8CfcwUxmtuGxeVCOqoQMAKfUcxATycZozJZO
	 u4tN9OI+Y8kJ7wtTf01YVGBnHhMyeWK4YjFoyZ8fUBe23t+xrwbNXs7PvfzF7fu8Nb
	 hx2Q5M70LPPQs4gMAceOhkuTM5uVWHFThj0jzeiI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Brian Norris <briannorris@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 250/631] tracing: Properly match strings that start with numbers
Date: Wed, 16 Dec 2026 15:47:06 +0100
Message-ID: <20261216145300.764003639@linuxfoundation.org>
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

From: Brian Norris <briannorris@chromium.org>

[ Upstream commit 4d0d961873409168e77c6bbc1453fcf8ade37788 ]

As an optimization, set_ftrace_filter supports writing indices (numbers)
instead of function names. This support was added to the generic glob
(fake regex) function, which breaks the ability to filter string
patterns that start with a number. For example, PCI device names tend to
look like '0001:01:00.0', and a reasonable filter might be:

  echo 'name ~ "0001:*"' > /sys/kernel/tracing/events/rpm/rpm_resume/filter

Move the MATCH_INDEX code out to the only place it actually was intended
to work -- ftrace match_records(), with a 'func' and no 'mod'.

As a side effect, this also fixes :mod:<module> function filtering for
modules whose names start with a digit.

Link: https://patch.msgid.link/20261116182710.1.Ic0625a2bd2e6f8960c0f75e5d15f14f3c84d1d38@changeid
Fixes: f79b3f338564 ("ftrace: Allow enabling of filters via index of available_filter_functions")
Signed-off-by: Brian Norris <briannorris@chromium.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/ftrace.c              | 3 ++-
 kernel/trace/trace.h               | 1 -
 kernel/trace/trace_events_filter.c | 5 -----
 3 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index 4fdfa321e1d0c..38dc896810f8e 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -4364,7 +4364,8 @@ match_records(struct ftrace_hash *hash, char *func, int len, char *mod)
 	if (unlikely(ftrace_disabled))
 		return 0;
 
-	if (func_g.type == MATCH_INDEX)
+	if (func_g.type == MATCH_FULL && !mod &&
+	    func_g.search && isdigit(func_g.search[0]))
 		return add_rec_by_index(hash, &func_g, clear_filter);
 
 	do_for_each_ftrace_rec(pg, rec) {
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 8d68f0ddf9e5e..bdef5d4d2b7c7 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1502,7 +1502,6 @@ enum regex_type {
 	MATCH_MIDDLE_ONLY,
 	MATCH_END_ONLY,
 	MATCH_GLOB,
-	MATCH_INDEX,
 };
 
 struct regex {
diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index e7cdef7ce8a67..ba07fcebd8b8a 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1138,9 +1138,6 @@ enum regex_type filter_parse_regex(char *buff, int len, char **search, int *not)
 
 	*search = buff;
 
-	if (isdigit(buff[0]))
-		return MATCH_INDEX;
-
 	for (i = 0; i < len; i++) {
 		if (buff[i] == '*') {
 			if (!i) {
@@ -1178,8 +1175,6 @@ static void filter_build_regex(struct filter_pred *pred)
 	}
 
 	switch (type) {
-	/* MATCH_INDEX should not happen, but if it does, match full */
-	case MATCH_INDEX:
 	case MATCH_FULL:
 		r->match = regex_match_full;
 		break;
-- 
2.53.0



