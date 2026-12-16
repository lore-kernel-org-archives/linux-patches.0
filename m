Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444802;
	b=hzLrFRIWsZgbYk7Z5HaMoqFnax4JbRDeq/ZZiVgZBv/EmohitKKbGmGSgB7LZKu/p+08
	 1O9vNoHFnAudFS6cI7LEmVb1O+Tw7lY22HUPRA0Uk+UAHxQHlb3W+/gkJDJ0KJJFmrISp
	 ADtAobcuo1m7PexQIt09AM10QV0B/2l/xSW1CQ6IUXZYXF5xVDnOuxir6vAXUZxmN+6bX
	 1QNRHRUdWdcw7fBpxBMDvJFzdzQKzmNYuzKeqqITh+jwUXQpTN04+29OXJcx9+V83CeBa
	 kg4dhUTYA2WWERHKAMVlH088A4BhSdszzaIAxuInUivNfOdlBksIew56PJ77mQ6dNYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KPyjkbkbft92v47bXMSa9Tatn501UTFWoyNOFAJrPdU=;
	b=fZC34qPaHnp5kpDGlhnkmLOqCEAmHGhtfzPEASdVUWrBY4eIlOgMoxeedS0gNm81Vi64
	 NJ6ASNhnFSXjguoTm7O+rbREvC79WKwg5QKlfxikJvZg5575ui/Y+N9UwqNZJVns4ND/v
	 ObwxfVs0Vy500bLfBrzCAgA8O5qpFh9TYu9/bFiy+4PfGnU5NgjsKsiGg0ZTldtpxy4D1
	 L1VEUfZkFejDQsQzrpZWNIhL06f6popBgT0pPp8TqWcz1bgue0Vb5/jSPNGNpfGsNkZvs
	 p+Ee09OkfE9QbkB9jrIhlhqU55zEU7SMn6xL93VVV6s9U86n1bmsOl8h5dio/gIzLfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nK+tX1vi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DFA606A324;
	Wed, 16 Dec 2026 18:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nK+tX1vi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAFEC1F00936;
	Wed, 16 Dec 2026 18:13:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444802;
	bh=KPyjkbkbft92v47bXMSa9Tatn501UTFWoyNOFAJrPdU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nK+tX1vi9ywGcZbAMvkhUCBdtHQYOrYcoKTg6+nwTdjSDGwcRwoEZgt/BGKprs53t
	 WiVZORkAnfQETnb7honjbPIeELKHVTFeco39v9lX0177gaswRFh9ynLWKCtHAtMRrG
	 sLzZRGKyz6g7PNqePI2eP+hP8UK7QshM4dKjdeWc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	David Carlier <devnexen@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 235/540] tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays
Date: Wed, 16 Dec 2026 15:48:12 +0100
Message-ID: <20261216145252.760004744@linuxfoundation.org>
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
index df4b0b88671e8..232565dccf6ac 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -941,16 +941,6 @@ static int regex_match_middle(char *str, struct regex *r, int len)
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
 
@@ -964,7 +954,7 @@ static int regex_match_end_str(char *str, struct regex *r, int len)
 	return 0;
 }
 
-static int regex_match_end_dynstr(char *str, struct regex *r, int len)
+static int regex_match_end_dyn(char *str, struct regex *r, int len)
 {
 	int slen = strlen(str);
 
@@ -1569,18 +1559,12 @@ static int parse_pred(const char *str, void *data,
 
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



