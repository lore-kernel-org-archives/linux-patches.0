Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444797;
	b=zwlGj7MMx4L+WAT3G3Xp+gxLwnUeCtTTm1gQ9b38gz6hAWw68ytY6dsXpP3kUv2TDlYu
	 gUwsFQPHWhI/bZDZ0VQh6tEkRR/GfzruhsLvSoSbfX4ettZ30OdgPeT9n6alEbsM9sLKB
	 LesyNl11ar67qNpAny3M/r+JvqkP3Ic3jm1xZGSWs/SgBH+seQqlhZLpaJFBVy5+Gtral
	 a55aziNjJlUqokKZ1nlcL2q1fWl/c0hhMFkGcYdDrkiD9ep0232u3v6TaCil80PQ/cuZS
	 M958/zsSXbZSeVo0NOlYpnmvdQSKuR2nfVNKE5g7VprfQ/XIm5rAzKo+MrREGvyHy/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444797;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IefJ9KszQ371WmQFP9rKgSLgyxHBltWrhDUyQ7Qg0W8=;
	b=E1lz60DPJk6Oxdg7jzjLVvjbWhP8UIWK95DGl1TELlgFwr6pA7tVHdw+lVt9Hz+D9qTZ
	 XMweX/gk2F1YA1aF9bR2yimNGEAzyigmG0uJIm6dSuTpiv757qqHrsDsInksIk0Prr/5l
	 MdBFxifbzFu4ddCaAsqfdIPRXcIUDHcKV8jrmMqJajbE33V6vHe1GE1duD3nAbUS4zNP3
	 xKGAX4fq5UXInQHR8sDaycUjq0yTZjWSKN7L04UASewHu9PbvRt7xc3Mv3hReIcFOBtOq
	 LuMUScUDJYT7tnU+xtPFAU1irydpvwKQpORK5NvV3xUbZe5rmgBj6lOollhUeFGb/5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RqlC2xyr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1410C606A680;
	Wed, 16 Dec 2026 18:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RqlC2xyr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6229B1F00936;
	Wed, 16 Dec 2026 18:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444796;
	bh=IefJ9KszQ371WmQFP9rKgSLgyxHBltWrhDUyQ7Qg0W8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RqlC2xyr5dsHHs6I2XxieeSvAi5u8gwdcG0ylImy1F43vUoaU3R4pRFknIE6yn557
	 M51KvIKjiNwfPNQfHYbD0CqiZKBI+hxUBTbiP9anbpICa8z0lLBpKjeGKZzjOEo481
	 ql/hh/cO6eVIaebpSCvGjrxe7QDBdTkELnZswklI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Brian Norris <briannorris@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 233/540] tracing: Properly match strings that start with numbers
Date: Wed, 16 Dec 2026 15:48:10 +0100
Message-ID: <20261216145252.707906167@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 5aea3cfbc735f..25e3e4d43e9f7 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -4236,7 +4236,8 @@ match_records(struct ftrace_hash *hash, char *func, int len, char *mod)
 	if (unlikely(ftrace_disabled))
 		return 0;
 
-	if (func_g.type == MATCH_INDEX)
+	if (func_g.type == MATCH_FULL && !mod &&
+	    func_g.search && isdigit(func_g.search[0]))
 		return add_rec_by_index(hash, &func_g, clear_filter);
 
 	do_for_each_ftrace_rec(pg, rec) {
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index cc801429c4cd1..9e9928712959d 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1468,7 +1468,6 @@ enum regex_type {
 	MATCH_MIDDLE_ONLY,
 	MATCH_END_ONLY,
 	MATCH_GLOB,
-	MATCH_INDEX,
 };
 
 struct regex {
diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index e36f4dfd26ad1..df4b0b88671e8 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1014,9 +1014,6 @@ enum regex_type filter_parse_regex(char *buff, int len, char **search, int *not)
 
 	*search = buff;
 
-	if (isdigit(buff[0]))
-		return MATCH_INDEX;
-
 	for (i = 0; i < len; i++) {
 		if (buff[i] == '*') {
 			if (!i) {
@@ -1054,8 +1051,6 @@ static void filter_build_regex(struct filter_pred *pred)
 	}
 
 	switch (type) {
-	/* MATCH_INDEX should not happen, but if it does, match full */
-	case MATCH_INDEX:
 	case MATCH_FULL:
 		r->match = regex_match_full;
 		break;
-- 
2.53.0



