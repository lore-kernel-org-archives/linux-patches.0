Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434619;
	b=UvM9S/ETP2Wpx79dcJjOCbdnRRb+OcqOzAqPxvQ3AA4TdAA2BvYpCV6/0q7m53UdbnP7
	 f8zJUE70QjhLPPy4PzoMv7IejGmOOVyKRA3z9ZPhdl1bWFpH28BO5q33DQ3CvIreGpg8u
	 aEhz47rFexMaUx7LyaKCmaUM1E+BUouQKubx+Ki+LLLY5MODGsrYAXHpQ3ETDXvW5PoTa
	 YkzPgyaeHrHLrhXObv7R6PLI0ftlIeXYl7vc8QlosoY4b9LKeVUPjmaTlXTz+gqHoQadE
	 wd/mk5NuMBDNdv1JxVAULd3qSOdY2lpIN4C/vcMKaaAPAH6QXeFIaYRR7yUmrVAaR0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434619;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gnJhm9oj31lHO7cj8nD1Ndfzql1RPM/ojFzM0nsoRR4=;
	b=HJMnCdYJWmQmiDiMUCZMHLrgx4FqH3Mn3DZU7i+ANH0ulDqiyWY5SeggFM9SeSgyCwsI
	 ELdeVGfoJlIzg4TjyaGpRiuOMTZ5SLIOOJaaGNzl1w2xOaELKjkifv0dLQRqYmBhsj4Dv
	 8+XPCO57+1mBSJqOeZapDTcDPO3T4W6fVzDuvCrOUNfGmsEleGIJITXux2706D5lqUfza
	 o/V7o+1FE5MVuP6kQ0jyw6BU2D9aow9zzpwMihHVU9/GaWjE5iRNJ0XwdFZ2KPVMWYiFW
	 2jqdEEaq/NwP35aZsDKMCyr+Lq8D/G6llG18+KXWCWfFfF+NgA9LAaGISxPt4yVRajQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="oYa2/96s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C8C606A33A;
	Wed, 16 Dec 2026 15:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oYa2/96s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 230611F01569;
	Wed, 16 Dec 2026 15:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434619;
	bh=gnJhm9oj31lHO7cj8nD1Ndfzql1RPM/ojFzM0nsoRR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oYa2/96sb9aYDE/RDSjJF2FjvxjD+TRxd0sID8Y5F/ZRVt6hxC3aB58UwDRcKySvB
	 jhZCMsCN2Yzoauuhx49l51SXzTde8MzQexILXkRdvzXMCOxj2u7gilNuCOs/7Nw5YJ
	 iKL2K8npcRcJF8bU2mV7wqikhjV25JmOvsfBnwV0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Brian Norris <briannorris@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0371/1124] tracing: Properly match strings that start with numbers
Date: Wed, 16 Dec 2026 15:41:52 +0100
Message-ID: <20261216145351.708276980@linuxfoundation.org>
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
index 164fbc07bce05..32891934ee619 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -5024,7 +5024,8 @@ match_records(struct ftrace_hash *hash, char *func, int len, char *mod)
 	if (unlikely(ftrace_disabled))
 		return 0;
 
-	if (func_g.type == MATCH_INDEX)
+	if (func_g.type == MATCH_FULL && !mod &&
+	    func_g.search && isdigit(func_g.search[0]))
 		return add_rec_by_index(hash, &func_g, clear_filter);
 
 	do_for_each_ftrace_rec(pg, rec) {
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index d660238027b95..87be5deb8e6d0 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1818,7 +1818,6 @@ enum regex_type {
 	MATCH_MIDDLE_ONLY,
 	MATCH_END_ONLY,
 	MATCH_GLOB,
-	MATCH_INDEX,
 };
 
 struct regex {
diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index a6bfa9c9a4910..1ac2879a05f03 100644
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



