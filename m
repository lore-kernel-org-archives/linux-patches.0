Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917933;
	b=rWT7RXVBUCIxTlNxZNWuZ2xc85WIh6pDrVgNG8NGWDn8jSvE/W5+AB/oMnd0AC4PpKTQ
	 p8UdNSTX9Ncpu96bmYjrxN7UP3Dwh/BIaaf4QIXWLUkcNkHm6juWWeO/A9ReqN3h4foO8
	 DTZMcI+j3NB5a+Xk9xO3O8FwNtnz19AytPqWll2E/ZgBzxe0Vd7SzGp3iDPXBaOMA1qnv
	 /aAcNAxisWM7HXcuA408xIFztjaoXW/QDIe/EmZV9OWxoevu8e7Ivjgun6Ba1krkbfNRv
	 sWDky6Xsq7TPF2qPmDlONgGsii2JkqDREMH0anMUipOkGX01X5Lk4fcnh8E5tuemr9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917933;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=um2NHBPwVS2BI/WDMGMYHxGSB2y7QHMDYVD6of2PzdU=;
	b=fjWWjnvxdimUXQYxbimGIGt4Ne5ijUSzVKHWzz5OZGSnt8NHr+/tdseKDNs0dhbGA4Q+
	 LfClpMhzvHKi9S/SdKcD5K9/JiKebN+uJd3VzxMPxKheGEQnLaxt8m666VyV88CGy3T6A
	 F9CmIJIJm/lX/jT7G71lpJC4zi0apENHkhAnpar+iur48aKsTDerX6KPq6biZj9LuEi3C
	 bdxPYt9VGU32eeYyAO/Q7dD7DCBISkk4R7ejGhE6KV0oYTgzvpxciNDKfYGsUL+jBJ+y3
	 hageIfwQmm2ITqgFqRT9x8P1keri62JROFVs4EZmDRuC7Mq5cwglJa37XV55uwokCUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W4arKwox;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728D7606A31A;
	Thu, 10 Dec 2026 15:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W4arKwox
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A8DB1F0092B;
	Thu, 10 Dec 2026 15:52:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917933;
	bh=um2NHBPwVS2BI/WDMGMYHxGSB2y7QHMDYVD6of2PzdU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W4arKwoxPATdycfJ8r9uCfF3DL0xXdMcynApmg35+hONt6qw9IiHO7vNLqQkNM+Xo
	 eShOtMIdTyT5XcTOsX6rpjOot90zwK1uNFBIwvw0cV2INoWCa6XeD6kF0UcyOgJJuj
	 S5dscYtKdHuqBDxWnwMC3Qu8dGiSjwY3RJDkiwWk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.1 406/443] tracing/filters: Fix glob matching on zero size string fields
Date: Thu, 10 Dec 2026 14:40:09 +0100
Message-ID: <20261210134030.854432634@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

commit 83d6d1287410333dccad24573cbfb1c99b260e44 upstream.

The "buf" field of the ftrace print event is a char[] of size zero,
and filter_pred_string() passes that size as the length. The regex
callbacks take a zero length as a NUL-terminated string of unknown
length, but since regex_match_glob() was switched to glob_match_len()
it treats it as an empty string, so a glob never matches:

  # echo 'snapshot if buf ~ "st*r*"' > events/ftrace/print/trigger
  # echo start > trace_marker

Use glob_match() when the length is zero.

Cc: stable@vger.kernel.org
Fixes: 0a6070839b1e ("tracing: Prevent out-of-bounds read in glob matching")
Link: https://patch.msgid.link/20261126215220.1205315-1-devnexen@gmail.com
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_events_filter.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -976,6 +976,10 @@ static int regex_match_end_dynstr(char *
 
 static int regex_match_glob(char *str, struct regex *r, int len)
 {
+	/* Zero is reserved for a NUL-terminated string of unknown length. */
+	if (!len)
+		return glob_match(r->pattern, str);
+
 	return glob_match_len(r->pattern, str, len) ? 1 : 0;
 }
 


