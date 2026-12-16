Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438416;
	b=y6UxAjL4gLVwgzcTNF5RplXKI84BBWk50NZRJSA03bGLLOpudYJYOzLnBzeQAx83/Z0y
	 dFaJ58bY3h1DCIjGQjFSmTxAa69hY0n0pC9mITdMRc7ieDBovHgqwsmNwCJcr+ziTdELc
	 08meBTUYf3hmPlawbnprIwult6Ui8LQCVwla/vMagdoyJoer8Nm1uaa/OZ4brl723XXrL
	 Q8XK2qF9QOLHQKIG2RNUCsSFEA7ZUEGfJptXnR1tAdEAEW+c86zkYvU5CweP/yUt4STVa
	 Z2bIhoqPnkVrb0SYyvzTIZcqDqom2VmWAPr5c/n+vmE5UirvmEZaHXv7AsXBf32Wbcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438416;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wti14E+vt59hAYwCVeunDc2NWb3rl6BXanssCpg2BsY=;
	b=VDgjqQt5wUPCEnrB85D1uaI3EKg37savNTrP98wry3+j7HEwvdkL5TB5Qook1wpR7cQl
	 eonLf93M4cTHwUsS6H/ns1YTQA0vK+7xMVLXvfHYHtnYt4GOlAYpcqyVtV3AvlaTylF5T
	 hqd9sf1wjF0YYdXc1XgmY6uGigBCl7eUvstNwDF6YS8ZVf0qIDxpyxjAfagY6fAges6nm
	 hGs1C4pqUmgfsOjdlJRBL1+5rWfz4qQXudfDLfZUnaBeazHCBzWPqG/2QI8DbwIfnZRVe
	 Rk/PdA9dFnF/edkpdt5oo0cMUdQ/hiFZHIH245DuTMLJaTxe9SBxN5G2TcsVMSFHY8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=06fRnRZ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4469B606A322;
	Wed, 16 Dec 2026 16:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=06fRnRZ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9174D1F01562;
	Wed, 16 Dec 2026 16:26:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438416;
	bh=wti14E+vt59hAYwCVeunDc2NWb3rl6BXanssCpg2BsY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=06fRnRZ9VBc5sKAnW0fmQEqI82C+ZTjmt+XyBtZj5JBB3sVv8jBQmjBgqzpmwpqek
	 afuYCeoIoWUDikCaT4nGuEsVwz1JJQlyAGkmMIF81Ykk11QIAOVoR7A5pbMs/JTAbf
	 MT6Qzn8VER12Pp9JpWFWg784Y1GWnLuqTUGR5fgM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Brian Norris <briannorris@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 335/986] tracing: Properly match strings that start with numbers
Date: Wed, 16 Dec 2026 15:43:14 +0100
Message-ID: <20261216145337.333600769@linuxfoundation.org>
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
index 877871efdc0f7..06d039ebbb54c 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -4965,7 +4965,8 @@ match_records(struct ftrace_hash *hash, char *func, int len, char *mod)
 	if (unlikely(ftrace_disabled))
 		return 0;
 
-	if (func_g.type == MATCH_INDEX)
+	if (func_g.type == MATCH_FULL && !mod &&
+	    func_g.search && isdigit(func_g.search[0]))
 		return add_rec_by_index(hash, &func_g, clear_filter);
 
 	do_for_each_ftrace_rec(pg, rec) {
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 7682b7a0ce4ea..43e4811bed18e 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1657,7 +1657,6 @@ enum regex_type {
 	MATCH_MIDDLE_ONLY,
 	MATCH_END_ONLY,
 	MATCH_GLOB,
-	MATCH_INDEX,
 };
 
 struct regex {
diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 1d0138c77ee72..3dab3d2132b14 100644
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



