Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441132;
	b=YBC/f1WleQ8sblqcozKB1a7sTffojaNs0AJucnatMX8P69tRSjcfzdOpH8UERQhGIa21
	 hxwtjz7jCjMQ5WAImk+aBQyAKiJm3Pr8mlQ5rNmrhGVgAWYGF9zyxsiyxS8H+mKxz6DtW
	 JB6qN7rHXgWD5oTryrP+rHAGSS/RySDYBlQhmsUjcwBUqFBZgAPdNzZo8jaUVPfrADVl1
	 29FxCeHx9NLUkmGP3BVCHjY9EA9mBOS1XhWJKjyDhDfjGF0eFXAmpjbcOs+yJNkHOWMHE
	 ySwWTaklYudFfZi1dys3ONCqHtCloU7ZoCy01BlhIvWLwW4F8mNWc5kplHKaUrnSZxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441132;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cCP40lX9341/QLdny869rsk5XYkhPLGl4jUaD3//3ds=;
	b=4+gELIX0xmc//4oF6AqmjJKVCHcfmMRmsKg7anKGT10p93TYlyCJ7YZ8ce7o3TX+T9Y0
	 QfnMAbN8dUa+LaJfBOWDWCPQF925h7x8TeqxgGcLpUs9FJf9gXZ1MZM3z7SG860zk1tfJ
	 C7s2pHwnoGxrX0wy4kpj1IqCs9HMNpni5MS3pvYwnGmcsSDWbZVnCMKfwG2Or2TvvGCGO
	 1uo/GLKZJEnFgyyP31VWVZq0jVHBBOfnQgUGub14EtEuqCWPcSdqCzLThZ0J6wA5FiaWB
	 iLp7UDnqcC2F0SZBV9kxTpqOC1JH0HP4YWEl57oagw26P7frAOdhUcqaSBMWV3EZcuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ot5uBpnP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85DF0606A32E;
	Wed, 16 Dec 2026 17:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ot5uBpnP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA1BC1F01562;
	Wed, 16 Dec 2026 17:12:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441132;
	bh=cCP40lX9341/QLdny869rsk5XYkhPLGl4jUaD3//3ds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ot5uBpnPKKWbLTha530ZPs1J9TLXdm7ulp99uFJR7ZPvnkSV0RynenmpJLYO05ST1
	 bEz00+E8k8rVvWbl5zNKR1aCIIm9eTRwzRJ7x+yYWEc3TuKpe5ZiJKd/LTQyIORV+L
	 R7P2+v4XDT8w+e8e7rTcKHyEqLozVJyz8RsNSxu4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Brian Norris <briannorris@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 316/747] tracing: Properly match strings that start with numbers
Date: Wed, 16 Dec 2026 15:46:26 +0100
Message-ID: <20261216145314.478498583@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index c02fb52df208c..96584faff506a 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -4873,7 +4873,8 @@ match_records(struct ftrace_hash *hash, char *func, int len, char *mod)
 	if (unlikely(ftrace_disabled))
 		return 0;
 
-	if (func_g.type == MATCH_INDEX)
+	if (func_g.type == MATCH_FULL && !mod &&
+	    func_g.search && isdigit(func_g.search[0]))
 		return add_rec_by_index(hash, &func_g, clear_filter);
 
 	do_for_each_ftrace_rec(pg, rec) {
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 7ef2639d461ec..023fc969f1f9a 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1586,7 +1586,6 @@ enum regex_type {
 	MATCH_MIDDLE_ONLY,
 	MATCH_END_ONLY,
 	MATCH_GLOB,
-	MATCH_INDEX,
 };
 
 struct regex {
diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index b549783225870..d25a3f6a67c63 100644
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



