Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434628;
	b=y+kMf2wWU7Vu/IkE9WU7amTyvqVQBF3sfwCvyrL9tbdY9BPv3w8ormkLqCUo3DDcns1h
	 N1Szukg0mw0uKVxlFzBCdX2qr+3hGU0vaUo729G/mrgq5tIX6xko7UXX6Wk9DzQjxhOlu
	 NkNgxC6fkJzLK/P4bgseM7qhVeB4InC1ME4mvJW/ygN96iVbmfycNFDZu+bb6bWRERCHY
	 8aC0qzpiPPnsakjgc6jwWUgiMXzauObpIAmvh1ZAuF6Vja+9GmQfy0HuY2KzucOVr4nnD
	 g48EJa1HyTNyDgP5Fr0eslhv9jfv60aR31Lx8dBNfyNyIMsGPQ5ge0YxvqNSeLQkoaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434628;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bQXFPIiIRpgD6bxK9HcRdYGOUwXqoyyl3R2TNY0+oBg=;
	b=PB/dpTePj7b4DrbBUqrqTlS31LM9bhmD2nhLSDwliysWcMxwhOvRrrOkN7bJSvhcbRwr
	 Obbpg2B3MyzdEXujwey26z8ZOaQVxdTcGsPhbBmSb3IopA459a3oiu8kcmawnaECwkkYC
	 pWM3PS+5b2pqCnqvWdNr1trXMTnWNCUg898LiyNwfiCYXytyhoZEOu+QXrdpjx6WpOpoP
	 fm1wWmS1rEuRlElwS6rqYkj1vu6rzT43LICall1l+Pb/rbWlz4r6i7Pa01FJlrjROiALJ
	 8hoht4FSBbUj37jzLsDKPYEraqWQ84W5F5Dxwuq8jCV8SBmktMyjMuzTHmQlMwMzPHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xYqe+uRx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4125B606A322;
	Wed, 16 Dec 2026 15:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xYqe+uRx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94D6D1F01568;
	Wed, 16 Dec 2026 15:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434628;
	bh=bQXFPIiIRpgD6bxK9HcRdYGOUwXqoyyl3R2TNY0+oBg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xYqe+uRxzyIMnk/+p4a12o+VKbkl3y+wzk4ssNm2hre/zAjK61M+6WFeAurdR2nAa
	 w5rKSD0MxmozNB47CeRVfwoWcEn25iAH3FjeLRslq0B+6Jyg+jXr8FFO1Lx6zGOlC6
	 /+aucggxfN7PGuzytGoasYcrczLDq91oxK1dn0BQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	David Carlier <devnexen@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0374/1124] tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays
Date: Wed, 16 Dec 2026 15:41:55 +0100
Message-ID: <20261216145351.782152452@linuxfoundation.org>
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

From: David Carlier <devnexen@gmail.com>

[ Upstream commit 0007fdb4c997937d7c89f945c718f0605f9b7d04 ]

regex_match_end() assumes the length counts a trailing NUL, which is
wrong for a __dynamic_array() of char. On xfs_lookup,
'name ~ "*.txt"' misses "foo.txt" and matches "a.txtz".

Replace it with regex_match_end_str(), which uses strnlen(), for all
MATCH_END_ONLY filters and give that the regex_match_end() name.
Rename regex_match_end_dynstr() to regex_match_end_dyn() to match.
The char pointer path passes strlen() + 1, so it is unaffected.

Link: https://patch.msgid.link/20261204040238.5221-1-devnexen@gmail.com
Fixes: a3291c14ecf0 ("tracing/filters: Fix MATCH_END_ONLY filter matching")
Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_events_filter.c | 24 ++++--------------------
 1 file changed, 4 insertions(+), 20 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 1ac2879a05f03..21efeee89585f 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1065,16 +1065,6 @@ static int regex_match_middle(char *str, struct regex *r, int len)
 }
 
 static int regex_match_end(char *str, struct regex *r, int len)
-{
-	int strlen = len - 1;
-
-	if (strlen >= r->len &&
-	    memcmp(str + strlen - r->len, r->pattern, r->len) == 0)
-		return 1;
-	return 0;
-}
-
-static int regex_match_end_str(char *str, struct regex *r, int len)
 {
 	int slen;
 
@@ -1088,7 +1078,7 @@ static int regex_match_end_str(char *str, struct regex *r, int len)
 	return 0;
 }
 
-static int regex_match_end_dynstr(char *str, struct regex *r, int len)
+static int regex_match_end_dyn(char *str, struct regex *r, int len)
 {
 	int slen = strlen(str);
 
@@ -1986,18 +1976,12 @@ static int parse_pred(const char *str, void *data,
 
 		if (field->filter_type == FILTER_COMM) {
 			pred->fn_num = FILTER_PRED_FN_COMM;
-			if (pred->regex->match == regex_match_end)
-				pred->regex->match = regex_match_end_str;
-
 		} else if (field->filter_type == FILTER_STATIC_STRING) {
 			pred->fn_num = FILTER_PRED_FN_STRING;
 			pred->regex->field_len = field->size;
-			if (pred->regex->match == regex_match_end) {
-				if (!field->size)
-					pred->regex->match = regex_match_end_dynstr;
-				else
-					pred->regex->match = regex_match_end_str;
-			}
+			if (pred->regex->match == regex_match_end &&
+			    !field->size)
+				pred->regex->match = regex_match_end_dyn;
 
 		} else if (field->filter_type == FILTER_DYN_STRING) {
 			pred->fn_num = FILTER_PRED_FN_STRLOC;
-- 
2.53.0



