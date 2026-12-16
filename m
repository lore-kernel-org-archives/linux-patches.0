Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441138;
	b=K/bo8ijyTo/MRdaxHTZivTIOVKNRCZ4MuHN8O3skKPRjQWu166GVdn9+++NB2EUaKV3W
	 +iQlvzifEHh573JIElcPf/SjH5WWqMT93ekk14esCGjCSFyuTfXxxoIM+lwh4d0jxCTG0
	 d+akQBFlHmR4/8C/PgkTYw42eYovN9GBxXOuI1Tvfj4GKFN2JhnS3yez1Ypf2Qgo+YCb0
	 GInh/eAlNbKJodHvZ8atxfdwH3il4MDrhPMnbex7q+CiHsO9ZVI6wVE6jnvA0PinJ9iSa
	 4ch+z/BwwDNbG8jyA40+kyjsNkGcL50CS1sJZsZs1aNHhXQBT2inxRCigvGt7FA9lSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441138;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hzyHylHNvlREoWCwQhwTv5LiATfkH77hsns0b7UcFj0=;
	b=tiYlulCjuvGXM5uIEZMhSSXzyF/wdgjVaWSbr0Iwe+f2e7n9u4WCJCO3ocBGxavGaTvO
	 g8f3oZpjHfJFDCkQRqTDRHG99bQ0IN3RHkcjTquTNUAoBE2Q15FlqGUo2xzlvmzV2MM2y
	 fO7Yany89JV8DGZsUfU+fW5Ys6l+iZzfhGz1Gnc4p+/MAmuDtID7eGzSC3g+h6G6/+zma
	 JIZ5+5oNhVJDXhJC52VwfMmYsYolpZtT5XmmBkf7u7tCRIVeAEnmwF7byeYdNA5PV0E3q
	 4mVmy30AJGxBywJoAWruwTn3mLTf6iovF+IJY57EJ6tHxQm5WGL6TPcEaT840AU5MWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WiEYd4+I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B557606A31D;
	Wed, 16 Dec 2026 17:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WiEYd4+I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A9B51F01565;
	Wed, 16 Dec 2026 17:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441138;
	bh=hzyHylHNvlREoWCwQhwTv5LiATfkH77hsns0b7UcFj0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WiEYd4+ImQawhthCT2oSAZr3jMN0plJJbH0hkKOuGMefNXBSZnLBCcFsDt/aBPH1w
	 4G2XaCT6yUN6aF53vdB0bbOt7yfi2mqa/ClafGvHwoHdI045nVKV4jcQi5VHusr61a
	 G3/b0wR2ScVjNmP3J0vI/TUUasGVLSJN2aCSqQUA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	David Carlier <devnexen@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 318/747] tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays
Date: Wed, 16 Dec 2026 15:46:28 +0100
Message-ID: <20261216145314.532252812@linuxfoundation.org>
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
index d25a3f6a67c63..abb2d595b78f9 100644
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
 
@@ -1908,18 +1898,12 @@ static int parse_pred(const char *str, void *data,
 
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



