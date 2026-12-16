Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438424;
	b=KqLcVvb4g0+jlG3QNqE7B/DmIqGQXlbUPFoAc8cM7EriLelY/6wbpfp6ADgBXhJm5pz2
	 LFJntw051TmsEoGlUMg9aS6gkp8Wm/pHl+dl3gRASf51n/cVYtD/isRYf33BZ3eHnbaeJ
	 qxDmPKo6bMPQ5h/+nrIWkVDuTmWF/IoPBOMO77uIoxilCGWJGbYT+T8n/i7st2r2hzA7x
	 rXN1Gt1gHD11JYzzP3LDg5hppO2DD1sb8rtdv91ZoMnwAglJWo0CTEuL+YGdiMUMT9hyQ
	 yJ1a/G9gmz+xtedTKjqVq4mV45kkjmyyTuRXbMegkW0YTGMDW//RugFam/a20KOeb/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YfUddpOJCl0tzQlJao6yk+45dCcbCetF8CKM/HDWivM=;
	b=u9/VvN02enhXNq0nHzeropR7MmfcwocQin0EDgwT7Rco6gGsUvDUwNG5pHS5Z3c120pa
	 2GKZnTTpOSjOh4QInFfUld7vo011fL8QkEHXn9kgGN7EyUN7SFeQtHChbmzlqySrkupZ9
	 wqAul46vVfV9yCWNHrCo6dKfzl6N/P0DgcR+jr7BcILlsIMtfjun/ViLgjj/cmQ70lvdx
	 1gbVf7ewsxtPs7apHCQCXqcpxbeDDNioq3RA02SINaRWasR620ybIgGfpMmyBOAVwOhb2
	 JC4SajATBc/RwKvAAc/UKust4M37+6CTSDhi3s6jEvBe3J6ipIfw0t27vK/k4HyXcBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kai4qzTp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96BC606A320;
	Wed, 16 Dec 2026 16:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kai4qzTp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B6AD1F01562;
	Wed, 16 Dec 2026 16:27:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438424;
	bh=YfUddpOJCl0tzQlJao6yk+45dCcbCetF8CKM/HDWivM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kai4qzTpNePpMLLsKrz0TzMz5ad9JO7fI0bG0eAXqxy9auu1qb0QEQVLg7X5nC8+V
	 86r9QC2o836YrvA7VnJwtJuCcksCxtrwXG8ceSj8DXt42UVkURZxENkbHnkI2BE3GH
	 VIDNUzT8BQZAD2uDSzxCQzlna3TZxGenrUNkn/5w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	David Carlier <devnexen@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 337/986] tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays
Date: Wed, 16 Dec 2026 15:43:16 +0100
Message-ID: <20261216145337.378027919@linuxfoundation.org>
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
index 3dab3d2132b14..36beb7a5170fa 100644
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



