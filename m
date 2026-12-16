Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443041;
	b=0p8utzcMuqV8S+JIoe6qDfZfWskrmOnohsLplYVqWIsYumcqWR/4emouiv4ZLofjhmti
	 7tV02RNS12sGpyyFub8D6+HMn0WeKJT+8Nx81vVmav6FzK92sYak5uHk7i7AJZHMreAZG
	 52j7Sz3P3aRdj9n53g8/ir1Qd0jyW0IbB2+gU4tup9ofA4PC+i6ecksLpQBj+d5dLN2Ds
	 vANdAOfF6Dp601rRDGTNRk8MFYw0SxgKtmzfa3Cvdu/kNeS5cKyPtNK+xUH4ji5OwA8Y0
	 r+jUWlQK6+CpWLU7yfT1oTmHIjafdiZJDVys6Sk3KQwei3nd8gSg3iLoE9H1wis5C7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443041;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NxuPiDz3iJDjzqeuwq+M6HQqBXCWbKgBzB5zR1U/sbk=;
	b=JxKCIWqDYcPqEQv3iYCQ6FDxb6Jgt3lZwOyEiO09NBR4DUJieqhR74tsO6A613TC4b7g
	 XQwXCSilWQsodhSYD+BMso1qjeY5Q6yW5BgUbMXRpbxrJHNWDLdYuIiduwBkRpOksVPWO
	 OW8fBOc0tc3PrVo8XZmL/um3ukTo4Iq3CNGZnX57foW75FhcH17RiMJ4qHgtgdhfR2l5Z
	 EGTUFzzQAlwS8jpv2A67RE2k6cnjkPz7PpPkIoPmAlKsMhuh+XQ2xSR2yplpW5PICl6PQ
	 li6nPBjHCpmMtXR81dVz3SZZ6bECADEis+YcoTMoKbBc63f+rQi7I/Al3iF2r5HyUig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F+X2D5ag;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C767606A31D;
	Wed, 16 Dec 2026 17:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F+X2D5ag
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A91521F00936;
	Wed, 16 Dec 2026 17:44:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443041;
	bh=NxuPiDz3iJDjzqeuwq+M6HQqBXCWbKgBzB5zR1U/sbk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F+X2D5agmwnWcAG+0mQxOoNDcOrWGmsk+iynFAfjZbdmqeOL01VkZj4A0utIdIzgW
	 gVhuCIqDy35vKQn/aIb8858PallujttRdkUzRtiI2sZtt4MJTbAKHyJf33A6Bc/h78
	 zUPNFrxuOMs7RYpOE9wi1Wioy+rEPkbAlDJyrnKw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	David Carlier <devnexen@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 252/631] tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays
Date: Wed, 16 Dec 2026 15:47:08 +0100
Message-ID: <20261216145300.816560176@linuxfoundation.org>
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
index ba07fcebd8b8a..5f5de6273c130 100644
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



